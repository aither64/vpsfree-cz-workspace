# AFFECTED INDEPENDENT FINAL REVIEW — G10 / W10 / CW162

No Blocking, Important or Advisory findings in the affected G9→G10 revision. The source-review gate is complete for this revision. Native/product/package acceptance remains unproven; this report is not a deployment, integration or lifecycle approval. Initial review-initial.md conclusions and lead's step9 acceptance of B1/I1/I2 remain intact in their unchanged scope.

## Identity and reviewed endpoints

Verified dev-session current from the bound tracking directory: 2026-12-10-codex-goals-support. Both DEV_SESSION_SLUG/DEV_SESSION_WORKSPACE are absent, matching the trusted thread binding. Live same-session roster retains reviewer0, purpose review, state ready, access read_only, saved gpt-6.1-sol/xhigh, thread 01a25f26-7d85-72f2-a335-9b760f0991fc. Own native session metadata matches that thread, tracking CWD and dev-workspace originator. Current native turn 01a2611f-18a5-7d72-8eee-76fb6ef869dd records actual gpt-6.1-sol/xhigh, danger-full-access execution policy and approval never. Reviewer read-only behavior/settings and independence were preserved; no authorship, overrides or nested agents.

Exact current heads/trees independently read, all three worktrees clean:

- CW d69f424f00757c503f34ec54aab0aa118ec137e4 → 162f2ace125c5324cc30f70f18971b0415651cd0, tree ff4dc9e23ecbbb1edbfb7017866443615a27708f, unchanged from initial review.
- DW installed/current-default 57aebea9033e3dd683e9563e57801ff4593c814a → G10 9ced49de14df473f8f133ae559b528233ae3d96d, tree fa5eda8d03bd0b2cae9108044f3a883dc469516f.
- Workspace 2dddf8739b043d944dd139b90d60b33cf68d02bd → W10 7b4f25bfd53a1e45383ea625a758afdb27ac8b0d, tree f1e220394de55ba581b41bdfe14574dadcb4faf5.

Affected substantive revision: DW G9 6dcc0944ff93ca285742147b60461bc4506a4f9f → G10, exactly recovery_input.go, recovery_input_test.go and goal_product_native_test.go, folded into owning P2 42e61ad661131e30069a1c2c19a111d6d20fbe50. Default Git diff is 362+/18-, net344. The supplied 364+/20- discrepancy is explicitly disclosed; exact source identities rather than line counts bind the accepted delta. Reviewed the current packet, design G9 Stop/recovery and held-input brief, initial report, P2 evidence, P4 CURRENT/LAST G10/W10 closure, final source and relevant neighboring consumers. Mandatory skill and all four lane references were read; applicable repository/workspace and documentation/performance guidance applies. No unrelated earlier lane review was repeated.

## General lane — no findings

The new gate is correctly ordered in portal/internal/web/recovery_input.go:139–190:

- ReconcileSendWithOptions still runs first. Accepted/queued receipts use existing finishColdReceipt before policy admission; errors/unknown outcomes return unchanged.
- Existing saved RequestID/mode conflicts retain precedence. An original must pass IsPreparedSendWithOptions before a policy error can become MessageNotSentError. Missing proof remains UnknownSendOutcomeError, unavailable proof remains its original error, and neither is repaired by preparation.
- The passive recoveryPolicy call at line179 precedes any NEW PrepareSendWithOptions, next-settings write, load, settings activation or Send. Refused new work leaves no fresh preparation to obstruct policy Retry.
- Post-preparation exact proof remains. The returned early policy is discarded, preserving original TurnOptions/digest/ID ownership. The final loadRecovery policy read and all identity, runtime/pane, work, mode, socket-epoch, Send and publication checks remain.

Inspected actual CW ReconcileSendWithOptions/IsPreparedSendWithOptions and DW binding-lineage reconciliation, member turnOptions, recoveryPolicy/loadRecovery/finishColdReceipt. Native submitting or queued uncertainty cannot fall through as a positively absent attempt; prepared proof checks exact text/context/options and no queue attempt. Accepted old-epoch receipts retain the existing no-new-epoch permission rule. Member policy remains its own saved role policy; lead pending consent is not inherited by members.

The native fixture's corrected oracle matches the actual product owners. Composer Stop preserves RecoveryStore subscription permission; it pauses the goal and delegates interruption/cancellation rather than creating a session hold. The new exact recovery-record comparisons detect unintended permission changes after Stop, off/pending/Retry and negative input. Native paused/interrupted continuation, configured-client idle, canceled sixth model request, exact six requests, native identity/accounting/settings and unchanged turn-list/no-restart assertions remain. Separate pre-existing held-Retry coverage is not reinterpreted as composer Stop behavior.

The public pending refusal oracle matches CW adapter/handler source: MessageNotSentError becomes NotSubmitted, HTTP503/message_not_sent/notSent, with the cause privately logged synchronously. The fixture captures a bounded log section immediately around its single isolated request and requires the exact method/route/wrapped pending cause on one line; unrelated/split-method/path/cause cases refuse. It also compares the configured submission export and requires resolved attempts. It does not expose private errors or accept arbitrary HTTP failures. This source analysis does not claim that the current fixture has executed.

## Architecture/repetition lane — no findings

