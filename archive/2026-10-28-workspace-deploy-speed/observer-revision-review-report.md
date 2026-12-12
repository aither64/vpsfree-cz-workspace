# Independent material-revision review

Report from reviewer0, retained thread `01a182cd-7ee0-74d3-b251-99627f1e5f7e`, received by the lead on 2026-10-29. Saved by the lead because the reviewer is read-only. Frozen targets: runtime `1acfb443b8024eb9129519ca919f5257fc18bdbd`, client `b7940de051e56a2d98f109bc8149544312bc21ba`. Later remediation is outside this report.

## Decision and findings

FOUR Important findings; no new Blocking finding. Fix or explicitly record a decision on each before proceeding under mandatory-change-review. This completes the original assigned review. Subsequent remediation commits and the planned private digest projection are outside this report.

### 1. Important: live-completed current-turn search/sleep is vetoed by historical cleanup; final completion proof omits the same evidence

Lanes: general, architecture, risk. Runtime core commit `cb150ae1b9aeb8fac34177a88adae5128da4df7c`.

`portal/internal/maintenance/native_effects.go:210–226` sends every parent item to `terminalNativeEffect(item, containingTurn=="completed")`. The helper refuses stock statusless webSearch/sleep without that evidence (:29–35). VerifyWait requires the source turn to remain inProgress (`native.go:173`), and invokes verifyDescendants before obtaining live proof (:181–184). Continuous watch → turn/started → real search/sleep started+completed → foreground maintenance_ready is therefore refused once the completed effect appears in history. The reducer recorded the actual completion (`observation.go:251–258`), but this authority is not reconciled with the historical check.

A second veto remains in verifyCurrentCleanup: `native.go:261` calls terminalNativeEffect(item) without completion evidence. Correcting only the parent pass does not fix readiness.

VerifyFinished also first proves the exact source turn completed (`native.go:286–290`), then calls terminalNativeEffect(entry.Item) without passing that known fact (:323–324). Fixing readiness alone would still strand that turn at source/destination finish reconciliation.

Impact: legitimate sequential-tool turns cannot cooperate; after readiness correction alone they can drain yet remain recovery-required without continuation. Tests cover reducer completion and old completed historical turns separately, but omit this integrated lifecycle.

Requested bounded remedy: reconcile exact current thread/turn/item terminal evidence from continuous live observation in BOTH readiness cleanup passes; keep unobserved/ambiguous/pending current effects refused, independent descendant/background cleanup and final reproof. VerifyFinished should use its already-proved completed containing turn while preserving original MCP identity/arguments/result checks. Cover readiness AND finish with integrated positives/negatives. A new projection/contract needed for this reconciliation requires its assigned affected review; this report does not approve that new design.

### 2. Important: stock image-generation start permanently poisons observation

Lanes: general, risk/protocol. Same core commit.

`portal/internal/maintenance/observation.go:203` recognizes imageGeneration, but :219–221 requires every non-search/sleep started effect to have status="inProgress". Exact stock rust-v0.164.0 `ext/image-generation/src/tool.rs:163–175` emits status="in_progress". App Server preserves the extension string; it does not normalize it into the other effect enums.

A real image start sets observation-invalid/priorEffects/abnormal. Completion cannot restore coverage, and later turn/started retains prior-effects-unresolved (:151–160). TestObservationExcludesParallelEffects invents imageGeneration.status="inProgress" (`observation_test.go:57–79`), masking the mismatch.

Requested remedy: classify the actual pinned image-generation spelling in the owning per-kind predicate, retaining unknown-status/outstanding-effect refusal. Cover stock-shaped start/completion followed by maintenance and a later turn. No arbitrary spelling compatibility layer is needed.

Official tagged source inspected read-only:

- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/ext/image-generation/src/tool.rs#L163
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/ext/items/src/image_generation.rs#L38
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server-protocol/src/protocol/v2/item.rs#L1004

### 3. Important: duplicated finish cleanup rejects terminal declined commands without an exit code

Lanes: general, architecture/repetition, risk. Same core commit. The stricter branch also existed at937 native.go:274–278, but is directly on the newly assessed final-flush completion path.

`portal/internal/maintenance/native_effects.go:62–74` accepts commandExecution.status="declined" without an exitCode; completed/failed require a real exit code. VerifyFinished calls that predicate, then immediately imposes an unconditional exitCode requirement for every commandExecution (`native.go:326–330`).

A valid declined/no-process command in the maintenance-finished source turn is rejected despite the owning classifier accepting its terminal state, blocking source/destination completion and continuation after drain. Stock App Server item.rs:317–325 exposes optional exit_code, and :1085–1117 includes/preserves Declined. This is concrete drift between two production cleanup rules.

Requested remedy: rely on the owning status-aware terminalNativeEffect predicate; remove the duplicate stricter condition. Cover declined-current-turn through exact finished proof, preserving completed/failed missing-exit/background negatives. Do not synthesize an exit code.

https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server-protocol/src/protocol/v2/item.rs#L1085

