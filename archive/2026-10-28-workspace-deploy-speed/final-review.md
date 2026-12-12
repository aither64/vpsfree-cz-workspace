# Independent final review

Reviewer0, session `2026-10-28-workspace-deploy-speed`. Saved by lead from the read-only reviewer's complete report. Advisory A1's exact diagnostics commit ID incorporates the reviewer's subsequent transcription correction; findings and conclusions are unchanged.

Decision: **NOT ready for long integration tests.** Two Blocking findings must be fixed first. Three Important findings require a fix or an explicit recorded decision. One Advisory diagnostics gap is below. All findings concern the committed runtime range; no client-source defect found.

## 1. Blocking: terminal state precedes required restoration

Lanes: general, architecture, risk. Commit `75bdb7594c9b8ce12c8c836d7bafb74fa39402f7`.

Evidence: `libexec/workspace-maintenance.rb:338-342` calls action=cancelled before restoring terminals and drained portals; `portal/cmd/workspace-portal/maintenance_cutover.go:499-507` marks complete/cancelled before the Ruby restoration at `workspace-maintenance.rb:280-286`. On a crash or restoration error in either window, the next worker returns immediately at `workspace-maintenance.rb:215-217`. Its rescue's recovery-required action also deliberately leaves terminal operations unchanged (`maintenance_control.go:391-398`). Ordinary maintenance/transition fences accept terminal state.

Result: cancellation can strand stopped portal/terminal writers; a successful update can strand quiesced terminal clients. Supported `maintenance recover UUID` cannot finish these effects, and other transitions can start before restoration is complete.

Required bounded fix: keep restoration as an operation-owned, retryable step; publish terminal outcome only after recorded restoration succeeds. Preserve exact workspace/root/incarnation and ordinary admission rules, rather than globally bypassing them. Add interruption/failure coverage at both restoration boundaries and prove recovery retries only owned restoration.

## 2. Blocking: consumed startup grant cannot recover after launch failure

Lanes: general, risk. Commit `75bdb759`.

Evidence: `libexec/workspace-host:1748` consumes the grant before provider validation, marker write and exec. `portal/internal/maintenance/startup.go:123-134` preserves prior Invocation on authorize retries; `:168-169` rejects every already-consumed grant. No exposed action reconciles or replaces a failed consumed grant. `maintenance_worker_command` retries activation using the same startup record. The VM fixture at `nix/tests/workspace-maintenance.nix:491-510` deliberately fails ExecStartPre and asserts that consumption never occurred; it does not exercise this window.

Trigger: after ConsumeStartupGrant is durably written, run-codex is killed, exec fails, or the admitted native exits before startup is finalized. Source native has already shut down. Target remains pending; each replacement systemd invocation is refused and repeated maintenance recover cannot start native.

Required bounded fix: reconcile the recorded invocation and exact target tuple inside the owning operation. Safely distinguish a live/successful launch from a proven terminated failed launch before authorizing any replacement; retain uncertainty instead of blind reissue. Add a post-consumption/pre-success regression and recovery evidence.

## 3. Important: readiness rejects inert history and closed descendants

Lanes: general, scope, risk. Commit `75bdb759`.

Evidence: `portal/internal/maintenance/native.go:180-196` skips only userMessage/agentMessage/reasoning/plan, requiring status on every other item. Stock rust-v0.164.0 ThreadItem defines contextCompaction, imageView and other inert items without status. A turn with such a completed item plus the correct pending maintenance call is refused as other-tool-effects-unresolved.

Separately, `native.go:143-147` rejects any unarchived descendant, without considering whether it was closed. Exact upstream rust-v0.164.0 `core/src/agent/control/legacy.rs:50-107` closes the spawn edge and shuts down the child without archiving history; `state/src/runtime/threads.rs:1245-1274` traverses all descendant edges without an open-edge filter. Thus an old closed child remains a permanent blocker even after proper reconciliation.

Result: ordinary long turns after compaction, or roots that previously used and closed temporary children, cannot cooperatively pause. Retrying the same call never repairs the condition.

Required bounded fix: distinguish known inert history and resolved/closed child state from executing or uncertain effects. Do not load/archive cold histories or add a child scheduler. Add completed-compaction/image and closed-child tests, retaining rejection of real pending parallel effects.

Upstream evidence, inspected read-only and not executed:

- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server-protocol/src/protocol/v2/item.rs
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/agent/control/legacy.rs#L50
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/state/src/runtime/threads.rs#L1245

