# R2-C evidence handoff

Owner: implementer0, evidence assembly only. B/implementer5 owns all C source,
tests, diagnosis and fixes; architect0 owns contract clarification. This is
implementation support, **not independent change review**. Lead retains milestone
acceptance, packet completeness and reviewer invocation.

## Final composition packet — normal Go PASS, review pending

This section supersedes the interim status below; historical evidence, REDs and
incident limits remain intact. Prepared from B/I2’s final packets and read-only
current Git/history/docs/pin inventory. No application edit, check rerun or old
per-case log/hash re-audit was performed for this assembly. Lead retains acceptance
and independent-review invocation; this is not a review or readiness verdict.

**Final source:** runtime branch `2026-11-24-codex-unpatched`, published head
`b2fb715d29cfff67f9f2aa4fc6489c892b39397a`, tree
`dd092d0d563233853e816eb0aa7c2c49d286b083`, base
`65544340f94ebb112872743738f84c1a7022b06a`. Local source is clean; SSH publication
and unchanged remote default are accepted I2 evidence. `9b4c0447` is the pre-pin
checkpoint, not the final package. Dependency codex-web is published
`f7b22deccea4dad0bb222dc982e84f905ca3b88a` over
`2547d535eefd4154afef4125ea0fb76e5894a8b6`: current-default successful-delivery
omission and reviewed 0.172 support both remain. Its four feature patches are
range-diff equivalent to the retained 479e series; exact-head CI45615999125
attempt1 succeeded, per lead. Runtime CI45618266165 attempt1 is last reported
in progress; lead owns observation.

**Resulting behavior reported by B:** compatible source readers and public
provider/model/current/watch consumers use strict binding3/manifest6/runtime
authority3 with integer contract3/1/3. Original logical identities remain distinct
from current native roots/members. Collective provider transactions, exact fork
receipts/recovery, naming, captured archive/delete/revive and paired-null unstarted
deletion are enabled through their existing owners. Retained acceptance cannot
silently recapture current targets. Current-lead instruction startup reaches the
managed workspace retry wrapper and SDK under runtime/team ownership; that
instructions-only policy emits no settings/update, so warm-settings mutation is
not proved. Legacy/Pi recovery and current-default delivery behavior remain.

**Changed paths:** 124 files, +24,124/−965 across packaging/pins (`flake.*`,
`nix/codex-*.nix`, `nix/tests/codex-package.nix`, `nix/workspace-portal.nix`,
`portal/go.{mod,sum}`); Ruby owners (`libexec/dev-session`, archive cleanup,
provider/host/binding/session/service helpers); Go command/naming/monitor/recovery
owners; `portal/internal/{codexproviders,monitoroperation,session,teamruntime,web,
workspacecodex}` and their owning tests; four docs, update skill, Ruby tests and
the binding corpus. Exact complete path inventory and final diff are the Git
range `65544340..b2fb715d` (`git diff --name-only` / `git diff`); no separate
inventory artifact is needed. Final dependency commit alone changes
`flake.lock`, `flake.nix`, `nix/workspace-portal.nix`, `portal/go.mod` and
`portal/go.sum` (+9/−21). Nix and Go select the same f7b revision; vendorHash is
`sha256-M3rD0JpVJyBkMiMkC3uwg9DEi7PZBjKB8Rh+3z7c6Ek=`. I2’s accepted actual
FOD rebuild/output proof and pin checks accompany its accepted final packet;
[final-pin-f7b.log](final-pin-f7b.log) retains publication and pin completion.

| Normal affected check | Result / source scope | Log |
| --- | --- | --- |
| `nix develop --command bash -c` with declared Playwright NODE_PATH, inner `go -C portal test -mod=readonly -p 3 -timeout 15m ./internal/codexproviders ./internal/session ./internal/teamruntime ./internal/monitoroperation ./internal/workspacecodex ./internal/web ./cmd/workspace-portal -count=1` | **PASS exit0** at exact published b2fb715d, from B’s explicit terminal report. All seven packages PASS respectively1.191/4.868/16.538/12.594/301.471/560.942/270.468s. Whole-command wall was not separately recorded; package durations are not summed. B reports no source mutation and clean final source/index/diff check. | [r2c-final-pinned-go.log](r2c-final-pinned-go.log) |
| Repository Nix environment, `TMPDIR=/tmp ruby test/workspace_host_test.rb` (no selector) | B reports PASS358 runs/5734 assertions,2 skips at original inputs; not transferred to final head. | [r2c-final-host-complete.log](r2c-final-host-complete.log) |
| Repository Nix environment, `ruby test/dev_session_test.rb --name '/test_(explicit_local_archive_without_tracking\|remove_force_refuses_(unmanaged\|a_symlinked\|a_worktree_from)\|archive_preflights_legacy\|explicit_archive_shutdown_passes\|archive_retirement_\|portal_creation_retry_cannot\|remove_retries_a_failed_tracking\|portal_authorization_is_rechecked\|revive_journal_is_bound\|archive_journal_is_bound\|archive_refuses_an_active\|waiting_archive_rejects\|provider_binding_owning\|codex_lifecycle\|captured_lifecycle\|unstarted\|source_fork)/'` (seed60265) | B reports PASS36/1252 at original inputs; final batch remains separate. | [r2c-final-session-affected.log](r2c-final-session-affected.log) |

B’s final packet also retains normal public CLI/worker two-root composition,
HTTP models/current/cache/package, record-before-pause and owning transaction
controls in `r2c-final-public-worker.log`, `r2c-final-public-models.log`,
`r2c-final-pause.log` and `r2c-final-pause-composition.log`. Earlier broad affected
Go batches remain RED; focused fixes do not make their whole logs pass. Final
exact-head batch above is now terminal PASS; prior REDs remain unchanged.

**Complete base-to-head history:** six distinct final purposes, no obsolete
alternate implementation or repeated intermediate feature pin retained:

1. `d5e88bec1049d014d3ad68325b1f2c51269b91ed` — upstream0.172 packaging.
2. `9b82ab174b21deae9c226772802f91b1f2652bcc` — strict binding codecs.
3. `795406425323be6d1039dda217f8974ffcddc136` — collective transactions.
4. `1a0adfe397c70c4d0d4b98ec8e81d548d6dbe065` — naming compatibility.
5. `9b4c044774d91340f63652dc6d6ad8dfbc741e08` — enabled consumers.
6. `b2fb715d29cfff67f9f2aa4fc6489c892b39397a` — reconciled dependency pin.

Current range-diff of `d15735fa..d7fc6025` against `65544340..9b4c0447`
shows four equal patches; naming removes only superseded dependency pin/lock/
module/sum/vendor changes. The final dependency stream advances the current
upstream selection to f7b once. Published/consumed codex-web479e/dc4d and earlier
review heads remain preserved in named review refs; no default integration or
history deletion occurred. **No DB migrations.** Binding3, manifest6, authority3
and immutable captures have persisted compatibility obligations requiring3/1/3
consumers; B reports no deployed C/new-state migration lineage. Legacy/Pi formats
and recovery remain supported; source publication is not deployed migration proof.

| Documentation / audience | Authoritative path / disposition |
| --- | --- |
| Provider behavior, current/watch consumers and package compatibility; developers/operators | `docs/codex-providers.md`; README route retained. |
| Captured/null lifecycle and retained completion/recovery; operators | `docs/session-archive-recovery.md`; README route retained. |
| Package contract and naming/preparation boundaries; developers/operators | `docs/codex-package.md`, `docs/session-preparations.md`; existing owning homes retained. |
| Future packaged Codex updates; maintainers | `skills/update-dev-workspace-codex/SKILL.md`; existing routing retained. |

Lead reports the required prose pass complete. No new product document or
evidence bundle is requested. Final independent review still needs the complete
range, migration/compatibility and documentation conclusions above.

**Material limits:** normal final Go is terminal PASS; runtime CI is last reported
in progress here and lead owns complete-series independent review.
Selected codex-web native21/21 remains its accepted479e fixture/binary scope,
unchanged by the f7b rebase, not final runtime/native/package or real-model naming
acceptance. Model/version/native/supervisor/tmux/readiness/terminal projections
are doubled where declared; no new installed activation, deployment, integration
or live lifecycle action occurred. Historical e419/f31a native FAILs remain FAIL.
B separately reports official complete-musl0.172 N reference run6 PASS on f7b
(unchanged fixture333aca76): command22.385825347s/exit0, joined native/watcher/
outer owners and ECHILD twice. Evidence remains in `b15-native-0172-run6.log`
and `b15-native-0172-run6-result.json`; original RED1–5 remain. Official binary
ad83b94c/signature unverified is not selected-numtide acceptance. No final b2fb
selected-package/application/fixture/VM tuple is supplied by C/N; that remains
I2’s prerequisite gap. This addition uses B’s terminal report without reinspection.
Composition2’s real transient service launch remains observed; terminal unit/PID
observations do not fill missing intermediate lock/setup/per-child effects after
test-temp cleanup. All original REDs/no-tests/unknowns below remain preserved.

## Historical milestone evidence

Assembled 2026-11-25; updated through B’s explicit null2/3/4 terminal
milestone. From accepted `state.md` checkpoints, the settled design tail,
B's current clarifications, retained receipts/logs and the owner’s frozen
composition2 incident packet. The settled pending-removal reader disposition is
mapped below to pending1’s session PASS and pending2’s HTTP PASS. Application
HEAD read as `db20996953a577e147b036ed2aecbd177c904b58`; C remains B-owned,
uncommitted and executing. No application/index/ref writes or checks were run.
Only this handoff is owned here. Earlier R1/R3 fixes remain parked.

## Current disposition

