# Independent final affected-lane rereview

Reviewer0; saved by lead from the completed read-only report.

Target: dev-workspace `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..9372184a45b5c88ad9d12d602362e3d0674d2615`, tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`.

Decision: original Blocking findings 1 and 2 are addressed in the inspected source. Original Important findings 4 and 5 are addressed. Original finding 3 remains partially unresolved in two concrete stock-protocol cases below. Fix them or record an explicit supported-boundary decision before proceeding under the review policy. No new Blocking finding. A1 is resolved by the accepted reduction.

## Important R3a: closed-child proof still rejects stock successful close receipts

Commit `c82c279adfd9b0bd98069641254c119ae967d7e9`. Lanes: general, risk, scope.

`portal/internal/maintenance/native_effects.go:293-300` requires a completed closeAgent item whose agentsStates[child].status is exactly shutdown. The new success fixture at `native_test.go:194` supplies that value. Stock rust-v0.164.0 does not promise it: `core/src/agent/control/legacy.rs:56-62` captures the child's status before shutdown_agent_tree, then `:96-106` returns that original snapshot. `core/src/tools/handlers/multi_agents/close_agent.rs:67-95` emits the snapshot into agentsStates. A normally completed child that is successfully closed therefore has status completed in that receipt; a running child can similarly retain its prior status. The App Server conversion preserves completed (`item.rs:1325-1327`).

The subsequent passive notLoaded, absent-loaded and terminal child-effect proof does not rescue this case because the hard shutdown equality still refuses. Thus the original permanent-WAIT defect for reconciled historical children remains.

Bounded correction: assess a successful stock close receipt using its real semantics alongside the independent shutdown/terminal-effect/absence proof already implemented. Preserve refusal of failed/ambiguous closure and later resume/work. Add an actual-shaped completed-before-close fixture; do not archive/load the child or introduce a scheduler.

Exact upstream references inspected read-only:

- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/agent/control/legacy.rs#L56
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/tools/handlers/multi_agents/close_agent.rs#L67
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server-protocol/src/protocol/v2/item.rs#L1325

## Important R3b: stock item classifier invents webSearch and sleep status fields

Commit `c82c279a`. Lanes: general, architecture, scope/risk.

`portal/internal/maintenance/native_effects.go:29-31` requires webSearch.status=completed and sleep.status=completed/interrupted. Exact stock rust-v0.164.0 `ext/items/src/web_search.rs` defines id/query/action/results, and `ext/items/src/sleep.rs` defines id/durationMs; neither has a status field. App Server ThreadItem wraps those shapes directly. Hence these cases always read status="" and refuse.

verifyDescendants scans the entire parent history at `native_effects.go:164-179`, so one completed historical search or sleep in a previous turn can prevent every later genuine maintenance wait, even when that turn has ended and there are no descendants. This broadens the false refusal beyond the original current-turn check.

Bounded correction: classify the real version-pinned shapes and use the actual lifecycle/turn evidence required to distinguish a completed historical item from an outstanding effect. Do not simply declare a currently ambiguous parallel effect harmless. Add stock-shaped historical search/sleep regressions plus rejection of genuinely unresolved effects. Supporting a hypothetical status-bearing variant is unnecessary.

References:

- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/ext/items/src/web_search.rs#L13
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/ext/items/src/sleep.rs#L10
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server-protocol/src/protocol/v2/item.rs#L409

## Original finding dispositions

1. RESOLVED IN SOURCE. continueParticipants now settles continuations without terminalizing. BeginRestoration persists the finite package/profile/outcome and owned restoration sets. Ruby's worker branches to that saved tail before activation/continue on recovery; portal checks and exact terminal eligibility/results precede FinishRestoration, which gates the terminal outcome and current Stop revision. Terminal/portal/before-finalize interruption tests preserve nonterminal state and retry without additional profile selection, HUP or continuation. Ordinary held/cold admission remains; no global bypass or root load is added. Native/systemd acceptance remains unrun.
2. RESOLVED IN SOURCE. Fallible provider/marker preparation precedes grant consumption. Consumed attempts retain PID/start/boot/cgroup/InvocationID and sequence. Live adoption checks the exact process, cgroup, listener ownership, marker tuple and passive RPC readiness. Replacement requires positive prior-process absence, same boot, a settled job-free empty unit/cgroup, no listener or recorded successful effects, reobserved before a same-tuple store compare/update. Failed evidence is retained; each replacement remains one-use and bounded to the same operation. Successful other-service attempts remain untouched. Store/helper tests and the revised VM source cover these boundaries; production-path execution is still required.
3. PARTIALLY RESOLVED. Compaction/image/hook/function-output/review inert history, full pagination and passive child cleanup are added, preserving missing/unknown/pending-effect refusal and avoiding native load/archive. R3a and R3b prevent closing the finding.
4. RESOLVED IN SOURCE. Cancellation and early recovery use the shared retirement path. It durably withdraws dispatch, uses the client's atomic exact prepared/absent discard, persists retirement afterward and reconciles accepted/submitting outcomes through the read-only receipt API. Unknown delivery remains unknown, is neither erased nor blindly resent, and prevents finalization while safe writer restoration can proceed. Focused before/after-discard and journal-prepared/ledger-submitting race cases cover the requested boundary. Client API/schema remains unchanged.
5. RESOLVED IN SOURCE. Shipped worker-claim calls RecoverPointer before Active-dependent admission. The locked repair validates the exact operation/profile and lower-hex 64-character creation identity and refuses corrupt/foreign/competing nonterminal records. Tests invoke worker-claim for missing-pointer repair and reject malformed digest or foreign ownership. No ordinary admission treats the orphan as absent.

A1. RESOLVED. Unused diagnostic status categories/method and associated claims are removed; documentation accurately scopes lock timing to ordinary switches and waits to operation status. No replacement telemetry subsystem added.

## Identity, settings, lanes and scope

- Verified `dev-session current` from `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed` prints the exact bound slug; both DEV_SESSION identity variables are absent, consistent with trusted thread binding.
- Live roster confirms reviewer0, review purpose, thread `01a182cd-7ee0-74d3-b251-99627f1e5f7e`, `gpt-6.1-sol/xhigh/read_only`. Saved settings unchanged; no nested agents.
- HIGH risk. Applied mandatory-change-review and all four references, retaining unchanged original conclusions. Reviewed corrective general, architecture, scope and risk behavior, refreshed-default interaction, VM assertions and final history. Did not redo unaffected client-source/full review.
- Corrective scope is 30 files +2594/-171; rereview delta is 34 files +2906/-208 including separately identified upstream four files +312/-37. Full own final diff is 65 files +10642/-67. Compared this with the five concrete defects and accepted user outcome. The new restoration, startup-attempt and notice-retirement records serve demonstrated crash/retry boundaries and stay finite in the current operation; native classifier/passive checks own a fixed native-version boundary. No general recovery service, scheduler, SQL engine, cold-load authority or global bypass was introduced. Remaining classifier fixes should reduce mismatched assumptions rather than add another framework.
- Observed corrective source milestone is 3f29d53c at 21:46:49 CET and final fold at 21:58:10 CET. Timestamps include parallel preparation/checks and are not an active-time total; overlapping member clocks were not added. Delivered evidence is committed correction source, focused quick results and history/input receipts, not native/VM usability.

## Exact ranges and history conclusion

- Full own series: `06246d3593c0fa7c9a9ccc2239ce3e2133335f29`; `ff1a6143a6b624bf6f360623c917a0ee087ff5be`; `d1093e1f5217863971e3eaa9dbad2e0391b067a0`; `c82c279adfd9b0bd98069641254c119ae967d7e9`; `4b7fefeb085aa230ffb1d4f381acbfb83a5a1f21`; `cf4e199e6ed37edd76fb19b9880260b458bd4e6f`; `9372184a45b5c88ad9d12d602362e3d0674d2615`.
- Inspected corrective behavior relative to original reviewed `d25b346de208a88e7113b4196b24a3f8a751f594`, separately assessing upstream `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..76c9ad4fbd877992464d2a7f2a1a2fe60db043b1`. Original final report remains applicable where unchanged.
- Independently confirmed exact clean HEAD/tree and merge base76c, prefold656a tree equality, byte-identical feature patch 2caa..3f=76c..937 (SHA256 `e6b92c5cffaebb5cdcd02ff3112d404d720d910ac3936804b641d4abb99a954b`), and exact upstream-only full-tree delta3f..937=2caa..76c (`053179f6b78a7cdc39f7f68142faef15752cc0b37241d166fea86a08a84dea1a`).
- Corrective follow-ups are folded into owning diagnostics/core/VM commits; no obsolete corrective approach or redundant repeated-pin stream remains. Seven logical commit groups and split remain coherent.
- Independently checked flake.lock, flake.nix, go.mod, go.sum and nix/workspace-portal.nix unchanged versus original reviewed d25b. Client remains `58300182763a01de7248ddf7c6cb9a4f0c6216cb..2ee1e8cf3df10b74ab753ed5f99b23585d71667a`, with the same single final pin, vendor input and native/llm-agents graph. No new client review performed or needed.
- NO SQL, native-version or submission-ledger migrations. Final initial private schema1 directly contains matching restoration, attempt and cleanup fields/readers/writer. Supplied provenance establishes no deployed/external intermediate maintenance state, so no transitional migration or obsolete compatibility reader is needed. Original capability values are independently unchanged; only the same three maintenance capabilities are additive. Supported legacy/no-maintenance-state reader installation and explicit natural-idle bootstrap are preserved; state-requiring rollback to unsupported packages still refuses. Old refreshed SHAs are preserved provenance, not literally merged commits.

## Refreshed default interaction

Inspected ancestry-rechecked raw interrupt callback for native utility descendants. It stays distinct from retained-root/member Interrupt, which continues recording maintenance Stop and managed retry intent. The default change does not modify outer package/lifecycle locks or pending-journal fences; explicit CLI archive retains lifecycle SH, while maintenance cutover takes EX and checks unfinished lifecycle operations. In-flight archive can invalidate waiting readiness and remains recovery-owned; it cannot run across cutover EX. Temporary descendants receive no maintenance continuation authority. No new interaction defect found. Maintenance does not call archive's destructive helper.

## Verification and acceptance limits

Inspected reported quick-check receipts, including final exact-head fullhost status0/104s, 258 runs/3496 assertions and held/quiesce6/28; selected new-default Go/maintenance tests and all/tagged compile/pin/whitespace evidence. Prior harness errors remain preserved and diagnosed, without source changes disguised as a rerun. Evaluation/tree/input equivalence is not native acceptance or a new Nix build.

Revised VM source faults after durable startup-grant consumption using a guest-only launcher barrier, binds consumed PID/start/boot/unit/invocation before killing that disposable target, proves termination, and checks same-operation one-use replacement, unchanged activation tuple, retained failed attempt, no second source HUP, first-observed-terminal restoration receipts, actual eligible pane state and held/cold history preservation. No production fault switch added. This scenario and exact-native direct/nested/drain/graceful-exit/queue-goal checks remain UNRUN. Fixtures currently do not provide real stock search/sleep/closed-child acceptance proof; R3a/R3b need focused regression coverage before that claim.

No tests/builds/native/VM/deploy/integration/claims/lifecycle actions or file writes performed by reviewer. Configuration/composition pin assessment, production deployment/usability and measured activation time remain outstanding.

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
