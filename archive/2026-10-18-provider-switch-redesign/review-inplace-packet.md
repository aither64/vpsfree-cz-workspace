# Final provider refinement review packet

Outcome: fast automatic provider switching per session or workspace default,
optional selection at creation and immediate progress. User accepted existing
temporary subagents retaining their provider while the lead and ALL retained team
members switch. Idle members are retained. New children inherit the target.
Preserve active work, queues, current goals, permissions, settings, histories and
thread IDs; keep unrelated sessions and shared services running.

Initiative: 2026-10-18-provider-switch-redesign. Parent created this initiative
without a native lead/roster. Read its plan.md, design.md and state.md, applicable
workspace/repository AGENTS and procedure routes. This is an assigned read-only
review, not a request to create/adopt an initiative. Do not mutate project code,
Git state, session/cluster/lifecycle state or any live service. No nested reviewers
or subagents; perform all four assigned review lanes directly.

Main-agent workflow: mandatory-change-review, final committed deliverable review.
Read /home/aither/.codex/skills/mandatory-change-review/SKILL.md and ALL four
references: general, architecture, scope, risk. High risk: native protocol,
authenticated provider routing, persisted state, scoped runtime interruption and
package/rollback compatibility. Review the whole branch series and final diff,
with particular attention to new native behavior. Prior reports are evidence,
not substitutes for your conclusions.

No eligible retained reviewer exists. Installed default lead_reviewed reviewer is
Astra/xhigh/read_only (catalog digest
bd3278a2715ea7377f94f9a2ef011b9c7cf0897994477222aa8f9760b7f59146).
Use a fresh resumable standalone native thread with those exact settings; parent
launches it explicitly read-only with approval never and captures actual headers.
Earlier related reviewers cannot be resumed/validated through the current
interface; their ephemeral native sessions cannot retain followups. This is the
replacement reason. Keep this native identity for any related reruns.

Native patch: owning repo nix/patches/codex-thread-model-provider.patch, against
/nix/store/9is267xl3palxb615kk86qlli9nggkf9-source/codex-rs (0.163.0). It adds
thread/modelProvider/update and a Core submission operation, validates configured
provider IDs, persists the existing settings snapshot before acknowledging,
changes future provider/model metadata, and replaces only a named old turn.
Inspect original source alongside the patch, including agent, task, goal and
settings persistence lifecycles. Model/effort/access/settings stay unchanged.
Parent-owned children retain direct-input protection. The worker preflights all
retained roots/members and uses exact source-turn headers for uncertain replies;
ordinary continuation IDs stay durable. No child inventory or native archive
occurs on the scoped strategy. The Nix helper retains the existing daemon-store
patch/layout and exposes its patched native derivation. Old native daemons refuse
the new method before work interruption.

History: scoped archive prototype was only an unmerged development iteration,
never released/deployed/externally consumed. Removed its code/tests and folded the
refinement into the owning backend/browser commits. The genuine deployed schema-1
workspace-wide engine and its snapshots remain supported. Schema 2 is introduced
directly; no intermediate release or consumer exists. Explicitly assess no
obsolete branches/engines remain, correct history split and migration lineage.
There are NO database or native-storage migrations. Native snapshots already have
model_provider_id. No live provider switch, merge, package selection, service
restart or deployment happened in this initiative. Rollout/integration permission
is absent. Changed native invocation will require normal idle activation.

Dependency streams: one consolidated codex-web update (flake URL/lock, Go
pseudo-version/checksums/vendor hash) selects 9e53d02f75caffcb925471d47b8f494f28ce136e.
No Codex release/model-catalog update or additional pin stream. Existing packaging
input source and daemon patch stay selected; the new native patch is substantive.
Shared interface owner codex-web owns additive request-aware lifecycle routing and
target-model resolution; dev-workspace imports it as a consumer. Native new method
is called by dev-workspace generic Request and owned by its local protocol proof;
codex-web does not add a binary/runtime dependency.

Commit split: dependency pin; native API/packaging/docs; durable scoped backend,
creation/readers, policy/admission, recovery/tests; browser controls/docs/contracts;
existing archive-VM timing assertion. Tests/docs stay with the behavior they
support. Provider-update native source/protocol/persistence plus packaging are
inseparable because the worker requires that exact native capability.

Current quick proof: focused Go provider tests (including lost reply, natural
completion, source-turn change, idle retained member, already-selected routing)
pass; actual native integration-tag fixture compiles. Eleven provider browser
contracts pass; JS/Python syntax and Rust formatting pass. Pure history rewrite
preserved the exact tested tree. A native compilation watcher is running on a
slightly earlier patch (217e84...); final patch adds strict explicit append/error
propagation before event delivery. No long native integration was launched before
this review. Full exact-binary native fixture and generated-schema/package checks
will run after findings are resolved. Do not claim their pending result.

New native fixture covers an ACTUAL retained roster member plus an existing
parent-owned v2 child on its old active HTTP request, new child on target,
ordinary work, active goals (with/without queue), queued identity, idle state and
unrelated busy work on same daemon. Inspect whether it proves those claims.
Prior baseline native/browser/VM CI evidence is in verification-result.md and
state.md; it covered the superseded scoped prototype and is not proof of this
new native patch. Prior reviews: review-remediation-result.md and
review-compatibility-result.md. Preparation input/handoff and strict CLI journal
reader fixes must remain intact.

Docs: dev-workspace docs/codex-providers.md owns behavior/recovery;
docs/codex-package.md owns native method/assembly/activation contract;
README/docs/dev-sessions.md/docs/workspace-portal.md link features. Codex-web README
owns resolver contract. Session rollout state stays here. Trusted host operator
boundary applies; do not invent physical filesystem/hardlink/symlink attacks by
an already compromised host administrator. Concurrent operations, ownership
mistakes, untrusted web input and genuine state loss remain in scope.

Return findings ordered Blocking/Important/Advisory with concrete paths/lines and
failure scenarios. Include explicit conclusions on whole-branch history,
obsolete approaches, no migrations, the one pin stream, docs placement,
compatibility and test gaps. Do not edit fixes or run long tests, CI or deployment.
Parent captures your final text into review-inplace-result.md. Surface real
Blocking/Important findings as soon as evidence establishes them.

dev-workspace base: c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb
head: b64afb065570036ccc6e0c762dcd79e18554b622
worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace
Complete series:
b3e0d23e00f0a5586ba2f96c4ef7c4582d046100 deps: pin codex-web session lifecycle interfaces
5473efe52c83865e4d3cd844b719941272b9bcda codex: update retained thread providers in place
0f899c24db677e211ba540d18d574930b96d5b07 providers: switch retained threads and preserve temporary agents
cf77e9cb226e74c96ad4e81ba13c953fb23fd79a portal: expose session providers and immediate switch progress
b64afb065570036ccc6e0c762dcd79e18554b622 tests: await archive worker reconciliation after portal restart

codex-web base: 5daae414ed9c1a1919242cf87d5b4af681284d0d
head: 9e53d02f75caffcb925471d47b8f494f28ce136e
worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/codex-web
Complete series:
9e53d02f75caffcb925471d47b8f494f28ce136e codex: support session routing and scoped watch restoration