The first HTTP → immutable receipt/model owner → Ruby journal/lock owner → Go SDK
root/member composition is accepted at its `browser-member-3` checkpoint. Later
explicit-provider writers, sealed-state negatives, saved-member recovery and
captured-upload checkpoints provide additional scoped evidence. Composition6 now
proves the browser earliest-owner archive chain through actual CLI/Ruby journal
and sidecar owners, Go/SDK saved member then root commands and terminal HTTP/durable
receipt assertions, with synthetic native/supervisor effects. **Full C, startup,
capable-target package admission and real-native lifecycle acceptance remain unproved.**
Fresh1 separately covers explicit CLI entry without an accepted receipt or prior
durable owner, plus a pre-inventory failure that retains the actual synthetic
member archive/roster effect and refuses further archive dispatch on a second
explicit invocation after injected root-cwd drift. The exact second error cause
is not recorded/asserted there. Owner-gaps1 separately asserts/logs retained-identity
refusal in the partial-only rerun and adds fresh browser sidecar-presence refusal;
neither result is transferred to old inputs. No recovery success or automatic
replay is inferred.
Pending1’s canonical reader checkpoint and pending2’s HTTP fresh/failed-request
supersession controls now cover the auxiliary-owner guard within their exact
layers and inputs; positive acceptance deliberately cancels the worker after
durable publication/lock checks. They prove no positive lifecycle execution.
Interruption1/2 separately cover CLI recovery from injected errors after first
sidecar/prelude publication, drift refusal and saved-target completion against
the synthetic native endpoint. Sidecar PASS stays at interruption1’s inputs;
interruption2 repeats only prelude plus journal-only archive-mode admission.
Delete1 adds direct confirmed forced CLI deletion through durable removal owners,
Go/SDK saved-target retirement and exact retained completion after live tracking/
journal absence. Later delete-interruption2 supplies a scoped lost-reply PASS;
delete-interruption3 supplies corrected metadata-only recovery PASS. Both preserve
the original operation/capture; neither combined RED is reclassified. These are
synthetic endpoint compositions, not live-native, browser-delete, null/unknown
or complete deletion-variant acceptance.
Revive4 adds explicit CLI archive setup → revive/retained start → SDK root
unarchive/resume then saved member unarchive, with original tracking/member
identity and schema3 runtime authority asserted. Its terminal/native/readiness
effects are doubles; browser revive and startup/instruction-worker acceptance
remain separate. Revive1–3 stay RED with test-only corrections between inputs.
Delete-final1 remains combined RED: browser delete independently PASS with exact
terminal/durable captured completion and live-roster retirement, while the valid
unstarted null-member CLI case fails at generic envelope decoding in PrepareDelete.
Null4 now passes the actual null CLI/root-only consumer and same-candidate
completed/pending controls. Null2/3 remain combined RED with their own scoped
codec/stdio/team passes; no all-batch PASS or transfer is inferred.
Browser-delete1’s earlier wrong-roster-expectation RED remains unchanged.
Shared-JSON callers1/2 remain RED; callers3 passes only the two repeated unique
completed-fork recovery controls across both inherited test classes. The broad
caller/affected quick suite is not passed at the changed support/main Ruby inputs.
Architect’s released null-projection and current-lead instruction boundaries are
recorded below for the next explicit B packets, not as implementation acceptance.
Production activation remains OFF. Ordinary Go `ReadState` and Ruby
`provider_state` still reject schema3; their current owning predicates were read.
Lifecycle-capture1 and combined capture3 remain RED. Capture4 supplies narrow
positive corrections and saved failure-bookkeeping proof. Composition1–5 remain
RED at their own inputs, including composition2’s real-service incident and
unknown intermediate effects. The later scoped archive PASS reclassifies none
of those results.

## Priority evidence map

Receipt names below link the complete recorded argv/input maps and log hashes;
those maps are declared inputs, not a complete compiler/package closure. All linked
log bytes were independently hashed and match the receipt. Hash comparison is a
bounded live-source snapshot: first fork rows at 08:08–08:10 UTC, initial lifecycle rows at08:11 UTC, capture3/4 at08:25 UTC, and
Ruby-owner/removal at08:39 UTC; stdio at09:26 UTC; composition6 at09:46:31 UTC;
fresh1 at09:51:29 UTC; owner-gaps1 at10:05:30 UTC; pending1/2 at10:08:17 UTC;
interruption1/2 at10:16:34 UTC; delete1 at10:19:59 UTC;
delete-interruption1/2/3 at10:31:26 UTC; revive1–4 at10:39:05 UTC;
browser-delete1/delete-final1 at10:44:47 UTC; shared-json-callers1–3 at10:51:34 UTC;
null2/3/4 at10:57:23 UTC.
“Advanced” means later source bytes, **not a failed historical run**.
No passing result is transferred to advanced inputs.