## 4. Important: cancellation leaves known-unsent notice attempts unresolved

Lanes: general, risk. Runtime `75bdb759`; relevant client contract `792c3b09c7f6901a415ca8920b70cd1a46beddb9`.

Evidence: `maintenance_control.go:718-719` returns immediately on CancelRequested, before the only DiscardPreparedConditionalSteer path at `:779-793`. The cancelled action at `:596-605` only sets cancel/phase. `workspace-maintenance.rb:338-342` does not retire notices, and terminal recovery returns immediately.

Trigger: ConditionalSteer creates a durable prepared attempt and receives a proven no-effect refusal; the worker records refused, and cancellation arrives before the next retirement pass. A crash after preparation provides a similar boundary.

Result: the operation becomes cancelled but its private prepared notice remains unresolved forever. `codex/client.go:3291-3307` counts steered prepared entries as unresolved, so later execution-idle/submission checks fail. Client tests explicitly confirm this contract.

Required bounded fix: durably record the terminal notice disposition and retire only exact proven-prepared attempts as part of cancellation recovery. Preserve accepted/submitting/unknown outcomes for reconciliation; never resend a terminal notice. Cover cancellation between refusal persistence and discard, including retry after interruption.

## 5. Important: shipped recover cannot repair interrupted creation

Lanes: general, risk. Commit `75bdb759`.

Evidence: `portal/internal/maintenance/store.go:294-297` writes operation.json and then active.json. An interruption between them is explicitly recognized by Active at `:223-234` as errMissingActivePointer. Only Create's exact retry repairs the pointer (`:270-282`). `maintenance recover UUID` starts a worker which calls worker-claim, not Create (`workspace-maintenance.rb:48-49`, `:212-214`); require_no_foreign_maintenance! later calls Active and refuses at cutover. Retrying switch constructs a new operation ID and likewise hits the orphan fence.

Result: an otherwise valid prepared journal can fence future transitions without a supported recovery command that can complete or cancel it. TestMissingActivePointerFencesUntilExactCreateRetry tests a lower-level recovery operation unavailable through that command.

Required bounded fix: make exact operation recovery reconcile initial pointer publication under the existing store lock, checking that no competing active operation owns it. Do not interpret an orphan as absent. Test interruption between these two writes via the supported recovery boundary.

## A1. Advisory: documented diagnostics are not emitted

Commit `4993a9c19d01c66a5aca92e7a934f185889dd6ba`, plus integration in `75bdb7594c9b8ce12c8c836d7bafb74fa39402f7`.

`docs/workspace-portal.md:846-852` promises separate state-integrity-refusal / execution-idle-wait status records and lock timing. Recorder.status exists, but no production caller emits either category; lock timing is wired only on the ordinary switch path, not the maintenance worker's EX acquisitions. Wire the already intended observations or narrow the claims/remove unused surface. This does not require a new telemetry subsystem.

## Review identity and method

- `dev-session current` from the bound session cwd printed exactly `2026-10-28-workspace-deploy-speed`. Both DEV_SESSION variables were absent; trusted thread binding names `/home/aither/workspace/ai/vpsfree.cz`.
- Live same-session roster confirms reviewer0, thread `01a182cd-7ee0-74d3-b251-99627f1e5f7e`, `gpt-6.1-sol` / `xhigh` / `read_only`. Saved settings unchanged. Independent: no source authored; no nested reviewer/subagent.
- HIGH risk. Applied all four mandatory-change-review references: general, architecture/repetition, scope/proportionality, risk/compatibility. Read affected AGENTS and applicable workspace procedures.
- No source/report file writes, tests/builds, native/VM execution, publication, integration, deployment, claims or lifecycle actions performed. Report saved by lead.

## Exact ranges and whole-branch history