The passive admission read reuses the existing policy owner and does not become an options, execution or receipt owner. The small local checkPrepared closure intentionally shares one exact proof for an existing original and the post-new-preparation checkpoint; the two call sites have distinct sequencing purposes. No duplicated policy parser, new API/store/schema, provider/Pi path, callback framework, cache, scheduler or replay machinery was added. Existing runtime EX ownership serializes the action against ordinary policy activation. Cost is one additional action-scoped local policy resolution, not recurring native/history work. Consumer direction and authority boundaries remain as in the initial review.

## Scope/proportionality lane — no findings

Compared current user outcome/non-goals, three-file diff and recorded milestones before detailed analysis. The 24+/5- production change fixes a demonstrated supported held-input sequencing gap within native automatic-goal support; the larger remainder is focused receipt/error/permission coverage and correction of the existing combined fixture. Full current DW90 +7394/-241 (cumulative105 +8386/-362), CW17 +1605/-6 and workspace6 +35/-35 remain context, not independent authorization. The historical repeated native failures/settings portion are honestly unexecuted milestones, not new product scope. This correction stays within existing owners and avoids a new recovery framework or exhaustive native matrix. No optional hardening expansion is required by this review.

## Risk/compatibility lane — no findings

Original unknown outcomes and saved immutable attempt proofs retain priority over pending-policy admission. Pending remains refusal, not evidence that an unproven original was unsent. Absence/off/effective-on retain existing input behavior; malformed, foreign, unavailable and pending policy refuse new work before durable preparation. Reconciliation and the exact original same-ID path are preserved; the new check neither deletes original attempts nor grants implicit execution. Late checks remain authoritative under original locks. Composer Stop and policy Retry preserve existing recovery permission, including genuine holds. No native config, public contract, persisted format, cross-project protocol, deployment order or permission relaxation is introduced in G10.

## History, streams and migration conclusions

Independently inspected current complete DW series from c014 through installed57a and final five own commits, G9→G10 range-diff/final tree delta, and workspace final two-commit series/pin delta, retaining initial original-F/cumulative provenance conclusions for unchanged scope. Final DW own series remains f8234bdb pin / 42e61ad6 P2 / 453e7c79 P3 / 7e81a4a5 P5 / 9ced49de separate D. Range-diff confirms only P2 changes versus G9; pin/P3/P5/D patches are equal. Fixture and focused recovery tests belong to that behavior. Installed five commits remain unchanged ancestors. No residual fixup, superseded implementation, abandoned compatibility reader or obsolete unmerged iteration was introduced. Retained F/G/G2…G9/W9 backup refs are provenance, not redundant commits in the final series.

Single-stream consolidation remains sound: one aligned CW dependency selection in DW; workspace M29b plus ONE amended nested DW runtime-selection commit. W9→W10 changes only nested DW source identity/URL/hash metadata; CW/extension/siblings/follows stay unchanged in the inspected diff and supplied full37/11 graph proof. There is no redundant intermediate-pin exemption based on development deployment or publication. Initial model/default and unaffected consumer conclusions are preserved.

NO database or native-goal migrations. G10 changes no schema/journal/store/native format and introduces no transitional reader. First-unreleased policy1/browser6 remain final forms, and supported predecessor request/draft/Pi formats and original recovery contracts remain intact. Migration lineage remains sound within reviewed scope.

## Documentation placement and preservation

No new product-documentation change is necessary for this sequencing fix: docs/automatic-goals.md already promises pending Send/Resume fencing and receipt reconciliation; docs/workspace-portal.md owns the conversation Stop/session recovery distinction. Source comments record why early admission follows original proof, and design/P2/P4/session records correctly hold this incident, exact checks and execution history. Existing README/session/portal/provider entry links retain discoverability; authoritative project contracts stay project-owned. No moved/removed prerequisite, recovery/upgrade path, warning, old anchor or duplicated authoritative contract is introduced. Prior documentation placement/preservation and consumer conclusions remain valid; no unsupported new procedure is claimed verified.

## Evidence and residual limits

Owner evidence, not reviewer execution: current modeled recovery PASS2.484s (14 top-level/33 subcases) and tagged compile-only PASS0.069s; prior pure pending-refusal0.072s/compile0.066s have distinct inputs. Exact G10 CI48609158652/attempt1 SUCCESS is supplied by lead/runtime9d0ea9ad, not queried here. CW exact CI and prior unchanged quick scopes retain their original attribution. No test pass establishes final native/product/settings/package acceptance.

Current native fixture3406 assertions remain UNEXECUTED. G9 actual FAILED8.45s/Go8.539s at the wrong hold oracle remains failed, with its native Stop milestones separately observed; later policy/settings assertions remain unrun. Earlier native failures/INCOMPLETE/results/resolutions are distinct. Rich package evaluation/build still requires the declared patched Pi SDK source prerequisite. The proposed next bounded native/package batch remains lead-owned and must use its current reviewed inputs and original fresh-operation requirements; no broader matrix is requested.

## Commands/effects

Read-only identity/environment/roster commands; cat/sed/nl/rg/wc; git --no-optional-locks rev-parse/status/log/show/diff/range-diff; Python projection of own native identity/turn context. Several reads with a wrong relative path returned missing-file and were corrected with the owning worktree/path; no state changed. No tests/build/eval/native fixture/service/CI query/dispatch/poll/fetch/push/edit/stage/index/commit/resource/deployment/integration/lifecycle action. No active command session, cell, native/helper child, service, delayed or background effect remains.

Phase: affected independent final source review complete, no findings. Remaining: lead disposition and separately authorized bounded native/product/package verification, then any later deployment/integration decisions. Current session remains open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/