| Receipt | Recorded result and actually proved scope | Current recorded inputs / limit |
| --- | --- | --- |
| [writer-negatives-3](r2c-fork-writer-negatives-3-result.json) | PASS 2 Ruby tests/109 assertions; Ruby2.781592s, command16.008501s. Explicit selection preserves sealed schema3/global/session/lineage state; inherited selection is a byte no-op. Generation, integer3/1/3, commit/scope/incarnation/saved-root/provider refusals and actual request-mutex exclusion. | 6/6 match. Contract and outer transition ownership are fixture doubles; not HTTP composition or full package transition. |
| [writer-package-2](r2c-fork-writer-package-2-result.json) | PASS one explicit-pool browser/member branch; package2.581s, command13.777873s. Real HTTP receipt/model launcher/cache, Ruby creation/root writer, Go member SDK path and exact destination selection; preserved source bindings/revision/default. | 7/10 match; provider-sessions, team runtime and web server advanced. Native/model/transcript/tmux/readiness doubles; startup excluded. |
| [writer-package-1](r2c-fork-writer-package-1-result.json) | **Overall RED**: `-1-1` explicit browser branch failed HTTP400/catalog unavailable. Independent `-1-2` PASS one Ruby test/168 assertions,0.382613s/command1.140044s: active/archive-only/state-only pending/completed/retained captures reach the old-target refusal with retained bytes and zero transition effects. | 5/8 match; provider-sessions, team runtime and Ruby test advanced. Preparation is unlocked preflight; activation rechecks under actual transition EX. Capable target passes compatibility but refuses at ordinary schema3 source reader: **not successful preparation/activation**. |
| [retention-2](r2c-fork-retention-2-result.json) | Two PASS selections: saved-mixed Go0.140s/command3.697573s and earlier actual Ruby guard1/158 assertions0.395577s/command1.127035s. Keeps incomplete member recovery source-dependent and retained captures visible to guard. | 4/6 match; runtime and Ruby test advanced. Later168-assertion barrier remains its own receipt. No implicit capable-target success. |
| [saved-member-3](r2c-fork-saved-member-3-result.json) | PASS one top/five branches; package0.287s/command3.871409s. Known/ready retain exact stored child and parent after source removal/drift with source runtime/team locks held. Unknown/unattempted/bootstrap uncertainty refuse for asserted causes; no fork/bootstrap replay or refused-state rewrite. | 0/2 match; runtime and its test advanced. Native domain methods are doubles; earlier SDK result is not transferred to these inputs. |
| [uploads-3](r2c-fork-uploads-3-result.json) | PASS two top/six model-owner nested; package0.352s/command20.120229s. Actual upload store distinguishes captured from ancestor files, survives source removal/switch, replays without catalog-byte changes, preserves legacy original source and rejects malformed capture. Destination model purpose survives warm-cache/saved recovery with negative admission controls. | 6/6 match. Actual store/codec/admission controls; not native storage or full runtime acceptance. |
| [browser-member-3](r2c-fork-browser-member-3-result.json) | PASS one top/two branches; package3.839s/command10.329886s. Final HTTP200/JSON/state/receiptId/attempt plus immutable durable request checks close the earlier terminal-receipt gap. Ready member/journal retirement/two forks or bad-FD failed receipt/one fork/no roster; real exclusion and retained parent OFD. | 4/11 match; dev-session, provider-sessions, main/test, creation, server and runtime advanced. Native/model/transcript/tmux/readiness doubled; bootstrap uses SDK/private synthetic rollout. After-New binding fixture and async instruction-reconciliation refusal **exclude startup**. |
| [browser-acceptance-3](r2c-fork-browser-acceptance-3-result.json) | PASS only `none` branch, package0.136s/command19.008958s: owning browser capture acceptance checkpoint. | 3/7 match; creation/test, server and runtime advanced. This selected control alone is not the root/member completion receipt. |
| [lifecycle-receipt-1](r2c-lifecycle-receipt-1-result.json) | PASS six top; equality3 stages×8 negatives plus six malformed cases; package0.205s/command36.824921s including Nix launch. Optional receipt shape, exact uint64/clone/content equality, common typed capture equality before evidence fast paths, retained legacy/prelude/handoff/target rules. | 6/10 match; server, operation test, lifecycle target and runtime advanced. Codec/predicate/handoff checkpoint only; not browser/native lifecycle completion. |
| [lifecycle-capture-1](r2c-lifecycle-capture-1-result.json) | **Overall RED**, command23.930889s: web1.702s has two failures. Archiveprep target/monitor-root cases5 PASS; browser contention/capability/seal/body negatives5 PASS; null-delete eligibility other7 PASS; queued-CI detach control PASS. PrepareDelete seven top plus retained nested PASS2.782s. | 8/9 match; operation_state_test advanced. Browser positive expected durable failure but saw paused retained receipt; archived null fixture YAML timestamp was unquoted. Affected corrections are now recorded separately in capture3/4 below; successful earlier selections retain original inputs. |
| [lifecycle-capture-2](r2c-lifecycle-capture-2-result.json) | **NO TEST EVIDENCE**: exit0 with `[no tests to run]`, package0.062s/command20.132779s. Incorrect slash selector did not run the intended branches. | Preserve the selector mistake; no functional PASS is inferred or bookkeeping rerun requested. |
| [lifecycle-capture-3](r2c-lifecycle-capture-3-result.json) | **Combined RED**. `-3-1` browser/none PASS0.160s/command20.400281s: immutable native tuple persists before worker, and the original dormant-worker failure is now durably saved. `-3-2` archived-null still RED for missing terminal lifecycle state. `-3-3` saved outcome one top/10 modes PASS0.723s/command3.391928s. | 11/13 match at08:25 UTC; operation_state and operation_state_test advanced. Original worker remains OFF. Failure bookkeeping is not lifecycle execution. |
| [lifecycle-capture-4](r2c-lifecycle-capture-4-result.json) | Both commands PASS: exact archived-null correction0.145s/command20.869644s; saved outcome one top/10 modes0.748s/command3.353441s, now including actual present-source `lifecycleOperationForSlug` reconciliation after the returned failure. | 13/13 recorded inputs match at08:25 UTC. Source-absent/deep-equal plus generation/capability/fence/receipt/attempt/capture/present-owner checks; proof lookup preserves durable bytes. Still no actual lifecycle dispatch/completion. |
| [lifecycle-ruby-owner-1](r2c-lifecycle-ruby-owner-1-result.json) | PASS syntax of `libexec/dev-session` and two Ruby tests/76 assertions; Ruby0.116058s/command0.901273s. Typed primitive/prelude/sidecar plus archive/revive private journal writer→strict loader preserve original root, deep copy and accepted absence; duplicate/null/float/incomplete/Pi mixtures refuse. Integer case is **2^64−2**, not the exact maximum. | 4/4 match at08:39 UTC. Repository Nix launcher evaluation time is outside the receipt duration. Record/codec/owner scope only, not bound lifecycle dispatch. |
| [lifecycle-removal-1](r2c-lifecycle-removal-1-result.json) | PASS session three top/17 typed-target cases plus actual Ruby old-marker and Pi/history controls,1.123s/command4.274375s. Web one top/five nested PASS0.389s/command25.217234s: actual `lifecycleOperationForSlug` saved admission→typed retained completion marks lifecycle **`complete`** only for exact root/capture, retains request/JournalExpected and provider bytes. | 11/11 match at08:39 UTC. Same-candidate retained record/manifest proof after live source/journal absence; source/native/record fixtures, **no actual deletion**. The previously pending typed-removal owner is now released and covered within this scope. |
| [lifecycle-stdio-1](r2c-lifecycle-stdio-1-result.json) | PASS main one top/three operation branches0.068s; web one top/eight nested0.144s; Ruby two inherited runs/16 assertions0.067641s. Strict optional stdin capture preserves exact uint64 and rejects duplicates/null/extra JSON/unknown fields/overflow; durable expected-receipt equality and op/root/options/completed-owner rules; real EX OFD duplicate-close exclusion and wrong-path/op/unheld/SH refusal; no-ID unique active receipt lookup preserves bytes. | 14/14 declared inputs match at09:26 UTC. **Command wall was not captured**; log contains terminal test output, not earlier Nix warnings/Syntax OK. Direct primitive/receipt/OFD tests, not a composed child/native lifecycle flow. |
| [lifecycle-composition-1](r2c-lifecycle-composition-1-result.json) | **RED**, package0.212s/command6.558633s: HTTP409 missing runtime-authority directory, plus disposable UnixWS rejection of original/foreign root read. Receipt also records an earlier retained-policy fixture failure before this run. | Original 14-input checkpoint only; no current-source pass, actual full lifecycle or isolation claim. |
| [lifecycle-composition-2](r2c-lifecycle-composition-2-result.json) and [incident](r2c-lifecycle-composition-2-incident.json) | **RED**, package4.443s/command21.027471s. A real transient user service was launched accidentally; worker terminal receipt failed/failed exit1. B’s frozen manager/journal observations and effect limits are below. | Original 14-input map, not correction proof. Receipt’s “No live native action” cannot mean no real host-supervisor effect. No new manager/process/source query or rerun by I0. |
| [lifecycle-composition-3](r2c-lifecycle-composition-3-result.json), [4](r2c-lifecycle-composition-4-result.json), [5](r2c-lifecycle-composition-5-result.json) | **All RED**: package2.780/2.777/2.803s, command9.596271/9.508444/9.682687s. Disposable browser-client original-root reads were rejected: `thread/read` in3/4 and `thread/turns/list` in5. | Original input maps/logs retained. The distinct browser initialize/read identity in6 separates allowed bounded browser reads from lifecycle child target restrictions; none of these REDs becomes PASS. |
| [lifecycle-composition-6](r2c-lifecycle-composition-6-result.json) | PASS one top, package2.895s/authoritative command9.690568s. Actual HTTP complete-mode archive acceptance → immutable capture → CLI.run locked admission → Ruby sidecar/journal/tracking move/local receipt → Go/SDK member then root archive → exact terminal complete receiptId/attempt and durable same capture. Original roster identity/state archived, unchanged provider bytes and retired journal asserted. | 14/14 declared inputs match at09:46:31 UTC. Supervisor paths resolved/probed locally before New/HTTP, with trace assertions; native WebSocket responder and readiness/authorization/terminal effects remain doubles. Startup/instruction warnings retained. Archive chain only; fresh CLI is separately covered below, while forced delete is a later separate checkpoint and revive/full C remain pending. This browser selection was not rerun at fresh1’s advanced main_test.go input. |
| [lifecycle-fresh-1](r2c-lifecycle-fresh-1-result.json) | PASS one top/two branches, package5.123s/authoritative command12.397920s. Fresh CLI.run with no accepted browser/prelude/sidecar/journal captures once under retained EX ownership before quiesce/member archive/inventory; the first durable sidecar/journal keeps that tuple. Partial branch fails discovery after member archive/archived roster save but before a durable owner; no root archive, receipt, sidecar or progress is fabricated. A second explicit invocation captures independently once and errors after injected root-cwd drift with no further archive. Provider bytes unchanged. | 14/14 inputs match at09:51:29 UTC; only main_test.go differs from composition6’s map, whose PASS is not transferred. Real child/locks/SDK against synthetic native endpoint and terminal/source-readiness/archive-check/confirmation doubles. Local supervisor commands resolved/probed, no supervisor dispatch in direct CLI branch. Second error category/output is not retained/asserted, so cwd-specific refusal attribution remains unproved. |
| [lifecycle-owner-gaps-1](r2c-lifecycle-owner-gaps-1-result.json) | Both commands PASS: web sidecar control one top/package0.112s/command20.257769s; partial-only CLI/package2.689s/command14.110397s. Fresh HTTP sidecar-presence refusal returns409, creates no browser receipt and preserves sidecar/provider bytes. Partial rerun now asserts/logs `thread/read returned the wrong retained identity` after fixed-ID/native-root cwd injection with no additional archive dispatch. | 11/15 inputs match at10:05:30 UTC; runtime.go, lifecycle_target.go, libexec/dev-session and operation_state_test.go advanced. Receipt records initial sidecar RED202/second captured receipt, not a separately supplied raw failed log. No accepted fresh/browser repeat. Does not prove metadata-only/failure-supersession/lock-boundary controls; those are separate pending1/2 checkpoints below. |
| [lifecycle-pending-1](r2c-lifecycle-pending-1-result.json) | **Overall RED**. Session command independently PASS four top:17 target-aware/18 no-pending branches plus actual Ruby marker/Pi compatibility, package1.143s/command2.491476s. Web RED package1.362s/command4.023247s: four empty/terminal positives409/context canceled; ten generic-error negatives do not establish owner-specific refusal. | 14/15 inputs match at10:08:17 UTC; only web test advanced. Session guard/compatibility evidence stays scoped, not invalidated or expanded by the web RED. |
| [lifecycle-pending-2](r2c-lifecycle-pending-2-result.json) | PASS actual HTTP one top/14 branches, package1.448s/command21.200450s. Fresh and failed-request supersession refuse sidecar, pending-before-move, wrong-owner, ambiguous and nonempty/no-marker with exact owner error, unchanged receipt/CAS/owner/provider bytes and no worker-launch marker. Empty/valid legacy terminal candidates accept; response callback checks durable capture/receipt while runtime EX and team EX contenders are excluded, then cancels worker. | 15/15 declared inputs match at10:08:17 UTC; only web test differs from pending1. Local supervisor resolution/probes isolate every path. No positive worker/native execution, new target adoption, journal recreation or recovery mutation. Malformed/duplicate/null/captured-terminal cases are session-reader evidence, not separate HTTP branches. |
| [lifecycle-interruption-1](r2c-lifecycle-interruption-1-result.json) | **Combined RED**, package7.252s/command19.071406s. Sidecar branch PASS at original inputs; prelude recovery safely refuses after journal publication with `service cleanup captured targets changed`. Actual CLI injected error follows first owner publication; drift refuses without additional archive, restores original owner for recovery. | 11/14 inputs match at10:16:34 UTC; main.go/main_test.go/workspace-session-services.rb advanced. Sidecar success is not transferred to interruption2. Empty service registration exercises real prelude with no service launch; native/terminal/readiness/confirmation effects remain doubled. |
| [lifecycle-interruption-2](r2c-lifecycle-interruption-2-result.json) | PASS two top/seven nested, package4.312s/command11.213768s. Only failed prelude branch repeated after passing journal codex_targets into service cleanup recheck; saved original operation/tuple survives error/drift and completes member then root without recapture. Six archive-mode controls enforce force/mode and explicit/retained command matching with journal-only evidence, absent browser receipt and actual inherited parent OFD. | 14/14 inputs match at10:16:34 UTC. Main/service fix inputs differ from interruption1; no browser/fresh/sidecar selection repeated. Injected Ruby errors after publication exercise CLI recovery, not a process-kill/power-loss claim or real-native acceptance. |
| [lifecycle-delete-1](r2c-lifecycle-delete-1-result.json) | PASS one top, package2.178s/command9.496047s. Actual CLI.run forced delete → first durable metadata/journal → Go PrepareDelete phases → SDK saved native member then root archive under inherited runtime/team ownership → live tracking/journal absent and exact same-candidate CompletedRemovalForTarget against retained original manifest/capture. Driver checks child stdin operation/capture against both owners; parent OFD retained after at least four children, provider bytes unchanged and no supervisor trace. | 15/15 declared inputs match at10:19:59 UTC. Native endpoint/terminal/tmux/readiness/confirmation doubles. No null/unknown/lost-ack, deletion interruption/browser-delete, revive or live-native/full-C verdict; prior accepted selections not repeated. |
| [lifecycle-delete-interruption-1](r2c-lifecycle-delete-interruption-1-result.json) | **RED**, package3.865s/command10.588725s. Metadata was discarded after injected outer-journal failure; lost-reply retry failed when strict duplicate-detection Hash rejected legitimate phase mutation. Both original failures/logs retained. | 13/15 inputs match at10:31:26 UTC; main_test.go/dev-session advanced. Owning fixes retain accepted metadata and return mutable Hashes after strict duplicate validation, with no capture normalization. |
| [lifecycle-delete-interruption-2](r2c-lifecycle-delete-interruption-2-result.json) | **Combined RED**, package5.741s/command7.809944s; independent delete-lost branch PASS2.85s. Lost root archive reply leaves saved thread_retiring owner; explicit retry completes same operation/capture with exactly member/root archive calls and no replay. Metadata branch logs completed CLI but fixture assertion remains RED; B/receipt attribute that to read-error shadowing the outer invocation error. | 14/15 inputs match at10:31:26 UTC; only main_test.go advanced. Lost PASS stays at its exact inputs, not transferred to3. Original metadata assertion failure remains RED. |
| [lifecycle-delete-interruption-3](r2c-lifecycle-delete-interruption-3-result.json) | PASS one top/one metadata branch only, package2.892s/command22.740738s. Metadata-only first owner survives injected error before journal; revision drift refuses exact saved-root selection with unchanged metadata/zero archive calls; restored original state completes same operation/capture and exact retained completion. | 15/15 inputs match at10:31:26 UTC. Only main_test.go input differs from2; B records local read-error variable renames. Log includes dirty-tree/Nix warning. Native/readiness/terminal/supervisor doubles; no repeat of accepted delete/browser/fresh/lost selections and no null/revive/live acceptance. |
| [lifecycle-revive-1](r2c-lifecycle-revive-1-result.json), [2](r2c-lifecycle-revive-2-result.json), [3](r2c-lifecycle-revive-3-result.json) | **All RED**:1 compile failure/nonexistent Summary.Location, command16.895764s;2 missing synthetic current settings, package3.949s/command26.450193s;3 invalid synthetic tmux ID refused by real authority validator, package3.927s/command27.352212s. | Each15/16 matches at10:39:05 UTC; only main_test.go differs from4. No production-file change within declared maps across these four runs; test-only corrections do not reclassify original REDs. |
| [lifecycle-revive-4](r2c-lifecycle-revive-4-result.json) | PASS one top, package4.403s/command27.927657s. Actual CLI archive setup then revive → journal/tracking → Runner.start/Go retained root recovery → SDK root unarchive/resume, saved member unarchive; original member ready, original active tracking, schema3 original/native authority with revision/incarnation, retired start/revive journals and byte-equal provider state. Native callbacks assert actual runtime/team exclusion; child wrapper checks available operation owners/input and retained parent OFD. | 16/16 inputs match at10:39:05 UTC. Sealed original root may be read during retained discovery; original/foreign mutation remains refused. Native model/effort/settings replies, terminal create/sync, readiness/confirmation/supervisor are doubles. Browser revive, startup/instruction-worker and live-native acceptance excluded; older standalone selections not rerun. |
| [lifecycle-browser-delete-1](r2c-lifecycle-browser-delete-1-result.json) | **RED**, package2.292s/command26.522039s. Reached completion assertions but fixture then wrongly required a live roster, which actual browser completion removes. | 15/16 inputs match at10:44:47 UTC; only main_test.go advanced. Failure remains RED despite earlier completion evidence. |
| [lifecycle-delete-final-1](r2c-lifecycle-delete-final-1-result.json) | **Combined RED**, package3.531s/command23.405794s. Browser delete independently PASS2.06s: HTTP202 acceptance → HTTP200 decoded terminal complete with exact attempt/receipt; durable immutable capture/original DeletedThreadID/force/journal; exact typed retained completion after source/journal absence; four child-owner projections, member→root SDK, live roster removal, parent/runtime/team exclusion and equal provider bytes. Null CLI branch fails after prepared/validated at team prepare-delete: `backend JSON contains null`. | 16/16 inputs match at10:44:47 UTC. Startup instruction/status OFF errors retained. Scope field’s root-only null action describes intended coverage, **not a proved result**. Native/readiness/terminal/authorization doubles; no full-null/all-lifecycle verdict. Minimal decoder projection clarification is with architect/B; no extra inspection or run by I0. |
| [shared-json-callers-1](r2c-shared-json-callers-1-result.json) | **RED**82 runs/712 assertions/8 failures/2 errors; Ruby22.259635s/command34.895404s. Five unique fork controls inherited by two classes fail at the accepted receipt before intended target checks because fixture request had only slug. Other passes keep their original inputs. | 39/41 inputs match at10:51:34 UTC; dev-session/support test helper advanced. Fixture now supplies accepted legacy fork kind/source/thread/identity with absent sourceFork; no all-caller PASS. |
| [shared-json-callers-2](r2c-shared-json-callers-2-result.json) | **RED**10 runs/58 assertions/4 errors, Ruby0.804729s/command15.760188s. Five unique controls only: three pass at their input; two inherited recovery controls reach missing transient receipt.binding in evidence publication. | 39/41 inputs match at10:51:34 UTC; dev-session/support helper advanced. Restored existing request-binding/current receipt preparation under destination owner before provider/member follow-up; broader successes are not transferred. |
| [shared-json-callers-3](r2c-shared-json-callers-3-result.json) | PASS four runs/70 assertions, Ruby0.638004s/command14.691129s. Only two failed unique recovery controls×two inherited classes: evidence failure retry without a second fork, and accepted bound-journal recovery after source archive/deletion with wrong receipt/source refusal. | 41/41 inputs match at10:51:34 UTC. Actual Ruby owner/record path with native/terminal doubles; not all shared-reader callers, full Ruby suite or final affected quick acceptance. |
| [lifecycle-null-2](r2c-lifecycle-null-2-result.json) | **Combined RED**, command18.037729s. Session codec/completed records two top/18 candidate cases PASS package0.090s; main stdio one top/three branches PASS, but actual null CLI still fails team deleteContext’s generic Pi prepass before native dispatch (main package1.365s RED). Strict negatives/legacy/uint64/EOF/depth/UTF8/size stay at this checkpoint. | 14/18 inputs match at10:57:23 UTC; main_test.go/deletion.go/lifecycle.go/removal_test.go advanced. Scope field describes intended flow, not end-to-end PASS. |
| [lifecycle-null-3](r2c-lifecycle-null-3-result.json) | **Combined RED**, command22.151980s. Direct team owner/eligibility controls three top/25 nested PASS package2.161s after specific full-journal scanner companion. Session null case RED because compatibility assertion followed intentional pending-marker rewrite; CLI RED because final fixture expected live roster already retained as recovery/team.json. | 17/19 inputs match at10:57:23 UTC; main_test.go/removal_test.go advanced only. Team PASS remains at3’s map. No all-batch or unchanged-control rerun inferred. |
| [lifecycle-null-4](r2c-lifecycle-null-4-result.json) | PASS only the two failed controls: session unstarted-null same-candidate subcase package0.028s, actual null CLI package1.845s; exits0/0, command12.041447s. Actual metadata/journal/stdin→team PrepareDelete→root SDK→exact retained completion; one root archive/no member adoption/bootstrap. Exact paired-null tuple and removed attempted reservation/project persist in recovery/team.json; live roster absent, provider bytes/OFD proofs intact. Terminal null candidate nonblocking; rewritten nonterminal null precisely refuses unchanged bytes. | 19/19 inputs match at10:57:23 UTC. Only two test files differ from3; no production-map delta. Command walls2–4 explicitly exclude Nix setup/formatting. Native/readiness/terminal/supervisor doubles; no transfer of prior strict/team/browser passes or all-batch verdict. |

