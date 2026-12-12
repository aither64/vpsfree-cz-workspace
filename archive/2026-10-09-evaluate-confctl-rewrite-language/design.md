# Local prebuild comparison planning

The [bounded local comparison plan](prebuild-comparison-design.md) records the
actual selected runner's missing `--prebuild` feature, one already-realized
candidate script, paired measurements and disk limits. Execution awaits the
intended supporting producer; no pre-warming substitution or application change.
All prior design material follows unchanged.

# Current design: invocation timing and stable live row order

**DESIGN_READY; user authorized implementation; source release belongs to lead.**
The [invocation timing brief](invocation-timing-design.md) fixes the exact private
interfaces, output grammar, ownership and acceptance for this change. It
supersedes conflicting timing/order proposals below while preserving the earlier
presentation/lifecycle contracts and this entire prior design suffix.
Start/recovery pair: core `d9d22e5c0c51f814eb0938e90c6670dbba05a01c`, config
`a2ed3abb4cb56a0ba7f341a42fa1f3f0ab319e90`, in the existing worktrees.

**All per-path timers are dropped by user decision.** Preserve Nix argv,
logging, captures, progress parsers, retries and transport. No activity observer,
JSON logger, side channel, new producer minimum, dependency, public SDK/protocol,
persisted format or migration. NO MIGRATIONS. No application changes or checks
were performed for these design records.

One private Engine.timing pointer owns the invocation ledger. Exact helpers are
`(*Engine).beginTiming(timingPhase) func()` and
`(*Engine).timedPromptLine(commandLine) commandLine`; absent timing is a no-op.
The ledger exposes Begin/BeginPrompt returning idempotent end functions,
Snapshot, and Finish. Actual evaluation/build/copy/Deployment/status checks/
reboot wait/health/SSH/connection/GC work intervals accrue wall-time unions
using monotonic durations. Prompt reads have their own union; independent work
continues. Other is total minus the union of all work and prompts, never total
minus summed phases. No broad enclosing deployment timer duplicates subphases.

Capture start at Main entry; admit build/status/deploy/health, SSH command mode,
test-connection and GC including remove/rotate, after valid command/help checks.
One final original-stderr report follows all operation/view/child joins and log
cleanup, including redirected success/error/cancel. Local RFC3339 start/end,
phase durations retaining milliseconds, prompt overlap where present and an
independent total are fixed in the brief. stdout/help/JSON/child logs remain
unchanged; the stderr appendix is an intentional candidate presentation change.

UI adds `LiveTiming{StartedAt time.Time; Elapsed time.Duration}` and
`(*LiveModel).SetTiming(LiveTiming)`. Existing paint samples the ledger. Place
Started/Elapsed immediately after Command, before operation and Full log.
Four headers use at most five progress rows, retaining twelve log slots at80x24.
Close keeps its final panel plus omitted tasks/missing locator only. No timing
header replay, new timer/input goroutine, raw mode or prompt lifecycle change.

`LiveRow.DisplayOrder int` defaults to0 with stable ties. Build sets ranks
build10/fetch20/observed30/eval40 without admitting a nonexistent aggregate.
All-fit selection returns canonical order; overflow chooses priority membership
then renders that membership canonically. Building, Fetching, optional nix build,
nix eval stay ordered through running/terminal states and early eval admission.

Imp0 solely owns shared Main/Engine/timing/UI/session/SSH/prompt helpers/docs and
cli_test.go's one exact footer splitter, retaining raw stderr separately. Imp1
owns build sources/ranks and build/status/deploy PTY composition; imp2 health;
imp3 deploy.go/deploy_process.go operation/prompt seams; imp5 status, connection
and generation adapters; imp4 later installed assertions. The detailed file
matrix prevents physical write collisions. No blanket tests/compat normalization
or production timing opt-out is authorized. Root owns coordination, final prose,
commits/hooks, whole-history independent review, checks/products and final pin.

Owning deterministic tests, UI, compile-only/vet/format/hooks precede committed
mandatory review. Actual held-child/held-eval/held-prompt PTYs, redirected report,
full native/race/platform/product/installed acceptance follow review. Verify
explicit-generation Status checks, parallel/prompt unions, exact reports and
error/EOF/signal/join/log invariants. Old acceptance proves only the baseline.
Retain SDK9a/site module/vendor/proxy on exact unchanged binding; later root
updates only final core pin and refreshes package/registry/trust evidence.
Preserve d9/a2 recovery and existing user worktrees. No default merge, production
activation or lifecycle action is selected. Session OPEN.

---

# Current design: finish live progress once and show actual command phases

**DESIGN_READY; user authorized implementation, source release owned by lead.**
The [live progress polish brief](tui-progress-polish-design.md) records the
accepted read-only design and alignment addendum. It supersedes conflicting
finish/row-width/build-state rules below; the earlier records are preserved.
Base core is `cf257a53491d73b12a85be8668438f7e85636ddf`, configuration
`5915ef02d06ffa409d4579ea69f9b2da4743a68c`, in the existing assembly/configuration
worktrees. Implementation, independent review and new runtime acceptance are
pending. No application changes were made for this design record.

Keep the final completed live log-and-progress panel, then ordinary command
results. Add `(*ui.LiveModel).FrameWithRemainder(rows, cols int, tick uint64)
(frame, remainder []string)`; existing `Frame` wraps it. One selector supplies
the frame, selected indices, alignment and omitted remainder. Close appends
only task rows omitted from its exact final viewport and a full log locator
only when absent/clipped there. Never replay visible tasks, compact header or
prelude. Preserve drain/finish/paint/close/notification joins and first-error
policy. One-row terminals advance before subsequent output so the retained
frame is not overwritten. Existing view methods and normal family results stay.

The private core seam is `buildCommandEvent{Op string, Installables []string,
Stage buildCommandStage, Err error}` with Started/Succeeded/Failed stages;
`buildPresentation.Command` and `buildNix.commandEvent` are optional
`func(buildCommandEvent) error`. `buildNix.command` emits Started before actual
attempts, suppresses terminal events for recognized compatibility retries and
emits accepted terminal outcomes after child join/status classification.
Successful parser tail precedes completion; prior capture/process/progress
errors retain priority. Build success occurs before decode and metadata eval.
Keep Building/Fetching and optional nix build aggregate, plus one reusable
counterless nix eval row with the actual installable: at most four task rows.
Later eval/decode/generation failures preserve completed child outcomes and
their existing normal errors/effects. No execution or retry algorithm changes.

Visible selected task rows share bounded prefix/count/bar/detail columns.
Reserve detail space first; positive-total bars share track start and width.
Unknown/zero totals remain text-only with blank alignment space. Oversized
labels/counts clip visibly; narrow frames drop bars consistently before the
tiny unpadded fallback. The exact caps and degradation order are in the brief.
After aligned fields consume their actual columns, keep full canonical store
paths if they fit; otherwise shorten only the 32-character hash to first seven
characters plus U+2026, then apply existing grapheme clipping. No shortening or
alignment of logs, nonTTY output, executed/stored paths or unbounded remainder.

Imp0 owns shared UI/session, owning tests and core live-operation docs. Imp1
owns the private build phase seam, row transitions and owning deterministic/PTY
tests. Imp4 owns only necessary existing installed helper/two-builder-case
assertions. Root owns source release, final prose, ordinary commits/hooks,
history/review, actual checks/products and final configuration pin. No new
framework, dependencies, public SDK/protocol/state format, input owner or
migrations. **NO MIGRATIONS.**

Quick gates cover selection/remainder, aligned width/path boundaries,
Close/prompt/resize/errors/joins and child/retry/late-failure phase semantics.
After committed independent review, actual held-build-then-held-eval PTYs for
build/status/deploy must observe completed build rows while eval is still alive,
then final panel plus normal results without duplicate suffix. Reuse all-family
Close and color/signal/input/resize regressions; root runs monitored native/race,
platform/products and installed gates. No existing pass implies new acceptance.

Only the final core configuration pin changes downstream; retain SDK9a/site
manifests/vendor/proxy when exact source/API/module-input bindings permit.
Rebuild package/registry/trust bindings and return existing worktrees to their
exact final tested published heads. Preserve cf257/5915 rollback availability.
No default merge, production activation or lifecycle closure. Session OPEN.

---

# Current design: Ruby presentation is the minimum baseline

**DESIGN_READY; implementation authorized, source release owned by lead.**
The user corrected the earlier visual interpretation: Ruby is the presentation
they like, and the rewrite may improve it but may not regress it. This applies
to all seven live-log families and reboot. The full build machine/input list
appears once before each group view and remains in scrollback. Only confctl's
own presentation is styled; child output remains plain. This section and the
[exact Ruby presentation brief](tui-ruby-presentation-design.md) supersede
conflicting visual requirements in the retained design below.

Start at core `1882525f19a73fbb7410bcb145a7bd1d4c36115e` and configuration
`90b5fce248295526b117519cdc0fc532a9c11d06`. Preserve accepted refs/worktrees,
SDK9a, module versions, process/input/log ownership and operational effects.
NO MIGRATIONS; no public API, protocol, state, dependency or framework change.

The fixed private interface is `liveViewSpec.Header ui.LiveHeader`, with
`ui.LiveHeader{Command, Operation, Detail, Target, Action, Generation, LogPath
string}` and `ui.NewLiveModel(header LiveHeader, rows []LiveRow, color bool)`.
`LiveRow` adds only `Target bool` to mark a machine label. `Header() []string`
returns the compact, policy-styled header for final summary; it contains no
prelude. All existing view/lifecycle methods retain their signatures.
Imp0 owns private `Engine.liveCommand string`, set once in Main and inherited
by ordinary value clones; `(*Engine).liveHeader(operation, detail string)
ui.LiveHeader` and `(*Engine).liveText(out io.Writer, text, style string) string`
provide the fixed shared header/palette binding. There is no span/document tree.
The exact policy and small-terminal behavior are in the linked brief.

Live frames have compact context, bordered bold **Live view**, log rows, then
progress rows. At 80×24: at most three header rows, two border rows and six
progress rows including overflow leave at least twelve log slots plus one
reserved cursor row. Detailed lists never enter repaint or teardown. Shared
initialization reserves a scrolling viewport once before first paint; resize
reservation stays with the same painter and respects prompt suspension.
Build labels become `Building`, `Fetching`, `nix build`; counters and event
meaning do not change. Existing color modes/NO_COLOR govern bold headings,
yellow targets/actions, cyan generations, green success, red failure and
yellow skipped/incomplete states. Raw log bytes and captures remain exact.

Imp0 owns common UI/session/style, Engine/Main metadata, SSH and central docs.
Imp1 owns build prelude/header/labels/tests and the existing build/status summary
as `(*Engine).writeBuildSummary`; it updates only the existing two callers.
No deployment summary phase is added. Imp2 owns health; imp3 owns deployment/
reboot and is sole physical writer of any deploy.go integration hunk; imp5 owns
GC; imp4 owns installed presentation assertions, preserving the old24 cases.
Root coordinates release, shared files, final prose, commits/review, products,
pinning and verification. No application changes were made for this brief.

Required acceptance includes exact width/row/style unit checks, once-only full
prelude and no repaint/summary copies, existing family lifecycle/error checks,
real held-child PTY frames across all families, color-on/off and resize/prompt
boundaries, and actual normal/prototype installed captures. Existing188/90
passes retain their earlier scope; they do not certify this visual correction.
Core-only downstream pinning retains SDK9a/manifests/hashes when their contents
remain equal; rebuild affected package/registry/trust bindings and preserve
rollback to188/90. No merge, production activation or lifecycle closure is
authorized. Session OPEN.

---

# Prior design: restore every live operation view

**Implementation authorized; design ready, verification pending.** The user
instructed “Implement the plan” after accepting restoration of Ruby's live
operation concepts, full operator visibility, progress bars and controls.
Exact Ruby appearance is unnecessary. The authoritative
[TUI restoration contract](tui-restoration-design.md) fixes the internal APIs,
file ownership, all seven Ruby LogView integrations plus reboot, and acceptance.
It supersedes earlier statements below that deferred this work or treated
terminal-library replacement as sufficient live presentation.

Start from reviewed/published core
`9a66641eb45e5b518232b5b6c8eca1b67311eeb3`; retain configuration394 and SDK9a,
all accepted testing/recovery worktrees and the original author WIP. Use the
existing ANSI/terminal libraries with a compact common model/renderer and Linux
session. Migrate reached parallel SSH first; no new framework, module, public
SDK/protocol or state format. The shared view owns rendering, resize and ordered
read-only log tailing, never stdin, raw mode or child execution. Original stdout
and stderr must both be TTYs and `CONFCTL_TTY` must differ from0. Other output
keeps plain context/progress and final summaries.

The fixed core contract is `openLiveView(ctx, stdout, stderr, liveViewSpec,
onError) (liveView, error)`, with `SetRows`, `Advance`, `Line`, `WithPrompt`,
`Flush`, `Err`, `Failed` and idempotent `Close`. All data snapshots are copied;
callbacks preserve family error/cancellation policy. Prompts suspend painting
while using their original reader. Final drain/close follows child/callback
join, including cancellation. Raw tailing serves build/activation/SSH in actual
file order; copy/health/GC use their semantic feeds. Observer notification order
is not raw-file order. Bulk copy has one active view, activation retains the
existing whole-body wrapper, and GC retains its ordered worker-error policy.

Imp0 owns the shared owner, SSH and central CLI stream integration; imp1 owns
build/status and supplies the exact Deploy Build closure/`deployBuild` hunk to
imp3. Imp3 is the sole physical writer of `deploy.go` and owns the other
deployment paths and reboot. Imp2 owns shared health presentation and delivers
its deployment integration hunk to imp3; imp5 owns all reached GC
presentation; imp4 owns product/pin inspection. Root owns plan/state/portal,
source release, shared-file coordination, commits, review and actual checks.
Project-facing explanation belongs with core documentation, owned by imp0/lead.

Lead accepted optional private `*deployPresentation` fields in
`deployCommandDeps` and `deployProcessOps` as invocation-local glue. Production
creates one shared coordinator; `deployCommand` decorates the operation
callbacks and binds cancellation/error reporting. Injected tests may omit the
coordinator and retain their existing behavior. No globals, context values or
public API are introduced; the shared view contract is unchanged.

Acceptance must prove live updates in real production-path PTYs **before**
blocked children complete, for every family and its reached reuse paths. Keep
permission/queued input, retry rules, raw logs, process/capture ordering, error
status, retained effects, joins, resize and non-TTY behavior. Focused checks and
committed independent review precede monitored longer race/native/product/
installed acceptance. No result is inferred from earlier9a or installed passes.

Downstream adoption is a core flake pin update only while public extension
files/protocol, root dependency graph and site module content remain identical.
Retain SDK9a and its site vendor/proxy hashes; actual shell/hook/registry owners
do not require matching core and SDK commits. Rebuild and review changed package,
registry and trust bindings normally, with exact unchanged dependency content
proof. NO MIGRATIONS. No default merge, host activation or lifecycle change is
selected. The earlier history below is preserved as historical evidence.

---

# confctl language and extension architecture evaluation

**Current checkpoint: core573 corrected reference bound; history consolidation
accepted for execution.** The user approved maintained-dependency implementation in isolated
registered worktrees. Reviewed/published b8 and configuration375 retain their accepted
results and remain intact, together with old0c/719 and the test worktrees.
The [final handoff](delivery-final-handoff.md) records that earlier delivery;
its passes do not certify this follow-up. Default integration still requires
explicit named repository/target approval. The session remains active.

The [approved maintained-dependency brief](dependency-simplification-design.md)
selects x/ansi0.11.9, x/term0.47.0 and x/sys0.49.0 with the recorded transitives,
and Go1.26.0 as the root-module minimum, including SDK consumers. Generated
vpsAdmin v7.0 actions replace arbitrary runtime description/auth/validator
interpretation. HaveAPI templates/tests own `CallContext` (existing typed
response) and `CallRaw` (`RawResponse{StatusCode, Body}`); existing `Call()` uses
Background, and matching no-input convenience methods gain both new methods.
The explicit generated-code MIT grant is now approved and committed; use the
client's actual published version after final review in the small app adapter.
Root coordinates that sequence and one packaging owner; terminal/layout units
proceed independently.
Keep known auth/MFA/reset/expiry, no replay, exact consumed data and partial-file
effects, plus owned input/process lifetimes. Presentation may improve while live
Nix logs retain operation/machine context; broader TUI work is deferred.
Configuration gets one final pin/SDK/vendor/proxy follow-up after reviewed core
publication, with rollback to b8/config375. This reconciliation updates only the
assigned design records and bounded history map; it performs no application
change or product check.