### 4. Important: VM owner+worker-loss scenario requires a Finished flag production intentionally never establishes

Lanes: general, risk/acceptance. Commit `1acfb443b8024eb9129519ca919f5257fc18bdbd`.

`nix/tests/workspace-maintenance.nix:610` unconditionally requires participant.finishPublished AND participant.finished, including assert_continuations(result, suppressed=True) at :1044.

The new loss case holds final inference after real MCP completion, proves the source turn still active via the retained tail, stops its observer, kills the original worker, THEN releases final inference and proves native exit before recovery (:1005–1034). The worker cannot set Finished while completion is held. Recovery finds source absent and records ExitProved only (`maintenance_cutover.go:305–314`). continueParticipants skips suppressed participants before destination VerifyFinished (:351–353). No other production writer sets Finished for this path.

Safe recovery with durable suppression/no obligation therefore necessarily fails this assertion. It would pressure production to claim proof it intentionally did not obtain.

Requested fixture correction: require finish publication, durable suppression, no obligation/dispatch and unchanged identities/leases on this path. Independently inspect actual completed source/tool history for saved-checkpoint assertions without requiring persisted Finished. Keep Finished mandatory for qualifying continuation actors. Do not set it from process exit to satisfy the fixture.

## Identity, settings and method

- dev-session current from `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed` matched the exact bound slug. Both DEV_SESSION variables absent, permitted by trusted developer binding.
- Live roster reconfirmed reviewer0/thread01a182cd-7ee0-74d3-b251-99627f1e5f7e, purpose review, ready, gpt-6.1-sol/xhigh/read_only. No overrides, authored source or nested agents.
- HIGH risk; all four lanes: general, architecture/repetition, scope/proportionality, risk/compatibility. Mandatory skill/all four references, applicable guidance, affected AGENTS, packet/current design, diagnosis, receipts, source/tests/docs/history inspected.
- After remediation began, inspected frozen committed objects using git show. No edits/report writes, tests/builds/native/VM execution, fetch/push/publication, deployment/integration, claims or lifecycle actions.

## Exact ranges and whole series

- Runtime `d0e4318cb1872feb69f3109f032870c310f14bdf..1acfb443b8024eb9129519ca919f5257fc18bdbd`; tree6be2f94f49d64910fc49c9240212d145145109a7. Merge base independently confirmed exactd0. Seven groups: bad9d57b,7ce7fae6,9f1b22c9,cb150ae1,8e926457,c0cf376d,1acfb443.
- Client `58300182763a01de7248ddf7c6cb9a4f0c6216cb..b7940de051e56a2d98f109bc8149544312bc21ba`; tree39c2892dca3e7745fe7f888c04bf3ca66e633624. Three groups: unchanged792c3b09,unchanged2ee1e8cf,b7940de0. New observer API four-file delta inspected; unaffected earlier content conclusions retained.
- Clean at assignment/initial inspection. Later fixes are outside these frozen conclusions.

## Scope and proportionality

Compared actual user outcome/limits with runtime80files+14110/-85, delta from93758files+5122/-354 including upstream18 paths, and client observer delta4files+911/-14. Milestones show original source beginning18:10 Oct28, concrete observer units23:37–00:19 and consolidation00:31 Oct29. Calendar span is not summed active work.

Growth merits scrutiny, but follows a demonstrated stock-native capability failure and accepted cooperative pause/update/continue. History-only polling cannot provide pending/effect absence proof. Idle-only switching would discard the accepted covered-turn capability. The smallest credible solution here reuses the existing subscription, finite process-local reduction, local owner control and normal profile/systemd machinery. No demonstrated need authorizes a general stream service, scheduler, cold-loader, offline parser, force path or durable event log; none is introduced. Findings require local corrections, not broader hardening. No separate Blocking scope finding. Actual native acceptance is the next meaningful milestone; speculative additions remain out of scope.

## Architecture and behavior

- Provider owns transport ordering, detached tap, generation/watch boundaries and irreversible exact write freeze. Runtime owns semantic current-turn effects, host authority and recovery. Actual consumer activity.go is selected through matching Go/Nix pins. Generic Send/ConditionalSteer behavior is unchanged by this opt-in API.
- Inspected callback/client lock ordering, write/freeze races, reconnect/pending-RPC refusal, watch retirement, recorder close and Server/serve HTTP/application/resource joins. No additional concrete client defect found. Bounded memory-only/no-recursion callbacks are a necessary API constraint.
- Tail retains the same portal/activity reader; maintenance does not Subscribe/resume to manufacture coverage. Missing start/gap/poison/owner loss refuses proof. Persisted references do not establish coverage. Original-call finish permission remains local to a successful bounded Wait and unavailable to reconstructed/replacement handlers.
- Typed1000/1001 close still invalidates coverage. Exit-before-history requires exact retained owner/item, no prior poison/positive active-after-close, global drain and successful source exit. Ordinary target activation creates no Finished/ResumeObligation; passive destination proof precedes continuation. Abnormal loss stays suppressed/recovery-owned. Findings1/3 do not justify weakening these boundaries.
- Public status stays bounded and excludes private inputs/native metadata; origin/profile/workspace/operation controls remain. No new remote authorization bypass found within the trusted-local-operator boundary.