## Assertion checks and material gaps

Direct reads were confined to the named owning tests and small predicates:
`provider_sessions_test.rb` creation writers/barriers; `main_test.go` terminal
HTTP receipt/request equality and source-state preservation; saved recovery's
no-dispatch/byte checks in `runtime_test.go`; `uploads_test.go` actual-store
ownership/replay; `service_cleanup_handoff.go` typed equality before fast paths;
and current `operation_state_test.go` capture/outcome assertions. Later narrow
reads covered the Ruby journal roundtrip control, typed `CompletedRemovalForTarget`
and its single-candidate manifest/root checks, the web completion call site and
saved deletion reconciliation assertions. The stdio update reads only its three
named tests: strict parser/actual descriptor-lock primitive, expected durable
receipt and no-ID lookup. Closing the duplicated FD preserves the parent OFD;
composition6 supplies a separate cross-process archive checkpoint. Some current
files have advanced, so these reads corroborate present assertion meaning rather
than recreate an unavailable old test snapshot. Earlier accepted lead inspection
is reused for the original milestone scope; no whole-history re-audit was done.

The priority receipts/logs have **no hash or result discrepancy**.

Composition6’s owning test and its existing Ruby driver/supervisor constants were
read narrowly. Before each child, the driver compares stdin operation/capture
against both the actual journal and sidecar, recording the original retained
root; two rows must equal the HTTP capture. The synthetic native handler refuses
original/foreign targets, asserts runtime/team exclusion and member-before-root
order; the driver separately checks the parent OFD after both children. The
browser has a distinct initialize identity and may only make bounded original-root
metadata/turns/queue/goal reads, never archive. Ordinary startup is bypassed by
installing the binding fixture after New. Source readiness, browser transcript/
observation/cold-work, cgroup authorization and terminal retirement are doubles.
The supervisor validates command kind, fixture executable/archive/slug prefix and
unit shape; **not every argv flag is checked**. All three commands are resolved
and probed before application creation, unexpected command kinds refuse, and
systemd-run/systemctl trace use is asserted. This substantiates the local-double
boundary without claiming real systemd/native lifecycle acceptance.