The registered configuration dependency worktree starts at375, but its accepted
[final history](dependency-simplification-design.md#configuration-follow-up-one-final-pin-and-sdk-introduction)
consolidates only the new `-go-dependencies` branch over root's later selected
default base: one normal generated final-core lock update, then one complete
site/final-SDK/shell/tooling/caller-doc adoption. Do not retain537701's b8 pin and
append another. The accepted 24 installed tests and feature publication do not
establish an intermediate release or observed user test requiring that ancestry.
Preserve original375/b8 and old0c/719 refs/worktrees separately. Root owns this
accepted history refinement's execution, actual later fetch/rebase and
caller/check refresh; unaffected channel/input nodes follow the chosen base.

The [final core owner map](dependency-core-history-owner-map.md) supersedes the
unchanged-b8-plus-three ancestry plan. Keep the18 operational capabilities and
fold old19–21 into first source owners: Go1.26 at2, term/sys at3, SSH4, ANSI/Basic5,
generated provider/client/protected prompts6, checked errors7, public fixtures8
and full public cancellation12. Preserve docgen14, helpers15, hooks16 and normal
package/root proxy/CI17 as distinct consumers with their required bindings from
introduction. Each module enters once at its final version. No obsolete Unicode
implementation, runtime descriptor interpreter, future module prelude or repair
tail belongs in the new ancestry. Root will use an ordinary interactive rebase
only in existing `confctl-dependencies-assembly`, with retained implementers
adapting finite hunks; original WIP and accepted testing refs/worktrees stay intact.

Immutable406 review is complete: Important D-F1/D-H1 only. The prompt fixture
and prototype dependency/notice corrections were ordinary-amended into
`57363fdf330f5c36bc7ff5840cb785ac6e7bea2c`, tree
`1fd180639a588d07a56019748f59ec2173f0e145`, the exact preservation target.
Only those two paths differ from406 in the
[binding](evidence/dependency-implementation-root-v1/core-remediated-reference.json).
D-F1's owning test passed0/9.412s with lead step9 closure; prototype root
evaluation0/4.709s and rendered Bash syntax0/0.012s passed, while owner sandbox
eval1 is retained. Dependency notices use its existing docroot's `dependencies/`
beside flat source notices; entrypoints, fixture substitutions, CGO and wrappers
remain unchanged. Lead [accepted the18-owner map](dependency-core-history-lead-decision.md)
and now owns ordinary rebase execution. D-H1, rewritten-history/affected-producer
review and long acceptance remain pending; no product build is inferred.
NO MIGRATIONS.

Layout `cac5b739` and terminals `e02b86fa` remain actual historical checkpoints.
Their scoped quicks, dependency-only outputs and hooks passed, and all20 frozen
imp0 paths matched, including the deferred terminal-only comparison/prompt changes.
No product package/native/PTY/full-root/race/installed result follows. The first
offline tidy, intentional fakeHash and trailing-dot argparse failures retain
their original outcomes and limits. Generator review completed with Important
G-F1 only; the requested body-owner fix and 16 redirect cases were folded into
3883cd82 under direct step9 closure. Root's generated integration passed 10
examples. Actual v7.0 regeneration has 682 exact emitted files, 50 removed;
generation0 and the initial module guard1 remain distinct. The
[drift investigation](evidence/dependency-client-drift-architect0-v1/README.md)
explains stale orphan outputs, reachable schema removals and inherited helper
changes. Root reports client compile/vet/format/whitespace and generator
CI38818584734/i18n/RuboCop passing; imp3's static assessment requires no change
to its frozen 14 paths. General source/runtime compatibility is not established.
The user approved the exact MIT LICENSE including generated code.
The [original final client review](dependency-client-review-disposition.md) is
complete at6c: no Blocking, Important C-F2/C-F1, Advisory C-A1/C-A2. Root selected
and completed all four remedies. Final client306 README documents
the backup/history and Network.Enabled all-fields write hazards and narrows the
request promise to one configured client dispatch/no generator retry. The
additive commit binding corrects only the original evidence JSON's status-key
collision. Final client `30686062fc4ae013dc93b8ec6cc1562ee6c368ac`, one
sole-parent capability over1d9240, passed final affected/whole-history
all-four/High review with NO FINDINGS. Ordinary feature publication and public
proxy/sumdb resolution establish `v0.0.0-20261016074816-30686062fc4a`, with all
682 public emitted hashes matching; no license question remains. The earlier
e02/15-staged-path handoff is historical; the third capability is committed at
`406bdaea74a90542cbd43b3df96dc0cd6a6dc079`, tree
`3478d6d1924e3328205ba0914d0321122776c906`. Its completed review remains bound to
that source; corrected573 above supplies the later preservation reference.
Original WIP and b8/config375 remain intact; long consumer acceptance is held.

The bounded
[Custom-input design](dependency-simplification-design.md#bounded-custom-request-inputs-generator-capability)
selects generator-owned `json.RawMessage` fields through existing JSON-body
selection/null/marshal rules. It covers seven captured POST/PUT input fields,
preserves metadata includes and standard types, rejects ordinary Custom GET
inputs at generation, and does not add typed Custom outputs or an interpreter.
Custom capability b9bccbe4 is now ordinarily committed after unchanged3883;
the exact locale KeepAlive correction is separately committed as159631d3.
Static quicks and normal hooks passed; the initial pre-hook identity failure128
and actual hook warnings remain retained. Final all-four/High review of the
Custom contract and complete three-commit generator history at159 has NO FINDINGS.
The whole generator suite passed 11/0, exact159 CI succeeded and ordinary feature
publication completed. Final client306 regeneration/review/public resolution is
complete, with original6c findings retained historically. Core consolidation,
rewritten-history/affected review and configuration/installed follow-up remain pending;
provider evidence does not establish consumer or live-auth acceptance.

## Active delivery reset (2026-10-15)

The user approved the compatibility plan and explicitly directed: **Implement
the plan.** The [delivery reset and implementation briefs](delivery-reset-design.md)
now govern new work. Preserve CLI names, aliases, options, defaults, arguments
and `--` parsing; operational effects, confirmations and known exit behavior;
machine-consumed output, configuration, persisted state and helper protocols.
Human help, tables, progress, diagnostics and log formatting may differ, and
the implementation may use idiomatic Go. Forwarded command output remains data
where consumers rely on it.

Raw subprocess/environment byte or order parity, strict-nine environment research,
Bash/header/source provenance, old source/presentation holds and first-new-failure
stop rules are **superseded as delivery prerequisites for newly authorized work**.
Use ordinary source inspection, implementation, diagnosis and meaningful
functional tests. Historical failures, partial checks, captures and accepted
reviews keep their original status; this reset does not make them pass.

Implementer3 can begin Milestone 1 in the assigned main feature worktree:
compose the existing comparison/pager/process owners and enable diff/changelog.
Implementer4 prepares helper assembly and implementer5 prepares package/tooling
assembly in their isolated branches. The linked brief defines disjoint paths,
behavioral checks and the sequence comparison → build/full status → operations
→ package/adoption. Lead owns plan/state/checklist, imports and independent
review. Architect0 owns these design documents only.

Installed/platform, state/helper compatibility, ordinary hooks and final review
remain required. No default-branch merge, production deployment, ref deletion,
other-worktree mutation or session closure follows. Earlier sections below are
historical where they conflict with this reset; useful component contracts still
apply through the active brief.

The [final history and unused-source brief](delivery-reset-design.md#final-history-and-unused-source-reconciliation--lead-assignment-brief)
selects removal of the unused generic live-view/progress/terminal stack while
preserving the reached pager, prompts, SSH display and checked logging. It gives
lead the bounded cleanup/test ownership, proposed dependency-checkpoint folds,
exact public SDK retention and final whole-branch review/recovery contract.
The cleanup is lead-approved; root has completed the separately selected
reconstruction described below. Shared core files advance through preserved
dependency snapshots; docs, hooks and helpers retain separate review boundaries.

Lead's latest reconciliation records the [accepted prompt unit](delivery-reset-design.md#public-confirmation-and-retry-cancellation--bounded-source-finding)
`a16b6bee` (reviewer0 final all-four/High NO FINDINGS; exact import MAIN
`24fb281e`) and the [closed ARM-CI-1 correction](delivery-reset-design.md#arm-ci-1--fixture-boot-data-without-an-x86-syslinux-dependency)
in CI `a32ff913`, imported into MAIN
`8dff03fc5dea6bc1949c7b5de8abc8f38f191a77`. ARM and x86 four-helper evaluations
passed with unsupported-platform allowances disabled; builds/runtime are not
claimed by those earlier evaluations. Expanded fixture `8b66277a` is accepted
after IA-F1–F5/A1 direct step 9. Retained source assembly MAIN is
`1ee0ad95e7155478c0fc5492350c336ef005b258`, tree
`80b8775c0019df02230ba1b31fb704fb5cee9c25`; SSH `f47d0076` and policy `0ce3a732`
have final all-four/High NO FINDINGS and exact imports `03bd508f`/`81f853ff`.
[Hosted 38748079475](evidence/delivery-assembly-native-ci-v1.json) now passes both
native architectures through normal packages, four helpers, installed hooks and
closures at that recorded CI source. The accepted numerical exit correction and
its installed pass are recorded below. Earlier failures remain recorded;
the later final b8 review/publication/native CI and completed configuration adoption
are distinguished below.

The [residual acceptance decision](delivery-reset-design.md#residual-acceptance-seams--bounded-final-decision)
retains actual owning Go/public-Main TLS tests for gen-data without adding an
installed-only success gate. The earlier
[installed v6 result](evidence/delivery-installed-acceptance-v6-result.json) uses
unchanged app81f and fixture `491db5c9a7e7304369d021c608c83106ae951292`:
native0/426.506s, 23 passed and one expected independently rebuilt-pair skip.
Dry-first/health cancellation, reverse confirmation, SystemPager, old/new state
and new builder JSON consumed by the actual old Ruby reader passed. The earlier
installed955 result remains failed at 17 passed, 6 failed, 1 unselected.
The 9fb driver correction plus IRF1 have closed step9 source-unit review.
Installed comparison coverage is SystemPager; shared confirmation → Basic
remains with owning actual-PTY tests. No ARM operational VM or physical PXE
behavior is claimed.

The [six original Ruby signal rows](evidence/delivery-installed-original-signals-v1.json)
all reached the prompt and returned exit 1/native signal null; Go at app81f
returned 130/143. The
[bounded entrypoint correction](delivery-reset-design.md#observed-public-signal-exit-compatibility--accepted-correction)
is now accepted at MAIN1ee0ad95, with fixture
`421b21ceb9ae4cf6ff7404910caf189b1e91d0d6`, tree
`c2e9edefb7a3bae439d81d56a86c76bd3f1d51dd`. After `core.Main` cleanup, a parent
INT/TERM receipt selects exit 1; ordinary forwarded statuses and effect/cleanup
ownership remain intact. Focused Go/vet/Ruby checks and ordinary hooks passed;
[reviewer0's final all-four/High report](delivery-public-signal-review-final.md)
has NO FINDINGS and lead acceptance. Runtime v1 failed selection evaluation
(1/26.22s), before image/VM, because three selected old719 store inputs had been
garbage-collected. Exact recovery from committed config0c557149 passed identity
evaluation (0/3.996s) and realization (0/22.716s), restored historical executable/
registry hashes and rooted all three inputs without source/config/pin changes.
The fresh [installed v2 result](evidence/delivery-public-signal-installed-result-v2.json)
passed all stages0/512.926s, with 23 passed and one expected rebuilt-pair skip.
The [six actual Go pipe/PTY rows](evidence/delivery-public-signal-observations-v2.json)
all reached the prompt and returned1/native signal null, matching the separately
observed original rows. Dry-first/health/reverse retained-effect, log and join
checks passed. This closes the finite observed exit difference; it does not
claim every Ruby phase or remote-effect equivalence. Compact logs remain in
`evidence/public-signal-installed-v2/vm-logs.tar.gz`; root removed the settled
8GiB temporary tree. Earlier app81f/fixture491 v6 and failed attempts retain
their exact scopes.

The [SDK retention design](delivery-reset-design.md#exact-sdk-retention-recovery-and-checks)
now prefers keeping the original published branch unchanged, retaining its
exact SDK719 ancestor and existing local dedicated ref, and publishing final
consolidated source under a new feature branch. With no replacement of the
containing public branch, the conditional requirement to publish another
retention ref is not triggered. Git reachability is distinct from unobserved
proxy availability. The separate assembly-checks branch is now published while
the original branch remains unchanged. Final core review/publication and public
SDK resolution are now complete as recorded below. The after-J prompt transition and independent
post-composition fixture unit retain their history boundaries;
SSH test correction folds at the earliest complete SSH owner and Nix policy
correction with the hook tests. Accepted placement puts the obsolete
terminal-NOTICE omission at G/#44 introduction; the exact three logging-test
edits stay in F. Imp3's completed
[signal recipe refresh](evidence/history-reconstruction-signal-refresh-implementer3-v1/report.md)
folds the application correction into17 and installed expectations into18.
Its plain-data target has 909 rows, tree
`120640d7280b1509345d55f80b65255fe3ee9456`, equal to MAIN1ee with only the exact
421 driver substituted. Root's canonical `confctl-final` reconstruction on
`2026-10-09-evaluate-confctl-rewrite-language-go` is now complete at
`b8a8f4bc8c0e156f284e0009c460270cd5247ceb`, with that exact tree: 18 ordinary
commits from unchanged mastercc40679 and all 909 final paths/bytes equal the
selected target. Actual per-checkpoint compile/finite tests/vet/format/parse/
shape/hooks are complete. Unit2/3 raw whitespace2 remains limited to five frozen
original help assets; exact bytes are retained and only the remaining paths
pass whitespace0. Evidence-command failures remain recorded separately.
Final b8 RSpec66 passed0/24.202s, RuboCop0/12.771s and committed Nixfmt0/.650s.
[Whole-branch/history/migration review](delivery-final-branch-review-final.md)
is accepted: reviewer0, all-four/High, NO FINDINGS. Root published the new core
`-go` branch; remote readback preserves original26c1 and defaultcc40679. Actual
[public SDK resolution](evidence/final-feature-publication-v1/public-sdk-result.json)
binds `v1.0.1-0.20261015170350-b8a8f4bc8c0e` to b8. Hosted
[38776764228](evidence/final-feature-publication-v1/ci-current.json) passed all
steps on native x86 and ARM, including normal packages, helper builds, installed
hooks and closures. Configuration adoption and final/rebuilt-pair acceptance
have now passed as recorded below; prior recipes/results retain their version scopes.

The [configuration adoption base decision](delivery-reset-design.md#final-adoption-base-and-caller-contract--source-only-decision)
has been executed in `vpsfree-cz-configuration-final`/`-go`, now at
`375b5a21c901d186a2f9c9428b2d7757b7a80411`, tree
`d56d6f345140cf077f47e534ba5724d1355de8c8`. The three ordinary commits from
unchanged fetched130c are site introduction `bea717d2`, generated direct pin
`537701dc` and final normal composition/consumer prose `375b5a21`. Site tests/vet and
format/parse/whitespace checks passed; two expected fakeHash discoveries returned1,
then corrected dependency-only realization passed0/2.214s. All three ordinary
hooks passed with TextWidth warnings retained. The generated pin changes only
core confctl and its published transitives; caller/channels/other nodes remain
unchanged. Old0c, its exact three dirty preparations (diff prefix2281beaf) and
old719 pair remain untouched. [Current caller evaluation](evidence/configuration-final-setup-v1/caller-eval.json)
passed0/8.882s: stablea033 source mcw86, Go1.26.8 h3rc4, Ruby3.4.9, Git2.54,
Nixfmt1.5, GCC15.3 and Lefthook2.1.5; exact identities are in its stdout receipt.
[Final configuration review](delivery-final-configuration-review-final.md) at85
completed all four lanes/High with exactly Important C-F1 and no other findings.
Imp4's workflow fix and root's six caller/rule documents were folded into unit3;
the first two commits, runtime source, Nix, pins, SDK and handlers are unchanged.
Lead closed C-F1 through
[step9 source verification](evidence/configuration-final-cf1-root-v1/step9-source-verification.json)
and [focused runtime verification](evidence/configuration-final-cf1-root-v1/runtime-closure.json),
without a confirmation rerun. Historical release/remote Ruby receipts remain
unchanged; the [consumer decision](delivery-reset-design.md#retained-ruby-updater-consumers--required-unit3-correction)
retains the exact profile/bootstrap boundary.

The fresh Ruby3.4.9/Bundler4.1.0.beta2 profile passed frozen bundle installation,
ordinary Overcommit/RuboCop/commit-msg install/sign/commit and local-bare push;
the lock stayed unchanged. Its disposable fixture omitted custom Nixfmt, which
separately passed the owning commits with the same caller. Batchv1 remains
failed1/100.54s solely at root's extra `confctl --version` probe (explicit
source status1/version unknown); required earlier commands passed. Additivev2
did not repeat bootstrap/hooks: targeted CLI help and all remaining stages
passed0/241.289s, covering package/site/registry/tools/proxy, both Go shell aliases,
service-Ruby, alert and T3 offline module trust/staged/partial-staged/stale/restore.
Ten source bindings match; source/package/registry outputs are separately rooted
and query-verified. These are distinct from installed adoption.

[Final installed adoption v1](evidence/final-installed-adoption-v1/result.json)
passed with app/fixtureb8 and config375: **24 passed, 0 failed, 0 skipped**,
`expected_success`, all stages0/497.239s. It exercised ordinary old719, the
ordinary final-SDK pair and the separately supplied rebuilt pair. Guest closure
contains 750 paths; the ordinary CLI closure contains 139 with no Ruby/Bundler
matches, excluding fixture Ruby from that assertion. The verified six-log
[archive](evidence/final-installed-adoption-v1/archive-manifest.json) is 61,583B;
the settled 8,590,733,312B allocated owned VM root was
[removed](evidence/final-installed-adoption-v1/cleanup.json) after archive verification.

[Configuration publication](evidence/final-configuration-publication-v1/result.json)
over SSH read back exact375 on the new `-go` feature branch, preserving
old0c/default130c. [Final local bindings](evidence/final-configuration-publication-v1/final-local-bindings.json)
show both final worktrees clean and old0c's three dirty preparations still exact
at diff2281beaf. The selected delivery is ready, awaiting explicit named
repository/master merge approval. No scheduled workflow was dispatched, and no
production/host operation, default merge or session closure follows. Finite
fixture acceptance does not imply exhaustive parity, physical PXE/ARM VM,
successful installed gen-data TLS or a remote-stop certificate.
Sandbox DNS and evidence-command failures remain recorded. Separately, the local
core watcher0/75s lacked raw streams; the parent's duplicate realization0/10.482s
has actual JSON/empty stderr and its own caveat. Neither relabels the hosted b8
package checks. The old1ffpr receipt remains historical. Only these design
records are edited here; no new source/check/runtime/ref action.

## Current design decision (2026-10-10)

The user chose Go and requested that measurement work stop. The
[Go rewrite plan](go-rewrite-plan.md) now owns the proposed implementation
sequence, compatibility boundaries and completion gates. The settings-reuse
comparator, additional warm/fresh matrix and language-selection work are retired;
no further benchmark is required to choose Go. Lead accepted the seven-stage
rewrite sequence and first registry/parser/help slice. The
[cancellation receipt](evidence/benchmark-cancellation-2026-10-10.json) records
automatic removal of the exact container and absence of all four owned PIDs.
Partial warm2 samples are excluded; fresh1/fresh2 never started. The
[cleanup receipt](evidence/temporary-storage-cleanup-2026-10-10.json) records
removal of the now-unused `nqft_8tp/storage` subtree in 50.884 seconds, with 17
diagnostic/evidence hashes preserved. The observed 25,000,554,496-byte increase
in available space includes concurrent writers. No active benchmark store or
container remains. This reconciliation authorizes no application/runtime action.

The measurement-first package was accepted on 2026-10-09. Its checkpoints,
source findings, proposals and evidence below remain historical references;
their pending measurement steps and earlier acceptance wording no longer direct
future work. Preserve the oracle/reference artifacts and feature branches. The
rewrite plan does not authorize production deployment, default-tool cutover or
default-branch integration. The session remains open.

### Stage 1 implementation brief

The [stage1 registry/parser/help brief](stage1-design.md) owns the first
implementation slice. All 29 builtin declarations were checked directly against
the pinned Ruby source. One registry will drive parsing, generated help,
collisions and availability inside the existing experimental Go module, with
the current Options/log adapter and process/Nix/status/site behavior retained.

Lead accepted exact default root/ls help compatibility, explicit availability in
new detailed help and the README, and adaptation of only the existing validated
extension shape. There is no new availability query flag or general manifest
expansion. The brief records the ordered-help correction and targeted checks;
application implementation, commits and final review belong to their assigned
owners. No runtime work or new measurement is authorized by this design record.

The [accepted integer correction](stage1-design.md#accepted-integer-compatibility-correction-2026-10-10)
addresses the Important parser finding: preserve Ruby radix/separator grammar
and arbitrary precision with private `big.Int` values, copied defaults and numeric
conditions. It records focused parser/Main/help checks and an affected-review
recommendation; public SDK/schema, handlers and all 41 references stay unchanged.

### Stage 2 implementation brief

The [Stage 2 configuration/extension brief](stage2-design.md) separates mechanical
root-module promotion, bound executable declarations, configuration operations
and site-owned packaging. Lead accepted the finite source-file digest binding,
explicit live realpath root and root SDK module with protocol1.0/pinned commit.
The brief specifies candidate-only registry preparation for the existing 41
inputs, rediscovery invalidation and operation context, partial-write behavior
and public-SDK-only site ownership. Stage 1 retains its current schema until
complete; production defaults/scripts stay unchanged until the later adoption
stage. This is implementation planning, with no application or runtime action.

The [C package handoff](stage2-design.md#c-handoff-packages-source-authority-and-publication-order)
now has accepted site-only source, review and package evidence at published
configuration `67e9be86bbb1bdfc369ba1ce194f60a4462b2af4`:
[committed source](evidence/stage2-c-site-committed-source.json),
[four-lane review](stage2-c-site-review-report.md) and
[package acceptance](evidence/stage2-c-site-package-acceptance.json).
The accepted build contains four approved derivations and took 22.010886 seconds
in its raw build-stage receipt; no aggregate duration is certified. The realized
ten-source registry/template, producer bytes and five-node closure passed.
B-loader clone help/stale checks establish representative binding only, not core
C supervisor/SSH conformance. The site SDK remains fixed at reviewed B version
`v1.0.1-0.20261010191747-719363dbce6d`.

The [prerequisite history](stage2-design.md#v2-full-package-prerequisite-follow-through)
retains the refused 1125/745-derivation plans and their bounded resolution.
The [completed cleanup](evidence/stage2-c-site-unused-cache-cleanup.json) removed
126,836,736 allocated bytes of obsolete host-check cache; source/module caches,
Nix roots and diagnostics remain.

Core C `4cc0d9592d49857da17028e2b55462c96b3f4060` is now committed and published:
[source](evidence/stage2-c-core-committed-source.json),
[all-four-lane final review](evidence/stage2-c-core-review-acceptance.json),
[packages](evidence/stage2-c-core-package-acceptance.json),
[external conformance](evidence/stage2-c-core-conformance-acceptance.json) and
[reference comparisons](evidence/stage2-c-core-reference-acceptance.json) are accepted.
Exactly four approved package/helper derivations built in 63.221311 seconds;
the complete 141-node closure and package contents passed. Actual tagged tests
used the external site executable through the core supervisor/disposable SSH
helper, with absent/missing/nonexecutable refusal cases. All 41+21 complete
normalized objects matched existing references with only harness Equal's five
identity exclusions. This is bounded compatibility evidence, not all-command
or real-host/deployment acceptance.

SSH feature publication succeeded after the initial ambient pre-push signature
failure was corrected through verified cached declared hook tools, without
signing, bypass or source change. The separate configuration opt-in input/package/
shell slice is committed at `0c557149fd4e6e653cd876b16382559efbb548e4`, with final
review [accepted in all four lanes](evidence/stage2-c-configuration-review-acceptance.json):
coherent three-commit history, no migrations. The
[prerequisite brief](stage2-design.md#configuration-opt-in-package-prerequisites)
preserves the refused 1541-derivation plan. Completed
[copy scope](evidence/stage2-c-configuration-prerequisite-copy-scope.json) and
[recovery](evidence/stage2-c-configuration-prerequisite-recovery.json) cover only
the two missing dev roots; all 113 post-copy identities match and 17 roots are
retained. The unchanged full offline [replan accepts exactly six derivations](evidence/stage2-c-configuration-package-plan-acceptance.json):
the four intended outputs plus inspected die/make-shell-wrapper helpers.
Their [realization and current composition checks](evidence/stage2-c-configuration-package-acceptance.json)
are accepted: six builds in 32.321 seconds, complete 224-node registered closure,
actual package Go1.26.8 test/vet/build-info, exact wrappers and ten-source producer.
After the retained max-jobs0 environment-dump refusal and invalid bare-drv-object
plan, the corrected `^out` plan built one `get-env.sh` environment dump in 1.296
seconds. Actual clean opt-in shell entry/help, Go version and registry/root checks
then passed in 5.647 seconds. Clone/unrelated-file acceptance and all requested
authority refusals passed without clone `.confctl` effects.

[Reviewed configuration publication](evidence/stage2-c-configuration-published-head.json)
used SSH with the lease on old `67e9be86`, unchanged upstream `14cd296a` and active
hooks. There is no default integration or configuration branch workflow run.
Stage2 acceptance is complete. [Core CI acceptance](evidence/stage2-c-core-ci-acceptance.json)
confirms RuboCop `38086818675`, RSpec `38086818733` and Tests `38086818670`
all succeeded at exact core head `4cc0d9592d49857da17028e2b55462c96b3f4060`.
Stage3 I1 at `26c1a48` passed final review, package and bounded reference checks;
[feature publication](evidence/stage3-i1-published-head.json) is complete and
[all three CI workflows](evidence/stage3-i1-ci-acceptance.json) passed at that
exact head. Production
inputs/defaults, SDK B pin, protocol/state boundaries and reference suites remain
unchanged. This accepts
the additive shell, not replacement readiness or a default switch; later-stage
obligations and the separate historical shell-measurement limits remain.

### Stage 3 implementation brief

The [Stage 3 inputs/SSH/gen-data brief](stage3-design.md) owns the proposed next
command-family slices after the accepted module/registry work. It preserves
input lock/Git partial mutations, SSH selection and stream/concurrency behavior,
and gen-data file formats. Generation/comparison/build work stays in Stage 4.
The exact generated Go client and matching Ruby dependency tags are available;
lead accepted a private consumer provider for described challenges, fixed60
token expiry, discovered routes and the finite used associations, without an
upstream client change. Pure data projections can proceed separately from the
adapter's remaining offline characterization gates, including a source concern
about expiry re-entry. This brief changes no implementation, source freeze,
package, reference evidence or production default.

The next independent SSH unit is the [S1a complete test-connection leaf](stage3-design.md#s1a-complete-test-connection-leaf-design).
This is a source-grounded proposal only: selection, confirmation, sequential
captured uptime requests, handled-host diagnostics and summary form one leaf.
The brief nominates finite original characterization before source assignment,
including signal/spawn/truncation gaps and the narrowly retained private wait
status. It changes no I2 disposition, completed I3 acceptance, SDK/site contract
or default; serial/interactive/parallel SSH and cssh remain later units.

The [I1 characterization checkpoint](stage3-design.md#i1-original-characterization-and-bounded-help-adaptation)
records accepted original evidence: one 19-case capture (15 listing/help and four
refused preparatory machine boundaries), with argv/stdin/environment/results,
input/Git state and PP/logs checked. Lead accepted only the two newly available
option-free listing leaves' metadata-help adaptation and observed channel arity
output. Fifteen separate original-backed fixtures/references retain the accepted
layout; machine cases remain resolver evidence/tests with the fake exit73 boundary.

All 11 [I1 quick stages](evidence/stage3-i1-quick-checks.json) passed with equal
457-path before/after source maps. The [committed source](evidence/stage3-i1-committed-source.json)
at `26c1a48a2c8cf362820060cef5cdb3993abd0258` matches the freeze: 63 paths changed,
394 preserved; active hooks passed. [Final review](evidence/stage3-i1-review-acceptance.json)
found no issues in all four lanes and accepted the complete ten-commit history
as sufficiently consolidated, with no migrations. The exact four-derivation
[package build](evidence/stage3-i1-package-acceptance.json) passed in 66.599843
seconds with a complete 141-node closure and wrapper/build-info/template checks.
All [77 complete normalized comparisons](evidence/stage3-i1-reference-acceptance.json)
(new 15, retained41 and B21) matched using only the existing five identity
exclusions; fixture hashes remain compared. This is bounded installed-package
evidence, not full29-command parity, mutator support or default adoption.
I1 is published on the feature branch, with all three exact-head CI workflows
accepted. Historical helper/validator failures and the review's
SDK source-byte-only clarification remain in the linked owning receipts/brief.
The [obsolete C package cleanup](evidence/obsolete-stage2-c-package-cleanup.json)
removed only two superseded outputs and their two owned roots; current
I1/configuration/site/SDK roots and historical evidence remain retained.

The [I2 update follow-through](stage3-design.md#i2-update-implementation-and-verification-boundary)
records completed read-only preparation and the accepted bounded design for
root/channel/machine update. It specifies a private inherited-stream Git commit
adapter with foreground-terminal restoration and existing cancellation ownership,
original-only fake-tool characterization, then separately reviewed disposable
real-Git/PTY acceptance. Set stays unavailable. Lead accepted the brief and
[assigned I2 source authoring](evidence/stage3-i2-assignment.json)
to implementer0, starting with original-only fixture preparation; other slices
remain future work. The [39 accepted original records](evidence/stage3-i2-original-characterization.json)
come from one v2 capture, exit 0 in 55.646579 seconds. They authorize only the
three InputsUpdateHandler leaves' metadata-driven help and observed PP adapter;
new fixture/reference copies retain their literal sibling expected paths and
hashes, separate from the unchanged 77. I2 source authoring remains in progress;
candidate checks/parity/commit and real-Git/editor-foreground/PTY acceptance
remain pending. The retained
[v1 original capture failure](evidence/stage3-i2-original-failure-v1.json) was a
fixture selector error after five validated cases, not a sixth-case CLI failure.
The accepted v2 used the six-selector correction without changing the harness,
application or normalizers; all v1 evidence remains retained.
The same I2 brief now specifies the later finite real-Git/PTY matrix and explicit
hybrid tool/wrapper guards, after committed final review. This separate gate
includes staged-index preservation, hook/editor failures, foreground input,
interrupt/reap and stop/resume; `COMPAT_REAL_GIT` alone cannot select real Git.
The [accepted original T4 observation](evidence/stage3-i2-original-stop-observation.json)
shows Ruby/Git/editor stopping together, shell control returning, and `fg`
resuming a successful commit with exact lock/unrelated staging/terminal state.
It closes the original single-job observation gate, not candidate acceptance.
The [I2 commit-only application brief](stage3-design.md#i2-commit-only-application-brief-after-relay-assessment)
now selects the assessed private Bash relay, raw exact-child waitid peek/consume
and one Git Cmd.Wait. It assigns two private Linux owners/tests, the private
libexec helper, opt-in package installation and minimal README. Lead accepted
this brief and assigned source authoring to implementer0 from the retained
107-path v4 checkpoint. Main signals, captured Process/SDK, owned Git cancellation,
inherited descriptors and stdout-only editor predicate remain unchanged. Existing
`restoreCommitForeground` keeps its calling-thread lock, temporary SIGTTOU block
and exact prior-mask restore, subject to conditional ownership/no-steal checks.
The failed foreground-Start empty-group guard is new required work: v4 restoration
is unconditional. Background Start has no recovery authority. No new relay
thread/mask/handler alteration is authorized. Lead also accepted the narrow
`internal/git/commit.go`/`git_test.go` amendment: core marks only nonnil
adapter-origin errors with `CommitAdapterError`; `Commit` preserves the original
wrapped/joined error via `errors.As` after existing context-priority checks.
Ordinary Git spawn/nonzero/signal failures remain exact `git commit failed`.
Runner signatures and the core inputs callback stay unchanged; direct/composed
error tests and later CLI/PTY diagnostics are required.

Stop-only authority now covers the unchanged own caller Getpgrp with verified
same-session controlling terminal, including initial-background shell jobs.
Foreground entry permits initial Git handoff only. Each relay request rechecks
caller/helper group and ctty association; background resume continues owned Git
without taking another group's terminal. A later legitimate shell `fg` can permit
Git handoff before CONT. Caller-group CONT/TERM/KILL and signal-state repair are
excluded. Actual background TTIN/TTOU remains an original-first acceptance gate.

The [multi-member original observation](evidence/stage3-i2-original-jobgroup-observation.json)
retains whole-job stop/fg, CLI/pipeline exit0 and exact lock/index/terminal state.
The withdrawn Notify/group-relay/self-stop and native Go leader-thread proposals
remain documented with their early-fg/shared-dequeue counterexamples and Go
handler-restoration caveat. No Main or runtime workaround is selected. Exact
[Bash source/patch provenance](evidence/stage3-i2-bash-source-provision.json)
grounds the single-thread native relay. Startup raw masks/Threads classify each
requested signal; an ineligible ACK never authorizes automatic Git CONT.

The [v1 transport failure](evidence/stage3-i2-relay-assessment-failure-v1.json)
and [v2 observer failure](evidence/stage3-i2-relay-assessment-partial-v2.json)
remain historical evidence. The [accepted v2 original pair](evidence/stage3-i2-original-inherited-states-v2.json)
shows effective TSTP-ignore in Ruby/Git/editor, but an originally blocked launcher
mask became unblocked in those actual processes; no Go/helper inheritance follows.
The v2 default/first-prompt cases completed with all sampled members already T,
so they do not prove narrow early-fg overlap or kernel coalescing.

The [accepted v3 mechanism receipt](evidence/stage3-i2-relay-assessment-acceptance-v3.json)
SHA256 `c307b98b854e388d2f6d8a405346cac59ed63028c1a3aa35413ca83d7fd4b4e2`
adds completed ignored/blocked helper cases: matching ineligible ACK while child T,
no automatic CONT, then exact external child CONT, continued/exit0/reap0 and
unchanged termios. Its 73 linked artifact hashes/lengths were checked; all twelve
recorded identities were absent after cleanup and all 107 app paths/index stayed
unchanged. The four completed v2 predecessors retain their limits; all failure
and preparation bytes remain immutable. This is mechanism-only evidence from a
command-pipe controller and synthetic child, not candidate Go/Git/editor parity.
Focused actual helper/adapter tests, complete commit and independent final review
precede package proof and bounded candidate real-Git/PTY acceptance. Initial
background, TTIN/TTOU, repeated stop/fg, inherited-state, cancellation, helper
failure and conditional restoration gates must close before final I2 acceptance.
No new runtime or application execution is authorized by this brief.

The [packaged Bash source assessment](stage3-design.md#i2-commit-only-application-brief-after-relay-assessment)
records actual `${pkgs.bash}` as `3d6…bash-interactive-5.3p9`, distinct from the
observed `1sr…` interpreter. Exact source/patch equality and the finite
noninteractive builtin paths support retaining the selected package. Prior
observations do not certify the new binary; installed helper/shebang proof and
actual startup/mechanism/runtime checks remain required. The later
[exact 4e893bad package acceptance](evidence/stage3-i2-package-acceptance.json)
proves installed bytes and the complete 141-node closure, not runtime behavior.
The [first reference attempt](evidence/stage3-i2-reference-failure-v1.json)
stopped at39 with two stderr-newline mismatches; lead assigned a narrow display
fix. That historical attempt does not accept all116. The later
[quick-check receipt](evidence/stage3-i2-exit-presentation-quick-acceptance.json)
and [owning amend](evidence/stage3-i2-exit-presentation-committed-source.json)
record exact `5b4f3e1d4a9c850922be2f74a432859d30b453b2`; its
[matching package](evidence/stage3-i2-package-acceptance-v2.json) retains the
four-output build, 141-node closure and helper bytes. All
[116 complete normalized objects](evidence/stage3-i2-reference-acceptance-v2.json)
match after only the existing five identity exclusions, with fixture SHA retained.

The [independent v2 installed-helper packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-installed-helper-probe-v2/INSTALLED-HELPER-README.md)
has now passed parent inspection and its six directly owned subprocess cases,
as recorded in the [installed-helper acceptance](evidence/stage3-i2-installed-helper-acceptance-v2.json).
They cover the selected helper's TSTP classification/protocol, EOF/error and
individual cleanup, with no controlling terminal. They execute neither candidate
CLI nor Git and cannot accept Go integration or terminal handoff. V1 remains
unexecuted and unchanged; v2 only
corrects fd0 observation for Bash's exact request-pipe redirection and records
the initial `/dev/null` setup. The [owning brief](stage3-design.md#i2-commit-only-application-brief-after-relay-assessment)
records the accepted candidate-task child observation and cleanup-only pre-exec
role. Candidate abort coverage remains gated: child sampling is not atomic with
fork. Lead accepted the two-phase subreaper preparation boundary: keep the
private shell/tty while draining individually validated descendants, then kill/
reap that shell last and require actual ECHILD. A singleton-shell sample is not
completion. The [Git source provision](evidence/stage3-i2-git-source-provision-v2.json)
and [tail owners](evidence/stage3-i2-git-source-tail-provision.json) support the
finite hook/editor and pre-exec roles under the exact private fixture guards.
Unknown roles, missing identity proof or premature shell loss still fail cleanup.
The later bounded candidate TTIN result is recorded below; broader PTY agreement
remains pending. The [prepared candidate packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v1/CANDIDATE-README.md)
now freezes the amended installed package, exact finite Git branch guards,
cleanup-only startup/pre-exec roles and two-phase shell-last/ECHILD controller.
Its manifest `ff36501ee3d327c309ce83eb91ba592c42648c143b45dca43b7dcb081b603768`
and exact source inverses passed the parent-reported full preflight. The one
[TTIN attempt failed before shell/CLI launch](evidence/stage3-i2-candidate-terminal-failure-v1.json):
the manifest had three excess trailing hex characters. Both accepted original
readbacks and the actual reconstructed request agree on 60 bytes. The distinct
[v2 prepared correction](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v2/CANDIDATE-README.md)
uses that exact literal, validates its shape before preparation and retains whole
request equality. Its manifest is `b026a763d65893c6d137747e657261ffced6bc3cd320b79af37422da9e71a595`;
exact v1 inverses and all old failure bytes are retained. The subsequent
[v2 TTIN attempt](evidence/stage3-i2-candidate-terminal-failure-v2.json) failed
while refreshing a previously validated Bash identity: earlier stat/state and
later empty cmdline are non-atomic observations. Partial completion markers are
not acceptance; cleanup/final ECHILD passed and source555/index stayed exact.
Lead accepted [v3 prepared observer handling](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v3/CANDIDATE-README.md)
only for a known PID/start/owned pidfd with unchanged last-complete identity.
It records partial evidence without new role/descriptor/cleanup authority, rejects
partial stop evidence and retains strict readiness/state/terminal/ECHILD gates.
The v3 manifest is `02016e9a93dbd6f7ffaa9b03a10035ff51ea033d64126f80c0610cf7782453c6`;
exact v2 inverses and all predecessor bytes remain. The [bounded v3 TTIN case](evidence/stage3-i2-candidate-background-ttin-acceptance-v3.json)
is accepted from complete inner state/process/terminal/Git records. Its [outer
capture gap](evidence/stage3-i2-candidate-ttin-capture-gap-v3.json) remains explicit;
no streams were reconstructed, no partial sample occurred and no broader terminal
parity follows. The separate [v3 TTOU attempt](evidence/stage3-i2-candidate-background-ttou-failure-v3.json)
failed on a known launcher sample with empty argv and exact next wrapper Bash exe;
cleanup/final ECHILD and source555/index stayed exact. The [v4 TTOU-only packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v4/CANDIDATE-README.md)
was prepared with two explicit guarded launcher exec edges, retaining all other
partial-observation/role/cleanup checks. It guards accepted v3 TTIN in place,
including its capture gap; no v4 TTIN or recapture is allowed. Manifest SHA256
`95295676f0283101d4b5ba9903a3e1cca122047e2cdfa62950e6a7e10bc31ace`
and exact inverses remain retained. The subsequent [v4 TTOU run](evidence/stage3-i2-candidate-background-ttou-failure-v4.json)
failed on the separately guarded Python Git-shim to real-Git empty-argv edge;
no TTOU acceptance follows. The [v5 TTOU-only packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v5/CANDIDATE-README.md)
adds only that known-identity observation edge, requiring its exact commit argv,
owned Git group/direct candidate parent and matching git-exec log. Partial records
still grant no role, readiness, stop or cleanup authority. Its manifest is
`d6ff0d133eedb84fcf7e681303e8ab4de576e52f9d31f8924ca115c09963ccb0`;
six inverses, 64 guards and 885 provenance records pass static checks. New roots
were absent at preparation. Parent accepted preflight and ran TTOU once; the
[v5 failure](evidence/stage3-i2-candidate-background-ttou-failure-v5.json) is an
EACCES descriptor read during candidate completion. Partial CLI0/fg0 markers
do not replace the unrun final state/termios checks. All 132 file/type records
match; cleanup/final ECHILD and source555/index are exact. Lead accepted the
[completion boundary for preparation](evidence/stage3-i2-v6-completion-boundary-disposition.json):
finish complete six-role proof before editor input, then use a completion-only
wait with unchanged shell/state/terminal/cleanup gates. The [v6 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v6/CANDIDATE-README.md)
is prepared with manifest `f987d70a9bc20ff3c56870c0e064b9009d43fd0302bbbe0c1574cac9f79bf7b8`,
six exact inverses and roots absent at preparation. EACCES remains fatal wherever
sampled. Parent [accepted preflight](evidence/stage3-i2-candidate-terminal-preflight-v6.json)
and ran TTOU once. The [v6 failure](evidence/stage3-i2-candidate-background-ttou-failure-v6.json)
stopped before editor input: readiness saw the event after the normal observation
pass, so the unchanged six-role proof found no editor registration. Cleanup
reached actual ECHILD without errors; no final TTOU/state acceptance follows.
The [accepted v7 preparation boundary](evidence/stage3-i2-v7-registration-order-disposition.json)
adds exactly one normal observe pass after readiness/event extraction and before
that proof. The [distinct v7 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v7/CANDIDATE-README.md)
is frozen with manifest `945c691c14a24ef685cbc39e44321600783c227ea367414bdf7dd75f663c833e`.
Six exact one-based inverses, 64 guards, 1160 provenance records and 16 retained
symlink targets pass static checks; new inner/outer roots were absent at preparation. All proof,
completion-only wait, permission and cleanup code is unchanged. Parent passed
preflight and accepted the [single bounded TTOU result](evidence/stage3-i2-candidate-background-ttou-acceptance-v7.json):
154 linked hashes/159 regular/eight symlinks and 412 events match; six complete
live roles precede input, whole terminal/Git/index/lock/message checks pass, and
shell-last reaches ECHILD without cleanup errors. Source555/both heads/index
stayed exact at that run; no partial sample or general parity claim. Lead accepted
[foreground preparation only](evidence/stage3-i2-foreground-repeat-preparation-disposition-v1.json).
The [distinct foreground v1 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-foreground-probe-v1/CANDIDATE-README.md)
was prepared with manifest `2ac1a112483f635945322089ca20c88c55c3116b7f517c1aac6359311359a8eb`.
It uses the same six roles/cleanup, foregrounds the held launcher before exec,
and requires two full stop/resume proofs before one editor line. Six byte
inverses, 64 guards/1597 provenance/24 symlinks and then-absent fresh roots passed
static checks. Original T4/multi-member own one-cycle behavior; repetition is a candidate
regression, not paired repeat or independent-peer proof. Parent inspection and
fresh watcher were required; no syntax or runtime was run by the architect.
Parent subsequently [accepted the foreground repetition](evidence/stage3-i2-candidate-foreground-repeat-acceptance-v1.json):
158 linked hashes/163 regular/eight symlinks, 775 events, three complete stable
six-role proofs and two signal20/literal148/five-role stops; exact final state/
termios and shell-last ECHILD pass. Two earlier known exec partials were read in
full and supply no role/FD/stop/readiness/cleanup authority. One outer invocation
is not a benchmark or general I2 acceptance. Historical clean555 belongs to that
exact5b run; the isolated codec is now committed separately. The [accepted inherited-state design](evidence/stage3-i2-inherited-state-design-disposition-v1.json)
selects requested-ignore first and holds requested-block for later lead
disposition, with actual
startup/pre-VSUSP process states and observed Go task masks. Original ignored
subjects stayed runnable while their shell/peer stopped; that case must not use
the default all-five-T criterion. Original requested-block became unblocked in
Ruby/Git/editor. Lead [accepted the conditional source gate](evidence/stage3-i2-inherited-state-source-gate-v1.json):
ignored foreground Git may never emit the stop event that triggers caller-group
relay. This is not an observed defect or mechanism change. Divergence preserves
failure evidence and returns, without state repair or continuing to success.
The accepted binding retains exact historical installed5b/ih0r6/3d6 guards.
The initial 601 v1 preparation was held after the [codec lint finding](evidence/stage3-i3-codec-quick-failure-v1.json);
the two stored-asset renames/provenance adjustments preserve that history.
The [accepted committed v2 binding](evidence/stage3-i2-inherited-complete-binding-v2.json)
now covers core `2b139db7`, all 601 byte/mode/type/link rows (47 owned/554 protected),
both actual indexes and companion `0c557149`. No clean555 reuse or codec implementation
inspection is involved. The frozen [ignored-only packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v1/CANDIDATE-README.md)
subsequently [failed before VSUSP/editor input](evidence/stage3-i2-candidate-inherited-failure-v1.json)
on its Go unblocked-mask prerequisite. All 123 regular/eight symlink records and
404 events were checked; cleanup has no errors and actual ECHILD. The first
complete candidate role was ignored/unblocked; a later live leader had the broad
mask. Owner-separated records contain 97 candidate task samples (85 unblocked,
eleven receiver-shaped, one all-blockable; all TSTP-ignored) and four controller
cleanup samples, not pre-exec candidate samples, as the [parent correction](evidence/stage3-i2-inherited-failure-wording-correction-v1.json)
confirms. Pinned Go source supports
per-thread runtime mask ownership but does not identify a sampled thread's
function. Lead [accepted distinct v2 preparation](evidence/stage3-i2-inherited-observer-disposition-v2.json):
separate Go ignore/catch validation from raw mask classification while retaining
Git/editor's own unblocked checks and the exact original shell-stop outcome.
The [prepared v2 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v2/CANDIDATE-README.md)
has eleven files, 64 guards/2198 provenance/40 retained symlinks and exact forward/
inverse spans. Only two controller functions change predicates; 32 stay exact.
V1 and v2 preparation bytes remain frozen. Following parent inspection, the
[single v2 run](evidence/stage3-i2-candidate-inherited-failure-v2.json) passed the
complete pre-stop proof, sent one VSUSP, and failed the original shell-stop
outcome. All 125 regular/eight symlink records and 21201 streamed events were checked;
462 phase samples retain six S roles/Git foreground. Abort `stop-1=137` is not 148
acceptance; no editor input/resume or final state/terminal proof followed. Cleanup
has no errors and actual ECHILD; 601/config11/index proof remains exact. These
observations do not establish exact kernel delivery or uninstrumented wait/relay
events. The owning brief recommends native caller-job membership as the
behavior-preserving target, with a blocking requirement for commit-only
cancellation containment independent of that shared PGID. Current group-wide
TERM/KILL cannot be reused; a sampled descendant walk is not accepted proof.
Lead selected one outside-job, same-session single-thread subreaper supervisor
for source assessment only. The [owning assessment](stage3-design.md#single-supervisor-source-assessment)
finds that it cannot meet the current guarantees unchanged. The provisioned
[kernel owners](evidence/stage3-i2-linux-containment-source-provision-v1.json) and
[delegates](evidence/stage3-i2-linux-containment-delegates-provision-v1.json)
support a conditional drain proof while that owner lives, with actual all-child
ECHILD rather than an empty sample. They also establish the sole-owner-loss
counterexample: living children are reparented elsewhere, and neither pidfds,
FD EOF nor Git's PDEATHSIG supplies descendant containment. The supervisor adds
a non-orphaning parent edge to the shell job. Parentage-wide cancellation,
TERM/grace coverage and normal-exit background-child release also differ from
the current Git-PGID owner. Lead accepted those source conclusions and rejected
the sole-supervisor handoff under unchanged guarantees.
The completed [cgroup-v2 feasibility assessment](stage3-design.md#cgroup-v2-containment-assessment)
retains Go as Git's direct parent and native caller-job membership. Verified
[kernel sources](evidence/stage3-i2-linux-cgroup-source-provision-v1.json) support
atomic `clone3(CLONE_INTO_CGROUP)` placement before child effects and fork-aware
SIGKILL, without a new supervisor parent. They do not provide an equivalent TERM
operation, prevent otherwise permitted migration, or dispose of a populated
cgroup after normal Git exit. Cancellation scope, grace, surviving-hook resource
lifetime and deployment prerequisites therefore still prevent an implementation
handoff. Read-only metadata shows cgroup v2 and writable own-path controls on
this host only; no creation/spawn test or production delegation proof follows.
Lead [accepted the source conclusions and declined implementation](evidence/stage3-i2-containment-assessment-disposition-v1.json)
under the retained guarantees. No supervisor/cgroup/platform requirement or
changed TERM/grace/scope/background-child/death-cleanup policy is accepted.
I2 native optional-commit remains blocked/unaccepted; requested-blocked, code
and captures stay held. No further mechanism search, provision or probe is
assigned.
Historical installed5b is the
subject; current 601 is protected source, not a codec package claim. The
architect ran no AST/syntax/runtime.
All prior failures and accepted v3 TTIN/capture-gap records
stay exact; INT/TERM/failure-path and other real-Git/PTY gates remain open.
The [I3 setter proposal](stage3-design.md#i3-setter-implementation-and-verification-proposal)
now names the private setter/ordered-lock owners and original-first sequence.
Lead accepted the typed UpdateAction-zero/SetAction title entry while preserving
I2's existing API/output. [J1–J15 dependency observations](evidence/stage3-i3-json-characterization-acceptance-v1.json)
are accepted with exact native-feature/artifact proof, not setter CLI parity.
Lead accepted the design scope of a private pure-Go port of the exact bundled
fpconv formatter with its entire Boost1.0 notice. The brief proposes an ordered
setter-only document/read view, faithful scanner/semantic formatter and standard
float conversion behind the original lexical/exponent rules. The [numeric source
provision](evidence/stage3-i3-numeric-source-provision-v1.json) identifies exact
Ruby3.4.9 strtod and Go1.26.5 internal/strconv owners; it does not prove parser
equivalence. The [six finite follow-ups](evidence/stage3-i3-json-followup-acceptance-v1.json)
are now accepted dependency observations, with all49 raw hashes and seven native
feature identities checked. The brief records exact conversion bits/fpconv bytes,
generation-time malformed-string failures and separate empty-leaf depth behavior.
It recommends private ordered codec APIs, a detached Lock view, two independent
setter reads, source-compatible exponent processing and full license notices.
The completed [E1–E4 receipt](evidence/stage3-i3-json-exponent-acceptance-v1.json)
closes the selected exponent corner: E1/E3 parse +Infinity and E2/E4 -Infinity;
all four fail only at generation with exact signed diagnostics. All35 artifact
hashes/modes and seven loaded-feature byte identities were checked; these are
finite dependency observations, not setter or all-input parity. Lead's
[numeric disposition](evidence/stage3-i3-codec-numeric-disposition-v1.json) specifies
source saturation followed by modulo2^64 fractional subtraction and signed64
reinterpretation before the existing branches. This deterministic Go choice
does not assert portable C overflow semantics. The isolated private codec's
[bounded source assignment](evidence/stage3-i3-isolated-codec-source-assignment-v1.json)
covered exactly four private codec owners/tests/testdata/NOTICE plus one
notice-install step; its completed checkpoints follow. Existing
Lock/callers116/setter/TEMP/title/availability/helpers/process/pins
stay unchanged. [V2 quick checks](evidence/stage3-i3-codec-quick-acceptance-v2.json)
and [commit 2b139db7 with hooks](evidence/stage3-i3-codec-committed-source-v1.json)
are complete, retaining the v1 lint failure and exact v2 asset-renaming history.
[Independent final codec review](evidence/stage3-i3-codec-review-acceptance-v1.json)
passed all four lanes without findings; the twelve-commit history is sufficiently
consolidated with no migrations. The [exact four-recipe plan](evidence/stage3-i3-codec-package-plan-acceptance-v1.json)
is accepted with 18 retained roots, a content-verified closed 191-node prerequisite
union and all 601 copied source rows. The completed [package acceptance](evidence/stage3-i3-codec-package-acceptance-v1.json)
records the exact four-output build stage at82.950985 seconds, 141-node closure,
content/NOTICE mode0444, unchanged3d6 helper/wrapper composition and Go1.26.5.
[All116 complete normalized comparisons](evidence/stage3-i3-codec-reference-acceptance-v1.json)
are accepted with only the existing five identity exclusions and fixture SHA
retained. Completed artifact hashes were checked; no active files were read.
The broader setter/TEMP integration remains a proposal. Lead accepted the
[15 original-only nonmutating records](evidence/stage3-i3-nonmutating-original-acceptance-v2.json)
from one v2 capture: 23.335114 seconds for that stage only; three help0, three
missing-rev64 and nine refusal1 outcomes. All111 artifact hashes/modes, raw/
normalized fixture identities, initial file preservation and nine exact eval
calls were checked. Help/arity/PP and the observed `allow_shared` versus
`--allow-shared` spelling are original evidence, not an authorized adaptation.
The owning checkpoint retains the v1 pre-capture utility failure, v2 correction
and 28 source-blob proofs. The [concrete private TEMP preparation brief](stage3-design.md#proposed-private-temporary-identity-capturecomparison)
now specifies ten original-first cells, a held no-ctty launcher, independently
bound CLI/TEMP identities, confined directory-FD writes, finite request plans
and a separate typed comparison calling unchanged Normalize/Equal. Lead
[accepted private preparation](evidence/stage3-i3-temp-design-acceptance-v1.json)
and [assigned implementer0](evidence/stage3-i3-temp-preparation-assignment-v1.json),
with closed attempt/result schema, per-process control-directory FD identities
and literal intermediate/fork roles required at packet preflight. The owning
cleanup boundary is [accepted for private preparation](evidence/stage3-i3-temp-abort-boundary-disposition-v1.json),
with the [bounded packet amendment assigned](evidence/stage3-i3-temp-abort-boundary-preparation-amendment-v1.json)
to implementer0: unknown roles still fail capture; individually proved direct/
adopted children permit cleanup-only pidfd handling, separate terminal reaping
and live-controller incomplete/escalation retention. Sampled identity is not
atomic containment; no additional protocol is selected. The
[exact Ruby spawn owner](evidence/stage3-i3-ruby-spawn-source-provision-v1.json)
now grounds finite single-string `/bin/sh` nomination, without compiled-route or
shell-lifetime proof. Parent's retained [v1 static findings](evidence/stage3-i3-temp-static-findings-v1.json)
identified M10 ROOT escaping, mutation-test file permissions and early returned-
pipe ownership before execution. The [distinct v2 remediation](evidence/stage3-i3-temp-preparation-remediation-assignment-v2.json)
preserves all v1 bytes. Its [completed preflight](evidence/stage3-i3-temp-preflight-v2.json)
passed P1–P3, 1271 guards/1216 hashes, five source inverses, whole wrapper inverse
and the old81 map. Synthetic comparator tests passed; the [initial standalone
build's VCS-metadata failure](evidence/stage3-i3-temp-comparator-build-finding-v2.json)
is retained. The [private corrected build/check acceptance](evidence/stage3-i3-temp-comparator-checks-acceptance-v2.json)
records only `-buildvcs=false`, declared Go1.26.5/private module/import buildinfo
and unchanged source/manifests; no foreign marker contents were altered.
The [selected original-only v2 capture](evidence/stage3-i3-temp-original-capture-selection-v2.json)
[failed during controller startup](evidence/stage3-i3-temp-original-startup-failure-v2.json)
before any CLI/case/tool/child launch; it produced no original setter evidence
and did not enter cleanup_incomplete. Parent retained/matched all six failure
artifacts and 1271 guards. Its bounded own-FD diagnostic supports the recorded
iterator-lifetime explanation, not an atomic-snapshot claim. The [distinct v3
correction](evidence/stage3-i3-temp-preparation-remediation-assignment-v3.json)
passed [static preflight](evidence/stage3-i3-temp-preflight-v3.json); its [one
selected original capture](evidence/stage3-i3-temp-original-capture-selection-v3.json)
[failed at M01's first CLI role refresh](evidence/stage3-i3-temp-original-role-failure-v3.json)
with actual ECHILD and no cleanup_incomplete. All19 artifacts/27 process records
are retained; no request was admitted, CLI streams were empty and both flake
files retained their bytes/modes. Same-PID/start rows6/7 combine the exact Ruby
executable with the preceding exact wrapper argv in sequential proc reads; they
do not establish an atomic role or setter outcome. The owning TEMP checkpoint
records [accepted observation-only preparation](evidence/stage3-i3-temp-v3-observation-disposition-v1.json)
for the already-bound CLI's two literal forward exec transitions. Lead
[assigned distinct v4 preparation to implementer0](evidence/stage3-i3-temp-preparation-remediation-assignment-v4.json),
including one synthetic Python guard test file. It grants no role,
traversal, admission, descriptor or cleanup authority; direct admission and
kernel-child cleanup remain strict. Parent accepted [v4 static preflight](evidence/stage3-i3-temp-preflight-v4.json)
and [11 pure mocked guard checks](evidence/stage3-i3-temp-observer-guard-checks-acceptance-v4.json);
neither proves live kernel ownership. The [one selected original-only capture](evidence/stage3-i3-temp-original-capture-selection-v4.json)
[failed on an incidental CLI FD reread](evidence/stage3-i3-temp-original-FD-failure-v4.json)
before any request/admission/write. M01 drained with actual ECHILD; parent found
the controller absent. All 20 artifacts/29 process records and v1–v4 history are
retained; CLI streams were empty and flake file bytes/modes unchanged. The
FileNotFoundError repr names neither the missing FD nor its path/call-site.
Lead [accepted the per-request phase and current-pass ancestry scope](evidence/stage3-i3-temp-v4-request-phase-disposition-v1.json)
for private preparation and [assigned distinct v5 to implementer0](evidence/stage3-i3-temp-preparation-remediation-assignment-v5.json).
Full parent-before-traversal and fresh CLI/leaf/FD/environment/credential proof
remain required before every admission/write/reply; stale records, partials and
pending sockets supply no authority. Lead [accepted the optional register parent-proof span](evidence/stage3-i3-temp-v5-register-parent-proof-disposition-v1.json)
and [assigned the bounded preparation amendment](evidence/stage3-i3-temp-v5-register-parent-proof-assignment-v1.json):
both fresh private samples must match the current-pass complete nominated
parent proof during semantic request refresh. Absent proof preserves the old
binder; pidfd failure-close and cleanup owners remain unchanged.
Parent [passed v5 static preflight](evidence/stage3-i3-temp-preflight-v5.json):
1604 guards/1503 regular hashes and source/default-binder inverses remained exact.
The [20 pure mocked checks failed](evidence/stage3-i3-temp-observer-guard-failure-v5.json)
with 19 passes and one StopIteration: the partial-wrapper test omitted its
wrapper Bash fact, so it never reached the intended refusal. No original
capture/live CLI ran; all 1604 post-check guards matched. Lead
[assigned distinct v6](evidence/stage3-i3-temp-preparation-remediation-assignment-v6.json)
for that test's scoped fact nomination and namespace/derived records only,
without catch/assertion relaxation or runtime source/authority change.
Parent [passed v6 static preflight](evidence/stage3-i3-temp-preflight-v6.json)
with 1693 guards/1582 regular hashes and capture source exact v5. All
[20 pure mocked checks passed](evidence/stage3-i3-temp-observer-guard-checks-acceptance-v6.json);
all 1693 post-check guards matched. Neither result proves live ownership or
setter parity. [One original-only capture was separately selected](evidence/stage3-i3-temp-original-capture-selection-v6.json)
and [failed M01 and retained its cleanup-incomplete owner](evidence/stage3-i3-temp-original-incomplete-v6.json).
No request/admission/write occurred. The leaf's only environment mismatch was
OLDPWD; abort then refused an incomplete FD sample before signalling Ruby.
Watcher /root/i3_temp_original_v6 retained handle32318/controller4086384/
start1103170911 until the separately selected failure-only release below;
no controller ECHILD or completed capture exists.
Lead [accepted the conditional assessment for read-only packet preparation only](evidence/stage3-i3-temp-v6-owner-terminal-assessment-disposition-v1.json)
and [assigned implementer0](evidence/stage3-i3-temp-owner-terminal-inspection-assignment-v1.json)
([delivery recorded](evidence/stage3-i3-temp-owner-terminal-inspection-delivery-v1.json)).
Lead [accepted conditional A/terminal/B evidence](evidence/stage3-i3-temp-owner-terminal-conditional-premises-disposition-v1.json)
and [assigned that preparation clarification](evidence/stage3-i3-temp-owner-terminal-conditional-premises-assignment-v1.json).
Parent [passed frozen preflight](evidence/stage3-i3-temp-owner-terminal-inspection-preflight-v1.json)
and [selected one read-only inspection](evidence/stage3-i3-temp-owner-terminal-inspection-selection-v1.json)
using persistent handle60017 while original watcher32318 remained occupied.
The [completed conditional evidence](evidence/stage3-i3-temp-owner-terminal-inspection-conditional-evidence-v1.json)
has 104 checked raw records: equal sole-task/known-Ruby A/B sets, exact terminal
pidfd flags65 and matching Z identities. No failed measured predicate was found.
Parent [accepted the three unmeasured assumptions only as this private fixture's operational basis](evidence/stage3-i3-temp-owner-release-assumptions-disposition-v1.json)
and [assigned the original-controller release preparation](evidence/stage3-i3-temp-owner-release-preparation-assignment-v1.json).
After [frozen preflight](evidence/stage3-i3-temp-owner-release-preflight-v1.json)
and [separate selection](evidence/stage3-i3-temp-owner-release-selection-v1.json),
[one guarded controller-only pidfd SIGTERM was accepted](evidence/stage3-i3-temp-owner-release-execution-v1.json);
release-program exit0 is distinct from original watcher32318's actual exit143.
M01 remains cleanup_incomplete: no original ECHILD, status collection, successful
drain, capture or setter acceptance follows. Assumptions remain unmeasured.
[Inspector-only frozen preflight passed](evidence/stage3-i3-temp-inspector-release-preflight-v1.json);
after [separate selection](evidence/stage3-i3-temp-inspector-release-selection-v1.json),
[one guarded inspector pidfd TERM completed](evidence/stage3-i3-temp-inspector-release-execution-v1.json).
Program exit0/0.327223028s is distinct from parent-owned60017 completion exit143.
Both failed-investigation owners are accounted for; M01 remains
cleanup_incomplete, without original ECHILD, child-status collection, successful
drain/capture or setter acceptance. No session lifecycle action follows.
The exact pidfs source route is verified, with running-image equivalence unproved;
later Ruby-Z/absent-leaf samples alone were insufficient. The existing
[TEMP remediation assessment](stage3-design.md#proposed-evaluation-recipe-and-abort-terminal-recheck)
now specifies all16 evaluation-row shell/OLDPWD recipes separately from18
Ruby-chdir lock attempts and3 literal Git requests. The abort-only boundary
retains the same pidfd across strict refresh and permits only an independently
proved terminal event into unchanged reap-only cleanup. Lead
[accepted both boundaries for distinct private v7 preparation only](evidence/stage3-i3-temp-v6-remediation-design-disposition-v1.json)
and [assigned implementer0](evidence/stage3-i3-temp-preparation-remediation-assignment-v7.json),
including the narrow typed register carrier, probe lifetime and drain arguments.
No raw identity admission, error removal or fabricated complete sample is allowed.
Parent [passed v7 static preflight](evidence/stage3-i3-temp-preflight-v7.json),
but [30 mocked methods exited1 with nine failure reports across two methods](evidence/stage3-i3-temp-observer-guard-check-failure-v7.json):
eight synthetic enum-type failures and one intercepted source read. All1858
post-guards matched; no v7 original capture or live CLI ran.
[Distinct v8 preparation was assigned to implementer0](evidence/stage3-i3-temp-preparation-remediation-assignment-v8.json)
for the two synthetic fixes with capture.py bytes/mode exact v7.
[V8 preflight](evidence/stage3-i3-temp-preflight-v8.json) and
[30 mocked checks](evidence/stage3-i3-temp-observer-guard-checks-acceptance-v8.json)
passed; its original M01 remained cleanup_incomplete. The separately selected
[v8 original-owner release](evidence/stage3-i3-temp-owner-release-execution-v8-v1.json)
and [inspector release](evidence/stage3-i3-temp-inspector-release-execution-v8-v1.json)
accounted for tools56030/56490, each completed143. These are historical
failure-only releases, without original ECHILD, drain or capture acceptance.

[V9 frozen preflight passed](evidence/stage3-i3-temp-preflight-v9.json).
Its [one selected original capture](evidence/stage3-i3-temp-original-capture-selection-v9.json)
[failed span construction after M01 completed](evidence/stage3-i3-temp-original-span-failure-v9.json):
CLI0, five admitted requests, normal root reap0 and actual normal plus abort
P_ALL ECHILD; failed_drained, no retained owner. M02–M10 did not run.
Parent verified2147 protected guards. The two omissions are next-request
Running operands already present in post-application snapshots; command
escaping matches the existing renderer. No successful capture or comparison
acceptance follows. Lead [accepted the finite Running-only boundary for preparation](evidence/stage3-i3-temp-v9-running-phase-disposition-v1.json),
including independent comparator phase enforcement. The
[Running brief](stage3-design.md#finite-running-phase-after-v9) remains the
historical v10 preparation boundary. Parent [passed v10 frozen preflight](evidence/stage3-i3-temp-preflight-v10.json),
then [selected synthetic checks/private build](evidence/stage3-i3-temp-comparator-checks-selection-v10.json)
and [accepted their completion](evidence/stage3-i3-temp-comparator-checks-acceptance-v10.json).
The [one selected original capture](evidence/stage3-i3-temp-original-capture-selection-v10.json)
[failed at M10's first Git peer environment](evidence/stage3-i3-temp-original-environment-failure-v10.json).
Parent verified nine produced records / 268 typed spans and all 2301 postguards;
those v10 records remain historical, without all-ten acceptance. M10 admitted five Nix
requests, with no first-Git wire/admission; failed_drained and actual final
P_ALL ECHILD were recorded. Tool 45577 completed 1; final M10 stderr contains 280
failure/abort bytes. No retained owner or intervention remains.
Lead [accepted the finite M10 expected-environment boundary](evidence/stage3-i3-temp-v10-git-environment-disposition-v1.json)
in the [owning brief](stage3-design.md#finite-m10-git-expected-environment-after-v10).
Distinct [v11 frozen preflight passed](evidence/stage3-i3-temp-preflight-v11.json):
2869 guards / 2576 hashes / 1611 history rows, four inverses, 69 unchanged
owners and exactly two authorized current-document guard supersessions.
The [one selected focused mocked method](evidence/stage3-i3-temp-focused-mock-selection-v11.json)
[passed](evidence/stage3-i3-temp-focused-mock-acceptance-v11.json); the old 30
methods were not run because of historical couplings, and mocks prove no live
kernel ownership. The [one selected original capture](evidence/stage3-i3-temp-original-capture-selection-v11.json)
[completed with all ten finite original observations accepted](evidence/stage3-i3-temp-original-acceptance-v11.json).
Parent audited 478 inventory rows / 382 regular artifacts, 3759 process rows,
37 requests, 116 boundaries, 330 lossless span inverses and all 2869 postguards.
Every case records actual final ECHILD, empty live identities and empty cleanup
failure. M10 admitted all eight requests; fake-Git rows 5/6/7 each have the exact
16-key environment with `_` and OLDPWD absent. Rows 6/7's earlier source
predictions are now corroborated by those finite observed requests/results.
M10 CLI1/stdout0/stderr241 is distinct from controller0/tool19185 completed0;
no retained owner or intervention remains. All v1–v11 history is preserved.
Expected remains empty; no reference copy/alias, actual private comparator or
candidate run is accepted. The [private six-file unit](stage3-design.md#private-setter-unit-six-file-implementation-and-verification-brief)
is now accepted at `a44f03663af96a4893d9fc728f5417e7502377e2`: parent accepted
[committed source/quick checks](evidence/stage3-i3-private-setter-committed-source-v1.json),
[all-four final review](evidence/stage3-i3-private-setter-review-report-v1.json),
[the narrow I3-S1 comment fix](evidence/stage3-i3-private-setter-advisory-fix-acceptance-v1.json)
and [broader checks](evidence/stage3-i3-private-setter-broader-checks-acceptance-v1.json)
with [retained output limits](evidence/stage3-i3-private-setter-broader-output-assessment-v1.json).
The reviewed 13-commit/428-path history and four configuration commits have no
Blocking/Important findings, obsolete stream or migrations; the 14th commit is
the directly verified three-span/nine-comment fix. Parent reports source603,
protected602/config472/index postchecks exact and all seven Go/compat/Ruby
stages passed. These are attributed completed checks, not a new package or
candidate comparison. Historical source2b/config0c/601/config11, codec/package116,
nonmutating15/J/F/E and all v1–v11 records remain intact.

Lead's [complete CLI brief](stage3-design.md#ordinary-opt-in-setter-cli-integration-brief)
was implemented at d566 (private parent
`893e663234d20259f161844a3eb68a942134afbc`); its
[all-four review](evidence/stage3-i3-setter-cli-final-review-report-v1.json),
[history fold](evidence/stage3-i3-setter-cli-history-remediation-acceptance-v1.json),
[stale-sentinel deletion](evidence/stage3-i3-setter-cli-unsupported-sentinel-fix-acceptance-v1.json),
[broader checks](evidence/stage3-i3-setter-cli-broader-checks-acceptance-v2.json)
and [package proof](evidence/stage3-i3-setter-cli-package-acceptance-v1.json)
remain historical exact-head evidence. Current source is
`e544c3dfef54fe2b58f434912b3181b4201f46a5`, with the narrow M02
[implementation](evidence/stage3-i3-go-M02-log-format-source-inspection-v1.json),
[all-four review](evidence/stage3-i3-go-M02-log-format-final-review-report-v1.json),
[separate coordinator wording correction](evidence/stage3-i3-go-M02-log-format-review-wording-disposition-v1.json),
[all seven broader checks](evidence/stage3-i3-go-M02-log-format-broader-acceptance-v1.json)
and [exact-head package/content/closure141 acceptance](evidence/stage3-i3-go-M02-package-acceptance-v1.json)
accepted by parent. The [broader outer disclosure](evidence/stage3-i3-go-M02-broader-outer-disclosure-v1.json)
remains explicit: direct test-stage streams/status support acceptance; the
manually projected outer stdout is not original pipe bytes, and recovered
native text is separately labelled. Later plan/build/candidate/comparator
outer records were directly captured.

The [finite Go observer checkpoint](stage3-design.md#finite-go-no-ctty-candidate-observer-implementation-and-verification-brief)
records frozen [v2 preflight](evidence/stage3-i3-go-observer-preflight-v2.json)
(5984 typed guards/5342 regular hashes), [14 mocked passes](evidence/stage3-i3-go-observer-pure-check-acceptance-v2.json)
and [all ten fresh e544 candidate observations](evidence/stage3-i3-go-candidate-acceptance-v2.json):
37 requests/116 boundaries/330 lossless spans/2875 process rows, actual final
ECHILD and empty live/failure sets in every case, with no retained owner.
The [actual unchanged two-sided comparison](evidence/stage3-i3-go-two-sided-comparison-acceptance-v2.json)
matched all ten against distinct immutable original-v11 Ruby captures.
M02's ordinary intermediate header now matches in fresh e544 correspondence.
The old d566 observations and [v1 comparison failure](evidence/stage3-i3-go-two-sided-comparison-failure-v1.json)
(M01 matched/M02 failed/M03–M10 then unrun) remain history.

The [M02 formatter checkpoint](stage3-design.md#m02-final-arguments-log-layout-implementation-and-verification-brief)
distinguishes coded, checked, reviewed, broadly checked, packaged,
candidate-observed and finite-compared status. Accepted correspondence is
limited to private no-ctty fake-tool M01–M10. Parent has separately accepted
[all116 installed regressions](evidence/stage3-i3-installed116-acceptance-v1.json)
at e544. The [additional15 ordinary setter gate](stage3-design.md#additional-fifteen-ordinary-installed-setter-observations-and-comparison)
now has [accepted fresh candidate observations](evidence/stage3-i3-installed15-candidate-acceptance-v2.json)
and [all15 two-sided matches](evidence/stage3-i3-installed15-two-sided-comparison-acceptance-v2b.json)
at e544 after P4 checks and all-four-lane review with no findings. The
[closed trace-counter contract](stage3-design.md#additional15-closed-trace-counter-provenance-correction)
remains exact. P3's four-observation refusal and the first detached comparison
launch remain historical failures; no partial adoption or reconstructed exit
was used. This accepts only the finite ordinary fake-tool installed corpus. The retained15
inside116 is a different group. Native String/multichunk-LF/encoding/
ambient-COLUMNS and all-input parity remain unproved. Existing codec/package116, original nonmutating15/J/F/E, source2b/
config0c provenance and detailed prior briefs remain intact. Normalize/Equal,
all five exclusions, FixtureSHA256, TEMP bijection/lossless inverses and the
independent Running temporal rule are unchanged; there are no expected/reference
copies, aliases, regenerated observations or self-comparisons.

The complete experimental CLI still includes every commit option; no public
no-commit/no-ctty restriction is introduced. Fake M10 does not close BLOCKED I2
real Nix/Git/editor/index/hooks/ctty/job-control/inherited-signal/cancellation
acceptance. Default replacement, merge, deployment and readiness remain
unaccepted. Frozen v1/v2 packets and all old guard dictionaries/history are
immutable. Parent must accept these final doc hashes before any separately
authorized future current-doc guard supersession; this reconciliation selects
no further source, program, check, package, capture or comparison action.

At the retained [v6 focused failure](evidence/stage3-i2-quick-failure-v6.json),
two stop/fg cycles and subject 0 precede raw Cflag 191 to
983231; broader checks never ran. The [completed Bash-only control](evidence/stage3-i2-tty-control-observation-v1.json)
reproduces that transition at the first stopped-job boundary without product
code. Its 31 artifact hashes were checked; all 555 source rows/index stayed
unchanged. This is a fixture observation, not exact writer attribution or parity.
The [accepted I2 fixture correction](stage3-design.md#i2-commit-only-application-brief-after-relay-assessment)
selects the recorded original Cflag 983231 and canonical/signals/echo-off mode on
the private slave before Bash starts. It preserves raw-open diagnostics, requires
complete setup readback and shell-ready equality, and retains complete equality
after both stop/fg cycles and all existing descriptor/group/input/reap checks.
The [lead disposition](evidence/stage3-i2-v7-fixture-disposition.json) assigns
implementer0 only the named test initialization/diagnostics; shared PTY/adapter
code stays unchanged. V5/v6/control evidence remains; subsequent quick checks,
review/amend and package116 acceptance are recorded above. Actual candidate
real-Git/background gates remain pending. No repair, field masking or full
product acceptance follows from the fixture observation.

Two [original-only background gates](stage3-design.md#i2-commit-only-application-brief-after-relay-assessment)
completed using [the distinct v2 private prototype](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-background-probe-v2/README.prepared.md):
TTIN with `bg`/repeated stop/`fg`, and separate TOSTOP with first-stop phase and
known-writer records. They preserve explicit initial/full terminal state,
real Git/index/lock/editor evidence and owned cleanup. No candidate is included.
The [v1 TTIN failure](evidence/stage3-i2-original-background-failure-v1.json)
retains two TTIN stops and CLI0/fg0, but a disappearing logged PID interrupted
final state acceptance. V2 only corrects observer registration lifetime handling
and preserves all v1 artifacts. Parent inspected and separately authorized both
completed cases. Accepted [TTIN](evidence/stage3-i2-original-background-ttin-acceptance-v2.json)
records repeated stop/bg/fg; accepted [TTOU](evidence/stage3-i2-original-background-ttou-acceptance-v2.json)
identifies real Git's sampled write(fd2). Both preserve the required real state
and full configured terminal attributes. This is original-only evidence, not
a prediction of the candidate writer or cancellation behavior. Active outputs
were not read; candidate background and the other real-Git gates remain.

### Stage 4 implementation brief

The [Stage 4 generation/comparison/build/GC brief](stage4-design.md) puts shared
local/remote readers and selectors before comparisons, then build/full status,
then listing/deletion/rotation/GC. It specifies sequential Ruby/Go state and root
compatibility, partial mutations, exact rotation policy and targeted disposable
verification. Lead accepted the two GC progress corrections; failure collection
stays unchanged. Pager dependency behavior and GC numeric resource semantics
remain explicit owning gates. This is source-based planning only: no application
change, runtime characterization, root mutation or new reference observation.

## Current checkpoint (v20)

Clean published head `f11172130d246f47b88d2cdc013e729a8547a10d` contains the
[three-file manifest-receipt fix](evidence/manifest-receipt-implementation-v20.json):
the final call is `file_hash(File.realpath(manifest_path))`, with three actual
shell-segment regressions and the owning README explanation. Generic source and
working-input regular-file, byte and `ownerExecutable` checks remain strict.
All 22 unit/stub tests passed in 139.124 seconds (139.347-second capture).
Syntax, whitespace and active hooks passed. Hooks used the documented cached
declared-tool fallback after default shell activation failed without a build or
bootstrap; this does not unblock the separate shell-activation measurement.

Reviewer0 completed all four affected lanes and the complete four-commit history
with no findings or migrations. The [review report](manifest-receipt-review-report.md)
and [closure receipt](evidence/manifest-receipt-review-closure-v20.json) accept
the source change, without claiming runtime or performance acceptance. All three
[exact-head CI workflows](evidence/ci-published-head-v20.json) passed: Tests
`38034358649`, RuboCop `38034358643` and RSpec `38034358565`.

The [replacement build plan](evidence/image-build-plan-acceptance-v20.json)
accepts exactly 17 small fixture/helper/image outputs: eight new assembly graph
nodes and nine previously accepted nodes. All 2279 shared graph records are
identical. No standard package, compiler/bootstrap, kernel or measured-client
build was included. The [offline realization](evidence/image-construction-v20.json)
built exactly those 17 outputs in 145.014 seconds. The complete registered closure
has 245 nodes and all 15 required direct rootfs references. Archive and rootfs
are retained under fresh session-owned Nix roots:

| Output | Realized v20 path |
| --- | --- |
| Archive | `/nix/store/c1g43a1g5jkmczcyn2l5qhih93ja6fxj-confctl-real-local.tar.gz` |
| Rootfs | `/nix/store/fmjr3j4yi2pn57kkxg4pfpi6zzaphkxm-confctl-real-local-rootfs` |

The [archive audit](evidence/image-archive-acceptance-v20.json) passed in a
17.062-second capture, checking the new entry bytes and unchanged manifest,
source/client topology and working-file representation. Archive SHA256 is
`ec7110a29c5eb9388bdba05b08757a0eb00c48f2baad16cef638d9fb2e19bdc1`; image ID is
`sha256:cb0b6de940b45e544026903e9a1d8056d8671a7d88fe9a30f995f133d006dcc9`.
The [fresh rootless-vfs import](evidence/image-import-acceptance-v20.json) passed
in 255.022 seconds under capacity monitoring, using private store
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-storage.nqft_8tp`.
Recorded import usage is 25,001,021,440 allocated bytes and 1,610,372 inodes;
no reserve cancellation occurred. These durations describe preparation, not CLI
performance. Architect verified 40 linked completed-artifact hashes, completed
stage statuses, closure completeness and the required rootfs references.

Lead accepted the [first warm N1 run](evidence/real-n1-runtime-acceptance-v20.json):
fresh automatic receipt, isolation, exact runtime/source/settings/cache agreement
at all four scales, and 297 complete samples (270 timed, 27 warmups), with no
failures. Its receipt inventories 404 artifact hashes. Architect checked the
completed receipt, N1 runtime record, final receipt, result/sample hashes and the
six raw-source hashes named by the [summary](evidence/real-warm1-summary-v20.json).
Median wall times in this one run were Ruby/Go 26.6215/25.2712 seconds for `ls`,
61.3428/60.1646 seconds for status-none, and 1.1332/0.0160 seconds for help.
These are measurements within the recorded rootless/observer boundary, not
external-process-subtracted times or a language-wide conclusion. The untimed
status diagnostic has six Nix calls, including three settings evaluations, and
three SSH calls. The retired comparator proposal below records the source
analysis of that duplication; it is no longer scheduled.

The remaining batch was canceled under the user direction above; partial warm2
does not extend the accepted first-run result, and fresh1/fresh2 never started.
Repeatability and fresh-cache conclusions are unestablished, with no further
measurement scheduled. Original source/client/manifest/seed identities and all
41 references remain retained. The prior failed receipt and untimed diagnostics
below remain evidence of that earlier run. All four authorized obsolete storage
subtrees are removed; diagnostics, source and Nix roots remain retained. The
shell-measurement blocker remains historical, not a prerequisite to choosing Go.
The session stays open.

### Proposed Ruby settings-reuse comparator

**Retired by the user's Go rewrite direction on 2026-10-10.** The accepted
package direction below was not implemented. Its deferred package work and
prepared driver/image integration are no longer scheduled. Preserve this
source analysis as history; it is not a production cache proposal or an active
verification prerequisite. See the [replacement plan](go-rewrite-plan.md).

**Lead accepted the bounded package and characterization direction.**
Implementation is deferred until the unchanged warm2/fresh1/fresh2 batch settles.
The conditional plan and N1 trace support source eligibility only; the comparator
remains a P experiment with an explicit fixed-configuration invocation-snapshot
policy, not identical-argv memoization or general cache parity. No application
delegation, edits, builds, tests or commits are authorized now. No comparator
gain has been measured. Later driver/additive-image integration remains prepared
and requires a concrete lead scope acceptance based on the package proof.

Call ownership at oracle `cc40679d267165aecfa569128438bb55fe910268`:

| Source | Existing behavior |
| --- | --- |
| [Settings:7–35](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/settings.rb#L7) | One singleton already caches a demodulified settings tree. Its first read creates `Nix.stateless`, with explicit `max_jobs: 'auto'`. |
| [Nix:13–32](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix.rb#L13) | Normal construction reads the singleton for max jobs but leaves its own `confctl_settings` cache empty. Other operations then evaluate settings again. |
| [MachineList:114–122](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/machine_list.rb#L114) | Inventory creates a normal Nix instance: ordinary `ls` reaches two settings evaluations before `machinesJson`. |
| [Cluster:116–204](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L116), [1429–1443](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L1429) | Status-none creates another Nix for target inputs, adding the third settings read before machine keys and input info. Input lookup failures produce unknown target inputs. Queries use `machines.length` workers. |
| [Nix:336–435](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix.rb#L336), [466–484](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix.rb#L466) | The settings request is pure with empty settings. The initial request has `--option max-jobs auto`; later N1 reads omit it because configured `maxJobs` is null. Show-trace, cores, job flags and fallback attempts belong to the request contract. |

The accepted package name is `confctl-ruby-settings-reuse`, separate from all
current measured clients. Own its patch, package, focused tests and README under
`experiments/confctl-ruby-settings-reuse/`. Apply `source.patch` only to a derived
copy of the pinned oracle. Never edit shipped Ruby sources, the original oracle,
Go client, tools, 41 references or normalizers. Verify that the derived source
changes exactly these four files and no gem lock/dependency or Nix module:

1. `bin/confctl`: before loading confctl, refuse any `scripts` filesystem entry,
   including a symlink. Original startup executes arbitrary script files before
   routing ([lib/confctl.rb:42–43](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl.rb#L42)).
   The comparator supports only the frozen no-script fixture; this refusal is
   an experimental restriction, not an oracle behavior change.
2. `lib/confctl/cli/command.rb`: use the existing parsed GLI action identity to
   allow only `Cluster#list` with `!opts[:list]`, or `Cluster#status` with
   `opts[:generation] == 'none'`. Refuse every other action before logger open
   and handler construction ([Command:6–25](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/command.rb#L6)).
   Do not infer safety from raw argv containing `none`. Preserve the parser,
   filters, columns and confirmation behavior. Framework help/parser failures
   may remain available; help is not a comparator timing cell.
3. `lib/confctl/settings.rb`: expose a comparator-only snapshot through the
   existing lazy `read_settings`, returning a deep copy of the parsed JSON tree.
   A Marshal round trip of this in-memory tree suffices; never load external
   Marshal bytes. Copies prevent one consumer from modifying the singleton or
   another instance; do not freeze legacy consumers or add a cache manager.
4. `lib/confctl/nix.rb`: after the original constructor's max-jobs/settings read,
   seed `@confctl_settings` from that snapshot only with effective default
   options: nil `conf_dir`, `max_jobs` and `cores`, and false or nil `show_trace`.
   Status passes `opts['show-trace']`, which is nil for its declared options;
   match the existing `if show_trace` behavior rather than requiring literal false.
   The stateless constructor's explicit `'auto'` bypasses reuse and retains the
   original first read/error path without recursion. Explicit-directory and
   nondefault-option variants retain their original per-instance evaluation. Do not cache
   inventory, machine keys, input info, build plans or any other Nix method.

The singleton lasts for one fresh CLI process. Settings initialization precedes
status query threads, so this adds no concurrent cache or locking policy.
Embedding multiple commands in one Ruby process is unsupported. Preserve CWD,
PWD and environment. Check frozen fixture/lock bytes before and after samples
outside timing; discard changed-input samples. Original `ls` and status-none do
not invoke the configuration/deploy hooks. Rediscover/add/rename, deploy, builds,
input updates and extensions remain unavailable: their mutation ordering cannot
inherit this experiment's snapshot assumption.

Pure settings evaluation alone does not prove file stability, absence of
import-from-derivation effects or equivalent job-setting behavior. Before real
timing, separately capture and compare settings values under the initial and
later request forms on the exact fixture; preserve the first `auto` request.
The original can re-read changed files during a prompt, fail on a later read,
retry an unsupported flag or repeat warnings. The comparator deliberately omits
those later events. Characterize a changed/failed second response as a policy
counterexample, not a newly normalized parity success. No file-watcher, TTL or
general invalidation protocol is proposed. First-read/parse failures retain the
original behavior and must never create a successful cached snapshot.

On fixed successful inputs, prove equal stdout/stderr, exit/signal, selection
order, prompts, machine attributes, generation counts/state and SSH argv/stdin.
Keep status concurrency and every surviving request's flags and relative/causal
order. Ordinary `ls` should issue one settings request instead of two; observed
N1 status-none should issue one instead of three, leaving four Nix and the same
three SSH requests. This prediction still requires an actual comparator trace.
Read-only includes the existing log creation/unlink and metadata realization.
Retained error/debug logs can lack removed settings command/output records;
enumerate that delta explicitly. Repeated warnings and failures at removed
requests are not promised equal. No new timeout, retry, worker cap, default
generation, state format or remote helper change is included.

For packaging, derive a distinct wrapper from the immutable original package's
wrapper. Replace only its two source references (`RUBYLIB` and executed
`bin/confctl`) with the patched tree; assert both replacements and all remaining
wrapper bytes. This retains the exact Ruby, GEM_HOME/GEM_PATH and declared tool
paths without bootstrapping gems, an outer PATH override or runtime monkey
patching. Use the corresponding original fixture-tool package for replay. Record
base source/package, patch/tree/wrapper hashes and resolved dependencies. Any
unexpected dependency realization blocks packaging pending lead disposition.

After the batch, assigned package quick checks must exercise the patched code:
one load, nested copy isolation, first-read/JSON errors, stateless/explicit-option bypass,
null/auto/integer max jobs, fresh-process reset, script refusal before loading,
and parsed-command refusal before logs/processes. Use existing eligible ls/status
fixtures as unchanged inputs and output/state expectations. Add comparator-local
assertions for only the removed settings requests plus the policy counterexamples;
never edit goldens or normalizers. Include empty/filter/carried selection,
confirmation/TTY, offline/partial status and target-input errors. Require zero
unexplained output/status/state differences, relevant Ruby checks and exact
package/source proofs. All this verification remains unexecuted.

Prepared integration only: the smallest later real integration is an explicit
third package and dedicated `compat-settings-reuse` driver using the existing
`tests/compat` harness. The
current `compat-real` hardcodes Ruby/Go labels and `CONFCTL_REAL_NATIVE`; do not
swap the comparator into that slot or relabel old evidence. The new driver uses
`ruby-original`/`ruby-settings-reuse` labels, allows only the two workflows and
retains the existing observation/timing machinery. A separate optional image
variant must record comparator/driver identities, keep original client/fixture/
seed identities exact, and select the new driver only after the same preseed
gate. Owning integration points would be `tests/compat/cmd/compat-settings-reuse`,
the image's additive package manifest and final entry dispatch. This future
delta needs concrete lead scope acceptance based on completed package proof;
current entry/image/driver/launcher and batch stay frozen. There is no runtime
package installation, host mount or active-store
modification. New rootfs/image/manifest identities require the existing complete
plan, build/archive, capacity and fresh-import gates.

Sequence after the batch: lead assigns the bounded package/code/tests work;
implementer prepares that deliverable; quick evidence and the intended commit
precede independent affected review. Long checks/timing require that review.
Driver/image integration remains a separate scope decision based on package
proof, with its own quick checks, commit and affected review before use.
The prepared timing proposal starts with N1 `ls` and
`status --yes --generation none`, at least 30 randomized
paired original/comparator warm samples per cell in each of two fresh serial
containers. Keep diagnostics separate, preserve failures and put distinct raw
provenance/summaries under this session. Do not reuse the v20 medians as paired
observations, subtract sums of child elapsed time, or equate a process-count
reduction with its wall-time gain. Report absolute/first-output gain and
uncertainty, CPU/memory and remaining external cost; no fixed rewrite cutoff.
Wider scales/cache modes need a later evidence-led decision. Withdrawal simply
stops selecting the experiment, with no production deployment, state migration
or cleanup operation. The shell-measurement blocker remains unchanged.

## Earlier checkpoint (v19b)

Reviewed head `1d088845df8276514d5d2e37c8262dc68090e30a` passed the
[private Git identity projection](evidence/fixture-host-git-acceptance-v19b.json)
at all four scales. After the retained cache-recovery refusals below, lead accepted
[exact lndir recovery and 29 prerequisite roots](evidence/image-prerequisite-retention-v19b.json),
then the [complete 26-derivation plan](evidence/image-build-plan-acceptance-v19b.json).
All 26 small fixture/helper/image derivations built offline in 155.015 seconds
through the unchanged, hash-guarded expression. No standard package, compiler,
kernel, measured-client build or download was part of that realization.

The [construction receipt](evidence/image-construction-v19b.json) records the
46.611-second immediate plan and a complete 245-node registered output closure.
Lead checked all 15 required direct rootfs references. Architect checked the
linked retention/plan/construction artifact hashes, successful construction
stage statuses and complete closure references. The initial and repeated closure
queries took 0.203 and 0.206 seconds; retention of the existing rootfs took
0.117 seconds. Both outputs have fresh session-owned roots:

| Output | Retained identity and root |
| --- | --- |
| Archive | `/nix/store/njgkywg00dbdq5k06ylhsprf22l94swv-confctl-real-local.tar.gz`; `/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-image-v19b` |
| Rootfs | `/nix/store/2fkwcfdryvlw0n0ikw5i6w13figlvi3w-confctl-real-local-rootfs`; `/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-rootfs-v19b` |

Two preparation failures remain recorded. Prerequisite root 16 pointed to the
exact requested manual output, itself a symlink; comparing its resolved path to
the literal output was the wrong assertion. Literal `readlink` and closure
validation allowed the existing operation to resume and validate all 29 roots.
The [literal-derivation attempt](evidence/image-derivation-record-gap-v19b.json)
failed before building because unrooted recipe records had disappeared. The
unchanged expression regenerated identical recipes within the build operation;
the accepted output identities and 26-derivation set stayed fixed. Neither
failure identifies a GC actor or changes source/client provenance.

The corrected [archive audit](evidence/image-archive-acceptance-v19b.json) and
[import](evidence/image-import-acceptance-v19b.json) passed for image
`sha256:4a06e1452f481ec5265909804361345bf8dad3b8ab9293e1e129404831858199`.
The first archive checker's absolute-versus-relative tar-name failure remains
recorded. The first corrected-image N1 run then failed after 1375.108 seconds at
the final preseed receipt: its fixed package-manifest path is an image-owned
symlink, which the generic regular-file hash guard rejects. All four runtime,
cache and source records, seed output and both diagnostic traces were emitted,
but no passed preseed receipt, sample or result. The
[failure receipt](evidence/real-n1-receipt-failure-v19b.json) records exact runtime
and source-field agreement at all four scales, equal status output bytes and
equal sequences of nine real external requests in the two untimed diagnostics.
Neither those diagnostics nor the failed setup duration establish CLI latency.
Lead accepted the [bounded correction below](#manifest-receipt-symlink-correction)
and assigned implementer0. The first corrected v20 N1 acceptance is recorded above.

Cleanup scope changed by explicit user authorization for unused temporary build
storage. Lead removed only the `storage` subtrees in `AVa9kJ`, `ylx9ej4y` and the
completed failed `g1adsguy` store. The
[cleanup receipt](evidence/temporary-storage-cleanup-2026-10-10.json) retains the
exact paths and authorization. The last removal exited 0 in 57.376 seconds;
all ten preserved diagnostic hashes were checked. Available bytes changed from
143,171,010,560 to 166,456,049,664, an observed increase of 23,285,039,104 that also
includes concurrent writers. This supersedes earlier blanket-preservation
wording only for those three removed subtrees. Diagnostics, source and Nix roots
remain retained. At that cleanup checkpoint, no active container/run remained;
the subsequent v20 import passed the existing capacity gate. Architect performs
no cleanup. The separate
shell-activation blocker is unchanged, and the session remains open.

### Manifest receipt symlink correction

This accepted correction is implemented and reviewed at v20; its image build,
archive audit, import and first N1 runtime acceptance passed. Implementer0
changed only the call site, actual shell-segment regressions and minimal README.
The original failure is
`preseed gate: /etc/confctl-fixture-packages.json: expected regular file` in
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-evidence.3ct6ihd6/container.log`
(SHA256 `48d54acc7b61752cdaa8030591b8d7f4957c63cf2ed9936849345320e154f416`).
The accepted archive audit records that path as a symlink to the regular file
`/nix/store/2fkwcfdryvlw0n0ikw5i6w13figlvi3w-confctl-real-local-rootfs/etc/confctl-fixture-packages.json`.
Its bytes match the actual image producer, `builtins.toJSON packageManifest`,
SHA256 `db989eea1a9e84c4783c81afeb07c9740a418017c3838c552118462925de6453`.

In `tests/compat/real-local/entry.sh:6`, the shell function supplies the fixed
manifest argument. `json_file` reads its referent successfully. Before the fix,
the final receipt at line 196 called `file_hash(manifest_path)`, whose
`File.lstat` regular-file check at line 89 refused the symlink. The accepted fix
resolves only that receipt argument:

```ruby
'packageManifestSha256' => file_hash(File.realpath(manifest_path))
```

This is sufficient for the trusted, image-owned path: the existing helper still
requires a regular referent, and missing/unresolvable paths still fail through
the existing error handler before receipt creation. Keep generic `file_hash`,
input-directory checks, `input_files`, `check_work_files` and every
`ownerExecutable` comparison unchanged. Do not dereference arbitrary fixture
inputs or reserialize the manifest. Making this one `/etc` file regular during
assembly is possible but adds a topology change that the receipt does not need.
Keep the existing image symlink topology and actual producer-byte authority.

Application scope is only this call site, focused regressions in
`tests/compat/real-local/preseed_gate_test.py`, and its owning README explanation
if useful. The actual shell-segment regression must place the fixed manifest
argument at a symlink to a read-only regular file in a temporary store-like rootfs
layout. Require the final receipt hash to equal those exact bytes and the
`compat-real` sentinel to occur only after that receipt. Preserve the existing
regular-file positive case. Add actual-segment negative coverage for a symlink
among immutable source inputs and a working input changed to a symlink before
the final barrier: both must refuse without a fresh receipt or sentinel. Existing
owner-executable and byte-mutation failures must remain effective. These tests
use the extracted entry code with the existing bounded process stubs; they do
not substitute a rewritten comparator or claim real-container coverage.

The entry source copy changes rootfs and downstream assembly/archive/image
identities. Inventory their exact new paths, derivation digests, archive hash and
image ID; do not reuse v19b identities. Manifest producer bytes, settings,
configuration sources/contexts, metadata, seed identities, original clients and
all 41 references must remain exact. No fixture-generator, image-assembly,
launcher, isolation, concurrency, runtime flag or protocol change is included.

The focused actual-segment checks, quick checks, commit, affected final review,
bounded build/archive verification and fresh import are complete at v20.
The retained prerequisite and complete-plan guards passed, and the archive audit
verified the new entry bytes and unchanged manifest bytes. The runtime watcher
uses the fresh capacity-approved store. The first v20 N1 run now has an accepted
fresh preseed receipt and samples; repeatability and fresh-cache runs remain
pending. Every run requires its own passed receipt before accepting samples;
preserve the failed run's complete records. No earlier source, host projection,
archive or partial runtime success substitutes
for this final gate. Architect authored no application patch and ran no Nix,
build, test, archive or container operation.

## Source-verification checkpoint (v17c)

The intended fixture correction is committed at
`278ec81a77230f9a255d4fe4223c23f5c553f8cb`. Lead reports a clean, hook-checked
commit with all 161 frozen source hashes retained. The v17c verification passed
all nine stages in 43.909 seconds. The
[source acceptance receipt](evidence/fixture-source-acceptance-v17c.json) records
the exact image `builtins.toJSON` producer bytes and bundle origin, serialization
assertions, eight actual NAR hashes covering four original/normalized pairs,
four empty-reference source registrations and unchanged measured clients.
Architect independently checked the referenced receipt hashes, exact emitted
producer bytes, recorded NAR stdout/stderr hashes and source registrations.

The emitted synthetic inventory is retained verbatim at
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-v17c-accepted-synthetic-identities.json`,
SHA256 `66057424980149f6c2ee44f95becfabcfa47bebbf47ed69458a9af5bb80a19dd`.
Its hash and equality to the inspection bundle's inventory were checked here.
This accepts source identities only. The subsequent affected review and F-I1
closure are recorded in [the review report](fixture-review-report.md#step-9-closure)
at `5f84b51b47f1ac9c9a4db00be7431edc2829d88c`. The v18 private Git probe then
failed the N1 rollback identity comparison, as diagnosed below; later scales
were not reached in that attempt. At this historical checkpoint, corrected
image construction/archive checks, fresh tuple/capacity acceptance and the
container runtime gate had not run. Later source projection and construction
evidence is summarized in the current checkpoint above; real-tier timing and
complete container runtime agreement remain unestablished.

## Earlier implementation and evidence checkpoint (2026-10-10, v10)

Confctl head `4773f6a08734e7c06abfb73eabf625d493f05552` contains the catalogue,
harness, bounded Go prototype/site handlers and real-tier launcher. Its first
three commits are unchanged; the fourth contains the v10 storage-review fixes.
Lead verified all 160 source hashes and closed the two requested launcher fixes
under review step 9 after all 24 stub tests passed in 68.710s. The
[review record](review.md#storage-review-narrow-fixes-verified) distinguishes
those focused checks from real-container acceptance.

All 41 selected Ruby comparisons pass; the 29-leaf command catalogue remains
source-complete with partial runtime coverage. Frozen `47ce8c9`/v4 replay
packages completed 86 paired cells at 1/10/100/1000 machines, totaling 5160 timed
and 688 diagnostic/warmup invocations. These are fixture measurements; their
provenance, distributions and limits are in the
[evidence index](evidence/measurement-index.md). Real Nix/SSH, cache gates and
timings remain unverified. A fresh watcher owns the single new v5 image import
into a private shared tuple. Shell activation remains blocked by the separate
[preparation gates](shell-measurement.md#exact-environment-cache-proof-before-activation).

## Accepted canonical fixture-input correction (v11b follow-up)

Status: **bounded direction accepted by lead on 2026-10-10**. This
addendum changes only synthetic real-tier input identity handling. It preserves
the accepted measurement-first scope and the [real-tier contract](real-local-tier.md).
No application edit, Nix evaluation, build, import or runtime operation was
performed for this addendum. The approved v11 `image.nix` `extraCommands` topology
fix remains intact. The earlier v10 checkpoint above is historical.

### Evidence and selected correction

The eight archived files in
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-v5-frozen-flake-files-v11b.json`
(SHA256 `fb059a72983bf6726a0f8abe811c06f392eb441947a8a3f1484e74a229b0d6c4`,
checked by architect) show the same mismatch at all four scales. Each flake URL
names a copied source, but `original.path` and `locked.path` name the raw source.
In `tests/compat/real-local/fixture.nix`, lines 14-52 use `toString` for fetch/lock
paths while lines 62-64 interpolate path values for the URL substitution. The
lead's recorded coercion check explains why these spellings differ.

Bind two contextful strings once in `fixture.nix`, before `fetchTree` and lock
construction, and use them unchanged at every fixture input boundary:

```nix
oraclePath = "${oracleSrc}";
nixpkgsPath = "${nixpkgsSrc}";
oracleTree = builtins.fetchTree { type = "path"; path = oraclePath; };
nixpkgsTree = builtins.fetchTree { type = "path"; path = nixpkgsPath; };
# Each matching original.path, locked.path and URL placeholder uses that Path string.
# Retain the corresponding Tree.narHash, lastModified = 1 and confctl.flake = false.
```

This deliberately selects the already archived URL spellings. Do not introduce
another copy/name/filter operation, `builtins.storePath`, context stripping or a
hand-built context. [Nix interpolation semantics](https://nix.dev/manual/nix/2.34/language/string-interpolation.html)
distinguish path copying from string reuse; [string context](https://nix.dev/manual/nix/2.34/language/string-context.html)
retains the source dependency when generating the lock and configuration.

| Input | Original raw source | Canonical fixture URL/lock path | Required source NAR hash |
| --- | --- | --- | --- |
| confctl | `/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source` | `/nix/store/5m2n2m6ipnfmlnzybwibdymh53xa80gq-687gh0mm2wkglzjadgchdnymam67jm9a-source` | `sha256-fNgqxLGdroyI4Z2zq03r8Uhmu55TTHUH9lDLHoIbpVE=` |
| nixpkgs | `/nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source` | `/nix/store/7qsssihygv5v10qdk99z3a4lay3nadma-67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source` | `sha256-CiOTEjmwAmG2AWnaIno9YaCJJmpca2FXPhMAsnrolCg=` |

Keep the v11b expression's raw `oracleSrc`/`nixpkgsSrc` parameters and independent
serialized-manifest guards. Keep the external source inputs to `image.nix`'s
direct module evaluation unchanged under this v11b correction. The accepted v18 brief
below makes a narrow change to direct `inputs.confctl` representation while
retaining those raw parameters and guards. The accepted v16 brief addresses only the
generated configuration tree used as `confDir` and `self.outPath`. The pinned
[Nix path fetcher](https://github.com/NixOS/nix/blob/2.34.8/src/libfetchers/path.cc#L139)
normalizes non-`source` store names through a source-named tree; the fixture URL
path need not equal `fetchTree.outPath`. For each input, compare a baseline
`fetchTree { type = "path"; path = toString rawSource; }` with the fixture's
`fetchTree { type = "path"; path = canonicalPath; }` under the same pinned Nix.
Require both NAR hashes to equal the recorded content hash and compare their
normalized `outPath` identities with each other. Neither must equal the raw
argument or copied URL spelling. If those normalized identities differ, stop for
lead diagnosis rather than assume that equal caller strings establish equality.
Then independently verify direct preseed and runtime-flake evaluation agree;
partial source evaluation is not runtime proof. Do not replace raw image-evaluation
inputs with copied URL paths by inference or relax cache guards.

### Fixed clients and expected identity changes

Preserve exact original Ruby, native and tools store outputs and executable
hashes from the v5 manifest. The restored roots
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-v5-oracle-restored` and
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-v5-tools-restored` resolve
to `/nix/store/87f742yhgj4xmbq7ck9b6ffb9xib8w7f-confctl` and
`/nix/store/wxpwq6xb64b9splzxy29f3vshav97nxd-confctl-compat-tools-0.1.0`.
Reuse them and the recorded native output; do not rebuild measured clients from
the edited worktree. All 41 golden records, normalizers, driver timing/concurrency,
launcher, namespace/mount/SSH boundaries and runtime offline/no-lock-update flags
remain fixed. No production configuration or source-content revision changes.

| Synthetic artifact | Expected treatment |
| --- | --- |
| Lock text and four config derivations/outputs | Lock path bytes change at every scale; derive and record new identities. URL text already using 5m/7q should stay identical. |
| Four metadata derivations/outputs | Re-evaluate and inventory every identity; unchanged semantic inventory does not prove unchanged output paths. Preserve ordered names, genuine module metadata, settings and machine keys. |
| Tiny toplevel and autoRollback seeds | Re-derive from the corrected config and record both derivation/output identities, whether changed or equal. Keep the existing no-op build attribute and source behavior; never substitute a full OS/kernel output. |
| Package manifest, fixture environment, rootfs and image | Regenerate dependency references and record all digests, image archive and immutable image ID. These are expected to change; retain v11's regular, writable work-tree files. |
| Original source content and measured clients | Exact NAR/content and client identity invariants above must hold; no replacement package or extra dependency is authorized. |

Preserve v5/v11/v11b artifacts and all prior tuples. Update only synthetic-output
identity guards to reviewed new values after deriving them; retain raw-source,
serialized-source and measured-client checks. A new image needs a new private
storage tuple and a capacity record naming its exact archive/ID. The accepted
48GiB/26m-inode budget and 20GiB/5m-inode reserve remain the reference margins;
lead must validate their basis against the new image and current retained usage
before import. No old tuple adoption, image replacement, cleanup or relaxed gate.

### Concrete verification brief

1. **Quick source assertions, before commit:** inspect the bounded fixture diff;
   every URL/lock/fetch path must use its one contextful string, and no raw-path
   coercion remains at those sites. With the pinned inputs, the later authorized
   assertion evaluation must check string type, `hasContext`/`getContext`, exact
   table paths, lock-field/URL equality, both NAR hashes and normalized-tree
   agreement above. Compare `builtins.toJSON` strings directly inside Nix and
   inspect their retained context separately. The lead observed v11b `fromJSON`
   rejecting a context-bearing serialized string; do not parse it inside Nix or
   discard context to make a guard pass. Parse rendered file bytes outside Nix
   at the archive gate. Preserve the v11 topology block and the substance of
   v11b's raw/client guards; use the lead's direct-string form for serialized
   guards. No evaluator or source copy is run by this design task.
2. **Committed affected review:** lead commits intended fixture/assertion/docs
   changes after appropriate quick checks, then requests affected general,
   architecture and risk/verification review before new long construction/import
   work. Include scope/proportionality if the implementation expands beyond this
   two-binding correction. Review the exact source/identity diff together with
   the retained v11 topology fix; the earlier launcher review is not proof of
   fixture correctness. Lead selects lanes under the mandatory review procedure.
3. **Dry plan and build, fresh watcher only:** retain the v11b prepared expression
   shape and exact client objects. Inspect the plan for all four config/metadata
   outputs, the two tiny seeds and image. Planning may realize synthetic IFD
   dependencies, so label it accordingly and allow only enumerated fixture text
   outputs. Stop unexpected client/toolchain/kernel builds or downloads. Build
   only the accepted synthetic outputs/image and inventory resulting identities.
4. **Archive-byte gate before import:** inspect the final layer-applied topology
   without starting a container. All four `/work/config-N` trees must have the
   expected regular, owner-writable leaves with bytes equal to their new immutable
   config outputs; check ancestors and link/whiteout effects, not only tar names.
   Parse all eight actual flake/lock files and require URL path = original path =
   locked path for each input, exact NAR hashes and unchanged input roles/flags.
   Verify canonical source trees and their store registration/closures are in the
   image, along with exact client executables, regenerated metadata/seeds and the
   manifest/environment references. A source assertion alone does not pass this gate.
5. **Fresh import and bounded N1 acceptance:** after archive/review/capacity gates,
   use the unchanged launcher and a new tuple. Prove existing OCI/isolation/SSH
   gates, then offline frozen-flake evaluation without a lock update. Compare
   direct preseed versus runtime settings, metadata derivation/output identities,
   ordered inventory/keys and both tiny seed identities; hash locks before/after.
   Missing cache, path disagreement or lock update stops before timings. Continue
   to the existing serial-run/calibration and measurement plan only after those
   gates pass. No host-store fallback, normalizer shortcut or guard relaxation.

### Required executable preseed gate before timing

The v12 source receipt
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-canonical-source-check-v12.json`
confirms context on both canonical strings, equal raw/canonical normalized paths
and the required NAR hashes. Lead reports watcher exit 0 in 35.099s. Architect
inspected the receipt without evaluation. This passes the source normalization
check; it does not establish agreement inside the container.

The existing `entry.sh` cache builds, source receipts and traces do not assert
that runtime evaluation matches the direct preseed. Complete the accepted
correction in **`tests/compat/real-local/image.nix` and `entry.sh`** with the gate
below before source freeze or image construction. Focused verification and a
short description in the existing real-local README accompany those two files.
No launcher, driver, workload, client, dependency, runtime flag or topology change
is needed. The gate is untimed setup, run on every fresh container.

**Expected record.** Add `expectedRuntime = { schema = 1; scales = ...; };` to
the existing package manifest. `scales` has exactly the string keys `1`, `10`,
`100`, `1000`.
Generate each record from the existing `evaluation n`, with no second source or
handwritten expected settings. Its exact fields are:

```nix
let
  c = evaluation n;
  identity = d: {
    outputPath = d.outPath;
    drvPathSha256 = builtins.hashString "sha256" d.drvPath;
  };
  k = c.machineKeys."lab/nodes/node0001";
in {
  settings = c.settings;
  machineKeys = c.machineKeys;
  metadata = identity c.machinesJson;
  metadataSha256 = builtins.hashString "sha256" (builtins.toJSON c.machines);
  seed = if n == "1" then {
    key = k;
    toplevel = identity c.build.${k}.toplevel;
    autoRollback = identity c.build.${k}.autoRollback;
  } else null;
}
```

This retains output dependencies already required by the image. Derivation
identity is compared by its SHA256, without retaining `.drv` paths and their
additional closures merely for receipts. Pinned Nix 2.34.8's
[`prim_hashString`](https://github.com/NixOS/nix/blob/2.34.8/src/libexpr/primops.cc#L4239)
returns a digest without the input string context. This use concerns an identity
digest only; canonical input paths and output references retain their contexts.
Keep exact raw derivation paths in the existing host construction inventory.
During rootfs construction assert that each realized metadata file's SHA256
equals `metadataSha256`; this also checks the expected serialization bytes.
Do not add metadata file IFD reads or another build target to compute that hash.

**Runtime projection and comparison.** Before freezing each existing Git fixture,
derive the small relative-file/hash inventory from its immutable
`manifest.configs[n]` source. Require the working fixture to contain the same
regular files and bytes. Keep that inventory as the original-file expectation;
do not bless current working-file hashes without comparing them to the immutable
source. After the existing Git freeze, before the metadata cache build, run this
command shape from `/work/config-N` (proposal, not executed by architect):

```sh
nix eval --offline --json --no-write-lock-file --no-update-lock-file \
  --max-jobs 0 .#confctl --apply "$fixture_projection" \
  > "/artifacts/runtime-preseed-$count.json" \
  2> "/artifacts/runtime-preseed-$count.stderr"
```

`fixture_projection` is a fixed Nix function `c: ...` returning the record above
**without `metadataSha256`** from the runtime `confctl` attribute. It selects only
settings, keys and output/derivation identities; it must not call `readFile` on
metadata or realize an output to obtain content. Select its seed branch using
the loop's fixed scale, not a user expression; force build attributes only for
N1 and only the existing two tiny seeds. This projection does not add a builder
or import new source. Review its exact evaluation dependencies before image
construction; a missing IFD prerequisite remains a blocker, and `--max-jobs 0`
alone is not proof that evaluation cannot build. A nonzero evaluation stops.
Use the already declared `CONFCTL_FIXTURE_RUBY` with standard `json` and `digest`
to compare the parsed runtime record with the manifest record's fixed identity
fields (`settings`, `machineKeys`, `metadata`, `seed`). Validate the manifest's
additional `metadataSha256` field separately. Require the complete schema, exact
field sets/types and exact scalar/array values; compare JSON objects by
keys/values, without normalizers or coercions. All identity comparisons precede
metadata content reads or cache realization. Check all four records, even when
the requested measured scale is only N1.

Before the unchanged cache build, require the matched metadata output, and the
two matched N1 seed outputs, to be registered and available via a local
`nix path-info --offline --json --json-format 1 --recursive PATH...` query.
Reject missing/null records or references. This query must never realize a
missing path. Retain its raw JSON/stderr. Read the actual metadata file and
require its SHA256 to equal the expected digest before and after the cache
build. Exact output identity plus exact bytes preserves the serialized machine
order; the independent `machineKeys` equality checks the entire name/key map.
For N1 also require manifest `seed.key`, `toplevel.outputPath` and
`autoRollback.outputPath` to equal the existing fixture environment variables before
the current seed build, Ruby generation setup or symlink creation. Keep the
current cache/seed build commands and their offline/no-lock-update restrictions.

**Final refusal point.** Immediately before the existing `compat-real` call,
after the untimed traces, require all four comparisons to have succeeded and
recheck every original configuration file, including all locks, against its
immutable-source hash inventory, plus the four metadata file digests. Require
the tracked relative-file set to remain the original set; ordinary generated
`.git`/`.confctl` state is outside that input-file inventory. Preserve raw
runtime records, expected package manifest and diagnostic stderr on failure;
exit nonzero with scale/field information, without retry or fallback. Only then
write `/artifacts/preseed-gate.json` with schema 1, `status: "passed"`, the
package-manifest SHA256, four runtime-record SHA256 values, four unchanged lock
hashes and the original-file inventory digests, and invoke `compat-real` through
the existing control flow. A stale or merely present receipt must not substitute
for assertions in this invocation.

Quick checks must exercise the actual comparator with matching records and
single-field mismatches in settings, keys, metadata path/digest/derivation
digest, seed key and both seed identities, plus malformed/missing records. Check
the entry control flow refuses on query failure, unavailable output, changed
metadata/lock/original-file bytes or any mismatch before reaching a sentinel
`compat-real`. These are fixture-only stubs, not real Nix/SSH evidence. The affected committed
review must cover this new gate together with the canonical source/topology
changes. The later fresh-container N1 acceptance must contain the passed receipt
before any measured samples; source checks or manual post-run inspection cannot
replace that prerequisite. No builds are authorized before this brief is
implemented, checked and reviewed under the existing sequence.

### Serialization correction required after the v13 source checks

The identity record's field is **`outputPath`**, alongside `drvPathSha256`.
`outPath` has special meaning to Nix serialization: an attribute set with that
key can become a string, losing sibling fields. Lead's pure-expression receipt,
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-nix-json-outpath-coercion.json`,
contains `{"identity":"/nix/store/example"}`; architect inspected that receipt.
The earlier v13 text-prerequisite JSON likewise contains config strings instead
of the intended records. Those artifacts remain evidence of the failed shape.

Use `outputPath` consistently in the image's `expectedRuntime` identities,
entry's runtime projection and Ruby validator/accessors, focused test records
and the existing README. The prepared host expression's explicit config,
metadata and seed inventory records must use `{ drvPath = ...; outputPath = ...;
}`. Update their assertion/access paths and subsequent accepted-inventory format
together. Native derivation access remains `d.outPath`; `fetchTree.outPath`,
`self.outPath` and Nixpkgs flake inputs remain unchanged. Existing manifest fields
that intentionally serialize packages or config outputs as strings remain so.
No custom serializer, context removal, dual-field compatibility or new dependency.
This unreleased experimental schema has no external consumer or migration;
retain schema 1 and reject the old string-shaped identity records.

Before freezing the correction, require an actual **pure Nix serialization**
regression, not only handcrafted Python JSON. Exercise the identity/projection
shape with literal mock derivation attributes and fixed settings/keys, serialize
with the pinned Nix and parse the emitted JSON outside Nix. Require an object
with exactly `outputPath` and `drvPathSha256`, the original path string and the
correct SHA256 of the mock `drvPath`; cover metadata and both seed records.
Then, once the five text prerequisites are available, the existing real
`gateAssertions`/inventory evaluation must verify `hasContext` and unchanged
`getContext` for each `identity.outputPath` against its original derivation
output, and no context on each digest. Parse the actual rootfs producer JSON
and host inventory externally and assert all expected record fields survive.
Mock serialization alone does not prove the actual producer was corrected;
both checks precede image construction. No metadata/OS realization may be added
to make a serialization regression pass. Preserve raw-client guards, canonical
path contexts, all 41 references, topology and launcher behavior.

The actual manifest producer is `builtins.toJSON tier.packageManifest`, matching
the encoder passed to `writeText` in `image.nix`. Evaluating the manifest attrset
with CLI `--json` is a different serialization boundary. The retained pinned-Nix
receipt `/tmp/2026-10-09-evaluate-confctl-rewrite-language-v17b-path-serialization-boundaries.json`
shows the literal oracle path emitted as raw `687...` by the CLI and copied
`5m...` inside the producer string. The v17b manifest equality failure therefore
does not establish a changed client identity; the lead confirmed those identities
match exactly. Keep raw input guards separate from the producer manifest's
canonical `5m...`/`7q...` path guards. Do not normalize away a mismatch.

The artifact-only v17c correction exports
`manifestProducerJson = builtins.toJSON tier.packageManifest`, retaining its Nix
string context. Existing external helpers decode the outer inspection bundle,
extract the producer string without reserialization or added bytes, and parse
that JSON outside Nix. Record the bundle-origin SHA256 and exact producer-byte
SHA256, then apply the existing manifest assertions to those bytes. A CLI-encoded
attrset is not a substitute for this producer receipt. No Nix `fromJSON`, context
stripping, custom serializer or application change is part of this correction.
The v17c source acceptance above now verifies this exact producer/extraction
boundary. It does not establish the later rootfs archive or runtime comparisons.

### v13 builder prerequisite: diagnosis and recorded recovery

The original v13 text dry plan was refused before realization. Its four requested
results hid a 747-derivation build plan in stderr. Of those identities, 742 already
occur in the retained v5 graph; only the four config derivations and shared
`bjh4ldlylzjjkbfi3zq3v5y2i0yc8lh3-fixture-flake.lock.drv` are new. Exact evidence:

- `v13-text-plan.json`: SHA256
  `6b3e433d97eafb7b5d3dea754a12a693870acd2c644b39b92cd6a6cfcc8f6c6e`.
- `v13-source-text-plan.stderr`: SHA256
  `89999faaf2a0f5e66cc7e6dbd7b36f7e7e2e8d6e54095d0c4a0b9deaf4289938`.
- `v5-image-derivation-graph.json`: SHA256
  `2d375bc093d26a8f9f37de959acbd83fffc8c9579d18919a41ffc1dbdad99889`.

All three artifacts use the `/tmp/2026-10-09-evaluate-confctl-rewrite-language-`
prefix. Reading the retained graph and literal store derivations confirms the
same stdenv inputs, outputs, environment, builder, arguments and system:
`/nix/store/glmlvmljg3cwayxpvvmz56ig89c20xl3-stdenv-linux.drv` produces
`/nix/store/3rnqnxf67fz0ywv3g2xsjlshf498myl0-stdenv-linux`. That output was absent
locally at diagnosis. The selected Bash output
`/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9` and all five shared
input source paths are physically present. Bash and this stdenv are the only
non-text direct derivation prerequisites of the four configs and shared lock.
Filesystem presence does not establish valid registration or complete closures;
the retained derivation graph contains no expected stdenv output NAR hash.
This is an old prerequisite becoming unavailable, not a changed stdenv identity.

Lead accepted the cache query and authorized copy-only restoration of the exact
stdenv output closure. The retained cache and offline local records contain the
same 46 paths, NAR hashes/sizes, references and derivers, totaling 81,452,168 NAR
bytes. All cache entries carry signatures. The root NAR hash is
`sha256-Yw54BVaSWdH3+7TTE4XxTnBMeHleZm9ZWGH6K0YOpbs=`. Copy and subsequent
root registration returned exit 0; the copy log reports only the missing stdenv
path transferred. Total closure size is not the downloaded byte count and does
not change the image-capacity budget. The inspected host configuration retains
signature checking and the trusted `https://cache.nixos.org/` key.

Executed command shapes reported by lead, recorded here without rerunning:

```sh
fixture_builder=/nix/store/3rnqnxf67fz0ywv3g2xsjlshf498myl0-stdenv-linux
nix path-info --store https://cache.nixos.org --recursive --json \
  --json-format 1 "$fixture_builder"
nix copy --from https://cache.nixos.org "$fixture_builder"
nix path-info --store daemon --offline --recursive --json \
  --json-format 1 "$fixture_builder"
# After validating all 46 local identities against the accepted cache record:
nix-store --add-root \
  /tmp/2026-10-09-evaluate-confctl-rewrite-language-v13-retained-stdenv-root \
  --indirect --realise "$fixture_builder"
```

The final command names an already present, validated output, not a derivation
to build. The owned root resolves to that exact stdenv output. Evidence under the
same session prefix is `v13-retained-stdenv-{cache,local}.json`,
`v13-retained-stdenv-{cache,restore}.status` and
`v13-retained-stdenv-restore.log`. Architect compared the two retained JSON
records and read the root link. Their SHA256 values are respectively
`a3b0a35a386015c0a79a36c192cd7db9098c889e62b47f98545f8a52b2178360`
and `eecdd0d351eb5077486b1e54cfe212f2357c4520ac6c42f92a7c8a99a49a6915`.
No bootstrap/compiler realization or package identity change occurred; this
establishes cached prerequisite readiness only.

At that checkpoint, the five-text replan was pending the coherent v16 correction.
Require its complete plan to contain exactly the four config
derivations plus shared lock, with no other builds or missing substitutions,
before authorizing text realization. Further seed/image prerequisites remain
separate gates. No derivation-closure copy, all-742 restoration, trust override,
runtime-image dependency expansion or reconstruction fallback is authorized.
If the exact cached closure becomes unavailable, stop again. No application edit,
Nix invocation, cache query, download or restoration was performed by architect.

### v16 lock reader: accepted configuration-source normalization brief

**Lead accepted this bounded design. At the v16 failure below, implementation
and actual checks were pending; the v17 evidence update follows. No application
edits or evaluation by architect.** The five text
prerequisites were realized and rooted after the bounded plan passed. The
subsequent `quickReport` failed before metadata, seed,
image or container work. The complete retained failure is
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-v16-quick-report.stderr`
(SHA256 `6ec689408ced37abeced5e558750c535c7c0c59a2f39149ec3bb74573318e98b`).
All four rooted locks have unchanged SHA256
`4ce94e157a243ce0445d875e1bc69f4769b874aeb360f22b2ec982f40a3e0084`.
The successful v16 serialization/comparator checks did not cover this reader
boundary. Preserve their receipts and the failed report as historical evidence.

**V17 evidence update.** Lead reports the 17 application tests passed in
122.388 seconds with source hashes fixed. The prepared expression's unavailable
`hashPath` operation was replaced only in verification artifacts by the pinned
Nix 2.34.8 command `nix hash path --type sha256 --sri`. Corrected v17b inspection
bundle, text and byte checks passed, followed by the producer/CLI manifest
comparison failure described above. Those attempts remain historical evidence.
V17c subsequently passed the actual producer, source NAR and reference checks;
its accepted inventory and receipt are linked in the current checkpoint above.
Committed review, disposable Git source/output agreement and all corrected-image
construction/capacity/runtime gates remain pending.

**Cause.** The original
[`mk-confctl-outputs.nix:234`](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L234)
parses `readFile (confDir + "/flake.lock")` with `fromJSON`. Direct preseed passes
a derivation output as `confDir`. Its registered references include the canonical
input paths now present in the lock bytes. Pinned Nix
[`readFile`](https://github.com/NixOS/nix/blob/2.34.8/src/libexpr/primops.cc#L1930)
re-scans the containing store object's references against those bytes and adds
matching references to the returned string context;
[`fromJSON`](https://github.com/NixOS/nix/blob/2.34.8/src/libexpr/primops.cc#L2434)
requires a context-free string. This is a valid JSON file rejected for its
context, not invalid lock syntax or changed input content.

**Accepted correction.** Preserve the generated configs and their reference
closures, but normalize each complete immutable config to a source tree for
direct evaluation, matching the kind of tree used by a runtime flake:

```nix
configurationTrees = pkgs.lib.genAttrs [ "1" "10" "100" "1000" ] (
  n: builtins.fetchTree {
    type = "path";
    path = "${configs.${n}}";
  }
);
# Inside the existing direct mkConfctlOutputs call:
confDir = configurationTrees.${n}.outPath;
inputs.self.outPath = configurationTrees.${n}.outPath;
```

This is a fragment of the existing input set, not a second `inputs` argument.
Retain its raw confctl/Nixpkgs inputs, package objects and channel mapping.
The later accepted v18 correction changes only the direct confctl input's representation;
the configuration-source normalization specified here remains unchanged.
The pinned [path fetcher](https://github.com/NixOS/nix/blob/2.34.8/src/libfetchers/path.cc#L139)
imports a non-`source` object with `addToStoreFromDump(dump, "source")`; the
[store API](https://github.com/NixOS/nix/blob/2.34.8/src/libstore/include/nix/store/store-api.hh#L570)
defaults that import's references to an empty set. The
[source import implementation](https://github.com/NixOS/nix/blob/2.34.8/src/libfetchers/fetch-to-store.cc#L88)
also passes empty references and asserts that they remain empty. This supports
reading identical lock bytes as source data without inherited derivation-output
references. It does not yet prove equality with the runtime Git source.

The source-tree path itself remains contextful. Keep `manifest.configs` pointing
to the original generated outputs and retain all original source/client guards.
Add `configurationSources[n] = { sourcePath = configurationTrees.${n}.outPath;
narHash = configurationTrees.${n}.narHash; };` to the existing manifest and host
inventory so the normalized trees are also retained in the image closure.
Do not use a serialized `outPath` record key. The original config dependencies
and explicit canonical/raw source references must still retain both inputs;
the normalized tree alone deliberately has no reference closure for paths named
inside its data. Verify registrations and source NARs at the archive gate.

No JSON-string transformation is needed. Stripping context at the original
reader would change the measured library. Stripping only lock-generation
context would not address references retained by the containing config through
its flake URLs. Escaping/reformatting path strings would change the frozen lock
bytes. Importing disposable Git flakes to construct all preseed expectations
would add a larger preparation workflow. Use the source-tree boundary, subject
to the checks below; any failure returns to lead rather than another workaround.

**Exact application scope.** Within `tests/compat/real-local/`, the authorized
files are `image.nix` (normalized direct configuration view and manifest/export),
`entry.sh` (existing untimed verifier), `preseed_gate_test.py` (focused regression
coverage) and `README.md` (source identity prerequisite). Extend the current entry
verifier only to compare its already captured flake-metadata `path` and root
`locked.narHash` with `configurationSources[n]` before `compat-real`. Require all
four scale keys, nonempty source-path/hash strings and exact equality; missing or
mismatched receipts fail before timing. Preserve `expectedRuntime`'s existing
output/digest checks. Test valid receipts plus missing or mismatched source paths,
NAR hashes and scale keys, using the actual verifier. The next session-owned
prepared expression must export/check the same `configurationSources` records;
retain the frozen v16 expression and evidence unchanged. No new application helper,
query framework or timed workload is authorized.

**Identity consequences.** `fixture.nix`, all canonical URL/lock bytes, five text
derivations, source NARs, measured clients, 41 references, topology, launcher and runtime
flags remain unchanged. Four normalized source objects are expected additions.
Re-inventory metadata/seeds/manifest/rootfs/image identities; do not assume any
synthetic output stays equal. The new image still needs a fresh tuple and the
accepted capacity/archive gates. Nothing broadens production behavior.

**Verification sequence, watcher-owned under the lead's execution assignment:**

1. Check all five exact text outputs are already available. Normalization may
   copy their NARs into new local store objects during evaluation; describe this
   as source import, not a read-only query. Permit no additional text builder,
   metadata/seed realization, package download or compiler/kernel build.
2. For all four trees, require whole-tree NAR equality with the corresponding
   original config output, identical relative files/executable bits and file
   bytes, and the lock hash above. Obtain actual NAR hashes externally with the
   pinned `nix hash path --type sha256 --sri PATH` for each original output and
   normalized source; compare both receipts with `configurationSources[n].narHash`.
   Retain literal path, executable identity, stdout/stderr and exit status with
   the existing inventory provenance. Do not substitute a JSON/path-string hash
   or an unavailable Nix builtin for actual NAR hashing. Require empty registered
   references on each normalized source, context on its `outPath` and the original canonical input
   strings, and no context on `readFile` of its lock. Let the unchanged original
   `fromJSON` parse the lock and compare its exact input fields. Do not use a
   string-context override to pass any assertion.
3. Run the existing actual-producer serialization, `quickReport`, `gateAssertions`
   and synthetic identity inventory checks. Use the image's exact
   `builtins.toJSON` producer string and external extraction receipts described
   above, rather than CLI attrset encoding. Require `outputPath`/digest fields
   to survive JSON serialization and all direct settings/keys/metadata/tiny-seed
   identities to be recorded. Complete intended quick checks and committed
   affected review before the host probe or long image work; no early reviewer.
4. After review, a fresh watcher creates four private, disposable Git copies of
   the exact immutable configs with the entry's file modes, tracked-file set,
   dummy author identity and fixed commit dates from the entry. Initialize fresh
   repositories with no remotes; verify the exact tracked-file set and bytes.
   Use private HOME/XDG directories, no agent or operator credentials and the
   same pinned Nix/Git. Before image construction or import, run flake metadata
   and the entry's fixed identity projection on
   those copies, offline with unchanged no-write/no-update-lock restrictions and
   `--max-jobs 0`. Reuse the literal `fixture_projection` from the frozen entry;
   do not run the entrypoint or invent a second projection. The only Nix operations
   in this host probe are source-metadata and identity evaluations: no application
   queries, output-cache queries, builds, confctl/SSH clients or timed driver.
   For this **host-only diagnostic**, also disable import-from-derivation:
   `--option allow-import-from-derivation false`. The pinned manual states this
   refuses IFD even when cached, preventing evaluation from requesting builders.
   Do not add that flag to the measured/runtime workload or weaken it on failure.
   The later watcher command shapes, from each isolated configuration directory,
   are:

   ```sh
   "$fixture_nix" flake metadata --offline --json --no-write-lock-file \
     --no-update-lock-file --max-jobs 0 --option allow-import-from-derivation false .
   "$fixture_nix" eval --offline --json --no-write-lock-file \
     --no-update-lock-file --max-jobs 0 --option allow-import-from-derivation false \
     .#confctl --apply "$fixture_projection"
   ```

   Here `fixture_nix` is the exact already pinned Nix executable. Capture each
   output/stderr/status as a new session receipt. These commands are proposed
   execution steps, not evidence that the gate has run.
5. Require each Git flake's source path/NAR to equal `configurationSources[n]`,
   original lock/file hashes unchanged, and exact settings, keys, metadata
   output/derivation digest and N1 seed identities to equal preseed. No clients,
   SSH, cache builds or metadata-output reads are needed for this projection.
   Only existing sources and newly imported source trees may be used; preserve
   receipts and disposable copies. A mismatch stops image work. Git `self.rev`
   differs from direct `self` metadata: do not fake it away. The current tiny
   output contains inputs-info only; equality must show whether the difference
   affects these measured attributes. This probe does not prove container/cache
   readiness, which the existing pre-timing gate must still establish.

### v18 rollback mismatch: direct fetched-input representation

**Confirmed diagnosis; exact correction and gates accepted by lead for v19.** The reviewed
fixture and F-I1 executable-bit fix are at clean head
`5f84b51b47f1ac9c9a4db00be7431edc2829d88c`. The
[closure receipt](evidence/fixture-review-closure-v18.json) records the 19 passing
gate tests and step-9 disposition. The subsequent host probe correctly refused
before image construction or timing. Its complete log/status are
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-v18-host-git-probe.{log,status.json}`;
private evidence remains in `...-v18-host-git.lz_krkoe`.

At N1, actual Git source path/NAR, settings, machine keys, metadata identity,
seed key and tiny toplevel exactly match the v17c producer manifest. Only
`seed.autoRollback` differs. The authoritative projection is
`1-identity-projection.stdout`, SHA256
`1a1935d98d649163f15a378f5623da01e9488dc2133d2281154357aae39253a4`.
The probe stopped there; do not promote this observation to all four scales.
V17c source acceptance remains valid at its source boundary.

The fresh watcher obtained both derivations without realization. Full records
are retained as `/tmp/2026-10-09-evaluate-confctl-rewrite-language-v18-rollback-derivations.stdout`,
SHA256 `2b99c18a126eec2aa72963566a8c01e75a5ee236065a6e67729cf297bf3506a6`,
with sibling receipt, runtime-identity and status files. Architect checked their
recorded stdout/stderr hashes and compared the complete schema-4 records.
The [curated diagnosis receipt](evidence/rollback-input-diagnosis-v18.json)
links those exact raw captures.

| Identity | Direct preseed | Actual frozen Git flake |
| --- | --- | --- |
| Rollback derivation | `/nix/store/np5b9y2116zvfigh9zd6qkzmmpj1qj6f-auto-rollback.rb.drv` | `/nix/store/1v5nabsyi1zhybdkg36g6a8vcad64qdp-auto-rollback.rb.drv` |
| Output | `/nix/store/4yya5lly2027r7yrqsgprgl5jv0yn709-auto-rollback.rb` | `/nix/store/mx0yq009fv89g2virqabvk059calnlah-auto-rollback.rb` |
| Derivation-path SHA256 | `997f491a9ac398a2914b73347a0a9438c4e20ed3cac3596cedad26ce075ddd8d` | `56bee1753346e78ccea404e3c2479d7a48bf6881e89f559e8e0bf6f70a14f321` |
| `env.src` | `/nix/store/45dw2g50lq4wdykznag2g7sds311y1n4-auto-rollback.rb` | `/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source/libexec/auto-rollback.rb` |

The only derivation differences are output identities, `env.src` and the input
source it names: a copied single file versus the whole fetched confctl tree.
Builder, arguments, Ruby/Bash/stdenv derivations and all remaining environment
fields, including replacement/build/check code, are identical. Both source-file
byte hashes are `6ac4849a7bdbb34534c9a85a8a03584d320174f9c4a3779d53c0a5500a5d67e9`.
This is a dependency-representation mismatch, not a self-revision or source-byte
difference. In the original
[`mk-confctl-outputs.nix:16`](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L16),
`confctlSrc = inputs.confctl`;
[`autoRollbackFor:418`](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L418)
passes `confctlSrc + "/libexec/auto-rollback.rb"` as `src`. Pinned Nixpkgs
`pkgs/build-support/replace-vars/replace-vars-with.nix:73-128` forwards that
attribute to `stdenvNoCC.mkDerivation`. A raw Nix path in direct evaluation
therefore produces a different dependency from the fetched input's contextful
source-path string, despite identical file bytes.

**Accepted correction.** In `tests/compat/real-local/image.nix`, add one
fetched input object and pass it only as direct `inputs.confctl`:

```nix
oracleInput = builtins.fetchTree {
  type = "path";
  path = "${oracleSrc}";
};
# Inside the existing direct mkConfctlOutputs inputs set:
confctl = oracleInput;
```

This uses the same canonical source spelling as the fixture and Nix's fetched
source representation. Keep the original raw `oracleSrc` parameter, original
module import, Nixpkgs input, measured package objects and independent raw/client
guards unchanged. Keep normalized configuration trees, their original config
closures, URL/lock bytes, contexts and NARs. Do not manually construct context,
coerce the fetched path back to a Nix path, patch the original library/helper,
copy a replacement helper, or bless the mismatch by changing an expected literal.
No change is required to fixture generation, entry/projection/comparator,
launcher, topology, runtime flags or the 41 references. Application scope is
`image.nix` and its owning README explanation; verification assertions stay in
distinct v19 session-owned prepared artifacts, with old captures preserved.
Implementer0 owns that two-file change and source freeze; no application entry,
fixture, client, launcher or test changes are included.

**Expected identity effects.** Re-derive
`expectedRuntime.scales."1".seed.autoRollback` and require its actual output and
derivation-path digest to become the runtime
values above. The package manifest's rollback seed, fixture environment value,
manifest text, rootfs and image must follow the corrected derivation; inventory
all resulting identities without guessing their hashes. Settings, keys, all four
metadata outputs/digests, tiny toplevel, five text prerequisites and configuration
source identities must remain exact. Re-evaluation, not assumption, establishes
that invariant. Original clients and source-content hashes remain fixed. A new
image still requires a fresh tuple and validated capacity/archive gates.

**Verification and review, lead/watcher owned:**

1. In the next bounded producer evaluation, assert the fetched object has the expected
   normalized `outPath`/NAR and retains that source's context. Assert the helper
   expression is a contextful string naming the whole source plus its suffix.
   Do not use JSON parsing inside Nix or context removal to pass these assertions.
2. Inspect actual corrected rollback derivation metadata without realizing it:
   require exact equality to the retained runtime derivation, including `src`,
   input sources, package inputs, builder, all environment fields, output path
   and derivation digest. Rerun the existing actual-producer/external extraction
   and source assertions, preserving all unaffected identities. No extra build,
   download or full-system output is authorized by these quick checks.
3. Complete intended quick checks and commit the bounded change. This is a new
   producer-input correction beyond the closed F-I1 fix: rerun affected general,
   architecture, risk/verification and scope/proportionality review on the final
   v19 commit under the lead's selected high-risk policy. Include the complete
   updated branch history and retained F-I1 fix. Do not treat its earlier step-9
   closure as review of this newly diagnosed correction.
4. After that review, rerun the unchanged private Git probe with exact entry
   projection/comparator on fresh copies at all four scales. Keep dummy Git
   identity, tracked files/modes, no remotes/credentials, pinned tools and existing
   offline/no-lock-update/max-jobs-0/host-only-IFD-false restrictions. Exact output
   and digest equality remains mandatory; stop on any mismatch. Only then proceed
   under the existing complete-plan, image/archive, capacity and container gates.

No application edit, Nix invocation, probe, build or runtime operation was
performed by architect. Keep the failed v18 probe and both original derivations
as evidence; no cleanup or existing-tuple adoption is authorized.

### v19b image-builder cache recovery

**Copy-only recovery of four exact output closures is complete; image builds
remain gated by the subsequent complete offline plan.** The
[refusal receipt](evidence/image-prerequisite-refusal-v19b.json) records 1185
planned derivations, including 1175 identities retained in the v5 graph and ten
corrected fixture/image derivations. The captured current schema-4 graph is
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-v19b-image-graph.stdout`, SHA256
`20324f127d9364ce94246f9b94c9c3615ba9e246e4167d74a209335cf5c6fabc`.
Its edge-declared output sets identify these missing standard tool outputs:

| Exact output accepted for cache recovery | Owning dependency |
| --- | --- |
| `/nix/store/y6kb2wk9dajhci0rsfrpjcc0jmnkjvpk-fakeroot-1.37.2` | Customisation layer's `fakeroot.out` |
| `/nix/store/qrw792cqvadvb7n31rwi2pk306nlwynh-pigz-2.8` | Archive's `pigz.out` compression tool |
| `/nix/store/fi39fjmd6q5xx93d0plmxxx3shs6jwpl-sqlite-3.51.2-bin` | Customisation layer's `sqlite.bin` for Nix registration |
| `/nix/store/j7jwxcjyav4mwbxfkas2kqhkpv1sdh97-python3.13-flake8-7.3.0` | Stream writer's `pythoncheck.sh` dependency |

The stream edge reaches `6zgd...pythoncheck.sh.drv`, then
`01an...pythoncheck.sh.drv`, whose script executes this exact flake8 output.
Building the small helper therefore requires the package closure. It does not
authorize compiling Python or flake8. Follow only requested outputs; unused
Bash debug/dev/doc outputs are not prerequisites.

The [cache acceptance receipt](evidence/image-tool-cache-acceptance-v19b.json)
links the completed six-root query and local proofs. Query-only metadata also
covered the selected Bash interactive out/man outputs; both are locally valid
and excluded from copying. All 37 remote records have signatures and complete
references. Their union is 225,304,392 NAR bytes and 84,909,777 advertised download
bytes, not an actual transfer measurement. Local JSON contains 29 matching records
and eight nulls despite exit 0. Every present record matches remote NAR hash,
size, references and deriver. The eight missing objects total 4,753,288 NAR bytes
and 1,753,157 advertised download bytes. A separate 285-node recursive closure
of selected existing prerequisites is fully registered with complete references.
Architect independently checked those raw hashes, counts and comparisons.

The helper's Dash output
`/nix/store/nykmbk38lyi84jgxbasy5j23jpifmmlk-dash-0.5.13.3` was outside both
initial captured node sets. The later `v19b-dash-local-closure` capture proves
its seven-node registered closure. Physical existence, an omitted dry-plan
derivation or exit 0 alone cannot establish closure readiness.

Lead/watcher execution used the pinned Nix 2.34.8 binary. The recorded remote
query shape is `nix path-info --store https://cache.nixos.org --recursive --json
--json-format 1 <six literal outputs>`; no repeat query is needed. Accepted copy
command, with normal trusted-cache signature checking and no trust override:

```sh
fixture_nix=/nix/store/azi9n31ia037jml4ibi4nfwz1v4hmrj6-nix-2.34.8/bin/nix
"$fixture_nix" copy --from https://cache.nixos.org \
  /nix/store/y6kb2wk9dajhci0rsfrpjcc0jmnkjvpk-fakeroot-1.37.2 \
  /nix/store/qrw792cqvadvb7n31rwi2pk306nlwynh-pigz-2.8 \
  /nix/store/fi39fjmd6q5xx93d0plmxxx3shs6jwpl-sqlite-3.51.2-bin \
  /nix/store/j7jwxcjyav4mwbxfkas2kqhkpv1sdh97-python3.13-flake8-7.3.0
```

The accepted pre-copy gate required an immediate filesystem recheck against the
20 GiB reserve plus 1 GiB copy allowance and 5,000,000 reserve inodes plus 50,000
copy inodes. Lead's preceding observation was 119,883,857,920 available bytes and
49,277,314 available inodes. These allowances cover this bounded copy, not image
construction/import. Retain the separate image capacity gates. Metadata equality
does not prove payload integrity or protect paths from GC; Nix must validate the
downloaded NARs and signatures. Preserve every old artifact and storage tuple.

The [restoration receipt](/tmp/2026-10-09-evaluate-confctl-rewrite-language-v19b-image-tool-restoration-validation.json)
records the completed copy of all eight missing objects without builds. The
[post-copy local record](/tmp/2026-10-09-evaluate-confctl-rewrite-language-v19b-image-tool-after-copy-local.stdout)
comes from `nix path-info --store daemon --offline --recursive --json --json-format
1 <four accepted output roots>`: all 35 nodes are nonnull and match the remote
hashes/sizes/references/derivers. The two additional Bash outputs were already
proved locally in the six-root inventory. Architect checked the six stage
stdout/stderr hashes and all 35 identity comparisons; lead also checked the four
fresh indirect roots. Each root used `nix-store --add-root <new-session-root>
--indirect --realise <exact-present-output>` only after closure presence was
proved. This did not authorize a missing-path realization. No `.drv` closure or
source/build tree was restored.

Replan the literal archive derivation
`/nix/store/74v95jv4rny08l9ja4yswq1manfs0gwm-confctl-real-local.tar.gz.drv`
offline with the existing no-substitution constraints, retaining the distinct
`v19b-restored-{seed-metadata,image}-dry-plan` captures. Earlier edge analysis predicted
24 remaining local derivations, conditional on valid prerequisite closures:
seven seed/metadata outputs, nine corrected image assembly outputs, and eight
retained helpers/base outputs (buildEnv, `builder.pl`, shell-wrapper hook, two
pythoncheck outputs, two stream outputs and base JSON). This count is a prediction,
not build authorization. Lead must inspect the complete actual plan and accept
its exact set before realization; fewer already-cached outputs are harmless.
Any compiler, bootstrap, kernel, standard package or measured-client rebuild
remains a refusal. No source change or review rerun follows from this cache
restoration. Original clients, all 41 references, source identities, topology,
launcher and runtime flags remain fixed. Architect performed only record reads
and documentation checks; lead owns recovery, replan and later image acceptance.

### v19b retention gap after the first recovery

The restored image plan was refused: it contains 821 derivations, including
bootstrap/compiler packages; the separate seven-output seed/metadata plan is
unchanged. Its full stderr is
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-v19b-restored-image-dry-plan.stderr`,
SHA256 `334c6e0547f971eeeb625fde1b7cd3dbfb23deb9e9400761255059a86a1fad1e`.
This supersedes the conditional 24-derivation prediction as a readiness signal.
The earlier 285-node registration proof and completed four-tool copy remain valid
evidence of those capture times.

Lead subsequently found three previously registered outputs physically absent;
architect confirmed those exact paths were absent during diagnosis:

| Disappeared output | Exact dependency at the small helper/image boundary |
| --- | --- |
| `/nix/store/2s2m00j06mm5b9fq31l56y485nn7f2r7-lndir-1.0.5` | Customisation layer selects `lndir.out` |
| `/nix/store/lxkd0yqv023q7iqmjfqib6n2px01r420-make-binary-wrapper-hook` | Both `01an...pythoncheck.sh` and `v0y...stream` select the hook's `out` |
| `/nix/store/3baixpm89fakmqprw68yjyg3v9n3pjyr-die-hook` | Both wrapper hooks select `die-hook.out` |

At this boundary, regular Bash selects only `out`; it remains present. The
downstream Bash.dev/compiler chain is consistent with an attempted rebuild of
the missing standard lndir package. Do not restore that build tree. The captures
prove a retention gap, without identifying which process removed the paths.
No actor shutdown, GC-policy change or cleanup is authorized.

Lead selected a query-only official-cache check for the exact lndir output above.
Compare it with the retained local NAR hash
`sha256-eCaSHomB4nQLUskjyBuFfCRB16v5ZP2c13eAWQbBRiI=`, size 24,496, sole reference
`/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67`, and deriver
`/nix/store/syra8df61sh49wadg76ndkzl0l1jn78v-lndir-1.0.5.drv`. Any copy requires
lead acceptance of exact signed closure metadata, current local differences and
the existing capacity gate. Retain that output immediately after accepted recovery.

The two missing hooks can instead be proposed as bounded local script assembly:
their commands copy/substitute existing scripts and record dependencies. The
binary-wrapper hook also embeds the existing
`/nix/store/cnggn0p188nfvys53iqsavf2agpykdh2-gcc-wrapper-15.2.0` output, already
present in the earlier 285-node proof. Its existing reference closure must be
retained; this does not authorize copying or building a compiler/toolchain.
Both hooks' literal source files were present at diagnosis.

Before another replan, retain the exact 28 selected roots recorded in
`v19b-image-tool-local-selected-closure.status.json`'s argv, except the missing
binary-wrapper output, which remains a proposed local build. Root restored lndir
and every surviving selected output under fresh session-owned names. Add the
existing Dash and gcc-wrapper outputs as explicit roots; preserve the four
already-rooted recovered tools. Check each present closure before rooting, then
verify all root targets and recursive registration together. A new disappearance
stops this step; do not let a present-only root command realize a missing path.
This retains the selected prerequisites without adopting unrelated store roots.

With exact lndir restored and those closures retained, static edge analysis
predicts the previous 24 outputs plus `die-hook` and `make-binary-wrapper-hook`,
or 26 local derivations. This is still conditional, not an accepted build plan.
Lead must inspect a fresh complete offline plan, including its exact output sets,
before authorizing any realization. Cache recovery of either hook could reduce
that set but is not required or authorized here. No standard-package build,
measured-client change, application edit or new review lane follows from this
diagnosis. Keep all earlier evidence and refusal records.

## Accepted implementation brief: first measurement and characterization package

The user authorized a Ruby baseline plus bounded Go prototype, prioritizing
interactive latency and an evidence-led recommendation without a numeric rewrite
cutoff. Preserve existing builtin behavior; reimplement the two site workflows
without preserving their Ruby source/API. Assess rewrite value before committing
to deployment functionality. No production endpoints, fleet updates or merges.

Ownership: architect0 owns this brief and docs/compatibility/ in the session
confctl worktree; implementer0 owns harness, experimental Go executable/SDK,
fixtures and packaging. Lead owns coordination, review/verification scheduling
and commits. Do not commit while shared-worktree hook setup or concurrent edits
are unresolved. Consequential deviations go through the lead.

### Files and deliverables

- docs/compatibility/README.md: scope, evidence vocabulary, inventory index and
  coverage matrix. commands.md: all builtin/parser contracts. interfaces.md:
  persisted state, Nix, process/SSH, UI, gen-data and site workflow contracts.
  Each contract names pinned source locations and fixture ids, marking absent
  runtime evidence explicitly. Do not copy a manpage and call it characterization.
- tests/compat/: implementation-independent JSON case schema, immutable expected
  Ruby observations, source/fixture provenance, normalization rules and a Go
  differential driver. Each case declares argv, controlled environment/stdin/TTY,
  initial filesystem/process responses and expected observables. Test assets
  contain synthetic data and no production authentication material.
- experiments/confctl-go/: separately named confctl-go-prototype executable,
  minimal service protocol/Go SDK and both migrated site handlers. The location
  isolates exploratory code from bin/confctl and shipped Ruby lib/. The executable
  must not replace the normal package or configuration's tool selection.
- tests/compat/package.nix: package derivation for immutable baseline and fixture
  tools; experimental derivation follows implementer layout but keeps outputs
  explicit. Benchmark outputs include machine-readable samples, environment
  manifest, provenance and comparison summary. Lead links curated evidence under
  this session; raw bulk traces remain outside Git, with paths/checksums recorded.

Pinned oracle: confctl cc40679d267165aecfa569128438bb55fe910268; site behavior
source: vpsfree-cz-configuration ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5.
Keep the oracle source/package immutable. Expectations are observations plus
reviewed source facts, never regenerated from the Go candidate. Changes to a
golden require explanation, provenance and lead acceptance.

### Prototype surface and invariants

Implement help, ls and **status --generation none only**, with their existing
flags/filtering/output semantics. Plain status currently builds; other generation
modes and all other execution paths are unavailable and must fail clearly before
Nix, SSH or filesystem side effects. Help may render the frozen full command
inventory while marking unavailable handlers. Existing-generation Ruby timings
are separate baseline measurements, not a reason to implement native generations.

Use the same Nix output contracts and OpenSSH executable semantics. Preserve
name→key→pattern precedence, Ruby fnmatch/brace behavior, metadata/custom attributes,
ordered output, all status input-role states and old-node missing metadata.
Status currently creates machines.length workers; do not substitute the
deployment status-check limit of five or the proposed extension limit of sixteen.
Preserve PWD and existing defaults. No automatic retries, new output limits,
timeouts, worker caps or caching policy enter parity runs without explicit
acceptance. Optimizations must preserve behavior and have separate evidence.

Implement only the extension-system.md service subset needed for the two known
handlers. Keep dedicated IPC separate from UI streams, version negotiation,
ordered machine snapshots, selection/settings, literal-argv SSH, prompts/tables
and Nix literal formatting. The transport/version boundary is experimental.
The proposal's 60-second/600-second deadlines, 16-worker cap, registry refusal,
new locks and output limits are not accepted parity defaults. Test such policies
in separately labelled cases if useful; do not silently apply them to a comparison.

Exercise rediscover.after-write and deploy.prepare through the harness, not a
native deployment implementation. Rediscover also occurs inside add/rename.
Preparation precedes both build and generation lookup, including copy-only.
Preserve kernel-file visibility to impure evaluation; manual runtime update
includes carried machines' own targets and permits an empty selection, while
the deploy handler excludes carried machines. Preserve missing/corrupt JSON
distinction, unselected keys, failure deletion, first-three-version-components
and successful completion after handled host failures. Explicitly distinguish
new effective-action payload from the old opts[:action] discrepancy.

### Differential harness and evidence tiers

Tier 1: source-derived contracts and existing unit-test intent (not runtime proof).
Tier 2: black-box process-boundary characterization with fixture tools. Construct
it from the unchanged original nix/package.nix function, shallow-overriding only
pkgs.git, pkgs.openssh and pkgs.nix while keeping the same source/Ruby/gem inputs.
The original wrapper prepends these paths; an outer PATH override is insufficient.
Fixture Nix tools include nix, nix-copy-closure, nix-env, nix-collect-garbage and
nix-shell. Do not time heavyweight Ruby monkey patches as a process baseline.
Gen-data can have test-only API adapter fixtures, explicitly labelled that tier.

Fixtures log literal argv, controlled env, stdin, CWD, start/end/exit/signal and
file/symlink changes. Dispatch by semantic tool/host/argv/occurrence keys, not
a global FIFO, because parallel ordering is nondeterministic. Keep raw events;
assert per-host/phase causal constraints and exact deterministic CLI ordering.
Normalizers are an explicit field-level allowlist for case roots/PIDs/times and
known durations. Do not erase statuses, signals, mutations, ordering or path-hash
invariants. Reject unexpected subprocesses/requests and preserve failing evidence.

Tier 3: standard original package plus real local Nix/disposable SSH and Git,
validating fixture assumptions and end-to-end behavior. Use isolated HOME/cache,
configuration, Git identity and nonproduction keys; no inherited SSH agent or API
credentials. PATH fakes are not containment: localhost interactive_shell uses an
absolute root shell path. Such cases require a disposable VM/adequate sandbox.
No broad GC-root cleanup; generation/GC effects are fixture-only until isolated
system verification. Full native deploy/remote-helper changes are excluded.

The bounded concrete tier-3 recipe is [real-local-tier.md](real-local-tier.md):
one rootless disposable container runs the measurement driver, real local Nix
and real OpenSSH on private loopback. It never mounts the host Nix store/daemon
or operator home. The watcher proved private-path rootless Podman initialization
and user-namespace mappings (probe L5x19j, exit0). Lead subsequently supplied v5
image construction/loading evidence; successful isolated workload execution is
still a separate gate.
The recipe distinguishes real cluster/module evaluation from a small explicitly
named no-op build attribute and from full OS build/deployment evidence.

**Capacity revision, direction accepted 2026-10-10:** retain the v5 image and use
one new session-owned private loaded-image tuple for serial fresh containers.
The observed import consumed about24GB despite a286MB archive; four independent
imports plus writable state/artifacts cannot be budgeted from archive size.
The failed AVa9kJ root stays untouched. The concrete brief in
[real-local-tier.md](real-local-tier.md#accepted-capacity-direction-and-bounded-launcher-brief-2026-10-10)
defines `run.sh init IMAGE_TAR IMAGE_ID CAPACITY_JSON` and
`run.sh run STORAGE_ROOT RUN_JSON CAPACITY_JSON`: no arbitrary existing-store
adoption, fixed graphroot/runroot/runtime/tmp tuple, ready-only ownership manifest,
one image load, exact image inspection every run and exclusive serial use. Every
container has new evidence, keys, HOME/configuration and writable local-store
state; isolation flags and workload semantics stay unchanged. Disk/inode gates
use current available capacity, a justified import/run budget, retained-artifact
growth and explicit reserve. Lead accepted 48GiB/26,000,000-inode budgets with
20GiB/5,000,000-inode reserves for the first import and bounded N1 calibration.
The inode budget conservatively exceeds twice the entire filesystem's reported
used-inode count containing the retained import; it is not a reservation or a
proof of temporary peak usage. Recheck capacity and serialize import/calibration
against other measurements. Large-cell budgets still require observed growth
evidence. Implementer changed launcher/tests/README only for this revision. The affected general,
risk/compatibility, architecture and scope/proportionality review ran at
`4c6e67d`. Lead closed its two direct remediations at `4773f6a` under step 9
after focused checks; the assessed interface, state schema and isolation
boundary did not expand. Real import/calibration and two serial container runs
remain separate acceptance gates. No cleanup or lifecycle change is added.

### Historical early characterization checkpoint

Before the accepted 41 references, 35 executable fixture definitions existed; the corrected
Ruby capture attempt retained 27 raw records and 26 normalized views under
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-observations-v2/`. No reference
goldens or differential acceptance follows from those counts. Eight site cases
were blocked by the invocation's wrong source-directory date; the invalid-managed
case failed an incorrect expected Nix causal constraint after Ruby rejected the
option before any calls. Keep these harness/input failures distinct from Ruby
behavior. The captured carried-check case omitted required health-check output
fields and raised; its now-corrected fixture needs new evidence, not that failure
as an expected valid-inventory result. Source inventory still covers 29 leaves;
runtime coverage does not. The repository fixture index maps implemented cases
to required families and records the provenance/promotion rules.

At that checkpoint, provisional captures showed version-unknown failure,
ignored option-like trailing arguments in `ls`, false/nil table cells rendered
`-`, Ruby collection formatting,
repeated blank confirmation and successful partial/offline status completion.
Retain exact case/source/package hashes and raw streams before promoting these
to O; fixture edits invalidate reuse of a prior case's evidence. Optional removal
of redundant Ruby settings evaluation remains contingent on material diagnostic
traces and a separately labelled comparator, not added application scope.

### Measurement protocol and decision

Measure installed-process startup/help, ls, query-only status and extension
invocation separately from shell activation. Use 1/10/100/1000-machine synthetic
fixtures, then representative real-local-Nix/isolated-SSH workloads. Characterize
Ruby cached no-op build and existing-generation status separately to expose
external cost; these are not prototype features. Distinguish empty/script-loaded
Ruby configurations from registered native extensions in reports.

The bounded [shell-measurement.md](shell-measurement.md) proposal compares cached
re-entry of the unchanged default developer shell with the additive experimental
shell, separately from CLI timings. Its private complete-gem/closure/offline
preparation gate remains unverified. Replay is complete, but no accepted receipt
pair establishes the exact frozen `4c6e67d` flake/Nix/settings mapping to both
modified environment output sets and selected Bash outputs. The recorded
experimental PATH capture does not supply that proof. Execution remains blocked;
the host-shell experiment must not compete with active real-tier measurements.
It does not measure first bootstrap or establish a Ruby-free default/config shell.

Pin source/lock/toolchain/Nix/SSH versions, package paths, fixture hashes, host
CPU/OS/resources, environment, concurrency and target state. Collect at least
30 randomized paired warm samples per cell in each of two independent sessions.
Record warmup policy and all failures. Fresh-home/application-cache cases are
separate from warm measurements and must not be labelled cold OS-page-cache
measurements. Profile/trace separately from uninstrumented timing; use identical
fixture machinery where comparing fixture timings, report its overhead, and
do not substitute these for real-package end-to-end evidence.

Report absolute distributions (median/p95 with uncertainty), wall/CPU/RSS,
subprocess counts and critical-path phases. Explain overlap rather than summing
concurrent child times. For local removable fraction f and local speedup s, the
unchanged-external-work bound is 1/((1-f)+f/s), at most 1/(1-f). Do not invent f.
Only add a bounded Ruby optimization comparator if measurements identify useful
redundant evaluation. No fixed numeric rewrite cutoff: recommend using practical
interactive gain, maintenance/migration cost, alternatives and Ruby-free tooling
value, keeping those rationales separate.

### Acceptance, checks and recovery

Quick acceptance: all builtins have precise source-linked catalogue entries;
fixture schema/provenance and normalization tests pass; implemented native paths
have zero unexplained differential mismatches; unsupported paths fail before
effects; ordering, SSH quoting, state/error behavior and extension cases pass;
no production or unexpected tool access. Catalogue gaps remain marked unverified.
Run appropriate existing RSpec/lint and Go/unit/race/static checks in declared
Nix environments. Catalogue documentation is part of the substantive deliverable.

Commit intended deliverables after hook setup and quick checks, then independent
final review before long integration/measurement runs. Long or uncertain checks
are launched/monitored by the fresh verification watcher. Stop unexpected local
kernel builds under workspace policy. Finish with reproducible evidence and an
honest recommendation; prototype parity is not full replacement readiness.

No production selection, schemas, GC-root format, remote protocols or package
defaults change in this package. Recovery is selecting the unchanged normal
confctl package and discarding only disposable test state; do not remove session
resources or alter lifecycle. No feature integration is authorized.

## Earlier research proposal (reference only)

The following records the source-only proposal made before implementation and
measurements. Its statements about absent measurements and future work describe
that checkpoint; the accepted brief and current evidence above control this package.

## Recommendation and scope

Prefer **Go for the confctl CLI and orchestration core**, with Nix continuing to
evaluate and build configurations and OpenSSH continuing to provide transport.
Keep extension commands and hooks outside the core behind a versioned executable
interface. Port the two vpsFree configuration extensions to a small site-owned Go
executable. Replace Overcommit with Nix-pinned Lefthook and make the normal
confctl/configuration development shell independent of Ruby and Bundler.

This recommendation prioritizes maintaining subprocess orchestration, typed
configuration data, cancellation and familiar operational tooling. It is an
engineering judgment, not a measured finding that Go is faster than Rust or
that a rewrite will make Nix builds materially faster. Rust remains a credible
choice if maintainers prefer it or a representative prototype establishes a
memory/CPU requirement that favors it.

The user explicitly accepts breaking the existing Ruby script/API interface.
Preserve the ability to implement site commands and hooks through the proposed
[v1 extension system](extension-system.md), not through a Ruby facade, runtime
or fallback. Reimplement both site scripts as Go extensions. Existing Ruby
scripts are never executed by the replacement; migration diagnostics identify
the removed interface. The normal shell has no Ruby/Bundler dependency.

Initial proof of concept: native ls/status, executable extension discovery and
both site behaviors under fixtures, plus a Ruby-free default shell/hook-runner
proof. Native deployment follows CLI, state, hook and transport parity gates.
Performance work in the existing Ruby implementation is an alternative to a
rewrite and provides a useful comparison baseline.

Affected owners are confctl and vpsfree-cz-configuration. Application edits would
belong to implementers after the lead accepts a bounded implementation brief.
No vpsAdmin API redesign, Terraform change, database migration, Nix evaluator
rewrite, SSH protocol rewrite or simultaneous fleet migration is proposed.
Node-side Ruby helpers and Ruby service code remain separate concerns.

## Evidence and current architecture

The lead supplied read-only source snapshots at these revisions:

- confctl: cc40679d267165aecfa569128438bb55fe910268, referred to below as C.
- vpsfree-cz-configuration: ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5,
  referred to below as V.

Snapshots are under /tmp/2026-10-09-evaluate-confctl-rewrite-language-source/.
They contain no .git directory; revision provenance is supplied by the lead.
All path/line references below refer to these snapshots, not a moving branch.
The workspace procedures, both repository AGENTS.md files and relevant README,
flake-input, carrier and generation/upgrade documentation were consulted.

| Area | Observed source and implication |
| --- | --- |
| Entrypoint and loading | C bin/confctl:1–4 loads ConfCtl and its CLI. C lib/confctl.rb:36–43 eagerly loads Ruby components and cluster scripts. C lib/confctl/user_scripts.rb:3–28 loads every regular top-level file from scripts, without a .rb suffix filter or explicit sort, instantiates registered classes and installs hooks. Loading scripts can itself have arbitrary side effects. [Source][loader] |
| CLI surface | C lib/confctl/cli/app.rb:25–534 defines init, add, rename, rediscover; inputs ls/update/set and channel/machine variants; ls/build/deploy/health-check/status/changelog/diff/test-connection/ssh/cssh; generation ls/rm/rotate; collect-garbage; gen-data vpsadmin all/containers/network. Preserve commands, aliases, flags, defaults, argument ordering, confirmations, output and failure behavior. setup_cli receives the actual GLI app at :536–538. [Source][cli] |
| Selection and presentation | C lib/confctl/cli/command.rb:35–42 exposes gopts/opts/args; :173–228 selects exact name, then Nix key, then pattern, with attribute/tag/managed filters. C lib/confctl/pattern.rb:5–6 uses File.fnmatch? with FNM_EXTGLOB. C cli/attr_filters.rb:20–37 compares Ruby string conversions; tag_filters.rb:11–26 implements required and caret-negated tags. cli/output_formatter.rb and ui.rb define tables, color and TTY behavior. [Source][selection] |
| Nix boundary | C lib/confctl/nix.rb:27–57 evaluates settings and builds machinesJson; :104–181 builds toplevel/autoRollback outputs and records generations. C nix/flake/mk-confctl-outputs.nix:180–224 derives machine keys; :508–523 exposes settings/channels/machines/buildPlan/inputs/inputsInfo/build/toplevel. Keep these Nix outputs as the initial data interface. [Source][nixoutputs] |
| Parallel external work | C lib/confctl/parallel_executor.rb:5–39 uses a queue and Ruby threads. C cli/cluster.rb:402–415 queries deployment status with up to five workers; :569–643 bounds copies by max-concurrent-copy, default five in cli/app.rb:235–237. Copies are interleaved across carriers at cluster.rb:645–674. Concurrency already exists. [Source][parallel] |
| Processes and SSH | C lib/confctl/machine_control.rb:157–183 runs local argv directly, remote argv through Shellwords.join and OpenSSH, with root, configured port and CONFCTL_SSH_CONFIG. C nix_copy.rb:24–45 calls nix-copy-closure and extends NIX_SSHOPTS for a nondefault port. These two SSH configuration paths differ; do not silently unify them as part of a rewrite. [Source][transport] |
| Deployment | C cli/cluster.rb:46–92 validates switch/boot/test/dry-activate, confirms, runs the deploy hook, builds/selects generations, filters already-current targets, then copies/activates. :418–426 distinguishes runtime/profile matching. :436–527 preserves bulk versus one-by-one flow and health checks; :699–728 distinguishes standalone from carried deployment. [Source][deploy] |
| Remote compatibility | C lib/confctl/nix.rb:208–284 invokes switch-to-configuration, auto-rollback helper, nix-env profiles and carrier-env. C libexec/auto-rollback.rb:27–64 uses switching/switched/confirmed in a check file and reactivates the previous system on timeout. Auto-rollback connectivity confirmation occurs before the CLI's later health-check loop; do not imply existing automatic rollback is triggered by all failed health checks. [Source][activation] |
| Local state | C conf_dir.rb:32–67 anchors to realpath(CWD), uses .confctl/{generations,logs}, and hashes the root path. C generation/build.rb:51–115 stores explicit flakes mode, ISO date, toplevel, auto_rollback, inputs and inputs_info, alongside store symlinks. gcroot.rb:9–27 uses per-user confctl-<short-path-hash> roots. The README's stateless label does not mean there is no persistent state. [Source][generation] |
| Input updates | C inputs/updater.rb:11–38 updates flake.lock and optionally commits it; setter.rb:14–61 and :135–160 resolve pinned revisions through Nix, preserve original metadata and replace the lock through a temporary file. Input operations, Git commit messages, hooks and editor/auth interactions require their own parity checks. [Source][setter] |
| Ruby beyond extensions | C cli/gen_data.rb:1–2, :70–101 uses vpsfree-client and interactive token/auth parameter prompts. C nix/modules/confctl/carrier and kexec-netboot contain Ruby helpers. A compiled workstation CLI does not imply those protocols or helper languages change. [Source][gendata] |

The two top-level V scripts total 155 lines at this revision (26 and 129).
This bounds the known site migration; it does not bound the public extension
ecosystem or establish that other configurations have no Ruby API consumers.

| Site behavior | Existing contract and migration requirement |
| --- | --- |
| Discover netbootable | V scripts/discover_netbootable.rb:7–22 subscribes to configuration_rediscover, creates MachineList, keeps netboot.enable and excludes carried machines, then writes cluster/netbootable.nix using NixFormat. C cli/configuration.rb:93–108 calls this hook after writing cluster/cluster.nix. The native hook needs a newly evaluated inventory after rediscovery. Preserve output contents and file location. [Source][discover] |
| Runtime-kernel hook | V scripts/runtime_kernels.rb:7–21 subscribes to cluster_deploy and selects vpsadminos machines excluding carried machines. It runs before build, including when a generation is selected or copy-only is requested under current control flow; do not recast it as an after-deploy hook. [Source][runtime] |
| Runtime-kernel command | V scripts/runtime_kernels.rb:24–61 defines runtime-kernels update, show-trace, attr/tag filters and yes; subclasses Cli::Cluster and uses require_args!, select_machines, confirmation and list formatting. Unlike its hook, the explicit command filters only by spin and does not itself exclude carried machines. Characterize this difference; any correction is a separate behavior decision. [Source][runtime] |
| Runtime-kernel state | V scripts/runtime_kernels.rb:64–126 concurrently calls MachineControl.execute('uname', '-r'), takes the first three dot-separated components, preserves unselected entries, deletes entries for queried failures, and saves configs/node/kernels.json. Missing file becomes an empty map; corrupt JSON is not silently discarded. TTY::Command::ExitError and result.out are concrete API dependencies. [Source][runtime] |
| Effect on builds | V configs/node/kernels.nix:21–48 reads ignored kernels.json from the live checkout via PWD under impure evaluation; manual runtime overrides take priority. V configs/node/base.nix:24–35 uses this for boot.kernelVersion, while pxe-only.nix uses the boot mapping. V flake.nix:155–161 enables impureEval. Losing PWD, caching across the hook or moving it after build changes the built configuration. [Source][kernels] |

An existing discrepancy must remain visible: C cli/cluster.rb:48 computes the
positional action, but :71 sends opts[:action] in the hook payload. The two site
scripts ignore that field. V1 deliberately sends the effective positional action
(default switch). This corrects the old payload; Ruby hook payload compatibility
is not a goal. The standalone kernel command's carried-machine inclusion and
own-target execution are retained, while the deploy hook excludes carried hosts.

## Go versus Rust

| Concern | Go | Rust | Evaluation for confctl |
| --- | --- | --- | --- |
| Subprocess orchestration | Standard os/exec, goroutines and synchronization support a bounded worker design. Cancellation still needs explicit child/process-group policy. | std::process, threads and channels support the same design; asynchronous runtimes are optional. Child cancellation also needs explicit design. | Both fit. Prefer retaining external Nix and OpenSSH over embedding their implementations. |
| State and error modeling | Structs and explicit errors can express host outcomes; state transitions need disciplined design and tests. | Enums, Result and ownership can encode more invalid states and sharing mistakes at compile time. | Rust has a real strength here, but neither language proves deploy/rollback semantics. |
| Memory and CPU | Garbage-collected; runtime overhead and allocation behavior need measurement. | Ownership avoids a tracing garbage collector and gives control over allocations. | No evidence currently makes GC or CPU the dominant cost for this tool. Rust's advantage matters more if a prototype reveals such a constraint. |
| Maintenance | A relatively direct mapping from subprocess calls, maps and small services is likely easier to maintain here. Existing Go projects in the workspace provide a plausible fit, not proof of contributor skill. | Stronger compile-time constraints can pay off, but ownership/concurrency decisions add migration work. Team experience can reverse the preference. | Prefer Go provisionally; assess a real maintenance task rather than language familiarity assumptions alone. |
| Distribution | Native CLI, packaged tools and data; remaining Ruby service tests use isolated checks. | Same achievable end state. | Neither is literally dependency-free: Nix, SSH, Git, assets and optional extensions remain. |
| Existing Ruby scripts | Reimplement against the new extension API. | Reimplement against the same process API. | Ruby inheritance, GLI customization and monkey-patching are intentionally unsupported. |

Primary language references checked on 2026-10-09: [Go's language guidance][go],
[os/exec][goexec], [Rust ownership][rustownership] and
[std::process::Command][rustcommand]. The maintenance preference and expected
workload fit are inferences from this source review. No comparative runtime,
RSS, compile-time or startup benchmarks were run.

A plain replacement of Ruby's pattern matcher with Go filepath.Match would be
incompatible: Go's matcher treats separators specially and does not provide
Ruby's brace alternatives in FNM_EXTGLOB. Preserve the current Ruby semantics,
including slash-spanning wildcards, braces, escaping, dotfiles and malformed
patterns, through characterization tests and a deliberate matcher.
See [Go filepath.Match][gomatch] and [Ruby File.fnmatch][rubymatch].

## Proposed component and extension boundaries

Use a native CLI layer, typed core operations, Nix adapter, OpenSSH/process
adapter, generation store and extension supervisor. Keep command rendering out
of core operations. Operations return structured per-machine outcomes; CLI
rendering retains established human behavior. Preserve unknown site metadata
inside a JSON object alongside typed fields; do not drop custom cluster options
when decoding a struct. Keep name, Nix key, cluster name, carrier, alias and
profile identities distinct.

These are proposed responsibilities, not frozen package names. Likely new Go
locations are cmd/confctl, internal/{cli,cluster,nix,transport,generation} and a
small public extension protocol/SDK. Keep the stable protocol documented in
confctl; site programs and their manifest belong in V. Existing Nix evaluation
and remote helper contracts remain; shell packaging gains a static extension
registry built together with the site executables.

[extension-system.md](extension-system.md) is the authoritative v1 proposal:
Nix-built executables, a single pinned registry, declarative CLI metadata and
two explicit hook stages. JSON messages use dedicated inherited descriptors,
while stdin/stdout/stderr retain terminal behavior. An invocation-scoped service
channel provides inventory/selection/settings, SSH execution, prompts/tables
and safe Nix literal serialization without a daemon or recursive CLI spawning.
The new protocol replaces shared Ruby objects and return-value chaining.

Site policy stays in the site Go executable: netboot filtering, kernel-version
truncation, generated paths and per-host failure cleanup. CLI and hook handlers
share core services through the public SDK, never internal Go imports. The
proposal defines cache barriers, ordering, host versus protocol failures,
cancellation limits and sample implementations. V1 intentionally has no general
object RPC, embedded interpreter, native Go plugin loading or build/deploy RPC.
User extensions remain trusted operator code; process separation is not a
sandbox. Existing Ruby extensions must be ported before switching that
configuration to the new CLI. Ordinary rollback can restore the previous tool
and configuration revision; the new product does not bundle or dispatch to it.

## Ruby-free shell and Overcommit replacement

Recommend [Lefthook][lefthook] pinned through Nix as the hook runner. Its
[upstream project][lefthookrepo] is implemented in Go and provides a standalone
binary. Its install command creates Git hook scripts that call the runner; no
Ruby environment is required merely to install or execute that runner.
This is a proposed replacement, not an installed or tested one in this session.

Both C .overcommit.yml:1–8 and V .overcommit.yml:1–10 enable Nixfmt and RuboCop
and disable CapitalizedSubject. Both .git-hooks/pre_commit/nixfmt.rb:3–10 run
nixfmt --check on applicable Nix files. Preserve check behavior, not automatic
format-and-restage behavior; retain the disabled subject rule. Use safe filename
passing and characterize staged/partially staged files, deleted paths, spaces,
renames, failures and hooks launched from outside an interactive dev shell.

These explicit entries are not the complete effective hook set. Both lockfiles
pin Overcommit 0.73.0; its exact inherited defaults have not been inspected in
this investigation. Before implementing the replacement, inventory that pinned
version's merged configuration, including any inherited author-identity,
commit-message, conflict-marker, case-conflict and broken-link checks. Decide
which checks remain and map each intentionally, including generated confctl
commit-message exceptions. Lefthook replaces the runner, not the check policy.
New Go checks should cover formatting, vet and appropriate tests; remaining
Ruby checks continue through isolated Nix environments.

The removal boundary includes more than the hook manager:

- C nix/package.nix:10–30 currently wraps Ruby and a Bundler environment; replace
  it with the native CLI and assets. C nix/flake/mk-confctl-devshell.nix:9–75
  currently bootstraps Ruby, Bundler and binstubs; replace normal development
  tooling with Go and retain only isolated checks for remaining Ruby helpers.
- C nix/flake/mk-config-devshell.nix:20–24, :31–60, :67–81, :147–152 implements
  tools/bundled-confctl modes that install gems and expose Ruby. The V default
  flake.nix:82–90 and :164–171 selects tools mode, overrides Ruby to 3.4 and adds
  bundix/bundler-audit. The new default must use the native package, site Go
  extension, Nix formatter and Lefthook without Bundler bootstrap.
- V Gemfile:3–18 and Rakefile:3–8 also support remaining Ruby API hooks/mail
  parsers and RSpec tests, not only confctl extensions. Keep that service/test
  tooling in an explicitly selected Ruby dev shell or isolated Nix check.
  Ruby-file lint may invoke that isolated check when applicable; ordinary Nix,
  lockfile and Go commits must not initialize a Ruby environment. Do not silently
  remove RuboCop coverage for remaining Ruby files.
- V .github/workflows/daily-update.yml:27–30 installs/signs Overcommit;
  :78–157 updates the root bundle, signs again, runs RSpec/RuboCop/audit and
  regenerates service-package Bundix metadata. Separate native input-update/hook
  steps from explicit Ruby dependency/test steps; replace signing/install calls
  and preserve the service-package update jobs. A hook-runner replacement alone
  does not make this workflow Ruby-free. [Source][dailyupdate]

Generated docs and gen-data must also be accounted for before declaring the
whole CLI Ruby-free. The full-surface native target must port gen-data's vpsAdmin
authentication, prompts and output behavior or provide another compiled
implementation; no Ruby dispatch path is proposed. Building existing Ruby services or node helpers can still depend
on Ruby inside their Nix derivations; that does not require a Ruby environment in
the operator's default shell and is outside this workstation migration.

In eventual implementation, update both repository guidance, README/dev-shell
instructions, hook configuration and CI entry points together. Install hooks
only in authorized checkouts and preserve unrelated user hooks. No hook install
or removal is performed as part of this investigation.

## Compatibility invariants, deployment and recovery

| Contract | Required boundary |
| --- | --- |
| CLI | Preserve command names/options/defaults, option placement, negative switches, exact/name/key/pattern matching, attr/tag behavior, confirmation/yes, TTY/non-TTY streams, color/pager controls, SSH stdin modes and exit behavior. Do not replace familiar text with JSON by default; add opt-in machine output for extension consumers. Characterize GLI errors rather than assume a new parser matches them. |
| State | Initially write the existing flakes generation schema, symlink layout, dates, current-link convention and path-derived GC-root names. Read both inputs_info and accepted inputsInfo spelling. Retain supported record readability in both directions for previous-release recovery; this does not preserve the Ruby extension API. Excluded/corrupt/legacy-swpins records and roots remain untouched. Preserve ambiguous numeric/current selection refusals in generation/build_list.rb:22–88 and existing build_modes_spec.rb. |
| Files and ownership | Maintain configs/node/kernels.json and cluster/netbootable.nix semantics. Atomic replacement can improve robustness if behavior is characterized. Do not introduce an incompatible state schema, silently move roots or garbage-collect excluded records. Sequential old/new use is required; simultaneous mutation by old/new clients is not newly promised. A new-only lock cannot coordinate an unchanged old writer. |
| Nix | Preserve flake outputs, module options, channels/overrides, raw-source/follows/path-input behavior, custom metadata and generated machine keys. Build/eval cannot update or write flake.lock. Preserve impureEval/legacyNixPath options and Nix-version fallback behavior. Retain PWD and invalidate data after impure hooks. No cross-invocation cache keyed only by Git revision/flake.lock. |
| Transport | Preserve OpenSSH configuration/agent/known-host behavior through the existing executable, localhost argv handling, remote quoting, ports, NIX_SSHOPTS, stdin and streaming. Bound external processes and test cancellation. Do not weaken host verification or infer command success from a missing error line. |
| Deploy safety | Preserve confirmation, pre-build hooks, copies before activation, copy-only, one-by-one, skip-current rules, standalone/carrier profiles, rollback handshake, reboot wait and health checks. Preserve per-host partial success and fail clearly; do not suggest a fleet-wide atomic transaction exists. |
| Fleet and protocol | Keep old/new controller compatibility with existing switch-to-configuration, nix-env, carrier-env, auto-rollback and metadata files. Do not change netboot index or kexec protocol in the CLI rewrite. No coordinated update of all running machines is required by this proposed boundary. Replacing those helpers later needs a separate mixed-version plan. |
| Database/API | No database migration or server API change. GenData's existing vpsAdmin client/auth behavior is a client compatibility obligation; generated clients and Terraform contracts otherwise remain unchanged. |

Proposed rollout, not an executed procedure: retain current configuration/tool
revisions and store closures, then opt a development configuration with migrated
extensions into native read-only commands. Ship the site extension registry and
binaries with the configuration change. Do not switch unmigrated configurations.
After parity gates, enable native build/inputs and finally deployment in staging.
Only then change the production operator shell/default tool selection. No fleet
helper update is needed for this sequence.

Recovery means restoring the previous tool release and its compatible
configuration revision, preserving ignored kernels.json, current links and GC
roots. A JSON backup alone does not retain Nix closures. Verify the previous
release can read generations produced by the native client before rollout. If native
work is interrupted, inspect per-host profile/runtime status and logs before
retrying; do not assume a CLI rollback reverts configurations already activated.
Hook failures may leave their own file changes, and input-set operations are not
currently a transaction across all requested inputs. Never replay an interrupted
mutating command automatically under another implementation.

## Performance investigation and acceptance phases

No timing or resource measurements were collected. Source suggests several
independent costs: eager Ruby/gem loading, repeated Nix settings/inventory calls,
Nix evaluation/builds, SSH startup and remote execution, closure transfer, and
terminal rendering. C settings.rb:29–32 creates its own Nix instance; C
nix.rb:19–30 caches settings per instance. MachineList.new extracts through a new
Nix instance at machine_list.rb:114–122. These are opportunities to measure,
not proof that they dominate actual latency.

Measure startup with and without extensions; ls and status at representative
inventory sizes; a cached no-op build; and disposable-VM deployment separately.
Record wall/CPU time, peak RSS, subprocess counts and phase timings, cold versus
warm caches, extension mode, tool/input revisions and concurrency. Compare current
Ruby, Ruby with reduced redundant evaluation and the native prototype using the
same Nix store/network conditions. Report end-to-end gains separately from local
CLI speedups. Avoid a persistent evaluation daemon or global cache until data
justifies its invalidation and operational complexity.

| Phase | Acceptance criteria |
| --- | --- |
| 0: characterize | Inventory all commands, environment inputs, known extensions and supported local formats. Capture isolated CLI/output/exit/process fixtures, especially patterns, hook order and generation safety. Establish performance baselines and agree on a useful target before promising speedup. |
| 1: bounded prototype | Go ls/status matches fixtures; metadata and selection remain intact. The site Go executable reproduces both script behaviors under fake Nix/SSH, including corrupt/missing JSON, failed hosts, carried-machine differences and pre-build invalidation. Help reads the static registry without running extensions or Nix. Removed Ruby scripts receive migration diagnostics. No native deployment yet. |
| 2: workstation tooling | Native default package/shell and Lefthook install/run require no Ruby/Bundler/bootstrap. Nix/Go/lock-only commits run hooks and inputs --commit in a clean shell; Ruby lint/tests remain available through isolated declared checks. Daily-update hook installation and Ruby-specific dependency work use their intended environments. |
| 3: local operations | Init/add/rename/rediscover, inputs, builds, generation reads/writes/retention and GC selections match the established contract. Supported records round-trip old→new→old with all roots intact. No accidental lock changes during eval/build. Legacy-swpins records remain protected; no reintroduction of removed swpins/migrate commands. |
| 4: deployment parity | Disposable VMs pass standalone/carrier/netboot, activation actions, copy-only, skip-current, rollback, reboot, health-check, SSH signal/timeout and partial-failure scenarios with old helpers. Exercise native controller with existing helper generations and verify previous-release recovery against native-produced local records. Staging rollout follows independent implementation review and this verification. |
| 5: native default | Configuration shell, extension behavior, CLI help/ls/status/build/deploy/inputs --commit and hook installation work without Ruby on the operator PATH or in the default tool closure. Full feature parity includes compiled gen-data support. Existing Ruby script source/API compatibility is explicitly excluded. |

## Verification brief for future implementation

Quick checks after each bounded change should cover formatter/linter checks,
native unit tests and process-fixture tests without contacting production. For
Go, include race detection on concurrent state/result collection and cancellation
tests; Rust would instead use its normal tests plus stress/failure cases because
type safety alone does not detect process or ordering mistakes. Preserve
existing Ruby tests as characterization evidence in an isolated Nix environment;
retain checks for Ruby helpers/services that remain outside the CLI rewrite.
Exact future Go build commands depend on the accepted implementation layout.

Existing useful characterization seeds are C spec/confctl/machine_control_spec.rb
(literal local argv, remote quoting, SSH config/port),
spec/generation/build_modes_spec.rb (schema, GC roots and excluded records),
spec/confctl/cli/cluster_skip_current_deploy_spec.rb,
cluster_health_check_spec.rb, cluster_build_inputs_spec.rb, and spec/inputs/*.
Existing coverage is a starting point; add extension timing/loading, GLI parsing,
hook stdout isolation and arbitrary metadata cases. Source search found no
UserScript/Hook coverage in spec or tests at this snapshot.

Long checks should use the existing test-runner and disposable systems:
C tests/all-tests.nix:24–28 lists carrier/deploy, carrier/netboot, deploy/flakes
and auto_rollback; flake.nix:85–107 and :154–169 exposes them. Extend those tests
to run the native controller and verify previous-release recovery. Add process
interruption and record round-trip cases before staging. Do not copy the
CI worker's broad GC-root cleanup into an operator workstation procedure.

All future builds/tests of uncertain duration require the workspace's fresh
verification watcher; quick checks precede committed-deliverable independent
review, then long integration checks. Unexpected local kernel builds must be
stopped and investigated under workspace verification policy. None of these
checks has been run or authorized for execution by this proposal alone.

Outstanding decisions for the lead are the first benchmark target, acceptance
of the concrete extension-system.md proposal, isolated Ruby-check interface and
whether compiled gen-data migration belongs in the initial rewrite or a later
native-parity phase. The v1 proposal resolves effective-action and carried-machine
semantics explicitly; these are proposed choices, not validated implementation.

[loader]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/user_scripts.rb#L3-L28
[cli]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/app.rb#L25-L538
[selection]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/command.rb#L173-L228
[nixoutputs]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L508-L523
[parallel]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/parallel_executor.rb#L5-L39
[transport]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/machine_control.rb#L157-L183
[deploy]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L46-L92
[activation]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix.rb#L208-L284
[generation]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/generation/build.rb#L51-L115
[setter]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/inputs/setter.rb#L14-L61
[gendata]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/gen_data.rb#L70-L101
[discover]: https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5/scripts/discover_netbootable.rb#L7-L22
[runtime]: https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5/scripts/runtime_kernels.rb#L7-L126
[kernels]: https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5/configs/node/kernels.nix#L21-L48
[dailyupdate]: https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5/.github/workflows/daily-update.yml#L27-L157
[go]: https://go.dev/doc/effective_go
[goexec]: https://pkg.go.dev/os/exec
[rustownership]: https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html
[rustcommand]: https://doc.rust-lang.org/std/process/struct.Command.html
[gomatch]: https://pkg.go.dev/path/filepath#Match
[rubymatch]: https://docs.ruby-lang.org/en/master/File.html#method-c-fnmatch
[lefthook]: https://lefthook.dev/
[lefthookrepo]: https://github.com/evilmartians/lefthook