- Runtime: `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..d25b346de208a88e7113b4196b24a3f8a751f594`. Complete ordered series: `8c0b01c1`, `4fee4df1`, `4993a9c1`, `75bdb759`, `a85b533d`, `48fef40e`, `d25b346d`. Inspected complete final file/behavior scope and series, not just head.
- Client: `58300182763a01de7248ddf7c6cb9a4f0c6216cb..2ee1e8cf3df10b74ab753ed5f99b23585d71667a`. Ordered series: `792c3b09`, `2ee1e8c`.
- Both worktrees clean at inspected heads. Runtime merge base is exact `2caa9419`. Independently verified old `6b2b9c45` and final `d25b346d` have identical tree `e82988cc7a77b7f7d160dbdc3e6bdc1c4a92c9ff` and empty diff.
- Consolidation conclusion: obsolete own-branch history has been removed. Original `126d432f` and `96f7de2c` are one final client input update `4fee4df1` selecting `2ee1e8c` consistently in flake/source/module/vendor declarations. No redundant repeated pin stream remains. Independently compared lock JSON: only codex-web changed; native/llm-agents/unrelated graph unchanged. Maintenance controller/transport/follow-ups are folded into `75bdb759`; VM assertion/CI follow-ups into `d25b346d`. No separate transitional implementation is retained as a supported branch boundary.
- Commit split is coherent: HTTP shutdown, one dependency selection, observational diagnostics, atomic maintenance protocol/reader/worker/host integration, UI, native fixture, VM/CI fixture. The large core commit groups mutually dependent persisted schema, readers, writers and startup/recovery admission; separate feature protocols are not unnecessarily bundled. Supporting tests/docs stay with their owners.
- The inherited six commits `4a002f52..2caa9419` are preserved default/deployed predecessor context, not new unmerged scope. No rewrite of them was reviewed or requested.

## Scope and architecture conclusion

Compared the accepted user outcome/non-goals in packet/plan/design against runtime 54 files +8216/-64 and client 8 files +921/-1, commit times and delivered milestones. Available implementation milestones span first runtime commit 18:10 through the completed/consolidated source around 20:24 CET; earlier design/parallel work is documented but not a reliable active-time total, so overlapping clocks were not added.

The HTTP lifetime fix, compatibility decisions/timings, active-only steering, direct concurrent acknowledgement, finite durable operation and systemd worker are tied to the expressly accepted automatic pause, indefinite cancelable wait and interrupted cross-process update outcome. A plain idle-only switch would not meet that accepted outcome. No native fork, forced timeout, general child scheduler, new SQL migration engine or broader lifecycle project is justified. Keep fixes bounded to the real missing recovery edges above; optional general hardening should remain follow-up.

Ownership is reasonable: codex-web owns exact-turn delivery/reconciliation and structured errors; dev-workspace owns host/session authority, maintenance journals and control. Runtime imports and Go/Nix pins select the client. The existing profile/systemd tools retain process/profile orchestration. No Blocking repetition finding.

Config/workspace are unchanged consumers with later generated selections outstanding; they are not approved by this report. Their final full pin/input graphs and whole histories still need assessment.

## Persisted state, predecessor and migration conclusion

NO SQL, native-version or submission-ledger migrations in either reviewed range. New private maintenance operation/active/startup JSON schema 1 and capability readers/writer/worker first appear together in `75bdb759`, including final activation/grant fields. No transitional migration or obsolete dual-format branch shim remains. Supplied provenance establishes only disposable test state, no deployed/released/external intermediate maintenance format. Existing original runtime-contract values are unchanged; independently verified only maintenanceStateSchema=1, maintenancePolicy=1 and maintenanceMcpPolicy=1 were added.

Supported predecessors may lack these three additive capabilities only when no maintenance state requires them; present wrong values and original-field mismatches still refuse. Reader installation preserves original startup argv; explicit later idle bootstrap enables MCP. Once maintenance state exists, unsupported older packages refuse and recovery is forward, rather than speculative rollback. This lineage is sound, but functional recovery is NOT complete because of findings 1, 2 and 5.

## Security and verification limits

The inspected HTTP route retains origin/auth/payload and trusted workspace/thread resolution, projects bounded public status, and records Stop before waiting on ordinary admission. Local operator trust is respected. No additional remote security bypass found in the reviewed scope.

The packet's passing quick receipts cover full Go, focused races, 256 host runs/3444 assertions and 5 dev-session runs/23 assertions at frozen old head; final tree/input/derivation equivalence and bounded compile/pin checks are recorded. Reviewer inspected that evidence and source; did not rerun tests or independently claim a new Nix result. Original failed fixture/environment receipts remain preserved and diagnosed.

Native/VM acceptance is UNRUN, not waived. After Blocking fixes and Important dispositions, run exact-native direct visibility / nested exclusion / genuine blocking wait / lease / structured HUP drain / graceful exit / retained queue-goal checks, then real profile/systemd/worker acceptance. Extend existing bounded coverage for the concrete crash boundaries above. Production continuation with queued work/active goals, Stop around actual executing admission, and mixed-version first-install/recovery still require acceptance evidence. No live usability, measured total activation time or deployment success is established.

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