Fresh1 reuses the actual composition driver with explicit CLI branches. Narrow
reads covered that branch, its memory/OFD/inventory hooks and the owning Ruby
`lifecycle_codex_targets!`/archive first-durable path. The latter copies the saved
in-memory tuple into the first journal/sidecar and rejects a later durable tuple
that differs from the memory selection. Capture count is one for fresh success,
two for the partial branch’s two separate explicit invocations. Runtime File/OFD
identity is checked across subsequent target lookups; child archive handlers test
runtime/team exclusions, and the parent lock is checked after child returns.
The partial branch requires the original pre-inventory error text, an archived
original-member roster and exactly one member archive call, with no durable
progress/sidecar/receipt. Its second invocation only asserts a nonnil error and
unchanged archive-call list after injecting root-cwd drift; the exact refusal
cause remains unproved at fresh1. B confirmed that qualification. Owner-gaps1’s
partial-only rerun adds the exact retained-identity error substring assertion and
log while keeping the fixed ID and cwd-only injection; it closes attribution at
those new inputs only. No failed-target recovery or zero-effects claim follows.
No accepted fresh/browser selection was rerun at these advanced test inputs.

Owner-gaps1’s sidecar test writes a present operation-only sidecar, posts actual
fresh browser archive acceptance, waits its operation group, requires HTTP409 and
no captured browser receipt, then compares sidecar/provider bytes. The presence
guard uses Lstat and refuses before parse/adoption. The test/guard source has since
advanced for pending-removal work, so these narrow reads corroborate the owning
assertion rather than certify that later source. The initial new sidecar control’s
RED202/second receipt is retained in the receipt’s priorFailure record. This
basic fresh-sidecar control does not establish metadata-only refusal, failed
supersession, unchanged existing receipt/CAS or the full lock-publication boundary.

Interruption reads were limited to the existing driver’s error hooks, owning
prelude/sidecar branch, final capture/order/OFD checks, six operand controls and
the two owning fixes. The driver raises after real prelude publication or before
outer-journal creation after the sidecar is written. Tests require no outer
journal, original retained root/nonempty operation/capture, and the already
archived member as the sole partial effect. Revision drift must return exact
`saved lifecycle root selection changed`, preserve owner bytes and add no archive
call. Restoring original state completes with one memory capture total, original
roster/provider identity, member-before-root order and retained parent OFD. The
prelude recheck now receives the journal’s exact codex_targets. Journal-only main
controls check force/archive-mode and explicit/retained matching without browser
receipt; closing admission’s duplicate must leave the inherited parent lock held.

Delete1 reads covered only the direct-delete branch and its driver/native owner
assertions. Each relevant child compares its input with removal journal and
recovery metadata before dispatch; native archive refuses originals/foreign IDs
and probes actual runtime/team contention. Completion requires one retained
candidate in removed/removed state with capture, no pending journal/live tracking,
and typed same-candidate proof against the expected original root. The test
checks at least four retained-parent OFD receipts, exact member/root call order,
unchanged provider bytes and absent supervisor trace. The direct delete branch
returns before the archive branch’s shared roster assertions; retained original
manifest/target proof and observed saved native IDs are its precise evidence.

Deletion-interruption reads covered the two fault branches, retained equality
assertion, root-reply cut and owning Ruby fixes. The responder records the native
root archive before CloseNow; retry must finish with exactly two total archive
calls, saved thread_retiring operation/capture and equal retained final owner.
Metadata fault raises before outer journal write; changed revision must preserve
the metadata bytes and refuse before any native archive. Restored-state completion
requires the same saved tuple/operation and typed retained proof. Constructor
rescue now removes only an empty unaccepted allocation. The shared private JSON
reader first rejects duplicate keys, then reparses the same bytes to mutable
ordinary Hashes; this checkpoint exercises recovery mutation, not all callers of
that shared reader. Broader affected quicks/final packet remain pending.

Revive reads were bounded to its branch, responder and driver changes. The exact
restore sequence is root unarchive → root resume with expected cwd/provider →
member unarchive. The responder permits original-root read-only discovery after
revive begins but rejects original/foreign mutation; callbacks probe real runtime/
team exclusion. Final assertions require original tracking root/schema3/active,
ready original member, original/native authority revision/incarnation, absent
start/revive journals and equal provider bytes. Terminal creation/sync and fixed
native settings are fixture replies. The wrapper compares stdin with each
available operation journal/auxiliary owner and checks parent lock after child
success/error. No browser or ordinary startup worker is exercised.

Delete-final1 reads covered the existing browser receipt/terminal/durable branch.
It compares accepted capture against all four child observations and durable
completion, preserves original DeletedThreadID/force/journal identity, checks
same-candidate retained completion and absent live tracking/journal, and now
requires live roster absence. Initial acceptance is202; status fetches require200
and exact complete/attempt/receipt decoding. Its null branch log supplies a
PrepareDelete decoder failure, not root-only dispatch success. Owning generic Pi
decoder/projection clarification stays with architect/B; no duplicate diagnosis
was performed. Source is installed after New, so startup warnings remain outside
the browser worker PASS.

Shared-caller reads covered the two named recovery controls, accepted legacy
fixture helper and `recover_completed_fork` preparation point only. Under the
destination owner, the existing prepare_portal_creation_receipt! now runs before
provider/member follow-up. Tests preserve source-independent accepted recovery,
wrong-receipt/source refusal, exact evidence identity, retired journal and one
fork despite retry. Native fork/tmux are doubles. The broader first selection
stays RED; its other passes and callers2’s three passing controls are not moved
to the changed shared source/support inputs.

Null reads covered the private scanner/specific command and journal companions,
deleteContext prepass/strict owner, existing codec negatives and two corrected
assertion branches. Only exact top-level capture delegates to DecodeCodexTargets;
other fields retain recursive null refusal. The team consumer validates the same
raw bytes with its strict typed decoder, exact capture presence/content and
original owner/phase/force/path/time checks. CLI success requires root-only call,
paired-null retained tuple, original removed unstarted reservation/project in
retained team.json, no live roster and exact typed completion. Same-candidate
control checks compatibility before rewriting pending, then requires precise
accepted-owner refusal and unchanged bytes. These controls close the demonstrated
outer-prepass/consumer failure within their input scopes, not full C or native
acceptance; old codec/team passes are not transferred to the final map.

The material functional/verification gaps remain:

1. **Lifecycle execution versus saved outcome:** capture3/4 close the narrow
   original failed-worker result-publication gap. The tuple is saved before the
   worker; the original ordinary-reader failure survives restart and, with a
   present source, actual `lifecycleOperationForSlug` reconciliation. The new
   private `withSavedLifecycleOutcome` takes transition SH and checks actual
   package generation/integer3/1/3, strict catalog/state/envelope, the exact durable
   receipt/request/capture and progress/fences. It grants only bookkeeping, no
   execution/current-target recapture; generic `withCurrentGeneration` remains OFF.
   Current owning function/tests and result call site were read narrowly;13/13
   capture4 inputs match the observation. Source absence can preserve that same
   failure, not authorize dispatch. The formerly pending typed
   `session/removal.go` owner is now released and covered by removal1: saved
   completion recognition after source/journal absence requires original
   `Options.DeletedThreadID` and exact optional capture from the **same** matching
   strict retained candidate/manifest, with original op/time/private/path/phase
   checks. Typed nil means expected absence; wrong root/capture/presence,
   malformed/Pi mix/duplicate/incomplete evidence and split candidates refuse.
   Existing bool/empty-root legacy/Pi/history compatibility remains. No current
   root/binding discovery, mutation or dispatch is supplied by that proof.
   Composition6 adds the actual archive owner/command chain against synthetic
   native/supervisor effects; delete1 separately supplies the forced CLI deletion
   chain and retained proof. Live-native lifecycle acceptance remains a distinct gap.

2. **Remaining lifecycle composition:** composition6 covers the browser
   earliest-owner archive chain through sidecar/journal and saved root/member
   commands under inherited runtime/team ownership. Fresh1 adds fresh explicit
   CLI entry and the retained pre-inventory partial-effect boundary. Interruption1
   sidecar and interruption2 prelude separately cover earliest-owner restore,
   exact drift refusal and saved-target recovery at their own inputs; six owning
   journal-only archive-mode controls accompany the latter. Delete1 adds direct
   forced CLI saved-target dispatch and retained completion; delete-interruption2
   lost-reply and3 metadata-only restore add separately scoped recovery evidence.
   Revive4 adds the direct CLI retained-start/member restore checkpoint. Remaining
   null/refusal/browser-revive variants, further legacy/force/recovery and
   finite retained/current/startup/
   capable-target checks remain due. These are no full lifecycle verdict. Earlier
   archiveprep/null-delete controls retain their original scope.
   **Pending-removal guard boundary — scoped evidence now supplied:** pending1’s
   independent session command covers the canonical private candidate/bounded
   marker reader: before-move pending owner, malformed/wrong-owner/duplicate,
   unsafe/ambiguous/nonempty missing-marker and incomplete terminal/capture
   refusal; absent/empty/valid same-candidate terminal/captured-terminal permit.
   Reader tests preserve candidate bytes and retain CompletedRemoval/Pi/history
   compatibility. Pending2 adds actual HTTP fresh AND failed-request supersession
   for seven owner shapes×two branches as mapped above. The negative branches
   assert precise owning categories, unchanged durable failed receipt or no fresh
   receipt, unchanged CAS/provider/owner bytes and absent launch marker. Positive
   response callbacks read the already-durable receipt and probe actual runtime/
   team exclusion before canceling workers. Malformed/null/duplicate are reader-
   layer controls, not additional HTTP selections. Narrow source reads confirm
   the absence check runs after runtime/team acquisition and its release is
   deferred through acceptance; no projection/adoption, journal recreation,
   native lookup or mutation is returned. The team archive selection and Ruby
   pending-metadata decoder consume the owning refusal, but these packets do not
   run a new main/Ruby lifecycle composition. CompletedRemoval/History remain
   unchanged. Pending1 whole RED and its generic-error limitation stay intact;
   pending2 repeats only the corrected web selection, not the session command.
