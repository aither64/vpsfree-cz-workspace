1. **Blocking — retained threads continue sending inference to the old provider.**  
   Commit `5473efe`, [native patch, line 208](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/nix/patches/codex-thread-model-provider.patch:208).

   The patch changes `SessionConfiguration.provider`, configuration metadata and the model manager, but leaves `SessionServices.model_client` unchanged. That client captures its provider at thread creation. Every subsequent ordinary turn uses it through [turn.rs:187](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/session/turn.rs:187); endpoint and authentication resolution still read the client’s original provider in [client.rs:1120](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/client.rs:1120).

   An A→B switch can therefore report and persist B while retained roots and members continue using A’s endpoint and credentials. Future-turn execution must capture the target provider, including provider-bound transport/prewarm state. Verification needs requests attributed to each switched thread, rather than aggregate target traffic.

2. **Blocking — goal or queue continuation can deadlock Core’s submission loop.**  
   Commit `5473efe`, native patch lines 139 and 405.

   `Op::ThreadModelProvider` awaits `update_model_provider` inside Core’s submission loop. After interrupting the source turn, that method awaits idle lifecycle callbacks. The queue callback awaits `start_turn_if_idle` in [queue/service.rs:440](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/ext/queue/src/service.rs:440); goal continuation does the same in [goal/runtime.rs:491](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/ext/goal/src/runtime.rs:491). That API enqueues `Op::TurnInput` and waits for its reply.

   The loop cannot process the new operation until the provider operation returns. A busy thread with queued input, or a queue-free active goal, can consequently hang after its settings are persisted and its work interrupted. Schedule these callbacks outside the submission loop or use an explicitly reentrant mechanism. A timeout would leave the underlying deadlock intact.

3. **Blocking — replacing a turn can discard accepted steering input.**  
   Commit `5473efe`, native patch line 400.

   `turn/steer` accepts input into the active turn’s buffer at [turn_input.rs:886](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/session/turn_input.rs:886). The provider operation calls `abort_turn_if_active(Replaced)`, whose abort path clears that buffer through [input_queue.rs:316](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/session/input_queue.rs:316). Normal task completion records pending input, but abort removes the active turn before that completion path can obtain it.

   A steering message accepted while inference is blocked can disappear during the automatic switch. Preserve accepted input and its client identity before clearing the source turn, and verify it reaches resumed work exactly once. The committed fixture tests durable queue entries, which are a separate storage path.

4. **Blocking — scoped recovery cannot reload retained threads after a daemon crash.**  
   Commit `0f899c2`, [codex_provider_live.go:124](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/portal/cmd/workspace-portal/codex_provider_live.go:124).

   Recovery in `switching` or `resuming` invokes `scoped-switch` directly. It sends `thread/modelProvider/update` before the `thread/resume` at line 136. The native handler’s `load_thread` only queries the in-memory thread map; it does not load persisted threads.

   After a daemon crash without an orderly shutdown handoff, an unverified retained thread is absent from that map. Recovery repeatedly receives “thread not found.” Normal portal recovery and implicit resume are fenced for the reserved session, so they cannot repair this dependency. Previously verified threads are also skipped without checking the new daemon generation.

   Recovery must restore and reconcile the exact retained runtimes before mutation or continuation, preserving the journaled source-turn and continuation identities. Orderly daemon shutdown has a separate background restoration path; this finding concerns crashes without that handoff.

5. **Important — source-turn validation misses a reserved, not-yet-registered mailbox turn.**  
   Commit `5473efe`, native patch line 349.

   Validation considers only `active_turn.task`. Background completion can reserve an `ActiveTurn` with no task, capture provider A’s configuration, await context preparation, then register the task. See [tasks/mod.rs:465](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/tasks/mod.rs:465) and [turn_context.rs:1464](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/session/turn_context.rs:1464).

   A provider update interleaved after that capture sees no registered task, commits B and acknowledges success; the reserved turn can then start with A’s captured configuration. Core’s submission queue does not serialize this background completion path. Coordinate provider updates with reservation and context publication, and add a deterministic interleaving test. This remains an issue after fixing the inference client.