## History, pins and commit split

Independently confirmed b794 tree equals preserved90a22ddb; runtime1ac tree equals preserved40f32de8 with empty diff; UI blob exactc89ef4cda77f21b8a7da1c3a487de03df9825863. Complete series, range correspondence and path inventories assessed. One observer commit folds9ff+90; one final client selection7ce7fae6 replaces ff1/13ba/153/c693. Native/VM/lifetime follow-ups are folded into owners. No obsolete own-branch implementation or redundant repeated pin stream remains.

Split is coherent: HTTP lifetime, dependency selection, observational diagnostics, inseparable final maintenance schema/readers/MCP/host/lifetime/recovery, UI, native fixture, VM/CI fixture. Supporting tests/docs stay with their behaviors. No unrelated independently reviewable subsystem is bundled into core.

Independent lock comparison shows only codex-web changed. Finalb7940de0, Gov0.0.0-20261028232558-b7940de051e5, source narHashsha256-m6ZPmnXvZ4mpGi8cgMRWPYpekPKhKwndN2JuXjR9frk=, vendorHashsha256-AmMvOkdH3ujkguYs5I9fCyw+E6xG8NqoXOZS82x2Yo8= agree across final five pin files. Native/llm/catalog/unrelated locked graph unchanged.

Upstream: independently compared all18 path additions/deletions76c..d0 with c693..40f32: exact edit bytes match. All16 upstream-only final blobs equald0; all78 feature-only blobs equalc693. Feature stable patch ID identicaled4e89b399bbc8c186561757cfc9396f97599904. Onlyserver.go/workspace-portal.md overlap, in separate hunks. Whole binary diff text differs in blob indices/hunk context; per-path edit/blob and stable patch evidence establish the stated rebase result.

Upstream passive archive corroboration uses existing HistoryReader under cancellation/admission and joins before history close. Request-local directory reads cancel with HTTP and do not enter the observer tail; v65 assets preserved. Earlier archive utility interrupt/outer SH/EX/journal-fence conclusions remain. Inherited deployed/default4a..2caa and76c/d0 are preserved ancestor context, not own unmerged scope. Historical nonancestor feature SHAs remain provenance, not literal integration claims.

## Migration and compatibility

NO SQL, native-version or submission-ledger migrations. Initial private operation/active/startup/capability JSONschema1 directly introduces final readers/writer/worker/MCP, startup attempts, restoration/Stop/notice receipts and owner references together. No supported deployed/released/externally consumed intermediate maintenance format is evidenced; only disposable unit/failed-native state. No transitional migration or obsolete dual-format branch shim. Observation remains volatile; lifecycle/cluster/legacy/Unknown/submission contracts preserved.

Reader installation preserves startup arguments; explicit natural-idle bootstrap enables MCP. Older source lacking observer capability falls back naturally without notice/obligation. Unsupported rollback readers refuse retained maintenance state and require forward recovery. No native upgrade/coordinated fleet-node update. Later configuration/workspace generated selections require their own history/input assessment.

## Earlier findings

Original1 restoration/finalization,2 consumed startup recovery,4 notice retirement,5 pointer repair andA1 reduction retain resolved-in-source conclusions. Original3 closed-child stock receipt and completed PRIOR-turn search/sleep correction remain present; findings1–3 expose live-map/completion integration defects. Earlier reviews do not accept this material proof/lifetime.

## Verification and residual gaps

Inspected supplied exact quick receipts: final110.690s/exit0 has nonzero16 archive,8 directory/asset,6 HTTP/tail/Close race tests, compile-only/tagged compile, pins/browser checks. Frozen application Go/relevant races, host258/3496 and held6/28 retain their fingerprint scope. Missing standalone watcher logs/inconsistent timing estimates remain disclosed. Client focused races/compile/CI and modules realization retain actual scope. Evaluation/input identities are not product/native/VM acceptance.

Revised exact-native FIVE cases and production VM behavior are UNRUN, not waived. Fixtures use ordinary activity ownership/native events and actual declared exec/FIFO effect refusal; pending history must not be fabricated. Acceptance still must establish stock event shapes/order, direct/nested policy/foreground blocking, other-effect refusal, same reader after all writers join, typed-close/final flush, exact HUP/drain/exit, retained queues/goals/settings/cold absence, selective continuation/Stop, startup/terminal receipts and owner+worker-loss recovery. Fix fixture4 before its VM run. No deployed usability, total activation-speed improvement or composed production closure is established.

Lead reports narrow image/VM fixes and planned TerminalStatuslessDigests projection separately. I did NOT inspect or accept later objects. Lead can directly verify narrow requested fixes; the additive private projection receives separately assigned affected general/risk review after committed quick checks. Keep native/VM held until dispositions permit them. Deployment remains withdrawn; integration unapproved; session open.

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