3. **Capable target and startup:** incapable-target guard reachability is proved
   in its retention fixtures, but capable target admission remains blocked at
   ordinary source state. Post-New fixture installation and asynchronous
   instruction reconciliation do not establish startup. Do not erase those
   gaps because the later browser fork worker succeeds.
   The settled current-lead instruction design is now released, **unverified**:
   marked state must exist before Server.New and reach actual worker → named web
   owner → existing workspace managed retry wrapper → SDK UnixWS. Warm settings
   write precedes resume callback, so callback-only proof is insufficient; wrong
   identity/policy/generation/fences and unresolved submission must refuse before
   first mutation. Runtime EX spans readiness preflight’s temporary team lock,
   then final team EX through settings/resume/ledger, avoiding recursive lock.
   Evidence must retain current child/model/effort/common policy, cancellation/
   uncertainty and original receipts, resolve a new current tuple on retry after
   switch, and prevent ordinary/watch purpose leakage. No B result supplied yet.
4. **Full C completion:** retained full Ruby start/current worker/watch/receipt
   routes, coherent capabilities/consumers, affected final checks, docs, commit
   and independent review remain B/lead work. Current uncommitted checkpoint
   successes are not a final exact-head verdict or live activation authority.
   Shared-JSON callers3 closes only its two failed recovery controls; full affected
   quicks remain due at final source. Null2’s codec/stdio/completed positives,
   null3’s direct team strict owner/eligibility controls and null4’s actual CLI/
   pending/completed proof are now separately mapped. The specific same-byte
   ValidateDeletionJournalTargets prepass retains strict deletionJournal decoder,
   SameCodexTargets/full original owner/hash and publication checks; the scanner
   grants no authority/format change. Null4 closes the demonstrated actual
   consumer path, while negative/legacy/uint64/EOF/depth/UTF8/bounds coverage stays
   at null2/3’s exact maps. No all-batch PASS or source transfer; do not rerun
   unchanged bookkeeping controls merely to relabel results.
5. **Final selected-runtime acceptance:** no old vendor/native/package result is
   transferred to db209969+C edits. R3's accepted selected-binary codex-web gate
   remains its own source/fixture proof, not runtime C/N/startup/package acceptance.

## Composition2 fixture incident: recorded extent and unresolved limits

B owns reconciliation/diagnosis and the fixture correction. I0 verified only the
existing receipt/log/incident bytes; no systemd/journal query, process scan,
cleanup or duplicate diagnosis was performed.

The real unit is
`workspace-archive-c1e2dc2106d7d88c7322c2e5e3715310dd901b1e2faf9dd9a2bfe6f7e23609f6-1.service`.
The packet records loaded `failed/failed`, MainPID0, ControlPID0, empty cgroup,
ExecMainCode1/Status1, with PID3740188 starting/stopping at10:33:21 CET. Exact argv
and configured workdir/state/profile are under the fixture’s
`/tmp/nix-shell.mjctdQ/TestLifecycleBrowserReceiptToSavedNativeRootAndMember2108085843/`
root; target `2026-11-25-lifecycle`, operation
`8c31e6e62a1887eb546e32ca901ad519347a3ce62385020efa9b005e20ad1842`.
The original-root diagnostic belongs to disposable UnixWS
`/tmp/wpc-324517363/app-server.sock`, not a real Codex executable.

B’s recorded journal observation locates `JSON::ParserError` decoding helper
`PASS` inside saved-target locked admission, before `archive_with_access`
preparation. The real manager did not retain the helper guard environment, so
the one selected helper returned PASS without its intended command dispatch.
This explains the recorded boundary; it **does not establish zero effects**.
The packet reports command/test-parent termination and no active process or path
escape observed. Those are bounded owner observations, not a new global no-effects
or complete isolation proof from I0. Raw intermediate temporary filesystem and
per-child trace were not retained before automatic test-temp cleanup; exact
lock/setup effects cannot now be inventoried. No missing identity or trace is
reconstructed, and no stop/reset/cleanup/broad hunt was performed.

B’s later composition6 receipt supplies a scoped PASS with test-local
`systemd-run`, `systemctl` and `journalctl` resolved/probed **before New/HTTP**.
The owning assertions and synthetic command boundary are recorded above;
production supervisor is unchanged. Composition3–5 remain fixture REDs, and the
composition6 PASS does not fill composition2’s missing intermediate effect trace
or reclassify its real launch. I0 made no new manager/process query or duplicate
diagnosis. No full lifecycle/native verdict or live activation follows.

## Reused history and retained REDs

Accepted earlier source checkpoints are reused from `state.md`, not rerun or
re-audited: first Go↔Ruby reserve/intent/commit composition with native/projector
doubles; actual web/RecoveryStore projectors; current/original-receipt consumers;
activity fence; creating/member writer controls; monitor/current-caller and
recovery checkpoints. Their input and double boundaries remain as recorded.

Keep writer negatives-1 RED/-2 scoped91-assertion PASS; writer-package-1 combined
RED; original uploads-1/-2, saved-member-1/-2 and browser-member-1 failures;
browser-member-2's scoped pass with its then-missing final receipt assertion;
lifecycle-capture-1 and combined capture3 RED; capture2 exit0/no-tests is no
functional evidence. Composition1–5 also remain RED, with composition2’s
real-service incident extent/unknowns above. None is overwritten by the later
composition6 selected pass. Owner-gaps1 also preserves its initial new sidecar
RED202/second captured receipt in the receipt’s priorFailure record.
Pending1 remains whole RED: its canceled-context web negatives did not prove an
owner cause; its independent session PASS and pending2’s later HTTP PASS retain
their separate input scopes.
Interruption1 remains combined RED with its independent sidecar PASS; its failed
prelude and interruption2’s corrected prelude/mode controls retain their own
source maps. No result is transferred across the main/service changes.
Delete-interruption1/2 stay combined RED;2’s lost branch and3’s corrected metadata
branch are separate passes. The completed-CLI text inside2’s failed metadata
assertion does not turn that branch into a passing result.
Revive1–3 remain RED at their compile/settings/tmux-fixture checkpoints. Only
main_test.go changes among the four declared maps; revive4 does not transfer
older results to its revised shared fixture.
Browser-delete1 and delete-final1 remain RED. The latter’s browser PASS closes
only its exact worker/receipt chain; the null failure and generic-decoder gap
remain open, regardless of the receipt’s intended root-only scope wording.
Shared-json-callers1/2 stay RED; callers3’s narrow PASS is not an all-caller suite
pass, and old successes are not transferred across support/main Ruby changes.
Null2/3 remain combined RED. Null4 fixes only the two fixture assertions and
repeats those failed controls; prior codec/team/browser successes remain at their
own source maps. Delete-final1’s original null failure is not reclassified.
The accepted root composition-5 summary also retains the earlier accidental
child-test extent/identity uncertainty (two descendant IDs unavailable). No
retrospective no-effects claim or reconstructed PID is supplied here.

## Exact artifact integrity

Each receipt below retains its own full input map. Full SHA256s are listed so
this handoff can be checked without asking lead to repeat per-log inspection.