6. **Important — active-turn model changes still resolve against the original provider’s catalog.**  
   Commit `5473efe`, native patch line 213.

   The new provider-specific manager is used by patched future-turn paths, but [step_activation.rs:416](/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs/core/src/session/step_activation.rs:416) still supplies `self.services.models_manager` when applying active-turn settings. Changing the model through `turn/settings/update` therefore resolves metadata using A’s manager after switching to B.

   Providers with different model catalogs or metadata can produce incorrect context limits, capabilities or fallback metadata. Resolve settings using the provider appropriate to the captured turn, and test with deliberately different catalogs.

7. **Advisory — some explanations still describe the removed scoped archive strategy.**  
   Commits `0f899c2` and `cf77e9c`: [codex-providers.md:154](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/docs/codex-providers.md:154) describes close/reopen journal boundaries; `workspace-provider-sessions.rb:389` says preparation failed before threads were closed; `provider_watches.go:33` explains restoration through native archival. Update these to the final in-place behavior. The initiative’s earlier summary also needs reconciliation with its later refinement records.

**Whole-branch conclusion:** I reviewed the complete `dev-workspace` series `c8f9a2bb0ef7..b64afb065570` and `codex-web` series `5daae414ed9c..9e53d02f75ca`, including their final diffs and native source.

The five dev-workspace commits follow the stated split: dependency pin; native API/packaging; durable backend and compatibility; browser behavior/docs; independent archive-VM timing correction. Keeping native protocol, persistence and packaging together is justified. Tests and documentation generally accompany their owning behavior.

No obsolete scoped archive engine or superseded intermediate schema remains in the committed series. Retaining the genuinely deployed schema-1 engine is appropriate. **No database or native-storage migrations are introduced.** Schema 2 is introduced directly, and native persistence reuses the existing `model_provider_id` snapshot field.

There is **one consolidated codex-web pin stream**, consistently selecting `9e53d02f75ca` across the flake, Go module/checksums and vendor hash. No redundant pin commits, Codex release update or model-catalog update remain.

**Architecture, scope and compatibility:** The shared codex-web interfaces are appropriately owned and additive; legacy resolver fallback remains available, and model picker/settings validation share the target catalog. The local native method does not introduce a codex-web runtime dependency. Scope follows the accepted retained-member/temporary-child distinction without adding unrelated machinery.

The strict creation-journal reader and preparation input/handoff admission fixes remain present. Schema-2 capability checks provide the intended older-package rejection boundary. Packaging retains the selected source and existing daemon patch while changing executable identity, so normal idle activation remains necessary despite the unchanged `0.163.0` version. Runtime continuity and crash recovery are not acceptable until the findings above are resolved.

Within the trusted-operator boundary, I found no additional remote-input or credential-exposure issue in the reviewed routing changes. Browser callers select validated provider identities rather than endpoints or credentials; parent-owned children retain direct-input protection.

Documentation is placed appropriately: durable behavior/recovery in `codex-providers.md`, native assembly/activation in `codex-package.md`, shared interfaces in codex-web’s README, and rollout evidence in initiative records.

**Verification conclusion:** The committed native fixture meaningfully includes a retained roster member, an existing active v2 child, goals with and without queued input, idle threads and unrelated work. It has not established success: its exact native execution is pending. Aggregate target traffic and metadata assertions cannot prove every retained thread switched inference endpoints. It also lacks native crash recovery, persistence-failure injection, the reservation race, accepted steering preservation and old-child completion delivery.

The supplied quick-check results are useful evidence, but earlier native/browser/VM results cover the superseded implementation. Exact patched-native compilation, generated-schema/package checks and native continuity tests remain pending.

**Verdict: not ready to proceed to long integration tests under the supplied review policy.** Blocking findings require fixes; Important findings require fixes or explicit recorded decisions.

I performed no edits, tests, service actions or session-state mutations and used no delegation. Both worktrees were initially clean. Uncommitted edits to the native patch and fixture appeared during review; this report remains anchored to the packet’s committed heads and does not assess those edits.