| Artifact | Bytes | SHA256 |
| --- | ---: | --- |
| [r2c-fork-writer-negatives-3-result.json](r2c-fork-writer-negatives-3-result.json) | 1216 | `d0351867a171c14f1c4a5fd24f80899a1dd410744b2fdf56a99c1c7d2477d6f1` |
| [r2c-fork-writer-negatives-3.log](r2c-fork-writer-negatives-3.log) | 527 | `3cfad6875f6d750dd0fa800558f5d8cfbda376e513421c861ca441941a86d005` |
| [r2c-fork-writer-package-2-result.json](r2c-fork-writer-package-2-result.json) | 1575 | `80735a03ccec3c549835e08bc69214e55ec759db7b897bf18c7b4c002291d165` |
| [r2c-fork-writer-package-2.log](r2c-fork-writer-package-2.log) | 1368 | `9e85c1e9973941bfe962021db1efe6e0436dcda3f773fc7a2f5e8998d06d1bc7` |
| [r2c-fork-writer-package-1-result.json](r2c-fork-writer-package-1-result.json) | 1944 | `1d92395dfcf9c25d55b5a4290d6724e3280e1820b00c61abbcf1e044102c66e5` |
| [r2c-fork-writer-package-1-1.log](r2c-fork-writer-package-1-1.log) | 1525 | `df3e2416a4b7fb3bd24593703b2ce1e65b793e1d2e899eb949a675801a89f09a` |
| [r2c-fork-writer-package-1-2.log](r2c-fork-writer-package-1-2.log) | 249 | `e81a95884a490e147b192a4a1d0b3eae13caebac495f7d238b559ff7f3175e49` |
| [r2c-fork-retention-2-result.json](r2c-fork-retention-2-result.json) | 1708 | `fb7947a01d6882c72d524a4324ae0835dacf53b664f66ba37d62380d6d1d6f37` |
| [r2c-fork-retention-2-1.log](r2c-fork-retention-2-1.log) | 371 | `ce288ac56ce2d677c455031b6d37ff6e8a31e2655b256e23522e7029dcf1de7c` |
| [r2c-fork-retention-2-2.log](r2c-fork-retention-2-2.log) | 249 | `9ad6868f20e81a2f4ec12475419b6fde27b648e79e42c987043971c94f34d998` |
| [r2c-fork-saved-member-3-result.json](r2c-fork-saved-member-3-result.json) | 709 | `c14f6a77a5f618ad7226b4f77c5c03a8e33671ed74aa84c16bef834a377e624b` |
| [r2c-fork-saved-member-3.log](r2c-fork-saved-member-3.log) | 1051 | `c3e9bb2e5aec4be2a565e93b4481e692a1c0c67752f711d494fc3ca9b25cb107` |
| [r2c-fork-uploads-3-result.json](r2c-fork-uploads-3-result.json) | 1219 | `80aa5afcb7a86f362a867b94692dbca0bd67d7dde5b17ac4ae47f21fee6cd2d8` |
| [r2c-fork-uploads-3.log](r2c-fork-uploads-3.log) | 1621 | `a4f91c90b099baeb98a37ed2a9185b7bcbd543e25621b6a48f090197712b62d1` |
| [r2c-fork-browser-member-3-result.json](r2c-fork-browser-member-3-result.json) | 1690 | `8fbbaa80cadd44f711ccc3a7e07c36d10b9da5330a44b58603ce2c3fcc17a604` |
| [r2c-fork-browser-member-3.log](r2c-fork-browser-member-3.log) | 2515 | `6dd8b2aba2e8f8df976a8218b27c9be4e42dcf272446199ab7bb36e69aebc013` |
| [r2c-fork-browser-acceptance-3-result.json](r2c-fork-browser-acceptance-3-result.json) | 1254 | `0ca96b20f0455f782d9c4b4ac247aa1b87fa7096f30002d587f9793ae2cff1c9` |
| [r2c-fork-browser-acceptance-3.log](r2c-fork-browser-acceptance-3.log) | 357 | `27d031af439361d3593ffed2875c09d56f8a27f8e174ecddd51a345956459f3f` |
| [r2c-lifecycle-receipt-1-result.json](r2c-lifecycle-receipt-1-result.json) | 1808 | `9de12105168167598609d17dbea34028ce9944e21ad412474b4c68bdddca35de` |
| [r2c-lifecycle-receipt-1.log](r2c-lifecycle-receipt-1.log) | 8803 | `4e07150d142859c1382b1bbee856c1b63cd7c3463c77691f2c1e5e06778cd79b` |
| [r2c-lifecycle-capture-1-result.json](r2c-lifecycle-capture-1-result.json) | 1791 | `1eeb707da5eb8f9e8c16b415b2ab0009a137bf5e60952fca4e204d890b01e8fe` |
| [r2c-lifecycle-capture-1.log](r2c-lifecycle-capture-1.log) | 11990 | `fd09a36e0791c10fc49d3977dbb9dcc84aa33a3c90a6429debbb61782b9859a3` |
| [r2c-lifecycle-capture-2-result.json](r2c-lifecycle-capture-2-result.json) | 1636 | `a2336439a5b98fef210a7378c72b398bdeff1b8518eff57a90a377bf3455e54c` |
| [r2c-lifecycle-capture-2.log](r2c-lifecycle-capture-2.log) | 123 | `0170dafcc264122c14ec85cd2d578c4a148585f3ab7072ae2d132da8eeb201e8` |
| [r2c-lifecycle-capture-3-result.json](r2c-lifecycle-capture-3-result.json) | 3232 | `760d2c841c4d548965ab21377426c16c6e3b14d919bbf54e3681a1c634908cf6` |
| [r2c-lifecycle-capture-3-1.log](r2c-lifecycle-capture-3-1.log) | 381 | `cd3b47b94fee08dcd9a452e5c831d0c91302571b4681bb365edee6a27bbbaa55` |
| [r2c-lifecycle-capture-3-2.log](r2c-lifecycle-capture-3-2.log) | 591 | `fb038b14e6f6a8bb172a2b0f991e73c57cb1fc398f39e95cfac9a198c61cbf67` |
| [r2c-lifecycle-capture-3-3.log](r2c-lifecycle-capture-3-3.log) | 2129 | `e6188533bd53427fb53ed0c69ee383d7105458cdba03c49d6f9f3a2ddf771945` |
| [r2c-lifecycle-capture-4-result.json](r2c-lifecycle-capture-4-result.json) | 2700 | `a5a95ee5e0c0e34dd17e36162edf375896353f7ef6da05d14975ea71fce84dc3` |
| [r2c-lifecycle-capture-4-1.log](r2c-lifecycle-capture-4-1.log) | 449 | `cdb84674825d78512503bd49ee7a6d3a8c0b4c803229f694b0cc4867a119381a` |
| [r2c-lifecycle-capture-4-2.log](r2c-lifecycle-capture-4-2.log) | 2129 | `eabfa6f6abecf44f655ffbf79442e1c6138b8401e396c176588ea15f0613d1d4` |
| [r2c-lifecycle-ruby-owner-1-result.json](r2c-lifecycle-ruby-owner-1-result.json) | 982 | `825035df4014469ae3d373910993d5a55db62d450a7005d9e9dde0f4ecc3b7bd` |
| [r2c-lifecycle-ruby-owner-1.log](r2c-lifecycle-ruby-owner-1.log) | 257 | `173debe9da5d24d59206ced9f2efecbfbf413c6a46db9329e96e243f59b82c6d` |
| [r2c-lifecycle-removal-1-result.json](r2c-lifecycle-removal-1-result.json) | 2475 | `c4ca84c8777916dd4c257844def692c809bc4dffd133daaa82bcc8cb76f353b6` |
| [r2c-lifecycle-removal-1-1.log](r2c-lifecycle-removal-1-1.log) | 3437 | `a3aabe9d74557b59c09d9dbaba27edbc5b18399efe0acea970e75ca936fcf31a` |
| [r2c-lifecycle-removal-1-2.log](r2c-lifecycle-removal-1-2.log) | 1147 | `e65ea97c43862be7fdf01fe950a5788ea5c9cd413116e511d7f02d04aed1b25f` |
| [r2c-lifecycle-stdio-1-result.json](r2c-lifecycle-stdio-1-result.json) | 2548 | `0ab11fcd391c90ba4304f38b1bdadb3a62f4d586348f27284fa0489976f180c4` |
| [r2c-lifecycle-stdio-1.log](r2c-lifecycle-stdio-1.log) | 2102 | `339fd1afa4c9abc76d41b9d997af77a982672839ed660a9af4b617fff9e916ad` |
| [r2c-lifecycle-composition-1-result.json](r2c-lifecycle-composition-1-result.json) | 2288 | `6a921ddac887914ceb2f7f32c6ddc4ea9ee46e35115491ab0bc233719a8432e0` |
| [r2c-lifecycle-composition-1.log](r2c-lifecycle-composition-1.log) | 1432 | `8642e45cf105aca30058432a25a8e2c3e8027555b73c7c976633ee2336628c2c` |
| [r2c-lifecycle-composition-2-result.json](r2c-lifecycle-composition-2-result.json) | 2247 | `2f9ad4c7c4791e137a41223eb84197ba49e258b9934d1b42e673401ad765e318` |
| [r2c-lifecycle-composition-2.log](r2c-lifecycle-composition-2.log) | 1712 | `2fc055020bb2cfffdb4cbec09c705602a758cc96b2540276f638e882c0ca9d32` |
| [r2c-lifecycle-composition-2-incident.json](r2c-lifecycle-composition-2-incident.json) | 2850 | `dc472579b8ee1fec1dbbf3cf0f5cc75339cb3db890a1b1bf543db4eaa1ccade0` |
| [r2c-lifecycle-composition-3-result.json](r2c-lifecycle-composition-3-result.json) | 2346 | `6549f56e9120271aa6d434b9b6efc56c52fc5b532a464a323b7f6da71f9bad05` |
| [r2c-lifecycle-composition-3.log](r2c-lifecycle-composition-3.log) | 1428 | `2b98e659e33b856e640b642c1728b69c80a58c017c704103f00bfd75557e4aa2` |
| [r2c-lifecycle-composition-4-result.json](r2c-lifecycle-composition-4-result.json) | 2366 | `987ead3153905e033ae959faad39799d11f917812ce3be391ee45585125769b7` |
| [r2c-lifecycle-composition-4.log](r2c-lifecycle-composition-4.log) | 1428 | `9a7f54ff29c1ab16bd90b3944dc25f0a0c546131b3041a087b7e4b453b5f92d1` |
| [r2c-lifecycle-composition-5-result.json](r2c-lifecycle-composition-5-result.json) | 2515 | `643428ec0e73693cb0ad41c3bf2d8f6a085e49ecff2f12eedd9198912b82a09a` |
| [r2c-lifecycle-composition-5.log](r2c-lifecycle-composition-5.log) | 1332 | `c3a7aaa5ff642520bfa82a3808f6e0beb8ed5323551f5a5d7ca05dc2e4368925` |
| [r2c-lifecycle-composition-6-result.json](r2c-lifecycle-composition-6-result.json) | 2539 | `80f4e32c361ba62aa97153ea388e72d6602c647240f05976b06ec1f9e6afb34a` |
| [r2c-lifecycle-composition-6.log](r2c-lifecycle-composition-6.log) | 1334 | `963dca0f75035043afa0b4a8b4e5bf7d4fecfc05e9cd2144f19bf6cdb84dfc7a` |
| [r2c-lifecycle-fresh-1-result.json](r2c-lifecycle-fresh-1-result.json) | 2507 | `3eab52153430c20a9bec302fa960c66fa99983a039ced0adb3c3c4eed1540b4c` |
| [r2c-lifecycle-fresh-1.log](r2c-lifecycle-fresh-1.log) | 547 | `cd6b5dd98333d282f22c3668688b5748491e3d570875347acdfa506c47ae8f3d` |
| [r2c-lifecycle-owner-gaps-1-result.json](r2c-lifecycle-owner-gaps-1-result.json) | 3203 | `5be9174e7668d1b10e7473829eb2f8ce39954fb1a1a46e79efc26be84482ba67` |
| [r2c-lifecycle-owner-gaps-1-1.log](r2c-lifecycle-owner-gaps-1-1.log) | 217 | `75b151964e1a4eb97b9267af5688729c5e11d2e6cf0bf8b9dfaa1b968c7c867e` |
| [r2c-lifecycle-owner-gaps-1-2.log](r2c-lifecycle-owner-gaps-1-2.log) | 517 | `76e2ccd3a98441e6b0134990275a7b4b0e091eb0203134a0cd09b543a1203b9f` |
| [r2c-lifecycle-pending-1-result.json](r2c-lifecycle-pending-1-result.json) | 3338 | `305e11dc4d87acc0b8627384c3ddac02e0daa26f51ff3f2d326a0a961a95aff6` |
| [r2c-lifecycle-pending-1-1.log](r2c-lifecycle-pending-1-1.log) | 6861 | `e30b89cd238e021829ad801c1d29a9a79498edfb53e4d2f8de119fcf2c7ffd51` |
| [r2c-lifecycle-pending-1-2.log](r2c-lifecycle-pending-1-2.log) | 3648 | `66353a9459a8a05e4062d600ee6103fa528224ba2701114944cbb3c9fe1d2a12` |
| [r2c-lifecycle-pending-2-result.json](r2c-lifecycle-pending-2-result.json) | 2936 | `2fdcedf67ec468beb3a3dc94aa75cd46739214f918cae28d89ef789eb9618c01` |
| [r2c-lifecycle-pending-2.log](r2c-lifecycle-pending-2.log) | 3219 | `181601beef7481343e6520880d5ac6039b43ec835a7dc25fe2d5664b3044ba0d` |
| [r2c-lifecycle-interruption-1-result.json](r2c-lifecycle-interruption-1-result.json) | 2443 | `6914aef83aa2d8cc8068f6934bb8aa68a974da2d10421a58c38f7213031fc11e` |
| [r2c-lifecycle-interruption-1.log](r2c-lifecycle-interruption-1.log) | 736 | `1e5b617137b3a2566f60072ec8533b6ffb46234e1e6422dd2e6941a6f04fb55e` |
| [r2c-lifecycle-interruption-2-result.json](r2c-lifecycle-interruption-2-result.json) | 2471 | `35434ae7049ac7b517bde33202ad55a7286319af28568208a8d3899143728413` |
| [r2c-lifecycle-interruption-2.log](r2c-lifecycle-interruption-2.log) | 1669 | `7d76636a07862a7925ac7cfc3c741dedcfc8e25c7f916431a3ff5262cb0e84c3` |
| [r2c-lifecycle-delete-1-result.json](r2c-lifecycle-delete-1-result.json) | 2533 | `2b658d8f0e37a3a6f834fd103e209d5f3193fc700cd247bc46c2c5b5d33ac268` |
| [r2c-lifecycle-delete-1.log](r2c-lifecycle-delete-1.log) | 239 | `58e787aaa764306d988f21c2b7a8c26819cb6cf0a004d6a45774a90f5cd6acd4` |
| [r2c-lifecycle-delete-interruption-1-result.json](r2c-lifecycle-delete-interruption-1-result.json) | 2517 | `25f7207e6be3f0bd27d6497facccd3ea0c1954691559f3ce01bb6b1df07472c0` |
| [r2c-lifecycle-delete-interruption-1.log](r2c-lifecycle-delete-interruption-1.log) | 6680 | `560d2d89bfa0b538f3168610d21d34cd909cd8a32f4f2fbe68410018cf838bb3` |
| [r2c-lifecycle-delete-interruption-2-result.json](r2c-lifecycle-delete-interruption-2-result.json) | 2596 | `f2d2be512501941a3f469d3e9fd165de51dcbde1af9ff1f5b3110fbb810cc1fe` |
| [r2c-lifecycle-delete-interruption-2.log](r2c-lifecycle-delete-interruption-2.log) | 1117 | `05e23a682872ff958d7e501535e8993d0480edcb1f21f57f0da8576f3b16bd84` |
| [r2c-lifecycle-delete-interruption-3-result.json](r2c-lifecycle-delete-interruption-3-result.json) | 2510 | `7d2005eac9f7d951696126ebfa3c69f12353e8297cd84b551a27b2065ae5af7c` |
| [r2c-lifecycle-delete-interruption-3.log](r2c-lifecycle-delete-interruption-3.log) | 609 | `e31aa78667ed57e108cc1ee0c0e10bbc204677be08d7bfefab6c14bf276c5724` |
| [r2c-lifecycle-revive-1-result.json](r2c-lifecycle-revive-1-result.json) | 2533 | `0a84350ea2274043ba954b9902297ecdeca786e01d1a1607f7dd8f15d02f5b6e` |
| [r2c-lifecycle-revive-1.log](r2c-lifecycle-revive-1.log) | 568 | `6fefdd0f94e048e1eed0d3eda90c8e2bcebfb09d90f0d488fd99e8ea6a3535fd` |
| [r2c-lifecycle-revive-2-result.json](r2c-lifecycle-revive-2-result.json) | 2723 | `6b02fc6bd7663f8a3159d5500c1c6ec159d158cdfd4e60b9d35f347b40e73ea7` |
| [r2c-lifecycle-revive-2.log](r2c-lifecycle-revive-2.log) | 1977 | `ee1a662d8c8753a9faf1062eff048cbb0dc60aefec760896abb6d644c999683e` |
| [r2c-lifecycle-revive-3-result.json](r2c-lifecycle-revive-3-result.json) | 2802 | `a5233e3994b539f4dd252c97696efa79447b54e19527fd7fc0f6cca43c754806` |
| [r2c-lifecycle-revive-3.log](r2c-lifecycle-revive-3.log) | 761 | `0f5051c1430f0edec93bfe7b1ed362425f07cd6a4a75c97f43e69d461e6384a8` |
| [r2c-lifecycle-revive-4-result.json](r2c-lifecycle-revive-4-result.json) | 2751 | `fad0f9b8e0b7f5b2b8e6ffe861af60bb5dbfef52bcfc31e8de6dbfe103baeef2` |
| [r2c-lifecycle-revive-4.log](r2c-lifecycle-revive-4.log) | 445 | `7cf250eeb07f62b361402c6a8a6547d4b2b11f1ce128a6d62d81afb68b55bf91` |
| [r2c-lifecycle-browser-delete-1-result.json](r2c-lifecycle-browser-delete-1-result.json) | 2552 | `dbd0681e86ae2b6cf409248e5cc9a9e8b3ed824e834d6cc17004a66f21522fd9` |
| [r2c-lifecycle-browser-delete-1.log](r2c-lifecycle-browser-delete-1.log) | 1831 | `f06127274f581ca31749b96a6469b592c1dcbd0f96e1dc336aeaa06e4f6b15d2` |
| [r2c-lifecycle-delete-final-1-result.json](r2c-lifecycle-delete-final-1-result.json) | 2824 | `2dcbb85569a66d05cbc31d40d1259359f3e4ae003708bed9d84561cc58d773a6` |
| [r2c-lifecycle-delete-final-1.log](r2c-lifecycle-delete-final-1.log) | 2866 | `d925cd26e9136bc665da504c5752888edab574219686ddd2521a967d64258f47` |
| [r2c-shared-json-callers-1-result.json](r2c-shared-json-callers-1-result.json) | 5418 | `3d19a30ae74ed0448ea890ed46eec407ec9e4cca35baeb52603ba49628cf710c` |
| [r2c-shared-json-callers-1.log](r2c-shared-json-callers-1.log) | 4019 | `66884be032cc697554fda30e3e18398d468e76bd9e2e2af88d944345b13ff02e` |
| [r2c-shared-json-callers-2-result.json](r2c-shared-json-callers-2-result.json) | 5877 | `c4e76d58de29d943685ea4c5fd00c94e06a502ebf3a2aa812f316b75edfcc724` |
| [r2c-shared-json-callers-2.log](r2c-shared-json-callers-2.log) | 10859 | `cafafe12e8d205c3a7ccbb078ab36f624d8e7f7bf63b9ebb3e47754034bf1b40` |
| [r2c-shared-json-callers-3-result.json](r2c-shared-json-callers-3-result.json) | 5709 | `3bde374e38e1f679185f34e2b190ab1b9d0b405188a9dee746724d32ef0c8fee` |
| [r2c-shared-json-callers-3.log](r2c-shared-json-callers-3.log) | 523 | `c87b377d783c70c1402d3d94c8a2853f6990610468109940d2b6ce79abf9be9b` |
| [r2c-lifecycle-null-2-result.json](r2c-lifecycle-null-2-result.json) | 3295 | `fa5b6256347b662ca8dc1127c6665842e9058eb60d231bdace5d9a6fe82e9cf8` |
| [r2c-lifecycle-null-2.log](r2c-lifecycle-null-2.log) | 5398 | `ee27559f94a3c666c1a38548ba9dcc33fb75bd38e58cde12d80b3a0d62098dce` |
| [r2c-lifecycle-null-3-result.json](r2c-lifecycle-null-3-result.json) | 3843 | `dda84f714990215d6d557d2468d2b344dc8122a9652f7c26e93a6dcbc66b11b4` |
| [r2c-lifecycle-null-3.log](r2c-lifecycle-null-3.log) | 5752 | `a720eb24575ed6bbc33dbcb2acfab72e9d7cd76bfd5ee826071f50890414850f` |
| [r2c-lifecycle-null-4-result.json](r2c-lifecycle-null-4-result.json) | 3636 | `1e02c0abd365af4c293225f96f346567d2f249b1e452c9e15afa522ca04a7586` |
| [r2c-lifecycle-null-4.log](r2c-lifecycle-null-4.log) | 630 | `7f5efc3a47a8438bd319288e7d3fe021282eb6b8d3a82c4b372ce5eb95943ddd` |

## Next handoff inputs

Continue this same evidence package on **explicit B milestone messages**, without
polling, a watcher or repeated source inventories. The focused branch corrections
are recorded above. B has now supplied the terminal Ruby-owner1 receipt;
its syntax/owner-codec/journal scope, typed retained-removal proof and terminal
stdio/receipt/OFD primitives are recorded separately from composition6’s browser
earliest-owner archive PASS and fresh1’s direct CLI/partial-effect checkpoint.
Next dependency is B’s current startup instruction consumer, remaining finite
retained/current/capable-positive/refusal work and final docs/quicks/commit packet.
The demonstrated null full-journal prepass/CLI consumer is now scoped evidence
above; no unchanged positives were rerun for assembly and no packet was polled.
The pending-removal reader/HTTP guard checkpoint is now mapped above; it does not
close those lifecycle execution gaps.
Remaining refusal/browser-revive variants and real-native/full C acceptance remain pending. Composition2’s real-service extent
and unknowns remain preserved. No source freeze or duplicate receipt generation
is requested.

When B supplies the completed deliverable, add only its exact base/final head,
changed-path/diffstat, full/affected history and migration lineage, tests bound to
that final input, documentation inventory and remaining native/activation gates.
Those final packet inputs are **pending**, not inferred from current HEAD.
Reviewer0 remains the independent reviewer; this artifact neither performs nor
waives that review. No application/test/index/commit/pin/publication/lifecycle
operation was performed to assemble it. I0's only writer is this file.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-08-codex-version-update/
