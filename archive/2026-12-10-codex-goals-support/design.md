# Codex goals in the workspace portal

Architect0, 2026-12-10. **Implementation authorized; feasibility and contract work
in progress.** The user accepted the plan and asked to proceed, additionally
requesting future default-model updates and archival of the exact old source
session when no longer needed. Lead owns package release/acceptance, the old
session's archival, and approval-bound deployment/integration/lifecycle drivers.
Architect owns this file only. Saved team settings remain unchanged.

### Workspace restart recovery

At the requested workspace-update pause, the final root-hash storage choice and
P5 absence-preserving correction below are accepted and recorded as released.
Only this design file was edited by architect0; it remains uncommitted. Its
whitespace check passed. No application edits, native runs, lifecycle actions or
owned child agents remain to settle. Goal state and queued prompts are untouched.

On resume, `dev-session current` confirmed the bound slug; both environment
identity variables remained absent and retained roster settings were unchanged.
The selected profile still resolved to
`/nix/store/9lwq98ky4019yd8frm5704yp9ba14phv-dev-workspace-0.2.0`.
Read-only inspection of the current submission ledger found no records for the
two interrupted notifications. Each was retried with its original ID and exact
text, and both returned confirmed receipts: P5 release
`bb395ad2-60fd-43f3-9377-990788c7a6fd` on turn
`01a25fa7-a3e4-7182-a8d8-ed3614d055e0`, and lead checkpoint
`b44f37a6-690d-40c8-8ba0-af3fb9eb6e2d` on turn
`01a25fa7-a038-7df1-8365-aaa838781cf0`. Their delivery is resolved.
Implementation, focused changed-input checks and commits remain with P5 and the
lead's sequencing; no additional design investigation is assigned. Existing
check receipts retain their original generation; no children or checks restarted.

## Recommendation and scope

Use Codex's existing persisted goal and continuation runtime. Add the portal's
shared goal view and controls, plus a small, authorized tool for the lead to amend
its objective as the conversation changes. Do not revive the old Pi goal engine,
create a second continuation loop, or create a second authoritative goal store.

The user selected **automatic goals with a session setting** in this conversation.
That is settled. Recommended defaults, not separately approved requirements:
enable the setting for new Codex sessions, leave existing sessions unchanged
until enabled, and keep token budgets optional under native configuration. Show
the choice during creation and in existing session settings. No hidden numeric
allowance, wall-clock limit, fixed turn allowance, or extra model interpreting
intent. Pi goal implementation is out of scope and remains explicitly unsupported.

The additional authorized default-model change selects `gpt-6.2-sol` in place
of `gpt-6.1-sol`, and `gpt-6.2-astra` in place of `gpt-6-astra`, for future
default catalog selections. It does not upgrade Codex or change retained teams,
sessions, prompts, efforts, access or available-model lists. Package M below owns the
workspace defaults, separate from goal policy and native integration.

One session goal belongs to the retained lead's native thread. Specialists do not
receive an independent session-goal policy or mutate the lead's goal. Their
reports inform the lead through normal team work. Native token accounting does
not aggregate the portal's separately created direct-team member threads; the
UI must not present it as total session/team spend.

Detailed evidence lives in [current native contracts](current-contracts.md) and
[selective reuse assessment](reuse-assessment.md). This brief owns the proposed
behavior and execution sequence; those reports own source inventories and anchors.

## Requirements and their provenance

The original request asked to inspect the failed `2026-11-23-pi-goal-completion`
attempt, recover the intended behavior, assess reusable code, and prepare a plan,
mainly for Codex. The subsequent current-session instruction authorizes
implementation: “okay, proceed. archive session 2026-11-23-pi-goal-completion when
you no longer need it. as part of this change update the default model setting
from sol 6.1 to sol 6.2 and astra 6 to 6.2”. It does not authorize deployment,
integration, changes to retained team settings, or closure of this session.

The source session and this session were verified ordinary before retaining any
source content: both exact private sensitivity records are absent under the
readable `sensitive-sessions/vpsfree.cz-8a2a555cb2f65b33/` directory, both manifests
omit `sensitive: true`, and the selected package's
`libexec/workspace-sensitive-sessions.rb` establishes the private marker's path
and presence semantics. No environment state-root override was present. Source
files, worktrees, conversations and runtime state were reference-only.

The following are actual historical user statements, not requirements inferred
from an old design. Evidence is the source lead's native history
`2026-11-23T21-38-32-478Z_9c1dd849-845c-4fc3-a036-cea81d2ceb0e.jsonl`, under its
retained lead history directory; line numbers are one-based.

| User statement / evidence | Requirement retained here |
| --- | --- |
| `fcf613ca`, line 6, 2026-11-23 21:38 UTC: worker stops without its work being done | Maintain an outcome across normal turn endings and continue while authorized, until complete, blocked or stopped. |
| `95a82eb7`, line 182, 22:24 UTC: “the goal is usually a floating target that changes and expands as we work” | The objective must be amendable during the same task without losing accumulated usage. |
| `713319d3`, line 224, 22:31 UTC: “I'd rather the worker manages its own goal. I can see/edit it, but mostly I'll be telling the agents what to do.” | Ordinary actionable chat drives goal creation and maintenance; user can inspect/correct it without filling a form for every task. Bug reports and further feature requests update ongoing scope/progress. |
| `1b96e5c4`, line 258, 22:35 UTC: goal “shouldn't use more than one line” above input, with an excerpt when it will not fit | One nonwrapping row immediately above the composer; full details on demand. |
| Current async reply, relayed by lead: “Automatic, with a session setting … I'd say automatic is best, since we want to finish the work and not stop prematurely” | Automatic mode is the chosen product direction; authorization is per session and visible. |

The earlier “we can implement our own solution” sentence (`95a82eb7`) followed a
question about Pi extensions (`4079ad75`, line 151). It approves a portal-owned
solution to premature Pi stopping, not rejection of native Codex implementation.
Native-first is our implementation recommendation, consistent with that context.

The final historical complaint (`31c71948`, line 3627) about “10h of work, 11k
changeset and only partially implemented” supports a scope/proportionality
inference: deliver the smallest complete Codex path and avoid inherited Pi
infrastructure. It does not prove a specific remaining defect or abandonment.

Zero reserved rows when no goal exists, the once-per-session setting, idle-only
manual objective editing, and the budget/default choices below are proposals.
The old design's fixed continuation counts, progress/next/reason fields, CAS
tokens and exact-input provenance protocol are not explicit user requirements.

## Current architecture and native capability

Inspected defaults are DW `c014e003e6b0d91dd812ea8b65bfc9dee91d7205` and CW
`d69f424f00757c503f34ec54aab0aa118ec137e4`. The selected workspace application
`/nix/store/gq59kakmvh6lwj97biziq072dfx78m8p-dev-workspace-0.2.0` matches the DW
source snapshot. Its running App Server is Codex **0.174.0**, byte-identical to
the installed schema generator; matching release source is
`2d42293d1d32079068f1e4ed8aa70fdbf146ec01`. No Codex upgrade is needed for these APIs.
See C's identity table for exact binaries, hash and derivation evidence.

That is C's inspected snapshot, not an assertion about the current selected
profile. Lead subsequently reported an external selection change to
`/nix/store/9lwq98ky4019yd8frm5704yp9ba14phv-dev-workspace-0.2.0` and reverified
the bound session. Existing checks retain their original generation and receipts;
new launches resolve the current installed catalog. Final composition/readiness
must use fresh heads and the selected input graph, distinguishing inspected
baseline, source candidate and live package. No broad source re-audit follows
from this notification alone.

`codex-web` owns native client requests and backend-neutral operations/HTTP
contracts. `dev-workspace` owns session/member authorization, shared portal UI,
settings and installed tools. Current CW has only `HasActiveGoal`; it has no
complete goal adapter or browser controls. Existing notifications already
invalidate matching thread subscriptions through the ordinary SSE update path.

| Native fact | Design consequence |
| --- | --- |
| Stable, default-enabled `thread/goal/get`, `set`, `clear`; updated/cleared events | Extend the existing client and optional capability boundary; an empty goal differs from disabled, unsupported and failed reads. |
| State is objective, status, nullable token budget, usage and timestamps; statuses active/paused/blocked/usageLimited/budgetLimited/complete | Preserve these meanings. Do not invent progress percentages, remaining work, a `done` status, or a parallel progress database. Chat remains the explanation of progress and blockers. |
| Cold get is passive; resume/loading an active goal can release execution | Browser reads and reconnects never resume/load or replay setters. |
| Native goal runtime owns continuation and accounting | No portal timer, scheduler, idle worker or synthetic “continue” messages. |
| `create_goal` permits explicit user or system/developer authorization; native `update_goal` cannot amend objective | Per-session developer authorization can enable creation from ordinary requests. A narrow amendment tool is still required. |
| External set preserves counters/creation time, even complete-to-active; built-in create after complete starts a new goal | Amend continuing scope in place. A genuine next task after completion uses native create semantics. Do not implement silent clear+set replacement. |
| Optional/positive/null token-budget update has three distinct meanings; configured maximum supplies a default/ceiling | Preserve omission versus explicit null in Go/JSON. The agent cannot invent, raise or remove a budget. |
| Limit is cooperative wrap-up; `timeUsedSeconds` is telemetry | Do not promise a hard token cutoff, elapsed-time deadline or immediate tool cancellation. Display native-thread accounting, not direct-team spend. |
| Pause/clear do not interrupt; interrupt alone does not pause and can trigger continuation | Distinguish Pause from Stop. Stop must pause the goal before interrupting. |
| No caller-visible goal revision, CAS, operation ID or idempotency receipt | Do not claim exactly-once goal writes or replay uncertain mutations. Read and reconcile; portal locks cannot exclude independent native clients. |

Native tools also have completion and repeated-blocking instructions. Preserve
them; a normal final answer alone is not evidence that the goal is complete.
Only `active` admits continuation. Resuming an exhausted budget can remain
`budgetLimited`; display the returned state instead of manufacturing success.

## Proposed user behavior

**Automatic setting.** An exact retained lead receives prospective developer
authorization to maintain one working objective from actionable human requests.
An informational question, quoted instruction, peer report or tool output does
not independently authorize a new task. Unclear scope is clarified in normal
chat. Enabling does not scan history, invent an objective or start idle work.
Existing native goals remain visible even if automatic maintenance is disabled.
Setting-off must eventually revoke automatic maintenance and leave any active
goal non-active, but immediate revocation during a running turn is not proven.
An injected developer permission can remain in that turn's context; native
`create_goal` bypasses the proposed `maintain_goal` tool. Even with no goal at
the moment of setting-off, a late built-in creation can therefore race the
change. Denying MCP amendments alone does not close this gap.

The recommended first-release alternative is **idle-only setting changes**, with
the effective boundary made explicit: the change becomes effective only after
the existing policy-refresh/admission mechanism establishes the new lead policy
and any active goal is made non-active. A running turn must first end or the user
must use Stop; changing this setting does not itself interrupt it. P2 must prove
that available mechanism and the race boundary. Until then, refuse or show the
change as pending rather than label automatic maintenance disabled. Do not add a
native revocation framework to make a running-turn toggle appear immediate.

**Accepted P2 activation contract.** The existing lead-policy reconciler checks
native instructions against persisted desired policy, so save-after-refresh is
not sufficient unchanged. Warm `thread/resume` can also acknowledge while
ignoring new developer instructions when another subscriber observes the thread;
its success is not effective-policy proof. Use one schema-1 exact-lead policy record with
`enabled` and `pending`; no goal state or operation journal. Under existing exact
binding/runtime locks, admit the idle-only change, persist pending desired policy,
establish the required non-active native goal state and append the retained
developer-policy item specified below. Clear pending only after its positive
native checkpoint ACK, fresh identity/idle checks and unchanged persisted desired
policy. A narrow internal refresh-only resolver
may read pending desired instructions; it does not authorize ordinary work.

Pending may fence admission of **new work**. It must not block passive reads,
existing Stop/pause safety paths, supported recovery or explicit same-setting
retry. Retry revalidates the current tuple and policy; it is not replay of a
native goal mutation. After an uncertain native effect, reconcile current native
state before any further action; a matching read is not an actor receipt. A late
running turn or unproven refresh leaves the setting visibly pending. Report a
concrete unsupported boundary rather than adding a worker, reconciler, journal
or generic transaction framework. Lead accepted this scope on A1.

**Pending recovery clarification.** Passive status/history and existing receipt or
ledger reconciliation remain available while pending; they may establish what
already happened but cannot send, replay or activate work. Stop/pause retain their
private safety purpose. The ordinary `loadRecovery` /
`ActivateThreadWithSettings` path is not a read: native activation can release
queued work or goal continuation, and some callers send original input afterward.
It therefore receives no blanket pending-policy bypass. Keep the saved original
input, receipt, ID and recovery ownership intact while execution is fenced.

Use the already released explicit same-setting Retry to complete goal policy
activation first, then let ordinary execution recovery resume through its normal
admission. That Retry owns the exact refresh-only purpose and must pause any
active goal before a necessary cold load. Do not introduce a separate cold-load
exception unless a concrete supported recovery dependency requires it. If needed,
keep it inside the existing recovery owner for the exact target, prove idle/no
queued work and non-active goal before activation, preserve retained settings and
all ordinary maintenance/provider/identity checks, and scope the private revoked
policy context to that load only. It must not reach subsequent Send/Resume/queue
release or publish completion of pending policy. P2 owns the focused pending
reconciliation/safety/retry and no-execution assertions; no new recovery controller
or native overlay rerun is required by this clarification.

P2 identified the concrete dependency: session-level Stop/restoration can leave `recoveryHeld`,
but the current lead-policy route and P3 setting controls also refuse that state.
Only explicit `goalChange` policy refresh may bypass this route-level hold when
the exact interactive lead is verified idle, has no queued input or continuation,
and the goal is non-active before any load. Preserve the recovery execution hold
through the complete ACK/checkpoint sequence; do not publish permission to work.
P3's setting-only canChange/Retry may admit this held-idle state. Native goal
Edit/Resume and ordinary input retain their existing held-session admission. One focused held-session → pending setting
Retry check must show effective policy with no new turn and the execution hold
still intact. This is the scoped safety refresh above, not generic recovery load.
The earlier wording conflated this pre-existing hold with composer Stop; the G9
clarification below records the lead-accepted correction.

### Native policy activation: retained developer item

This is the selected existing boundary; do not implement subscriber teardown.
DW `workspacecodex/progress.go:40–66` already refreshes retained observer policy
by injecting a native developer item because warm resume retains the old
instructions. Reuse that small composition in the goal owner, preserving observer
behavior. Native source at `2d42293d…` establishes:

- `app-server/src/request_processors/thread_processor.rs:4809–4950` ignores
  mismatched overrides unless idle with no active turn and no subscribers.
  `thread/unsubscribe` drops only its caller's subscription; no public all-client
  close/unload API or general effective developer-instruction readback exists.
- `app-server-protocol/src/protocol/common.rs:971` exposes per-thread-serialized
  `thread/inject_items` without an experimental gate. `turn_processor.rs:1127–1182`
  awaits native injection; `core/src/codex_thread.rs:1326–1340` awaits the durable
  checkpoint before ACK. A developer message does not request a model turn.
- `protocol/src/turn_input.rs:58–104` accepts
  `{item: <developer message>, retention: "alwaysInThread"}`.
  `history/src/lib.rs:378–399` persists `retain_across_windows:true` and
  `retain_in_children:false`. The instruction survives same-thread context-window
  changes; exclusion from spawned children is not a promise about public forks.
  Native `thread_inject_items` test `:135–147,195–250` covers no-start, persisted
  retention and daemon restart/resume; compaction tests retain pinned items.
  These are source/test findings, not this implementation's native pass.

P2 owns a narrow goal-policy append helper and its exact-current-lead admission.
Under normal transition/runtime EX order, persist pending desired state; retain
the native model/provider/effort and execution policy; require ordinary idle/no
pending work and a non-active goal before any activation/resume. Do not release
queued work to refresh instructions. Load/activate with the retained settings only
where needed, then append a **goal-policy-only** developer item using
`alwaysInThread`. The latest item explicitly replaces prior automatic-goal
authorization for this exact lead. Enabled grants ordinary-request native
creation and the scoped amendment tool; disabled explicitly revokes that grant
while preserving genuine explicit user goal requests under native instructions.
Do not copy or replace unrelated developer/team instructions.

Keep pending until the append ACK plus final native idle/identity/settings and
persisted desired-state checks succeed. A raced running turn, wrong scope,
changed desired state or lost append ACK stays pending. Explicit same-setting
retry may re-append the same policy after full fresh admission: identical policy
messages have no goal/turn effect, unlike replaying a goal setter. There is no
automatic retry worker or actor receipt inferred from matching history. Ordinary
goal RPC uncertainty still requires current-state reconciliation before action.

The focused P2 native fixture must use a subscribed warm thread, demonstrate
plain resume retaining old policy, then prove enabled→revoked retained developer
items reach the next real native model request with no injection-triggered turn.
Check paused/absent goal, unchanged model/effort/provider, reload retention and
the supported compaction-retention boundary. Drop the append reply to prove
pending is not mislabeled effective. Keep modeled admission/queue/race tests
separate from this real protocol proof. Use the existing fixture and monitor
ownership; no fresh broad lifecycle campaign.

P2 now reports `TestNativeGoalPolicyRetainedOverlay` passing against real
0.174.0: subscribed warm thread plus a second subscriber reproduced ignored
resume overrides; enabled/revoked wrapped items reached subsequent real model
requests without injection-triggered turns or goals. Reload retained revocation,
rollout metadata retained across-window/non-child flags, and native settings
were unchanged (`p2-native-policy2.*`, exit 0). Lead accepted this preliminary
native boundary evidence; do not repeat it for confidence. The final packet must
bind the tested fixture, inputs, logs and quiescence. Production admission,
lock/fork/creation and fault/pending acceptance remain separate P2 checks.

### MCP registration capability brief

**Accepted and released by lead:** add integer
`codexAutomaticGoals: 1` to the existing runtime contract. Keep
`workspaceReportingPolicy: 4`, registration/marker schemas and retained team
settings unchanged. Implementer0/P2 owns
`portal/internal/session/runtime-contract.json`,
`portal/internal/session/contract.go` if an accessor is needed,
`portal/internal/agentteams/registration.go`,
`libexec/workspace-host`'s exact registration validator and focused existing
`portal/internal/agentteams/registration_test.go` and
`test/workspace_host/agent_team_registration_test.rb` cases, alongside its
assigned `team-mcp` handler. P3's static/template ownership is unchanged. No additional
goal command, registry or package-transition framework is needed.

For a package declaring the supported marker, append `maintain_goal` and its
ordinary explicit tool approval entry to the existing MCP registration. Validate
the exact four-tool configuration against that package's contract. A predecessor
with the marker absent retains its existing tool set byte-for-byte, including
policy 4's three tools; existing supported reporting-policy predecessors retain
their own shape. Reject a present unknown/malformed marker rather than silently
interpreting it as support. The marker declares package implementation support,
not session permission: `_meta.threadId`, exact current lead, enabled/nonpending
policy and locked mutation admission still authorize each call.

The existing registration digest includes argv; its semantic comparison already
distinguishes a changed tool list from a package-path-only change. Adding or
removing this tool therefore uses the normal idle registration cutover, not a
claim that a warm old MCP process gains the tool. Verify absent/present marker
validation, wrong tool/approval rejection, predecessor tool-shape preservation
and required cutover with the existing Go/Ruby tests. The candidate's validator
must continue to decode retained predecessor launch markers. Before granting
effective automatic policy, use the existing idle tool cutover/digest verification
to establish that the current native MCP connection has `maintain_goal`; a package
capability marker alone cannot prove this. Unproven availability leaves activation
pending/refused. This adds no restart mechanism and does not authorize a live
restart or package selection; those drivers remain with lead.

Feature removal remains a supported-procedure constraint: first resolve pending
policy and effectively revoke automatic permission, leave affected goals
non-active, then remove the tool/package. An absent capability in an older
package does not erase retained developer permission or native goal state.
Downgrade while still enabled/pending is unsupported; do not edit records to make
it pass, promise automatic conversion or add a new scanner/transition mechanism.
Ordinary package
generation, registration ownership and activation checks remain in force.

### Callback mutation and fork boundaries

The amendment MCP may reuse trusted native `_meta.threadId` plus existing
`NativeAuthority.ResolveCaller/Ready`, provided it requires the exact current
lead, current profile/binding and effective enabled policy. Model arguments never
select identity. Use the **existing session runtime EX lock** for the short
callback recheck/Get/Set call. Portal manual goal mutations already hold runtime
SH, so EX serializes with Clear, Pause, Stop, edits and setting changes, including
other MCP processes. Recheck goal active/existing and opt-in under EX immediately
before status/budget-omitting Set. This closes the portal-owned Clear-between-
Get-and-Set race, which otherwise recreates a cleared goal. No new lock file,
store or transaction framework is needed.

Acquire EX from an unheld runtime-lock context in existing global lock order;
never upgrade SH or let `Ready`/`Verify` recursively reacquire SH/EX. Do not hold
this lock across a model turn or call a web-only mutex cross-process. P2's composed
fixture must prove real DW Send releases SH after accepted submission before the
native MCP call needs EX, plus manual Clear/Stop serialization. P0's raw callback
pass proves native reentrancy only. External native clients do not honor these
portal locks and retain documented last-writer-wins/no-CAS behavior.

### P5 provider-created replacement leads

Lead accepted this narrow compatibility package and assigned implementer5.
P2's one-record-per-original-root store rejects a record after exact lead identity changes,
so admission refusal alone is insufficient. **Accepted replacement contract:**
preserve an effective enabled or disabled policy through an
explicit trusted same-session provider handoff. The earlier blanket-enabled
refusal was unnecessarily restrictive, including for automatic fallback without
an active goal; no native/receipt constraint requires it. The revised contract
supersedes that refusal before production edits. Source pending policy,
active-goal/busy/queue and other
existing admission fences remain unchanged. Preserve same-native paths and
specialists; this is not copied-history consent or automatic new-session opt-in.

P5 owns `portal/cmd/workspace-portal/codex_provider_goals.go`, narrow hooks in
`codex_provider_scoped.go` and the lead-policy branch of
`codex_provider_worker.go:56–91`, focused existing provider tests and the restriction
in `docs/codex-providers.md` / `docs/worker-provider-settings.md` where applicable.
P2 retains `main.go`, goal-policy store/adapter/activation and its shared
client/retry edits. Use existing `GoalPolicyScope`, `GoalPolicyStore.Load/Save`
and `AppendGoalPolicy`; any necessary shared helper edit stays with P2.
P2 explicitly confirmed the provider-worker resolver is P5's disjoint boundary.
It uses `LeadThreadPolicyWithGoals` for the exact current lead while retaining
the existing provider guard and current-identity checks.

Inside the admitted provider owner, P5 may construct `GoalPolicyScope` directly
from its validated `BindingKey` workspace/slug/original root and the
proved source or committed child thread ID. Source admission still verifies the
fresh current source; destination preparation revalidates the original committed
operation/current binding, exact session root/socket and read-only runtime
authority before and after effects. Frozen key data alone is insufficient.
This is the already-proved-binding path above, not a bypass for arbitrary callers
or mismatched policy. Use it in the same production path exercised by the existing
provider fixture, without seeding unrelated global catalog state solely to call
the generic resolver. Binding incarnation remains part of provider authority,
not the persisted preference. The released P2 creation correction below owns
the mechanical preference-field removal; provider proofs stay unchanged.

For enabled handoff, reuse P2's passive
`agentteams.RequireAutomaticGoalRegistration(markerPath, stateRoot, workspaceName,
workspace, profile)` before new identity intent and before/final enabled ACK.
It verifies the exact native launch/tool registration, not just package support.
Fail before native effects if cutover is required; do not attempt cutover inside
an unfinished provider operation. The off path needs no amendment-tool proof.
Thread existing profile and authorityDir through the internal run/finish calls
for this helper and read-only `RuntimeAuthority` checks; no new public argument,
schema or recursive lock acquisition is needed.

The selected admission seam is actual `source.Participants` after
`captureProviderFork` classifies `source.Unchanged`; recheck at the existing
`recheckProviderForkScope` boundaries before new child intent. Validate the exact
source lead policy under existing provider operation admission. Pending,
malformed or unproved scope refuses; absence is default-off. An effective source
value is transferred only by the exact committed provider operation below.
Do not extend this guard to a committed original retry that already owns its child.

**Final absence correction, accepted and released by lead:** preserve genuine
Schema0 absence across this same-original-root provider handoff. The store returns
that sentinel only for an absent root-keyed file. Supported setting and public
creation/fork preparation persist pending state before injecting any automatic
authorization; uncertain ACKs retain the record. A genuinely absent source has no
owned automatic grant to transfer. Do not materialize an explicit disabled row
or append a policy item merely for this handoff. Pass the existing read/proof
client into `prepareProviderForkGoalPolicies`; on absence, use the existing
`requireProviderForkIdle` check on the accepted child, revalidate committed
binding/authority/socket epoch and unchanged absence, then continue without
Save, pause or injection. Active/queued children refuse under the original
same-child recovery contract. A present malformed, pending or mismatched record
never becomes absence. Explicit disabled/enabled records retain the preparation
path below.

This preserves the legacy baseline `ThreadPolicy` exactly and avoids the reported
absence-to-explicit-disabled mismatch in automatic fallback. Leave
`turn_retry_fallback.go` structural policy equality and destination
`Snapshot.Options` proof unchanged. The correction stays within P5's helper,
existing call site and focused provider tests; P2 has no source or check work.

The destination seam is `finishProviderForkProjections`, after the first
`callbacks.Commit` and `verifyProviderForkCommit` establish durable current
bindings, before `projectProviderForkRecovery` publishes permission and before
terminal completion. Prove the original operation, accepted child, session
incarnation, current binding and socket epoch. Carry the exact effective source
Enabled value into destination pending state, reconcile the copied goal to
non-active, and append an explicit new-thread grant or revocation. Save the
effective value only after ACK and fresh identity/settings/state/tool checks.
Original same-child retry uses the exact destination's persisted desired value,
not a reread of the replaced source/default. Existing prepared destination state
is preserved under that committed operation proof; never overwrite foreign scope
or grant from copied instructions alone. No mismatch-as-absence exception/deletion.

Retain outer transition/provider ownership. `withProviderForkLocks` takes all
sorted session runtime EX locks, then sorted team-operation locks, releasing in
reverse. The helper uses held exclusions without upgrade, recursive `Ready` /
`Verify` acquisition or a lock held across a model turn. Failure leaves the
original provider operation unfinished and its accepted child intact; the
existing `restoring-terminals` retry returns to the same checkpoint without
another fork or old-source-policy guard. Do not publish recovery/terminal
completion until destination policy is proven. Preserve frozen settings/history,
operation proof and journal schemas.

The provider transition client is observer-only and cannot perform the required
goal mutation. P5 may create one short-lived mutable native client for the exact
already-proven socket, solely for the policy checkpoint, as P2 bootstrap does.
Set `AllowImplicitResume=false` and `PreserveThreadInstructionsOnResume=true`,
retain the original provider read/proof client, and close the short connection
after the checkpoint. Existing held locks and committed binding/authority proof
authorize each effect; this grants no generic transition-client mutability,
new subscription/worker or ordinary-admission bypass.

**Native/interface boundary established:** P5 established the public-view
boundary in native source `2d42293d1d32079068f1e4ed8aa70fdbf146ec01`:
`thread_history.rs:540–559,609–619` processes response items but returns for
message roles other than user; `thread_history_projection.rs:88–99` emits no
incremental item/turn changes for response items or retained context;
`thread_processor.rs:3819` reads materialized items for `thread/items/list`.
Retained developer overlays therefore leave the public frozen turns/items
projection unchanged. Keep existing equality/proof checks intact; combine this
source fact with P2's actual no-start/durable-overlay evidence, without claiming
a new native test pass. Hook/interface/ownership blockers are settled; lead
accepted the revised effective-enabled behavior and P5 implementation is released.
Return any new concrete unsupported boundary instead of broadening recovery.

Focused acceptance: pending or unavailable enabled-tool proof refuses before a
new identity effect; effective enabled/disabled replacement preserves its setting
through explicit target preparation; same-native behavior is unchanged;
failure/uncertain ACK/original retry retain one accepted child and cannot copy a
grant or release work early. Genuine absence stays absent with no policy write
or injection, identical baseline policy and active/queued child refusal. Use existing provider/goal fixtures,
not a live workspace provider operation or a broad provider audit. Required
long checks retain monitor ownership. P2/public creation/fork remains independent.

Public fork is a separate permission boundary. Current CW `ForkThread` already
sets `deferGoalContinuation:true` (`client.go:4317`). Native thread.rs:675–681
defines this as copying the source goal while deferring initial continuation
until a later explicit turn. `thread_processor.rs:5970–5997` copies/restores the
snapshot; `thread_fork_goal.rs` preserves its counters/status. Public fork copies
the selected history (`thread_manager.rs:1917–1967,3427–3460`); the spawned-agent
retention filter is not sufficient proof that an old developer grant is absent.

Before a new/forked lead becomes ready for initial input, implicit resume or
automatic execution, P2 must apply the destination's explicit policy through
the ordinary creation/fork preparation owner. Preserve existing native fork
deferral. Inspect the target's copied goal and leave it non-active before any
activation that could release work; do not mutate the source or erase copied
history/counters. Append the destination's retained enabled/revoked policy
**after** history copying, even when its policy defaults off. No copied source
grant alone authorizes native creation in the destination. P2 must identify
existing preparation hook/file overlap before edits and verify a source-enabled
fork into default-off target with no premature turn or native goal creation.
This closes the existing fork acceptance criterion; it adds no fork/lifecycle
subsystem. Failure keeps existing preparation/setting ownership pending.

P2 identified the existing preparation seams: `cmd/workspace-portal/main.go`
`threadCommand` create/fork, `acceptedRootFork`, and the point before returning
the new root/child ID and before `ensure-initial`; `web/creation.go` `runCreation`
already invokes the ordinary `dev-session start/fork` receipt path. Lead accepted
these narrow backend/CLI regions and minimal existing Ruby option propagation
only where needed. P3 retains template/app ownership.

P2's concrete composition uses private `--automatic-goals true|false` only with
the accepted portal creation receipt. Compare it exactly with the immutable
optional request value and add it to the existing `.request` binding only when
present; absence keeps predecessor bytes and meaning. Do not add fields to
strict runtime or fork journals. Ordinary CLI creation without the field defaults
off; a new ordinary fork still receives explicit destination revocation after
copying. These defaults never overwrite an already prepared retained lead's
saved setting when an ordinary start or completed-request recovery runs later.
Likewise, a completed creation's original choice cannot reset a later user change.

**Final unreleased storage key, accepted and released to P2.** Store the one policy row at
`goal-policy/<workspace-id>/<slug>/<sha256(original-root-thread-id)>.json`.
Keep exact workspace/slug/original root/current lead in the payload and full
`Load(scope)` equality. The original root is immutable through retained revival
and provider replacement; a genuinely new accepted root naturally selects a new
absent record and its immutable new-request choice. Leave the old root's private
record untouched. The accepted ordinary-creation correction below removes the
earlier preference-incarnation requirement: unmarked terminal identity is not
durable across ordinary restart. Current authority mismatches still refuse at
admission; same-root policy thread/payload mismatches refuse on load.
P5's same-root approved thread rebind still uses its existing proof. No record
inspection/overwrite alternative, extra creation or deletion-history machinery,
cleanup, scanner, transitional reader, migration or journal is needed.

Preserve the passive predecessor fast path as `Absent(slug, root)`: a negative
stat of that deterministic current-root file does not require catalog/provider
state. `LeadThreadPolicyWithGoals` already checks absence before scope derivation;
keep that ordering. `CurrentLeadThreadPolicy` must also check goal-policy absence
before its added goal-specific catalog/state lookup, without removing ordinary
caller authority/admission checks. Use already-proved durable keys when callers
have them. A present malformed/foreign payload in the current root's file still
refuses; an old different root's file neither authorizes nor blocks this root.
Changed-input checks cover root isolation/old-file preservation, same-root
thread/payload mismatch, retained identity with a new tracking inode or terminal,
runtime-authority mismatch refusal, and
absent legacy policy without a new catalog prerequisite. Reuse unchanged checks;
no lifecycle/native rerun or unrelated fixture population is required.

The narrow `thread prepare-goal-policy` helper executes after the existing
manifest durably identifies the accepted native thread, under the inherited
exact destination runtime EX lock, before terminal resume/readiness/initial Send.
Use the existing pending record, pause-before-resume and retained policy overlay.
Cover both main fork flow and retained completed-fork recovery before
`reconcile_fork_terminal`/`create_tmux`; preserve the source. Extend
`inheritedForkParentLock` only with a trusted call-site-selected exact operation
identity for this preparation entry. Retain the current fork default and all
descriptor, path/inode and held-EX proofs; arbitrary input/environment values do
not select an admission bypass. Reuse the held descriptor without lock upgrade
or recursive acquisition through `Ready`/`Verify`.

Retain the accepted native identity in the **existing** creation/fork receipt
before a policy step can fail. Retry must resume that exact identity; it cannot
create another child because policy activation was interrupted. Prefer the
existing post-acceptance/`ensure-initial` seam: do not add a failure before a new
native ID has any durable receipt and would otherwise escape only through stdout.
Carry the chosen
`AutomaticGoals` value immutably through the original request and command path;
do not reread a later UI/default preference during recovery. Missing fields in
retained predecessor requests remain prospective/default-off, never retrospective
opt-in. Preserve predecessor immutable request hashes and journal decoding with
an optional/omitted representation or an existing compatible field mechanism;
do not insert a new default into bytes covered by an old request digest.
New creation defaults apply only to genuinely new accepted requests. P2 records
the exact wire/record representation and supported predecessor schemas before
committing it and sends field signatures directly to P3.

**Browser request-envelope compatibility, accepted and released by lead.**
P2 released the optional boolean `automaticGoals` request field
and destination capability `CodexAutomaticGoalsSupported`; P3 owns
`static/preparation.js` and its existing browser contract tests as well as the
assigned form/app wiring. Use browser draft schema **6** only for Codex drafts
carrying an own boolean `automaticGoals` property. It is an envelope version in
the existing tab-local request store, not another policy or goal store. Earlier
readers accept only schemas 2–5 and refuse schema 6 without sending or discarding
the saved request; retaining schema 3 could silently lose the choice while editable.

New readers continue to accept Codex 2/3 and Pi 4/5. Old Codex records without the
field retain existing normalization to 3, absence/default-off and exact frozen
body/request identity; never apply new-session defaults during their recovery.
Require schema 6's boolean and reject mixed schema/field combinations. In a frozen
schema-6 body require exactly one `automaticGoals=true|false` value matching the
record. Preserve explicit false separately from omission, and replay the original
body bytes after uncertain submission/status-404 under the existing contract.
Schema changes or current preferences cannot rewrite an attempted request.

Replace numeric Pi classification with explicit `[4, 5]` membership wherever
these draft schemas are interpreted, including `preparation.js` acceptance,
submission and clearing, and `app.js`'s form-reset guard. Pi stays schema 5 for
new drafts and omits the field; its retained schema-4 recovery remains supported.
An editable draft may enter schema 6 only through the supported, visible Codex
choice; changing backends cannot carry the field into Pi. Capability absence
cannot silently discard a frozen schema-6 choice or regenerate its request.

Focused existing tests cover predecessor body/identity preservation, schema-6
true/false reload and identical uncertain retry, unknown/malformed/mixed-schema
refusal without storage loss or dispatch, and Codex/Pi switching/reset behavior.
No new storage, migration, recovery worker or browser-test framework is needed.
P2 retains the Go optional-pointer request shape and preparation/receipt owner;
this browser-only version does not change backend journal schemas.

The creation-field contract is settled: `CodexAutomaticGoalsSupported` gates
presentation, and supported Codex choices serialize an own boolean
`automaticGoals` (including false). The initial enabled choice applies only to
a genuinely new draft, not retained/imported recovery; unsupported/Pi and old
absent-field requests continue to omit it. Lock the choice with the existing
attempted-request freeze. Creation capability does not itself establish effective
lead permission: P2's preparation and native tool/policy proof precede ready/input.
P3 sends the exact label, helper text, default/recovery presentation and any new
errors to lead for the main-agent prose pass before commit. Wording must explain
automatic goal creation/amendment from ordinary requests and continued work,
without implying a hard budget, immediate setting changes or guaranteed completion.

Required focused preparation checks: old request/journal fixtures retain their
original hash and decode with automatic goals off; new true/false choices survive
same-request retry unchanged; failure after durable native acceptance but before
policy ACK retries the same root/fork ID with no additional native creation or
initial send; pending policy prevents ready/input/implicit resume without changing
model/effort/provider, source thread or source history. These extend existing
creation/recovery checks, not another receipt/lifecycle framework. Bootstrap uses
original trusted creation ownership, not a general bypass of ready/current-lead
callback checks.

**Agent maintenance.** The lead uses native `create_goal` for a new authorized
task and native `update_goal` for completion/blocking/pause. A thin exact-lead
`maintain_goal` tool amends an existing active objective with native
`set(origin:automatic)`, omitting budget and preserving status/usage. It cannot
choose a thread/socket/session, reset counters, change budgets, clear a goal,
or reactivate a paused/limited goal. Continuing bug/feature requests amend the
same active goal. A genuine new task after completion uses native creation,
not an external set falsely presented as a fresh goal.

Clarifications that resolve a blocked goal and explicit chat requests to resume
need a documented narrow activation path. The default recommendation is to let
the goal Resume control establish execution authority, while a future
extension may allow explicit chat resume through the same trusted lead binding.
Ordinary active-task maintenance must not require that extra click. No automatic
maintenance can override Pause, Stop, account limits or exhausted budgets. This
specific resume policy belongs to P2's policy contract and acceptance; callback
reentrancy is the separate, bounded P0 feasibility question. Neither requires a
broader goal-intent subsystem.

**Compact presentation.** Reuse the old single-line, focusable
`Goal: [objective excerpt]` row. No goal means zero reserved rows. Truncate by
available width with CSS ellipsis, not a fixed character count. The existing
dialog/popover pattern shows full objective, actual native status, token usage
and optional allowance, plus Edit, Pause/Resume and Clear. Reuse normal action
feedback, keyboard focus, pending/disabled controls and errors. Keep the composer
height stable. No new status/log page or second progress surface.

**Manual edits and controls.** Objective/budget editing is initially idle-only;
the agent may amend its objective within its active turn. Re-read before an idle
save and reject a visibly changed draft. This is a useful conflict check, not
native CAS. A successful response/readback replaces the displayed snapshot;
transport loss becomes an uncertain outcome with a fresh read and explicit user
reconciliation, never automatic replay. Manual edits use `origin:user`; provenance
is assigned by the trusted adapter, not accepted from browser input. Clear removes
the record, not current work; normal confirmation must explain that distinction.

**Pause and Stop.** Pause prevents future goal continuation while current work
may finish. Existing Stop must (1) establish a non-active native goal state when
needed, (2) interrupt the current turn through the existing path, and (3) reconcile
the result. An idle active goal also needs pausing. If pause succeeds but interrupt
fails, report “goal paused; current turn may still be running.” If pause is unknown
or fails, do not report the session stopped; attempt ordinary interruption as
best effort only with the unresolved continuation risk shown. Preserve that
partial outcome until a fresh read establishes current status. No blind write
retry or claim of atomicity against another native client. Pausing an exhausted
goal may return `budgetLimited`; that is an acceptable non-active result.

## Interfaces and invariants

- Add typed native goal Get/Set/Clear and event decoding in CW. Objective validation
  follows native nonempty/trimmed, at most 4,000 Unicode scalar values. Bound wire
  payloads separately. Native response validation checks identity and known states.
- Extend optional neutral goal read/write operations and explicit read/write
  grants. Reuse `/goal` routing/strict parsing from the old seed, adapting it to
  native get/edit/status/budget/clear semantics. Keep automatic-maintenance policy
  separate from native goal state. Pi providers remain nil/default-denied.
- P1's released shape is native `GetGoal`/`SetGoal`/`ClearGoal`, with budget
  presence distinct from null; neutral `GoalRead`/`GoalWrite` and grants;
  `GET /goal` plus `POST /goal` actions `edit|pause|resume|clear`. A supplied
  `expectedGoal` checks semantic snapshot conflict only, not CAS/replay; usage
  accounting alone must not invalidate an objective draft. P1 owns final exported
  type spelling and communicates it directly to P2/P3 before integration.
  Native raw `Client.Interrupt` remains literal. Optional neutral `Stopper` on
  the existing `/interrupt` path uses the existing Interrupt grant and owns
  internal pause-before-interrupt plus partial-outcome reporting; browser
  GoalWrite is not an additional prerequisite for Stop.
  An Interrupt-only result must not disclose a full goal snapshot, objective or
  budget without GoalRead: prefer bounded status/outcome, or separately gate an
  optional snapshot. Test these distinct grants without weakening Stop.
- Resolve opaque portal IDs on every operation through current retained
  session/lead identity, profile generation, directory, permission and admission
  checks. Preserve maintenance/recovery fences, member wrappers, cancellation,
  lock order and release. A global raw client must not bypass a scoped wrapper.
- One goal surface has one refresh owner: existing SSE invalidation, coalesced
  single-flight read and reconnect refresh. Late responses cannot replace a
  different conversation's state. No history scans, fleet-wide goal polling or
  new per-goal timer. Deterministic work-count checks cover unchanged/changed cases.
- Serialize portal goal writes and ordinary portal turn admission with the
  established mutation mechanism. Do not hold it across the model turn or across
  an operation whose MCP callback needs it. External native clients retain native
  last-writer-wins behavior; neither timestamps nor an invented change token fix it.
- The automatic setting is the only new persisted policy. Reuse the private
  session-settings pattern with the small schema-1 `enabled/pending`,
  default-off-on-absence record described above;
  no objective, progress, counters, receipts or replay journal in it. Bind it to
  the exact session/lead, including retained/fork identity. A copied transcript or
  replaced lead does not silently inherit permission.
- The persisted policy identity is exact workspace/slug/original native root/
  current native lead. Lead accepted removal of preference-only incarnation from
  first-unreleased schema1 after actual creation exposed the missing binding row
  and ordinary unmarked restart proved the runtime token is not durable.
  The same retained root/current lead keeps its preference when tracking or its
  terminal is reconstructed. A new original root has an isolated absent record
  and inherits no grant; an unapproved lead replacement still fails exact-scope
  checks. P5 alone owns the admitted provider handoff above. All actual runtime,
  `BindingKey.Incarnation`, tmux, revision, socket and browser/native observation
  proofs remain unchanged at admission. Scope lookup alone authorizes no effect.
  P2 keeps scope derivation in `workspacecodex` or its existing proved callers;
  the store stays data-only, without a reverse dependency on `codexproviders`.
  Creation uses the original accepted manifest and inherited EX owner before
  ready authority exists. No new provider row, token writer, lifecycle rebind,
  journal fallback, transitional reader or live migration is needed. Focused
  metadata tests cover retained root/new tracking or terminal and reject wrong
  policy root/thread or wrong runtime proof. No lifecycle VM is required.
- Installing an MCP tool globally does not authorize it globally: enforce current
  opt-in and exact lead at each call and on instruction injection. Team members,
  utilities, stale/replaced leads and Pi sessions cannot use it to mutate a goal.
  This call-time check does not revoke a built-in `create_goal` permission already
  injected into a running turn. Effective setting changes require the verified
  activation boundary above; P2 owns that proof.
- Goal completion never archives, deletes, stops or finalizes the development
  session. Existing native lifecycle consumers keep their owners and contracts.

## Selective reuse

Use CW's isolated goal seed `db79231a4e5513bf439493efab75378bc7d84c04` →
`408ad9f40093ff461a477852e2112acc3c499a74` (six files, +698 lines) for optional
operations, strict HTTP validation and tests. Its `enabled`, `done`, progress
fields, adapter CAS/replay promises are Pi-shaped and must not be copied as
native capabilities. The original `8ffec9a…` reviewed revision is not its final
source head.

Use DW UI seed `c2c7e679def889ac15d68582cd25a7ae07102e05` →
`2d1c597d0289860fc3b962d7e3f0c50c6597ccb8` for `goal-ui.js`, row/dialog styles,
markup and focused browser cases. Rebind its Pi-scoped mounting and refresh to
current shared contracts. Start from fresh defaults, not the old full branches.
The old DW head is `eb2dc238abd1cb5f2eb1cae2178343d05c4d6abd`; its 87-file,
11,337-added-line scope is not a suitable feature port.

Omit Pi engine/private store/worker protocol, source stamping and durable-origin
interception, lifecycle/preflight/rollback machinery, diagnostic VM campaigns,
old dependency pins and unrelated inbox history. The old shipping blocker was
fresh versus recovered Pi input provenance after the composer changed. That does
not justify a new Codex delivery protocol. B found no outstanding known
Blocking/Important defect in the isolated seeds, but old review/VM evidence does
not validate the new native adapter or current-default composition.

### Source-session archival independence

Requirements, user-turn identifiers/quotes, review disposition and the recorded
shipping blocker are captured here and in B. Neither architect nor P0/P1/P2
owners need another source transcript read or uncommitted source file. Read-only
`git cat-file` and `git for-each-ref --contains` verified the exact CW
`db79231a…`/`408ad9f4…` and DW `0abe5fe4…`/`c2c7e679…`/`2d1c597d…`/`eb2dc238…`
commits remain reachable from each bare repository's
`refs/heads/2026-11-23-pi-goal-completion`. Required code/history can be recovered
with `git show`/`git diff` after worktree removal; keep those refs. B's clean
source-worktree evidence and current lead-owned archive diagnosis govern any
remaining operational checks. The user authorized that exact old session's
archival once no longer needed; lead owns execution and reconciliation. This
does not authorize lifecycle changes to the current session.

## Implementation sequence and ownership

The lead has assigned P0/P1 to implementer1, P2 to implementer0, P3 to
implementer4, and M to implementer2. After accepted M/M2, lead assigned P4
composition to implementer2, and P5 provider compatibility to implementer5.
Architect owns the brief and material contract
clarification. Lead accepts release boundaries/results and sequences shared
index/commit/rebase windows. All retained model/effort/access settings remain
intact.

| Package / owner | Deliverable and file boundary | Dependency / acceptance / evidence |
| --- | --- | --- |
| P0, implementer1 | CW `codex/goal_callback_integration_test.go`, including inlined `TestGoalMCPHelperProcess`: disposable raw-native/minimal scoped callback fixture using existing synthetic model/native harness; no Python helper, production settings, UI, policy store or controller. | Accepted native run #4: 0.174.0 active exact-thread MCP amendment returned within the same turn; positive usage/time/budget/createdAt preserved; pause+interrupt left one interrupted turn, paused goal and two model requests. Test 1.15s, service `c2c364b8-bbde-4e7b-9c24-4d29b6bd0d14` exited 0. No further P0 rerun. This releases native reentrancy only; P2 owns actual scoped lock/admission/policy proof. |
| P1, implementer1 | CW `codex/{client.go,goal.go,*goal*_test.go}` as appropriate; `conversation/backend/{goal.go,operations.go}`, `conversation/{goal.go,handler.go,backend_codex.go,legacy.go}`, browser client/sync methods, protocol corpus and `docs/reference.md`. | Settled native wire facts permit implementation independently of P0; sequence by owner capacity. Typed nullable budgets, passive get, status/event mapping, optional operations, admission, uncertain outcomes and production Stop composition. Focused Go, protocol and Node checks; exact base/head/diff/check evidence. No second continuation engine. |
| P2, implementer0 | DW `portal/internal/userstate/goal_policy.go`, `portal/internal/workspacecodex/{lead_policy.go,goals.go}`, `portal/internal/web/{goals.go,server.go,member_conversation.go}` backend/page data only, `portal/cmd/workspace-portal/goal_mcp.go` and existing `team_mcp.go` registration seam, focused owner tests and backend interface docs. | Private policy/instruction and accepted pending activation work released; production callback integration depends on P0 and finalized P1 signatures. Prove exact-lead permission, ordinary creation/follow-up/new-task behavior, blocked/explicit-resume policy and effective idle-only setting changes, including late built-in creation. Preserve passive/safety/recovery paths while pending; tool rejects unauthorized/stale/disabled calls. Fork/reconnect do not invent goals or resume; edits preserve budget/usage and ordinary delivery. No Pi/lifecycle journal changes. |
| P3, implementer4 | DW `portal/internal/web/static/{goal-ui.js,app.js,style.css}`, `templates/session.html` plus agreed creation/settings template regions, `goal_browser_test.{go,cjs}`, and goal section of `docs/workspace-portal.md`. P2 owns backend handlers/page data; P3 owns static/template surfaces. | View-only component, layout/accessibility and pending-setting presentation released on stable native fields below. Request/mount/Stop/settings integration waits for P1/P2 exact signatures and page-data agreement. Shared one-row UI, zero empty row, honest native allowance/partial Stop, stale drafts and unsupported Pi. Lead finalizes user-facing text before commit. |
| P4, implementer2 after accepted M/M2; lead owns activation/integration | DW `portal/go.mod`, `portal/go.sum`, `flake.nix`, `flake.lock`, and `nix/workspace-portal.nix` vendor hash. Then workspace feature `flake.nix` nested DW URL and `flake.lock`; existing check scripts unchanged. Exact pin/input-graph and check evidence stays in existing session records. | Released CW input `162f2ace125c5324cc30f70f18971b0415651cd0`; coordinate DW ownership with P2. Workspace pin waits for the final published DW head. Retain M commit and extension/sibling/follows graph; no configuration repository edits or runtime/protocol/retained-setting changes. Consolidate pin stream, run applicable quick checks, then final independent review of complete committed code/history before longer packaged/native checks. A matching confctl channel, if required before deployment, is a later separately scoped operation; lead owns approval and activation/integration drivers. |
| P5, implementer5 | DW `portal/cmd/workspace-portal/codex_provider_goals.go`, scoped provider hooks, provider-worker lead-policy resolver, focused existing provider tests and applicable provider documentation; exact boundaries in the P5 brief above. | Accepted and released: preserve genuine absence without policy effects; preserve effective enabled/disabled value via explicit target preparation at the existing committed-child checkpoint. Refuse pending/unavailable required MCP proof before new identity; retain same-native paths, exact fallback proof and original same-child recovery. Reuse P2 APIs without editing their files; source/index commits remain lead-sequenced. No new schema/framework or live provider operation. |
| M, implementer2 | Separate workspace feature worktree: `config/agent-teams.nix`, matching `flake.nix` assertions, current default descriptions in `AGENTS.md` and `docs/agent-teams.md`; any discovered mutable default separately scoped by lead. | Direct-lead brief released, independent of P0–P3. Change six old default assignments to `gpt-6.2-sol`/`gpt-6.2-astra`; verify supported IDs and current assertions, preserve efforts/access/instructions and saved teams. Existing Pi preset mapping already selects 6.2; no generic runtime/default expansion discovered. Report any additional default or file overlap before edits. Exact base/head, bounded checks and history evidence required. |

### P3 sufficient static release and remaining integration dependency

Use the native goal fields `objective`, `status`, `tokenBudget`, `tokensUsed`,
`timeUsedSeconds`, `createdAt`, `updatedAt` from the exact selected conversation;
null goal reserves no row. Capability absence and failed/stale reads are distinct.
Keep the component presentation driven by passed state/callbacks, without backend
name checks or an independent fetch timer. Details show literal full text,
known native status and native-thread budget telemetry. Reuse the earlier
ellipsis row/dialog and current controls; verify narrow/desktop layouts, keyboard,
touch, focus, pending disablement and unchanged composer height in focused tests.

Automatic policy is a separate `enabled/pending` view: pending means not yet
effective and cannot be rendered as a completed on/off action. It must not hide
Stop/pause or make passive detail reads unavailable. Exact endpoint, payload,
page-data spelling and partial-Stop result fields remain P1/P2 integration
dependencies, so static work must not invent them. Agree creation/settings
template regions and current page-data contracts directly with P2 before mount
wiring. P3 sends user-facing prose to lead before commit.

Goal reads join the existing selected-conversation sync owner, guarded by
capability and the same cancellation, single-flight, current-page and inactive
page checks. One goal read per existing sync cycle/reconnect is the bound; no
fleet/member scan or extra refresh timer. A goal-only SSE invalidation must refresh even
when transcript entries did not change. Required transcript-read failures keep
their existing semantics; a goal-read failure retains a stale/error goal view
without erasing a healthy transcript. Test work counts and late responses.

**Optional-read deadline release:** keep P3's joined transcript/goal read in
`app.js` under `createConversationSync`; no change to the shared sync API.
P1 owns the small change in CW `conversation/assets/conversation.js` that gives
`client.goal()` a shorter deadline through the client's existing per-GET request
controller. Use `min(refreshPolicy.readDeadlineMs,
refreshPolicy.transcriptDeadlineMs / 2)`: currently 10 seconds, below the
35-second transcript deadline. Other request deadlines and required transcript
failure semantics stay unchanged. Keep this deadline choice internal to the
goal read, without a new public tuning surface or optional-read framework.

Compose the existing caller/client cancellation with that request deadline;
clear the timer and remove listeners on settlement or parent cancellation.
Following the existing `laneRead.run` cancellation pattern, the goal-read promise
must settle on abort even if a transport ignores cancellation; late completion
cannot apply separately. P3 catches this optional error, retains the last
confirmed goal with a warning and applies a healthy transcript using the same
cycle/identity fences. There is no independent retry or UI timer. P1 owns the
focused deadline/cancellation client check; P3 owns hung-goal/healthy-thread and
parent-cancellation coverage in the existing tests, including no late apply and
no extra request. Reuse passing ordinary failure/browser evidence; no new browser
or verification infrastructure is needed.

P0 is a narrow callback feasibility prerequisite within the authorized work.
Its native fixture is now accepted without completed P1/P2 product code.
Native client work, disjoint policy preparation and UI layout can proceed
independently once exact ownership is assigned. P0 does not certify the real
authorization setting or user flow: P1/P2 quick checks and final integration own
that acceptance, including effective revocation. Any unsupported production
boundary found by P2 must be reported; do not silently
substitute explicit-only goals for the selected automatic behavior or begin a
native fork/framework.

### P2 final combined native product fixture

**Sufficient brief accepted and released by lead; owner implementer0 notified.**
Release permits the one tagged fixture and compile-only preparation; the actual
production-helper build and native run follow final review. Routine fixture
ordering clarification stays with architect0 and implementer0; a concrete gap
returns to the lead rather than broadening this scope. The accepted P0
callback and P2 retained-overlay native gates prove separate mechanisms. P2's
production authority/bootstrap/HTTP checks use a modeled native endpoint. They
do not yet establish the combined product flow against real Codex. Add one
disposable `TestNativeGoalProductComposition` in
`portal/cmd/workspace-portal/goal_product_native_test.go`, using the existing
`live_switch_integration` build tag and explicit `DEV_WORKSPACE_GOAL_NATIVE`
opt-in. This is completion of P2 verification, not a new product package.
P5's published absence fix is independent and needs no further design work.

Reuse the leaf private daemon/config and synthetic Responses SSE pattern from
`workspacecodex/goal_policy_native_test.go`, and the existing cmd native-reporting
fixture's actual `go build -mod=readonly -o <private-package>/bin/workspace-portal .`
step. Build that helper during the after-review run from the exact tested source.
Use the real production helper as the native MCP subprocess, with normal generated
registration argv and matching private selected profile/launch marker. This
satisfies the existing exact-executable check without `TestMain` dispatch,
production exports, weaker admission or another harness framework. Reuse existing
disposable authority/registration/receipt setup; all native goal and turn effects
go to the real 0.174.0 daemon. No managed session, live goal, profile selection,
external model service or saved team is involved.

The cmd package can call the original accepted-ID
`prepareCreationGoalPolicy`, use `newCodexClient` with the production goal-aware
policy resolver, and construct `web.New(Config).Handler()` for the real
goal-setting and conversation routes. Native calls `teamMCPCommand` through its
ordinary stdio process; its `_meta.threadId` reaches `maintainGoalForCaller` and
the existing exact-lead/runtime-EX admission. Stop uses the actual conversation
interrupt route and `StopGoalWithInterrupt(c.Interrupt)`. Do not replace these
owners with raw goal setters or fixture-only effective-policy publication.

One deterministic sequence must establish:

1. Prepare an explicit enabled creation choice after durable accepted ID and
   before the first ordinary input. The real helper leaves effective enabled
   policy, unchanged native model/provider/effort and no created goal, model
   request or turn. The first request contains the current permission.
2. Script the synthetic provider to use the native offered `create_goal` tool
   in response to an ordinary actionable message. A normal user follow-up then
   reaches the real `maintain_goal` MCP call and amends that same goal. Assert
   exact current thread, active status, unchanged budget/createdAt and
   nondecreasing cumulative usage/time; do not seed the goal through raw Set.
3. End an ordinary turn while its goal remains active. Observe a subsequent
   native continuation without a test-generated Send, Resume or continue call.
   Keep this proof distinct from the same-turn model request after MCP returns.
4. Hold one real provider response while work is active, then invoke production
   Stop. Confirm interrupted turn, paused goal and no immediate native restart.
   Subsequent idle setting operations provide additional observation while the
   goal remains nonactive; no extra inference or turn may appear.
5. Through the real setting HTTP owner, apply off while idle, then make an
   enable request encounter a disposable registration-proof refusal after its
   pending checkpoint. Keep the actual loaded MCP configuration fixed; restore
   the original exact marker and explicitly retry the same choice. Confirm
   pending is never effective, passive reads remain available, ordinary new work
   is denied while pending, and verified Retry clears pending without resuming
   the paused goal or changing the pre-existing recovery permission. The G9
   clarification below replaces the earlier composer-created hold assumption.
   Existing ACK-loss/race
   tests retain those fault cases; do not add a native fault matrix.

Drive sequencing with observed request/turn/tool events and bounded existing
waits. Synthetic inference proves production composition and prompt/tool
availability, not open-ended model intent quality. Report an actual incompatible
boundary before adding infrastructure; routine ordering within this sequence
belongs to owner0. No new native runs are authorized during fixture preparation.

#### G9: composer Stop and recovery permission

**Fixture correction accepted and one-file source/quick window released by lead.** Owner0's
G9 evidence is bound to DW `6dcc0944ff93ca285742147b60461bc4506a4f9f`.
Native Stop returned paused/interrupted, the configured client's idle check
passed, the sixth model request was canceled, and the same native goal remained
paused with its identity/accounting retained. The failure was the fixture's
expectation that composer Stop removed the root from `Recovery.ActiveThreads`.

The original plan and the Pause and Stop contract require goal pause followed by
the existing interrupt, cancellation and honest partial outcomes. They do not
require changing session recovery permission. `workspacecodex.Interrupt` cancels
maintenance/retry/fallback work but does not write `RecoveryStore`.
`web.recoverRuntimeSession` restores terminal access; the continuation prompt is
created through explicit `acceptContinuation`/`continueRecovery`, not from a
historical interrupted turn. `docs/workspace-portal.md` distinguishes these
operations. Same-socket active subscription permission can remain while a native
goal is paused. The earlier held-Retry paragraph and combined fixture wording
mistakenly attributed a session-level hold to composer Stop. Correct that
assumption; do not add a production hold merely to satisfy the fixture.

Owner implementer0 changes only
`portal/cmd/workspace-portal/goal_product_native_test.go` in that window:

- Snapshot the actual recovery record before composer Stop. Check exact equality
  after Stop and after the idle off/pending/same-choice Retry sequence. Do not
  seed a hold or invoke session CLI/lifecycle operations. Keep the existing
  separately held Retry test as evidence that policy refresh preserves a genuine
  pre-existing hold; it does not prove that composer Stop creates one.
- Preserve every native Stop assertion: paused goal, interrupted continuation,
  canceled sixth request, configured production idle admission, no extra model
  request or turn, unchanged goal identity/accounting and native settings.
- Correct pending Send's HTTP oracle. `conversation.Handler.sendError` redacts
  the private cause: assert HTTP 503, `code=message_not_sent`, `notSent=true`.
  Record the offset in the existing private server log immediately before that
  single negative request, then inspect a bounded suffix for the synchronous
  `conversation POST` diagnostic for the exact route and
  `ErrGoalPolicyPending`. Do not expose private errors publicly or accept an
  arbitrary HTTP failure as proof. Compare configured submission state before
  and after the rejected new request so no new attempt is left behind.

These corrections preserve production code, recovery/store formats, receipts,
authority, tool/marker contracts and package compatibility. No migration or
deployment action follows. Quick preparation is formatting and the existing
tagged compile-only cmd check; no new native matrix or diagnostic framework.
Owner0 returns exact changed-file/source and compile evidence. Lead sequences
commit/review/composition and any later real-native run. The native flow's
settings portion remains unexecuted evidence until that run reaches it.

#### G9: pending policy before held-input preparation

**Sufficient settled brief; production source/check release remains with lead.**
Owner0 confirmed the interface and receipt cases directly. This is a separate
supported held-session gap within P2, not a reason to delay the independently
released fixture correction. No new native path is required.

`web/recovery_input.go:sendCold` currently reconciles the original request, then
prepares an attempt and saves `next-settings` before `loadRecovery` resolves
goal policy. A held lead with a pending setting can therefore acquire a new
unsent preparation despite admission being denied. That preparation can block
the policy Retry's resolved-submissions/idle check. No supported retry sequence
should depend on discarding that original input. The corrected warm native
fixture avoids this path because `workspacecodex.Send` checks retry policy first;
that does not fix the separately supported held path.

**Owner/files:** implementer0 owns `portal/internal/web/recovery_input.go` and
focused additions in `portal/internal/web/recovery_input_test.go`. Reuse the
existing recovery test server, counters and receipt controls; no shared fixture
rewrite or production export is needed. The native fixture remains its already
released one-file change. No P5, CW, store, policy schema, UI or provider file is
part of this correction.

**Interface and ordering:** use existing
`s.recoveryPolicy(c.slug, c.root, c.address)` as a passive admission check inside
`sendCold`, after original receipt reconciliation and before new durable
preparation, deferred-settings writes or activation. Do not copy its returned
policy into the request's `TurnOptions`; the original options/digest stay exact.
Retain the later `loadRecovery` policy check. Keep existing request/mode conflict
checks. For a saved `RequestID`, establish the existing exact
`IsPreparedSendWithOptions` proof before translating a pending-policy refusal
into a guaranteed-unsent result; an unproven original must remain unknown.
No missing original preparation may be recreated. The implementation may move
that existing proof earlier, without weakening its check after new preparation.

| Original receipt state | Required behavior with a pending policy |
| --- | --- |
| Proven accepted, including accepted queue receipt | Return through existing reconciliation and `finishColdReceipt`; do not prepare, load or send again. Preserve its exact epoch rules: an old-epoch receipt never grants the new epoch. |
| Submitting/queued outcome remains unknown, malformed identity, or reconciliation error | Return the original result/error before the new gate; do not relabel unknown as not-sent or replay it. |
| Saved `RequestID` has no exact prepared/nonqueued proof | Preserve `UnknownSendOutcomeError` and all saved state; no repair by preparation and no pending-to-not-sent shortcut. |
| Exact confirmed-unsent prepared original | Reconciliation remains available. Pending denies dispatch with `unsentRecovery(ErrGoalPolicyPending)` while retaining the same ID, options, preparation and saved settings. Once policy is effective, the original same-ID path remains available under its existing checks. |
| No original attempt | Pending returns guaranteed not-sent before `PrepareSendWithOptions`, `next-settings`, activation or Send; no new receipt or deferred work is created. |

This adds no pending bypass for original unsent input: proof permits receipt
recovery, not new execution. A genuine pre-existing unresolved input still uses
its original recovery contract; the correction neither deletes it nor promises
that pending policy can be cleared while it remains unresolved.

**Authority and compatibility:** `sendCold` is the existing Codex adapter path;
`resolveConversationOnce` already selects it through Codex session admission.
Shared neutral routing/capabilities and Pi's adapter are unchanged. The existing
resolver applies lead goal policy and member role policy respectively; do not
apply a lead's preference to a member. Genuine absence retains the base policy
and its no-extra-catalog prerequisite. Effective off and enabled policies pass
this check; malformed, mismatched or unavailable policy refuses new work. The
check reads no native goal, requires no enabled native goals feature or MCP
marker, and changes no native configuration. Native `features.goals=false`
retains existing behavior; this is not a new exception for copied goal state.
Preserve transition SH/runtime EX/roster ownership, current identity, cancellation,
settings and final retry admission. One bounded local policy resolution per cold
input replaces no existing final check and adds no polling, native request or
history scan. Pending's public response stays HTTP 503 with `message_not_sent`,
`notSent=true`, `retryable=false`; unknown remains the existing unknown outcome.

**Focused acceptance/checks:** use the existing modeled recovery fixture to prove
pending fresh input creates zero preparations, no `next-settings` binding and no
activation/settings/Send effect, while recovery permission and pending policy
remain unchanged. Prove the receipt cases above, including same-ID confirmed-
unsent recovery when policy is effective, request/mode mismatch preservation,
accepted old-epoch behavior and unknown/missing-preparation refusals. Include
absence/effective-off and the existing member-policy behavior without a Pi or
native campaign. Existing held Retry evidence continues to prove that a pending
setting with no introduced unresolved input can become effective without
releasing its hold. Run the new focused tests with the existing
`TestRecoveryInput*`, `TestRecoveryCold*`,
`TestRecoveryBoundOriginalCannotRecreateMissingPreparation`,
`TestRecoveryUnprovenPreparationCannotLoadOrSend`,
`TestRecoveryAcceptedOldEpochReceiptNeverGrantsNewEpoch` and
`TestGoalPolicyPendingRetryPreservesExistingStopExecutionHold` checks in the
repository Nix environment, with `go test -mod=readonly ./internal/web -run`
restricted to that family. Tagged fixture preparation remains
`go test -mod=readonly -tags=live_switch_integration -run '^$' ./cmd/workspace-portal`
from `portal/`. No native/model/build/CI run is released by this brief.
Owner0 supplies exact diff, focused results and any concrete failure to lead;
lead owns the single source window, review lanes and later composed native run.
Formats, deployment order and original recovery owners remain unchanged.

Existing passing wrapper evidence is sufficient at its own layer:

| Existing check | Coverage retained without another native path campaign |
| --- | --- |
| `TestCreationReceiptRubyInitializerContract` | Actual Go-to-Ruby new/plan/fork initialization and retries, direct-team/provider variants and optional explicit-false propagation. |
| `TestAutomaticGoalCreationPredecessorBodyAndChoiceIdentity` | Exact omitted predecessor encoding and distinct true/false immutable request identity. |
| `TestAutomaticGoalForkPreparationFailureKeepsAcceptedChild` | Actual accepted-fork wrapper failure before terminal/input and same-child retry, without another fork or initial Send. |
| `TestGoalCreationActualBootstrapUsesAcceptedIDAndPreservesSavedProvider`, pending/fault/held-Retry tests, and `TestSessionPreparationShippedBrowserHTTP` | Production bootstrap/setting and shipped request boundaries with their recorded modeled-native or browser limits. |

Quick preparation, from the DW worktree in its Nix environment:

```sh
nix develop --command go -C portal test -mod=readonly -tags live_switch_integration ./cmd/workspace-portal -run '^$'
```

Commit the intended fixture and pass applicable changed-input quick checks before
the lead releases the final workspace pin and independent review. After that
review, run only the focused native test, under the existing registered-service
and fresh verification-watcher procedure:

```sh
nix develop --command env DEV_WORKSPACE_GOAL_NATIVE=/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/libexec/codex/bin/codex go -C portal test -mod=readonly -tags live_switch_integration ./cmd/workspace-portal -run '^TestNativeGoalProductComposition$' -count=1 -timeout=2m
```

Owner0 supplies the exact final command/service wrapper, source head and helper
hash, native version/hash, captured bounded event assertions, logs/exit status,
and joined daemon/MCP/provider/service effects in `p2-evidence.md`. A compile or
setup failure is not native evidence. Stop at a complete result or a concrete
failure for diagnosis; do not rerun P0/policy2, add a new/plan/fork native matrix,
or launch a broader lifecycle/browser campaign for this gap.

### P4 preservation of the selected deployed source

**Bounded composition brief accepted and released by lead.** P4's DW replay/index
window is conditional on owner0's fixture commit and explicit clean-window
return. P4 owns mechanical replay/pins; substantive conflicts remain with
implementers5/0/4 as specified below. Actual native execution remains after final
composed review. Routine owner clarification needs no further broad audit. P4's
[source and input evidence](p4-composition.md) establishes the selected `127sq`
generation as byte-identical to DW
`57aebea9033e3dd683e9563e57801ff4593c814a`, including five commits after
`c014e003e6b0d91dd812ea8b65bfc9dee91d7205`. Fresh remote default remains c014;
the goals head `775195422aace70534c4ff3761acb22195b135af` shares that base and
omits the selected lineage. No goals-feature commit is deployed by that selection.
Rebasing only onto current default would therefore omit installed behavior.

After owner0 commits the native-product fixture and returns a clean source/index
window, P4 should replay only this session's goal-feature series from c014 onto
the exact committed 57aebea baseline. Preserve those five baseline commits as
ancestors, their refs and their deployed provenance; do not copy files from a
foreign worktree, rewrite that lineage or replace it with an equivalence claim.
The fixture can be authored and compiled independently on the current goal head.
P4 owns the composition Git preparation and later single final DW/workspace pin;
the current workspace 11d9 pin remains intermediate. Lead sequences all index
windows and accepts material conflict decisions. There is no cross-session
communication grant or authorization for foreign worktree/state mutations,
default integration, deployment or lifecycle work.

The bounded production-diff comparison identifies these integration contracts:

| Surface / original owner | Required composition and focused checks |
| --- | --- |
| Provider transition helpers and tests / implementer5 | Installed 4f40068 introduces `recheckProviderForkScopeHistory`, called directly at capture, reservation and between-participant boundaries. Thread the existing profile argument and goal `newIntent` guard through that common implementation, including metadata-only checks. Keep original-operation retry semantics, genuine absence and explicit enabled/off handoff. Preserve bounded history selection, fresh metadata/admission checks and the mandatory complete final history comparison; do not restore redundant full scans. Run the existing changed-input provider goal/admission/retry and history-read-count tests. |
| Communication/MCP and policy preparation / implementer0 | Preserve installed `ResolveLead(..., stateRoot)`, actual current native caller metadata, stable communication grant origin, current destination delivery and history-only receipt reconciliation. Combine these with goal-aware `CurrentLeadThreadPolicy` in `Native.Prepare` and the separate `maintain_goal` dispatch; do not revert routing to the original root. Run affected existing communication/current-lead, MCP/goal-admission and policy tests. |
| Recovery / implementer0 | Preserve installed provider-transition `unavailable` presentation instead of treating it as Stop, together with goal-aware recovery policy and the narrow held-idle setting Retry. Ordinary execution holds remain unchanged. Run the affected recovery/pending/held-Retry tests. |
| Runtime contract / implementer0; pin integrity / implementer2 | Keep installed `livePackageSwitchPolicy:4`, unchanged `workspaceReportingPolicy:4`, and additive `codexAutomaticGoals:1`. These are distinct contracts. Retain the selected communication/upgrade compatibility and existing immutable Ruby proof-decoding changes without new schemas, migrations or transition machinery. Existing contract/registration checks verify the combined document. |
| Goal UI and failed-turn activity / implementer4 | Preserve installed completed failed-turn timing while retaining selected-conversation goal reads, cancellation and goal UI controls. Resolve the common app asset version consistently across session/index/automatic-archival templates, with a value newer than both inputs when bytes change. Run the existing affected read-cycle, goal/optional-read and asset-version checks; no new browser campaign follows merely from the rebase. |

P4 may apply mechanical replay and resolve mechanical pin content in its owned
files. Return substantive conflicts to the owners above at the stopped replay
checkpoint, with exact affected paths and base/ours/theirs context; do not select
an entire side or take over application fixes. Lead sequences any shared-file or
index work. If the selected source or remote baseline moves again, return the
changed identity for a bounded decision before publication rather than silently
changing the composition target.

Record four exact ranges in the existing P4/review evidence: installed baseline
c014..57aebea; original goal series c014..F (including the completed fixture);
replayed goal series 57aebea..G; and the cumulative current-default candidate
c014..G. Supply range-diff, conflict resolutions, final ancestry and pin/input
graph. Preserve source/consumer and migration provenance; a conflict fix is not
automatically patch-equivalent. Consolidate only this session's unreleased
superseded follow-ups and dependency-pin stream under the existing history rules.
Do not squash the already-deployed baseline into a goal-feature commit.

On final G, run ordinary applicable quick checks and compile the tagged native
fixture; reuse unchanged earlier results only for their actual inputs/scopes.
The focused checks above address changed contracts, not a new confidence suite.
Independent review receives the complete cumulative series and final diff, with
57aebea explicitly attributed as the deployed baseline and 57aebea..G as new goal
work. Its compatibility assessment must include the overlapping contracts and
conflict changes; baseline inclusion is not a request for a broad foreign audit.
The actual product-native run remains after final review on the composed head.
Future default-integration approval must name the complete candidate scope,
including inherited unmerged installed commits; this preparation grants none.

### P2 ordinary creation identity correction

**Sufficient correction brief accepted and released by lead to owner0.** The
actual creation smoke in CI48545204035 on DW
`cd191e067abc4892f48a51daeea9830886a67280` fails before first input because
`GoalPolicyScope` requires a provider `Bindings` row. Ordinary creation has
only an explicit `Sessions` selection, or neither map for an inherited provider.
The compiled native-product fixture seeded `Bindings` and masked this checkpoint.
Owner0 retains production, fixture and focused-check ownership; this section
does not authorize a native run or a new lifecycle operation.

A journal-token fallback alone cannot meet persistence. The existing original
creation/fork token becomes the first runtime authority token and unmarked
`BindingKey.Incarnation`, but ordinary unmarked terminal recreation can replace
it. `prepare_creation_journal` returns nil for a ready ordinary retained start;
`bound_provider_route!` supplies no identity for an unmarked manifest; and
`prepare_start_journal!` then generates a fresh token. `resume` uses the same
path. Public fork also removes its completed fork journal. These are existing
supported operations, not evidence of an inconsistent session. There is no
proved durable prebinding incarnation to require in the new preference format.

Retain the root-hash namespace and exact
workspace/slug/original-native-root/current-native-lead payload equality, and
remove runtime/provider incarnation from this unreleased private preference.
The original native root is the durable session-instance identity. All current
runtime authority, tmux incarnation, provider `BindingKey`, revision, socket epoch
and receipt checks remain operation-admission proofs. A valid saved preference
alone grants no execution. A replaced lead still needs P5's explicit exact
rebind at its original committed-child checkpoint; genuine absence remains
absent. Same-root malformed/foreign payload and wrong current thread refuse;
a genuinely new root has its own file. No transitional decoder, policy-data
migration, provider-row creation, original-journal change or lifecycle rebind is
needed. This accepted correction supersedes the earlier durable-incarnation
payload assumption throughout the first-unreleased schema1 contract.

The full correction must include these already-owned P2 consumers:

- **Creation and scope:** `workspacecodex/goals.go`,
  `userstate/goal_policy.go`, and `cmd/workspace-portal/goal_creation.go` retain
  exact accepted manifest root/socket, inherited original runtime EX, immutable
  choice, current/pending choice preservation and before/after validation. Scope
  construction is passive identity selection, not ready/execution admission.
  It must work before authority exists and while the original initializer's
  authority is `creating`; ordinary runtime operations keep their ready gates.
  Keep the existing absence fast path and do not add provider catalog/state
  requirements merely to load the preference.
- **MCP locator:** `cmd/workspace-portal/goal_mcp.go` must locate both unmarked
  and marked current leads before constructing `NativeAuthority`. Existing
  `communication.ResolveLead(workspace, actualThread, stateRoot)` can identify
  the owner; its exact manifest socket is only a locator. The configured
  `NativeAuthority` must still prove ready/current caller, active turn, recovery,
  package and socket identity before and after the runtime EX wait. Do not
  broaden generic monitor admission or accept a journal/creating callback.
- **Goal-only setting refresh:** `web/server.go`, `web/goal_policy.go`,
  `workspacecodex/client.go` and `workspacecodex/goal_policy_activation.go` admit
  an unmarked ready lead only for the existing private goal-change purpose.
  Use the existing strict marked-state reader for marked sessions, and existing
  `ReadState` plus ready `RuntimeAuthority.ResolveCodexBinding` for an unmarked
  session. Reject mixed projections, marked missing state, transitions, wrong
  root/socket/current lead and changed current proof. The generic team resolver
  returns only a thread for unmarked sessions, so it cannot substitute for this
  full goal-operation proof. Keep ordinary instruction reconciliation's marked
  requirement. Retain transition SH → runtime EX → team operation lock order,
  package/tmux/receipt/native checks, idle/no-queue, pause before native resume,
  held-idle Retry only, pending before effect and positive overlay/checkpoint ACK.
  Never recursively acquire runtime locks or grant ordinary recovery execution.

Lead explicitly grants owner0 the shared source-only window to mechanically
remove only `GoalPolicyScope.Incarnation` construction/assertions from P5's
helper and associated tests;
P5's actual `BindingKey`/authority/revision/current-child checks stay unchanged.
Any substantive provider change returns to owner5. Public goal/setting APIs,
browser draft6, immutable creation request hashes, original recovery journals,
MCP marker1 and native continuation/Stop contracts stay unchanged. Product docs
must describe the final persisted identity rather than the earlier token claim.

Changed-input quick acceptance is one focused group, not a lifecycle campaign:
ordinary accepted-root initialization with explicit selection and inherited
absence, no preseeded `Bindings`, same-ID fault/retry and creating→ready scope;
retained root with replaced tracking directory/terminal token still loads its
setting while wrong runtime proof cannot mutate; new-root isolation and exact
thread/malformed mismatch refusal; unmarked ready actual callback and idle
setting/held Retry, with generic instruction and mismatched/creating admission
still refused; unchanged explicit/absent P5 handoff. Preserve all prior no-start,
pending/lost-ACK and scope assertions. Correct the existing tagged native-product
fixture to remain ordinary unmarked through creation, callback and settings,
rather than adding a fake provider adoption to get past the failed gates.

Run only the affected existing Go checks, original Go→Ruby initialization/retry
checks and tagged compile command recorded above. Record exact commands/results
and corrected fixture input shape in `p2-evidence.md`; the actual production
helper build/native run stays after complete committed review. Existing wrapper
coverage remains sufficient for new/plan/public-fork request propagation.

### Review I1: fresh off creation with native goals disabled

**Sufficient bounded correction brief; fresh-only direction accepted by lead.**
Initial review of frozen DW G3
`f991bc29705201792b7f6c79cf2844b5de26ec38` identified a supported-input regression:
ordinary new CLI/portal creation with omitted/false automatic goals reaches
`PrepareCreationGoalPolicy`, whose goal reads reject an operator's explicit
native `features.goals=false`. The native default is true, but the explicit false
override remains supported and must never be overridden by this feature.
Owner0 owns the four files below; lead releases its source window after this
brief. No architect source, test, native, CI or Git operation accompanies it.

Only a **proved original new root before initial input** may tolerate the exact
disabled response while preparing an off policy. Disabled does not prove that a
copied or stored goal is absent or paused. Keep exported `AppendGoalPolicy`,
ready-session setting refresh, public fork, retained/revived recovery and P5
provider-child preparation strict. An off provider handoff with disabled goal
API still cannot establish the required nonactive copied-goal postcondition;
retain its existing pending/refusal rather than infer safety or silently omit
revocation. Genuine P5 absence keeps its previously accepted no-write path.

**Proof and interface.** In
`portal/cmd/workspace-portal/goal_creation.go`, the original helper may pass one
optional `verifyUnstartedNewRoot func() error` to the internal adapter preparation
call. Nil means the strict predecessor behavior. Construct this callback only
inside the existing accepted-ID/inherited-runtime-EX owner; it is not a request
field, caller-controlled flag, stored token or general admission mechanism.
It re-runs the ordinary maintenance/package/root/socket/scope validation and
requires all of the following from the strict current manifest:

- Schema2, Codex unmarked original root equal to the exact accepted thread,
  creation `creating`, and `initial_goal_attempted` **present and false**.
  `initial_goal_sent` must be false.
- No `forked_from`, no retained/revived `tracking_origin` or its preserved
  tracking fields, no conflicting lifecycle operation or fork journal.
- Existing passive native metadata identifies that same root and workspace
  directory with no native `ForkedFromID`; existing idle/no-queue checks remain.

This composes existing original-owner evidence. Ruby creates that schema2
manifest with the explicit false attempt marker, persists the accepted root,
and invokes policy preparation before changing the marker to true for first
input. Retained/revived creation records carry tracking provenance; forks carry
their source. Ordinary creation recovery already rejects a native fork as a
replacement. The proof therefore remains available for the same accepted
unstarted root after a preparation fault, without reusing the ephemeral
`fresh_creation` boolean as permission to create another thread. Missing/older
markers, changed identity or any ambiguous proof remain strict. No original
journal decoder, format change, native history scan or lifecycle action is added.

**Adapter behavior.** In
`portal/internal/workspacecodex/goal_policy_activation.go`, preserve pending
before effects and derive the desired value from the existing record on retry.
Only desired false plus successful fresh-root proof permits
`errors.Is(err, codex.ErrGoalsDisabled)` at this preparation's goal-read checks.
CW already produces that sentinel only for RPC code `-32600` with the exact
message `goals feature is disabled`; no CW/protocol change is needed. Desired
true, including persisted pending true, still refuses. A successful empty goal
read follows the normal path; malformed/missing responses, unsupported methods,
transport errors, cancellation, unavailable state or other RPC errors still
fail. Do not infer native enablement from package marker1 or config-file text.

Use a private append implementation for this creation purpose, carrying the
same optional proof; the exported append wrapper supplies no exception. The
exception skips only the unavailable goal read/pause requirement for this proved
new root. It must still preserve the accepted native ID, saved provider/model/
effort/access and every ordinary validation; perform the existing same-ID resume
and retained **disabled** developer overlay; require its positive ACK; and
revalidate idle, settings, fresh-root identity and unchanged desired record
before clearing pending. Recheck the proof whenever a disabled read is accepted
and before the effective checkpoint. No goal setter, create, turn start or
automatic enablement is introduced by this branch. A lost ACK or changed proof
keeps pending and retry stays on the same accepted root.

**Owner/check boundary.** Owner0 may edit only the two production files above
and their existing `goal_creation_test.go` / `goal_policy_activation_test.go`.
No `main.go`, Ruby flag/journal, P5 production, public API, marker or native config
change is required. Existing pure fixtures have no fresh proof and model copied
active goals; preserve their strict behavior. The tagged enabled native-product
fixture's schema1 creating input does not qualify and remains unchanged/strict.
The focused additions must establish:

1. Actual cmd-owner fresh unmarked creation, both inherited and explicit provider
   selection, with omitted/false choice and exact disabled RPC completes an off
   overlay/checkpoint without goal setters or changed settings/ID. Lost ACK stays
   pending; same-ID retry uses persisted false and does not create/fork/Send.
2. Enabled and pending-enabled requests, missing fresh proof, copied/forked or
   retained roots, attempted/missing marker, changed ID/socket and changed proof
   refuse the exception. Unknown/malformed/unavailable errors remain failures.
3. Exported append and existing copied-goal fixtures remain strict on disabled;
   ordinary readable active-goal pause and all existing ACK/settings checks remain.

After the lead's source-window release, run the affected existing creation and
policy activation Go tests in the repository Nix environment, with `-mod=readonly`;
compile the existing tagged cmd fixture with `-run '^$'`. Reuse unchanged P1
exact-error classification and wrapper evidence. Report four-file diff, exact
commands/results and remaining native coverage in `p2-evidence.md`; do not launch
a new disabled-goal native matrix or modify the enabled fixture for this finding.
All actual native/product/package checks remain after the final committed review
of corrections. Product wording, if needed, states this fresh-off compatibility
and the retained/copy refusal without claiming a disabled API proves absence.

## Acceptance and proportional verification

The planning deliverable was accepted before implementation authorization.
This phase uses its attributed requirements, source findings and package
boundaries; no implementation test pass follows from that acceptance. A1 design
updates do not trigger automatic early review. Complete committed application,
configuration and documentation changes require final independent review after
quick checks, before long integration checks.

Future feature acceptance:

1. In an enabled Codex session, an actionable request creates a goal during the
   ordinary turn. A premature clean final response continues natively while
   active. Questions/FYIs do not become new tasks merely by opening the page.
2. Bug/feature follow-ups amend the ongoing objective without another setup form
   and without resetting counters/budget. A genuine task after completion gets
   native new-goal semantics. Completion requires the work to be done.
3. User can inspect and edit; no goal reserves no row; long text occupies one row
   on desktop and a 360px viewport. Keyboard, touch, focus, literal text and draft
   preservation use the established controls. Native failure/unsupported states
   do not masquerade as an empty goal.
4. Pause, Stop, Clear and setting-off have the distinct effects described above.
   Successful Stop leaves no immediate goal restart. Partial/uncertain results
   remain visible. Paused/limited work does not automatically reactivate. An off
   request is not shown as effective while a running turn can still create a
   native goal from retained permission; test the no-existing-goal race as well
   as revocation when a goal already exists.
5. Reads, page load and reconnect never resume a cold thread or replay writes.
   Native/tool/terminal changes refresh the correct goal. Wrong identity,
   replaced lead, held session, denied capability and unsupported Pi cannot write.
6. No Pi goal engine, extra model, secondary goal database, new delivery protocol
   or team-wide accounting system is introduced.
7. New default catalog selections resolve to supported Sol 6.2/Astra 6.2 IDs;
   this session and other retained rosters keep their saved model/effort/access.

Quick checks use repository Nix environments: focused `go test -mod=readonly`
for changed client/conversation and DW web/workspacecodex/tool owners; current
protocol corpus against exact packaged schemas; existing Node browser contracts
and targeted shipped-browser HTTP serialization. Cover omitted/null/positive
budget, Unicode objective bounds, unknown status, cold reads, current identity,
stale responses, disabled capability, uncertain writes, and Stop partial outcomes.
Prefer deterministic RPC/read counts over timing thresholds. No broad lifecycle
suite is justified unless the implementation actually changes that boundary.

After all intended code is committed and quick checks pass, run mandatory
independent review, including full history, no obsolete pin stream, supported
policy compatibility and native concurrency limits. Then run one focused
disposable native/package integration batch: real shipped UI/HTTP → exact
App Server, automatic creation/amendment/continuation, finite-budget wrap-up,
Stop, reload and unsupported Pi. Reuse existing model fixture infrastructure;
only external model service is synthetic. Use the monitor skill for long checks.
Avoid live development-session goals and repeated Pi lifecycle VM campaigns.

### P2 residual native budget fidelity: one bounded follow-up

**Sufficient settled design; lead owns implementation/check release.** G10's
reviewed `TestNativeGoalProductComposition` passed its complete specified flow
(11.85s; package 11.929s). It preserves a 100000-token allowance but does not
exhaust it. The finite-budget row above remains required, without a waiver.
Keep G10 fixture SHA256
`3406a04cbf68e2217a92e663462bd07f7b3069ee71348d727565762cb5f506e3`
byte-for-byte and reuse its pass; do not rerun creation/MCP/Stop for this gap.

**Owner and boundary:** implementer0 adds only
`portal/internal/workspacecodex/goal_budget_native_test.go`, tagged
`live_switch_integration`, containing `TestNativeGoalBudgetWrapUp` and one small
pure fixture-shape check. Reuse the local private daemon/Responses SSE setup
pattern from `goal_policy_native_test.go` without changing that passing test or
extracting a shared harness. There is no production helper build, MCP subprocess,
portal/catalog/registration setup, managed session, public API, store/schema or
production change. Native API creation is sufficient here because ordinary
automatic creation is independently established by G10. This checks native
cooperative limit behavior, not open-ended model compliance or a hard cutoff.

**Pinned source decisions.** All references below are at native commit
`2d42293d1d32079068f1e4ed8aa70fdbf146ec01`:

- `ext/goal/src/runtime.rs:268+` applies an external active goal and calls
  `continue_if_idle`; `:516+` starts automatic work only for an active goal.
  API activation is therefore the deliberate execution trigger for this test.
- `codex-api/src/sse/responses.rs:113–120,517–538` decodes
  `response.completed.response.end_turn`. `core/src/session/turn.rs:3797–3890`
  records response usage and honors `end_turn=false` before its next sampling
  iteration. A preliminary nonfinal response can establish usage before the
  following tool executes, avoiding assumptions about streaming tool timing.
- `ext/goal/src/accounting.rs:550+` charges uncached input plus output;
  `extension.rs:452+` records usage, and `:480+` accounts completed tools with
  `KeepActive`, excluding `update_goal`, then injects budget-limit steering once.
  `tool.rs:185+` makes `get_goal` a real state read; `spec.rs:13+` exposes that
  built-in function with empty arguments and no deferred-loading requirement.
- `state/src/runtime/goals.rs:502+` changes active to `budgetLimited` when charged
  usage reaches the finite allowance and continues accounting while limited.
  `extension.rs:315+` accounts final turn usage and clears active accounting.
  `runtime.rs:516+` refuses subsequent automatic continuation for a nonactive goal.
- `ext/goal/src/steering.rs` renders `templates/goals/budget_limit.md`: the native
  instruction says the budget was reached, includes objective/usage/allowance,
  forbids new substantive work and asks for a prompt wrap-up. This is native
  steering, not text inserted by the test. `features/src/lib.rs:2423–2428`
  makes goals stable/default-enabled; no feature override is necessary.

**Setup and source-input batch before execution.** Use the accepted raw binary
`/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/libexec/codex/bin/codex`,
SHA256 `76b6b93cf41c2733651133b109914e6cccb80a5e782564ee26e7c39e7590a186`.
The live test validates hash and `codex-cli 0.174.0` before startup; the existing
lead-owned raw output root supplies retention. Use a short private `/tmp`
directory, private home/work/socket and one plain CW client throughout. Create
and bootstrap one persisted headless thread using the proven leaf calls, model
`gpt-5.5`, effort `low`, sandbox `danger-full-access`, approval `never`.
No warm/SQLite-versus-legacy client mixture is involved.

Use the proven custom provider ID `fixture`, loopback `/v1` Responses endpoint,
`requires_openai_auth=false`, `supports_websockets=false`, zero request/stream
retries, and no credentials. Never override built-in `openai`. Omit `[features]`
and any maximum-budget/model-catalog feature override. The private config's
model/provider/effort, thread settings and observed request must agree. Keep
`HOME`, `CODEX_HOME`, XDG paths and `CODEX_SQLITE_HOME` private; pass matching
`-c sqlite_home=<private home>` and `-c log_dir=<private home/log>` before
`app-server --strict-config --listen unix://<private socket>`. Use the existing
minimal explicit environment pattern; do not inherit selected profile/settings.
The pure check consumes the same local setup/response builders as the live test
and verifies provider/config/storage/env/argv consistency and the SSE shapes
below. It does not launch a native config parser or create a helper. Tool exposure
is checked from the actual request at runtime; do not invent an unoffered name.

**Exactly three synthetic Responses requests, one native turn:**

1. After bootstrap, set one active native goal through typed `SetGoal`, origin
   `user`, objective unique to this fixture, explicit token budget **32**. This
   deliberately starts its automatic turn; do not add Send/Resume/Continue.
   Hold the first response until the parent has captured the returned goal and
   exact turn identity. Assert initial allowance32/usage0. Respond with a
   nonfinal assistant commentary item and `response.completed` containing
   `end_turn:false` and usage input30/output10/total40, cached input0. This
   records40 before the second request without ending the turn.
2. Verify the second request's same turn and retained first commentary. Select
   the actually offered native `get_goal` function/namespace, emit one call with
   unique item ID and `call_id`, arguments `{}`, and complete this response with
   zero input/output/total usage. The real tool completion accounts the prior40
   and triggers native budget steering. No shell, dynamic tool, MCP or second
   goal operation is needed.
3. Before emitting a final response, require exactly one matching
   `function_call_output` for that call and the native budget-limit context in
   `input`: exact objective, allowance32, usage40, reached-budget sentence and
   the no-new-substantive-work/wrap-up instruction. Check the structured input,
   not an unrelated tool description or whole-body substring. A passive
   `GetGoal` must now return the same goal as `budgetLimited`, tokens40. Return
   a final assistant message describing unfinished work and the next step, with
   usage input1/output1/total2 and `end_turn:true`. Do not call `update_goal`, set
   a terminal status, raise the allowance, pause or interrupt to make it stop.

Correlate all request `client_metadata.turn_id` values with the actual native
turn; use distinct response/item IDs, exact tool output correlation and an
explicit failure channel for wrong order/content. No fourth response is served:
an unexpected request records its diagnostic and fails immediately. Separating
the40-token response from the completed read-tool hook makes the accounting
threshold deterministic even if tool execution overlaps response completion.

**Terminal and passive acceptance:** observe the same turn completed and native
idle, final goal `budgetLimited`, allowance32, tokens**42**, unchanged thread,
objective and `createdAt`, nondecreasing native time/updated timestamp. The extra
two charged wrap-up tokens deliberately establish cooperative behavior rather
than a hard32-token stop. After completion, only passive `GetGoal`,
`ReadTurnState` and `thread/turns/list` reads are allowed. Across a bounded500ms
observation with three such checkpoints, require the same final goal/turn list
and request count3. Do not unload/resume/restart to test another scenario.
This establishes no reactivation during passive observation plus the pinned
native nonactive-status guard; it does not claim an unlimited-duration proof.

**Bounds and diagnostics:** one30s test context, startup at most5s, each expected
request/terminal transition at most5s, Go timeout60s. The optional binary version
probe also has a bounded5s context. Cap request bodies at2MiB and channels at the
three expected requests plus one error; every gate waits on cancellation too.
Record stage, source/hash, native PID/exit, bounded request IDs/tool names/turn IDs,
last goal/turn state and native log tail before deleting disposable data. Keep
up to16KiB of relevant failure diagnostics in test output, without host secrets.
Use one daemon `Wait` owner and its exit channel both for immediate startup
failure and cleanup. Cancel/unblock handlers, close the one client, terminate
only the owned private daemon if still running, and join it within5s. Retain the
private root and report uncertainty if join fails; only remove it once quiescent.
No daemon restart, automatic retry or detached process is part of the test.

**Quick and later checks, from the DW worktree in its Nix environment:**

```sh
nix develop --command go -C portal test -mod=readonly -tags live_switch_integration ./internal/workspacecodex -run '^TestGoalBudgetNativeFixture$' -count=1 -timeout=30s
nix develop --command go -C portal test -mod=readonly -tags live_switch_integration ./internal/workspacecodex -run '^$'
```

The pure check validates the generated three SSE responses (usage/end-turn and
call correlation), actual setup consistency, and rejection of missing/wrong
steering or tool-output evidence. It does not model native accounting as a
substitute for the remaining real test. Owner0 reports the exact one-file diff,
quick results and byte equality of the two prior native fixtures. Commit all
intended test source and pass quick checks before the ordinary affected review.
Lead chooses the minimal affected review and later launch, preserving earlier
production/full-history/native/CI attribution. No package rebuild/pin/CI/native
execution is released by this design alone.

The later registered/watched native command selects only the new test:

```sh
nix develop --command env DEV_WORKSPACE_GOAL_NATIVE=/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/libexec/codex/bin/codex go -C portal test -mod=readonly -tags live_switch_integration ./internal/workspacecodex -run '^TestNativeGoalBudgetWrapUp$' -v -count=1 -timeout=60s
```

Acceptance needs an actual RUN/PASS, exact source/raw hash and joined native/service
outcomes; a skip, compiled selector or synthetic shape pass does not close the
budget row. A concrete incompatible native observation returns to lead/architect
instead of expanding into a budget matrix or modifying passing product behavior.

### Final baseline composition after the budget preflight stop

**Sufficient settled brief; lead must reopen the returned owner windows.** This
is feature-branch composition onto the fetched defaults, preserving incoming
lifecycle behavior. It does not release lifecycle development, default-branch
integration, deployment, package activation or a live-session action. Architect
inspection was read-only; no replay, check or native run was performed. The
stopped packet in `p4-composition.md`, “Budget fixture preflight stopped at fresh
default movement”, remains the partial-effects authority. P4 confirmed both
windows returned, no uncertain Git effects, empty indexes, and only the frozen
budget file untracked in DW. Main retains the state header.

**Exact inputs and intended history:**

| Repository | Historical accepted range | New baseline and intended result |
| --- | --- | --- |
| DW | `57aebea9033e3dd683e9563e57801ff4593c814a..9ced49de14df473f8f133ae559b528233ae3d96d` (G10) | Replay the five own logical commits onto `eee5aab473ed08c86a7e6e27d9556b85da5ca816`; fold only the budget file into P2. |
| Workspace | `2dddf8739b043d944dd139b90d60b33cf68d02bd..7b4f25bfd53a1e45383ea625a758afdb27ac8b0d` (W10) | Replay own M plus ONE runtime pin onto `c745b0387d88ddae2f5332ed8bb8e63e9c44a1ac`; select the final published DW descendant. |

DW's five logical owners remain pin `f8234bdb`, P2 `42e61ad6`, P3 `453e7c79`,
P5 `7e81a4a5`, and separate D `9ced49de`. CW stays
`162f2ace125c5324cc30f70f18971b0415651cd0`. Workspace M stays the logical change
of `29b4e6287ff06e9b4d19a7e605dfb450698904d6`. Preserve the exact57a ancestry,
including its five installed-lineage commits, and incoming eee unchanged; do not
flatten them into own feature commits. Record old/new complete ranges and the
five-commit mapping after replay. No new migration or transitional reader is
part of this composition.

**Source interaction and overlap disposition.** The one incoming DW commit
changes nine paths: `docs/session-archive-recovery.md`, command `main.go` and
`main_test.go`, teamruntime `lifecycle_history.go`/test and `runtime.go`/test,
and workspacecodex `archive_explicit.go`/test. Only the two command files overlap
the feature diff. Incoming `main.go` inserts predecessor retirement inside the
existing admitted lifecycle block: after captured-selection and exact saved
native-operand validation, under runtime/team operation ownership, and only for
`command == "retire"`. Keep that placement before root retirement. P2's distinct
hunks add the goal-aware configured client resolver, inherited creation-purpose
proof, preparation flags/client selection and the `prepare-goal-policy` switch
case. They do not replace the retirement hook. A clean replay is expected from
these actual hunks; it has not been attempted or proven.

In `main_test.go`, P2 changes the existing bound-root fork/inherited-owner fixture
and its policy preparation assertions. Incoming changes extend the separate
lifecycle fixture with sealed predecessor history, retained native rollouts,
ordinary readiness and predecessor-before-root retirement ordering. Keep both
sets of assertions and their actual helper dispatch. No test-side whole-file
selection or counter normalization is justified.

The incoming service validates the captured revision/incarnation/current targets
against sealed provider history, rejects duplicate or unproved ownership, and
keeps legacy missing captures as no-ops. Ordinary readiness includes only proved
idle predecessors with resolved submissions; explicit forced retirement preserves
held prompts/receipts, pauses active native goals, interrupts and archives proved
predecessors and descendants, and reconciles already-retired history on retry.
Keep its additive `teamruntime.Client.QuiesceHistoricalArchive` interface and
fake implementation. Its raw interrupt is confined to this sealed noncurrent
predecessor path. `QuiesceExplicitArchive` still uses the managed `c.Interrupt`;
the common queue capture, raw goal pause and idle-wait body are unchanged.

This composes with goals without transferring permission to old history. P5
continues to bind policy explicitly to the accepted current child, retaining
genuine absence and refusing pending/mismatch. Historical archival receives its
authority from the captured lifecycle owner; it neither grants automatic goals
nor changes the current policy record. Current-route runtime authority, accepted
creation IDs, provider/settings proofs, pending admission and original receipt
recovery remain the feature contracts. No preference/lifecycle rebinding, new
provider row, schema change, disabled-goals exception or broader admission bypass
is required by the inspected delta.

**Exclusive sequence and conflict recovery:**

1. Lead releases P4/implementer2's DW Git/index/fold window against the exact
   baseline above, with owner0 available for source-only conflict resolution.
   Reconcile the frozen untracked budget input explicitly before replay/folding:
   `portal/internal/workspacecodex/goal_budget_native_test.go`, blob
   `de149ec6043c2f2144b0444ccaba2acc2d65730e`, SHA256
   `153e97fbc1db5962f2076598e1b452efb805f3dd034cfa2915ae6b61ce77d766`.
   P4 may stage that exact file into its owning P2 logical commit under the
   released sequence; no broad stash/reset or unrelated staging. Preserve G10's
   prior35 source fingerprints and both old native fixture bytes, apart from the
   explicitly inventoried incoming baseline delta.
2. P4 owns sequential replay/index/commits and the final range comparison. At an
   actual substantive conflict, stop before choosing a side; report exact file,
   base/ours/theirs regions and partial effects. Lead hands those paths to owner0
   for source-only resolution while P4's index/replay remains paused. Owner0
   returns the resolved diff and its preservation rationale; P4 then resumes
   staging/replay. No other owner edits shared source or starts checks meanwhile.
   An unexpected semantic change outside these contracts returns to lead/design.
3. On a clean composed DW tree, return the Git window and release owner0's focused
   changed-input quick batch below. Any correction keeps its substantive owner;
   P4 folds it only after explicit source return. Freeze the final committed
   candidate and publish its feature ref under the existing publication rules.
4. Lead then releases P4's workspace window. Replay M and the one pin onto c745;
   preserve incoming tracking as inherited ancestry without reading, copying,
   editing or replaying its contents into own commits. M's model-default hunks
   are separate from the incoming nested-runtime URL. The pin touches that same
   URL/lock and may conflict mechanically: resolve it to the final published DW
   successor, using the existing nested lock procedure. Do not retain both old
   and new pin streams or accept an entire foreign lockfile side. Preserve all
   37 workspace/11 DW graph nodes and inputs/follows edges, CW162, extension and
   sibling inputs. New NAR/revision metadata must come from the final source.
5. P4 records final refs/ranges, actual conflict disposition, graph/pin proof,
   source fingerprints and changed-input results in the existing composition
   evidence. Update the held package plan's G10/W10 literals only once final
   published successors exist. Existing raw/vendor roots remain retained. Further
   material baseline drift stops for impact assessment; it does not silently
   widen this package. No package execution is released here.

**Quick checks and affected review.** Owner0 owns these modeled checks in DW's
Nix environment after replay; P4 owns existing graph/pin comparison and required
workspace model-default assertions. Use `go -C portal test -mod=readonly` with
bounded existing selectors; no real lifecycle or native daemon is involved:

- `./cmd/workspace-portal`: `TestBoundRootForkCLIJournalAndInheritedOwner`,
  `TestGoalCreationActual.*`, and the `TestLifecycle.*` command family, including
  incoming `TestLifecycleArchiveRetiresProviderPredecessorsBeforeRootDiscovery`.
  These exercise the shared command dispatch, accepted-root preparation and
  retained lifecycle receipt/target ordering rather than just compiling hunks.
- `./internal/teamruntime`: `TestArchiveLifecyclePredecessors.*` and
  `TestArchiveReadyRecognizesOnlyIdleSealedPredecessors` for sealed ownership,
  legacy absence, refusals, retirement order and retry.
- `./internal/workspacecodex`: `TestHistoricalArchivePreservesPromptsWithoutCurrentRouteAdmission`,
  `TestExplicitArchive.*`, `TestArchiveSQLiteRecovery`, `TestGoalPolicy.*` and
  `TestPendingGoalPreferenceNeverAuthorizesMaintenance`. This covers the added
  historical method beside current managed policy/idle/interrupt contracts.
- Repeat the two budget pure/compile-only commands in the preceding section on
  the composed tree, with the native selector excluded. The initial `.055s`
  pure/`.044s` compile results remain attributed to G10 plus the untracked file.

Use the existing test bounds; stop and return a concrete failing interaction
instead of adding a lifecycle/native matrix. Successful compilation of these
packages checks the additive teamruntime interface against the goal-aware client.
Unchanged web/MCP/browser/provider suites retain their prior evidence unless an
actual resolution changes their inputs; this brief does not call for a new broad
campaign. All required hooks/current-head checks still apply to their owner.

After all intended source is committed and quick checks pass, lead invokes the
minimal affected retained review. Supply the complete old/new history mapping and
final diff for attribution, but focus new substantive review on the budget file,
the two overlapping command files, incoming lifecycle/client interactions with
goal/current-lead authority, and the final nested pin/model-default composition.
The reviewer checks the actual resolved result and any conflicts; clean replay
or patch IDs alone are not a compatibility conclusion. Preserve the prior
full-history/migration review and explicitly confirm that the five/two logical
series have no new migration or obsolete intermediate pin. Unrelated prior
review lanes need not be repeated.

**Evidence reuse decision.** Recommend reusing G10's reviewed combined native
PASS11.85s/package11.929s without rerunning it for this baseline. Incoming changes
execute only during lifecycle readiness/retirement; they add no initialization
side effect, constructor option, registration/tool exposure, policy resolver,
creation/MCP/HTTP/settings/send path or composer Stop change. In particular,
composer Stop still reaches the unchanged managed interrupt and native pause
chain, while only explicitly admitted historical archival selects the added raw
interrupt wrapper. The shared archive body and current idle implementation are
unchanged. The budget leaf uses one plain CW client and its own private daemon;
it calls none of the incoming service/command/archive methods. Native raw76b6,
CW162, native configuration and both prior fixtures remain fixed. These call-path
facts, plus final overlap/model checks and actual replay comparison, justify
reuse; disjoint filenames alone would not.

Keep `review-g10.md`, the exact G10 CI success and combined native result credited
to G10/W10, not described as runs or green status on a new head. Incoming behavior
is covered by the focused final-head checks and affected review. The only required
new real-native result remains `^TestNativeGoalBudgetWrapUp$` with the exact raw
binary and bounds specified above, after committed quick checks and review under
lead's later launch. A resolution changing creation/client options, MCP exposure,
policy admission, settings, Stop, native inputs or a preserved fixture invalidates
the corresponding reuse conclusion and returns for a targeted coverage decision.
No such contradiction is established by the inspected baseline.

### Aitherdev configuration deployment preparation

**Sufficient settled brief; preparation only, awaiting lead's owner2 release.**
The user's new direction is to get this feature ready for deployment on this
aitherdev machine using `vpsfree-cz-configuration`. This adds that configuration
repository and the exact target `cz.vpsfree/machines/aitherdev` to preparation.
It authorizes the minimal source pin, quick checks, review, build and copy
readiness. System activation, dry activation, user-profile selection, default
integration, reboot and session lifecycle actions remain held. Preparation takes
no machine or repository merge claim and leaves selected hr9, live services,
native sessions and retained team settings unchanged.

**Owner, inputs and files.** Implementer2 owns the complete configuration package,
including environment repair, its exclusive Git/index/publication window, focused
checks, build/copy preparation and evidence. The registered owned worktree is
`worktrees/2026-12-10-codex-goals-support/vpsfree-cz-configuration`, based on
`8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d`, tree
`b6e9768636e6001365977ef443664976a04d8904`. Read-only SSH metadata confirmed that
revision as remote `master`; canonical local `master`86e196 is older and must not
be substituted. The accepted bootstrap created branch/checkout/registration and
returned a clean tree/index. Its exit78 was the existing post-checkout hook's
missing locked gems in ambient Ruby, not an uncertain checkout. Do not retry
creation. First enter this repository's `nix develop` Ruby3.4/Bundler environment,
resolve the locked gems through its declared setup and replay the missed hook
once using its original invocation (or the repository-supported hook setup).
Keep the existing executable Overcommit hooks and Nixfmt/RuboCop enabled; no
bypass, hook-path override, Gemfile/lock update or unrelated hook redesign.

The intended application is the already accepted W11
`f04421a94f7ab6d773fe9ea323f6b20f70ac9cab`, output
`/nix/store/yvbxyfhn29601iy24frgxx8bcjnmmpl1-dev-workspace-0.2.0`, selecting DW C11
`7aa62737082c216c550be0cc8ba27d1a2fbce853`. Preserve CW
`162f2ace125c5324cc30f70f18971b0415651cd0`, the accepted extension39470 selection,
and the complete W11 input graph. No workspace/DW/CW source edit or package
rebuild is required for this configuration pin. Keep their accepted exact native,
budget, review and package evidence attributed to its original inputs.

**Minimal source change: generated `flake.lock` only.** At the configuration base,
`flake.nix` maps channel `dev-workspace`, role `devWorkspace`, to input
`devWorkspace`; aitherdev's `module.nix` includes that channel. The lock selects
DW `eee5aab473ed08c86a7e6e27d9556b85da5ca816`. In the owned configuration shell run:

```sh
confctl inputs channel set --commit dev-workspace devWorkspace 7aa62737082c216c550be0cc8ba27d1a2fbce853
```

Pinned confctl `d8ab7d4c`'s `Inputs::Setter` uses an output lock, restores the
input's original URL and commits only `flake.lock`. Keep its generated changelog
and commit message. Do not edit the lock manually or change `flake.nix` to bypass
the channel. Expected semantic lock changes are the DW revision/NAR/time and its
CW descendant from d69f424f to162f2ace. Preserve all unrelated node identities,
edges/follows, sibling llm-agents, nixpkgs, Home Manager, Pi and confctl inputs.
No extension update, provider/auth change, site identity change, feature override
or host-module setting is needed. A different generated dependency delta or new
default movement affecting these inputs returns to lead before expansion.

**Host impact and build decision.** Aitherdev imports
`flakeInputs.${inputsInfo.devWorkspace.input}.nixosModules.host`; its system
Codex/codex-ds assembly uses that same input's `codex-native` and `mkCodexPackage`.
The application itself is installed only through the workspace user profile.
The exact eee→C11 delta changes none of `nix/host-module.nix`, `host-paths.nix`,
`pi-runtime-host.nix`, `pi-runtime-host-package.nix`, their two Pi host scripts,
`codex-package.nix` or the raw native/llm-agents selection. Thus goals require no
new host service, option, privileged helper or native upgrade. The changed portal
and `libexec/workspace-host` belong to the application package, not the host
module import. Preserve the existing Pi UID/state paths, sudo ordering, provider
catalog, TLS/router substrate and portal drop-in without rewriting them.

A final committed **system generation still must be built for readiness**.
Confctl embeds both role input revisions and configuration revision/dirty status
in `/etc/confctl`; the matching runtime pin and new configuration commit change
that provenance even when the host behavior is unchanged. This is not a request
to rebuild native Codex, a kernel or every configuration check. Do not claim the
old system generation is the new committed configuration merely from module
equality. Only later authorized activation would select the prepared generation.

**Quick preparation and review.** In the configuration Nix shell, owner2 checks
the exact single-host inventory with `confctl ls cz.vpsfree/machines/aitherdev`,
channel/role mapping and the generated lock diff. Run the existing W11 script:

```sh
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-codex-goals-support/workspace/bin/check-dev-workspace-deployment --workspace-root /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-codex-goals-support/workspace --configuration-root /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-codex-goals-support/vpsfree-cz-configuration
```

It checks schema2 workspace/site hostname+alias/wildcard consistency and exact
generic runtime repository/revision equality. Supplement it with the semantic
lock comparison above; the script alone does not compare NARs or transitive graph.
Evaluate the exact target without realization or lock writes, using the existing
confctl flake outputs (not an invented `confctl eval` subcommand):

```sh
nix eval --impure --no-write-lock-file --json '.#confctl.buildPlan."cz.vpsfree/machines/aitherdev"'
aitherdev_key=$(nix eval --impure --no-write-lock-file --raw '.#confctl.machineKeys."cz.vpsfree/machines/aitherdev"')
nix eval --impure --no-write-lock-file --raw ".#confctl.build.${aitherdev_key}.toplevel.drvPath"
```

Verify role `devWorkspace` is C11 and the target remains the single NixOS machine
at configured address172.16.106.40, with no shared-lock label/origin/selector change.
Check source cleanliness and required hooks, then publish the feature branch.
Expected quick batch is seconds to a few minutes with prepared inputs; first
shell/gem materialization may take longer and must be reported distinctly. A
missing dependency, hook failure or unexpected realization is a concrete owner2
diagnosis, not permission to skip checks or rerun native product suites.

After the final configuration commit and quick results, lead requests one narrow
retained review lane for target/input composition, host-impact reasoning,
whole configuration range/pin consolidation and the held activation boundary.
The underlying feature and native checks are already reviewed; no automatic redo
of unchanged production lanes, broad flake check, VM suite or native campaign.
No new migration or configuration mechanism is proposed. Product documentation
does not need a rollout-specific edit; put revisions/results in existing session
composition/rollout records, never configuration `docs/operations/releases/`.

**After review: build, protect, and establish copy readiness.** Lead releases the
bounded owner2 build under the existing long-check observation procedure:

```sh
nix develop --command confctl build --yes cz.vpsfree/machines/aitherdev
```

Build the final clean committed configuration, not its precommit tree. Expect a
cached-host/provenance build in roughly2–10minutes, not a timing guarantee;
reassess at10minutes or an unexpected expensive derivation. Stop an unexpected
local Linux kernel build immediately and inspect the cache/input cause. Raw
Codex is the already accepted native0.174 input; a new native compilation/cache
miss is likewise outside this unchanged-input preparation. Preserve normal
substitution and the accepted native cache evidence; no fallback source build,
private cache, input refresh or broad suite is an incidental remedy.

Record confctl's exact named generation, toplevel, auto-rollback output,
configuration commit and effective role identities. Its generation save registers
roots for toplevel, auto-rollback and inputs; verify those registered roots rather
than relying on printed paths. Keep the existing accepted application/raw/vendor
roots. If additional explicit protection is required, use a unique ignored
session-owned `gcroots/aitherdev-preparation/` path and verify it through
`nix-store --query --roots`; retain required artifacts through later activation
and recovery. Do not overwrite or clean unrelated roots/generations.

Copy readiness uses the **exact named** built generation, never a moving `current`
selector or an implicit rebuild. The supported preparation command is:

```sh
nix develop --command confctl deploy --yes --copy-only --generation "$aitherdev_generation" cz.vpsfree/machines/aitherdev
```

At pinned confctl, `copy-only` returns before activation/health-check execution.
This target is the current host, so the closure may already be in the same Nix
store; report that verified reuse instead of inventing a transfer. If copy is
used, retain its result and destination closure protection. Allow a short
seconds-to-few-minutes copy batch, returning exact SSH/store failures rather than
falling through to activation. Neither copy nor build authorizes dry activation,
profile publication or changes to the system profile. Successful preparation
ends with rooted artifacts, exact input/generation evidence and an explicit
“ready for deployment; activation not performed” result.

**Held future activation and recovery, not current commands.** Later user approval
must name the deployment actions. The lead then acquires one schema2 machine
claim with `repositories: []` and machine
`{repository:"vpsfree-cz-configuration",selector:"cz.vpsfree/machines/aitherdev",adapter:"confctl"}`,
using the registered committed branch. The current identity is
`machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev`;
`machine:vpsfree:aitherdev` is its retained compatibility alias, not a new schema1
request. Read the actual held claim and run ordinary `verify-machine` once for
the intended batch. No claim is acquired while building, reviewing or awaiting
that approval.

The later prepared system command is
`confctl deploy --yes --generation "$aitherdev_generation" --dry-activate-first cz.vpsfree/machines/aitherdev switch`,
with configured auto-rollback/health checks preserved and no reboot flag. Inspect
the proposed service effects before proceeding. Verify both `/run/current-system`
and `/nix/var/nix/profiles/system`, since a switch can precede failed profile
publication. Only after successful system verification select W11 through
ordinary `workspace-host switch --source` with its exact owned workspace worktree,
`DEV_WORKSPACE_CLAIM_ID` and both exact session identity variables. Do not add
maintenance flags, choose a candidate-only entry, mutate retained team settings,
or bypass session/package admission. The cached source must still resolve to
accepted yvbxyfhn; a changed output returns for preparation/review.

Keep original journals, generations and claim across partial activation or an
unknown outcome. Inspect actual effects before retrying the original operation;
recover application selection forward through its supported owner, not a manual
profile rollback or receipt edit. Future verification must cover exact system
and user-profile identities, portal/router/coordinator health and retained
Codex/tmux continuity. Current readiness does not claim those activation results.
Workspace `docs/coordination.md` and the selected hr9 installed guide govern
retention: after actual deployment, keep the machine held until effects are
settled **and the complete deployed lineage is integrated into approved remote
defaults**, then release promptly. Older configuration-document release wording
does not override that rule. Integration and lifecycle remain separately
authorized; no documentation cleanup is included solely for this rollout.

### Authorized deployment after the December 11 rebase

**Authorization and dependent activation brief.** The user now directs:
“proceed with deployment. note that the workspace has moved, you'll have to
rebase. merge only after my review.” This supersedes the earlier activation hold,
but does not authorize any default-branch integration. Rebase/composition and its
changed-input gates must precede deployment. Main owns state and release; owner2
owns sequential source/index/build preparation; architect edits only this design.
P4's metadata operation621767b2 owns fresh refs, default deltas, clean-state and
live-profile evidence; consume that report rather than repeat its inventory.
The source/check brief below is sufficient from P4's accepted metadata report
`a8dd5d3d`; lead allocates the mutation windows. No design prerequisite remains.

**Settled source composition and ownership.** Preserve the accepted old ranges
and their evidence; the new bases are exact, not moving branch names:

| Repository | Accepted feature and old base | Fresh base and disposition |
| --- | --- | --- |
| DW | C11 `7aa62737082c216c550be0cc8ba27d1a2fbce853` on `eee5aab473ed08c86a7e6e27d9556b85da5ca816` | Replay the five own logical commits onto `c360567db432eb33fc7633094ec1f0e0489f7039`; retain its conversation-image feature. |
| Workspace | W11 `f04421a94f7ab6d773fe9ea323f6b20f70ac9cab` on `c745b0387d88ddae2f5332ed8bb8e63e9c44a1ac` | Replay the own configuration change and one final runtime-pin stream onto `09129a4c7da909081a505552cef0467583ad03fa`. Inherit baseline tracking without reading, copying or rewriting other sessions' records. |
| Configuration | `8772dd6e092999130b600bbba265bcbde4b6b3f2` on `8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d` | Regenerate the one own `dev-workspace/devWorkspace` channel-pin commit on `904b1953087aaa8ac501277338d94da7e35a5ede`, retaining incoming sibling inputs. |
| CW | `162f2ace125c5324cc30f70f18971b0415651cd0` | Already descends from unchanged master `d69f424f00757c503f34ec54aab0aa118ec137e4`; no rebase, source change or new verification package. |

P4/owner2 owns Git, index, replay/fold and publication in the registered owned
worktrees. Its first window ends at a local DW replay candidate or an actual
conflict, before publication or dependent pins. Automatic replay may combine
nonconflicting hunks; it does not authorize P4 to choose substantive conflict
semantics. On conflict, freeze the exact base/ours/theirs regions and rebase
position, return the window, and have lead release owner0's source-only window.
Owner0 owns the seven overlap paths below and the required composition/cache
fix even if Git replay is clean. P4 does not stage/continue while owner0 edits
or checks. Owner0 returns source and focused results; P4 then resumes/folds into
the owning P3 commit and updates that commit's explanation. An additional
substantive conflict repeats this handoff. No broad reset/stash, whole-side
selection, new framework or unrelated repair is part of the window.

Owner0's exact path boundary is `portal/internal/web/` plus:
`browser_asset_versions_test.go`, `composer_handoff_contract_test.cjs`,
`static/app.js`, `static/style.css`, and
`templates/{automatic-archival,index,session}.html`. The incoming
`chat_images_browser_test.cjs` and `question_browser_test.go` are inherited
unchanged and supply affected checks; expand edits only for a concrete failed
composition assertion returned to lead.

Source inspection establishes the required combination. Incoming
`decorateMessageImages` runs from the existing `renderMessageMarkdown` after
table decoration. Its viewer listeners and `resetImageViewer` remain intact.
Retain resets on Pi invalidation, Codex member selection, native-thread change
and pagehide, together with the feature's current-goal invalidation and reload
feedback on thread replacement. Neither replaces the other. Preserve both the
image dialog and conditional goal dialog, with unique existing IDs and their
separate controls. Keep both image CSS and goal CSS. The composer contract
fixture needs both the incoming `resetImageViewer` seam and the feature's goal
view/invalidation seams; retain its goal-aware Stop assertions and original
input/receipt checks. Initial creation controls, Pi capability projection,
current-route ownership, goal-policy pending/retry and HTTP contracts do not
change.

Both old sides use `/static/app.js?v=104` and session
`/static/style.css?v=38` for different bytes: a clean replay is insufficient.
Use app version105 in all three affected templates and session style39. Keep
the established independent stylesheet versions for the other pages; the new
image/goal styles are session-only and their existing index26/archival6 keys
need no unrelated churn. Strengthen the existing asset assertions to require
app greater than104 and session CSS greater than38, update the corresponding
served session stylesheet URL, and retain the feature's preparation.js check.
No CW asset, new cache framework or production contract version changes.

After checked source returns, P4 retains the existing five-commit division
(CW pin, P2, P3, P5 and separate D), including the budget leaf in P2. Record
old/new range-diff and the deliberate P3 composition differences; do not call
the whole result patch-equivalent. Publish the final DW feature head only after
its source/quick gate. In the workspace feature worktree, refresh the existing
direct nested runtime URL and run the existing
`nix flake update vpsfree-dev-workspace/dev-workspace`; fold into its one pin
stream. Preserve the extension39470 selection, 37-node graph and follows edges,
CW162 and all sibling selections. Do not copy an old lock wholesale.

For configuration, preserve incoming `vpsadminServices`
`e2f040390e5b8052ed2519f24ac1b1614e0cd0ac` (previously `f2192db212dedd32bf4deec631154c3055c757f4`)
and the 69-node graph. Starting from the exact fresh base, replace the
superseded own pin stream with one ordinary generated update:
`confctl inputs channel set --commit dev-workspace devWorkspace FINAL_PUBLISHED_DW`.
Use the already repaired repository Nix/Ruby/Bundler hook environment and retain
the generated message. This is a source-history refresh, not permission for
default integration. Only the declared channel role changes relative to the
fresh base; no module, provider, native package, extension or host setting edit
is needed. Preserve original refs/receipts and recorded source ranges through
the normal history refresh; no feature/default ref deletion.

**Changed-input checks and review.** Owner0 uses the declared DW Nix environment,
Node available, and `-mod=readonly`. First run JavaScript syntax for app.js and
the composed composer fixture, then this existing quick family from `portal/`
(without `PORTAL_BROWSER_TEST=1`):

```sh
go test -mod=readonly ./internal/web -count=1 -timeout=90s -run '^(TestBrowserAssetVersionsForRetryAndQuestionUI|TestComposerHandoffRetainsOriginalIntent|TestPortalDeliveryComposerPreservesSelectionAndDraft|TestGoalViewProjectionAndBrowser|TestAutomaticArchivalPageIsSeparateFromIndex|TestForkAutomaticGoalsDestinationCapability|TestSessionPreparationShippedBrowserHTTP)$'
```

This checks fresh cache identities, combined script initialization, goal view
capability/current-route behavior, composer Stop/receipt preservation and shared
creation/Pi projection. Expect seconds to under a minute with the existing
environment; an unavailable interpreter or failed assertion returns to owner0,
not an unreported skip or broader suite. P4 verifies final source against the
checked tree after folding; hook-only metadata changes do not require repeats.
New source differences require the affected quick check again.

All intended changes must be committed and quick-passed before independent
affected-lane review. Give the retained reviewer the old/new complete series,
actual seven-path composition, preserved incoming image behavior, generated
pin/graph evidence and no-migration conclusion. Reuse earlier unaffected review
lanes; review the new P3 interactions/cache fix and final dependent alignment,
not unchanged native/lifecycle implementation. History consolidation still
receives an explicit complete-series conclusion. No default integration follows
review until the user's later approval.

After that review, run only the affected existing browser selectors with the
repository Playwright environment and both harness-supported browsers:

```sh
PORTAL_BROWSER_TEST=1 go test -mod=readonly ./internal/web -count=1 -timeout=5m -run '^(TestGoalViewProjectionAndBrowser|TestQuestionBrowser)$/(chat_images_browser_test[.]cjs|composer_handoff_browser_test[.]cjs)$'
```

The selector also runs `TestGoalViewProjectionAndBrowser`, which has no Go
subtests. Acceptance is the existing image viewer/render/reset behavior plus
goal controls/current-thread invalidation and original composer handoff on the
composed shipped templates/scripts, with no skipped selected test. Use the
existing monitor policy for this uncertain-duration batch, expected under five
minutes; stop at failure or timeout and return diagnostics to owner0. No new
browser/native matrix or replacement harness is needed.

P4's downstream quick boundary remains single-target `confctl ls`, the existing
deployment alignment script against the final workspace/configuration locks,
semantic input/edge comparison and the exact single-target buildPlan,
machineKeys and toplevel drvPath evaluations listed above. Attribute inherited
tracking and the services sibling to their fresh baseline, not to this feature.
No native/host-module setting changed. Stop on unexpected graph/module/runtime
movement, conflicting ownership or hook failure rather than repairing outside
the released scope.

**Evidence reuse and final preparation.** The incoming DW commit changes
rendered image decoration/dialogs and browser fixtures only. It adds no route,
creation helper, policy store/admission, MCP registration, instruction refresh,
native client, Stop backend, recovery receipt, model/provider/configuration,
budget hook or daemon harness change. Rendering can affect controls and is
covered above; it cannot change the isolated real-native goal/budget sequences.
The G10 combined native PASS11.85s/pkg11.929 and C11 isolated budget/native
results remain accepted at their original SHAs; do not relabel them as new-head
runs or rerun solely for the rebase. Unchanged Ruby/helper/package-contract
evidence likewise retains its original source/input attribution. The incoming
configuration services pin is preserved, not part of those native proofs;
its realized host effect belongs to final system evaluation/dry-activation.

New embedded JS/CSS requires a new application output, and final configuration
source/input provenance requires a new named system generation. After review,
prepare the exact final workspace application and the one
`confctl build --yes cz.vpsfree/machines/aitherdev` target in the owning Nix
environment. Reuse unchanged six-package-check receipts only for identical
derivations/declared inputs; the new app output and affected browser behavior
are new evidence. If a changed check derivation is required, identify that
check/input rather than rerunning all package/native coverage. Preserve exact
output paths and final source graph, root application/system/recovery outputs,
and verify local closure/copy readiness before claims. Existing build limits,
cache use and unexpected local kernel-build stop apply; no VM or native build
campaign. No host-module change requires a reboot. The system rebuild records
the final committed provenance and inherited configuration baseline; ordinary
system dry-activate-first/switch still precedes the user-profile application
switch below. Source/check/review preparation is safely independent of the
later lead-owned activation driver and machine claim.

The current profile is
`/nix/store/s127w4k6k3mdfcfhjvy28x1jdlzmviyh-dev-workspace-0.2.0`, superseding hr9
as the activation source. Its installed coordination, operations/recovery and
workspace-update guides were read. Typed claim identity remains
`github.com/vpsfreecz/vpsfree-cz-configuration` plus
`cz.vpsfree/machines/aitherdev`, with the existing legacy alias bridge. Runtime
policies remain live-switch4/reporting4/maintenance schema2+policy2; the selected
package lacks goals1 while the accepted target has goals1. Native-version and
live-switch-policy equality therefore do **not** prove a restart-free update:
`maintain_goal` changes normal MCP registration semantics. The ordinary switch
must decide preservation versus managed helper/native cutover from the actual
launch marker and candidate plans. No speculative control-plane repair, forced
registration, private recovery entry or maintenance-setting change is included.

**Activation prerequisites and ownership.** Freeze the final reviewed/published
workspace, DW, CW and configuration refs; matching semantic lock graph; actual
application output; exact named confctl system generation; and registered roots.
Refresh only artifacts whose source/derivation inputs changed. Old yvb and system
`2026-12-10--23-33-15` remain historical candidates, not automatically the rebased
targets. Keep all existing required roots until replacements and recovery needs
are accounted for. Builds/copies/review run outside claims. Before activation the
lead checks exact current source profile, both system pointers, configuration
mapping, known pending operations and own active tool/command effects. A different
selection or uncertain operation returns to its owner before another switch.
This is a fresh-action guard, not a second broad source audit.

Lead acquires a fresh schema2 claim for only
`{repository:"vpsfree-cz-configuration",selector:"cz.vpsfree/machines/aitherdev",adapter:"confctl"}`
with an empty repositories array, waits for actual `held`, and runs ordinary
`verify-machine` once for the exact committed batch. Existing foreign ownership
or original-operation fences are respected; preparation is not ownership.
No merge claim is needed or authorized. Source/profile health checks and the
driver remain lead-owned; a watcher observes the existing operation and never
launches an activation or approval command.

**Concrete order and driver.** First select the prepared system, without reboot:

The December11 execution-prerequisite read resolves the privilege path:
`cluster/cz.vpsfree/machines/aitherdev/module.nix` sets `host.target` to
`172.16.106.40`, not `localhost`. At pinned confctl `d8ab7d4c`,
`Machine#localhost?` tests that literal string, while
`MachineControl#ssh_args` selects `ssh -l root` for this target. Thus running
on the same physical host does not select the unelevated local-command path.
Run the ordinary configuration command as `aither` with its normal home and
SSH configuration; no sudo wrapper or target override is needed. The existing
configuration permits the host's root SSH key route without a forced command.
Current read-only proof used batch mode, strict existing-host-key checking,
disabled host-key updates/control sockets and a five-second connection bound:
`ssh ... -l root 172.16.106.40 id -u` returned `0`, exit0 in0.76s.
`CONFCTL_SSH_CONFIG` and `SSH_AUTH_SOCK` were unset. No credential contents,
access settings, system state or source were changed. Preserve that user/home
context in the host-owned driver rather than executing the whole Nix shell as
root. The ordinary SSH copy/activation/profile path remains authoritative;
the earlier generic localhost-copy no-op observation does not describe this
configured target. No credential/access blocker remains at this checkpoint.

```sh
nix develop --command confctl deploy --yes --generation "$aitherdev_generation" --dry-activate-first cz.vpsfree/machines/aitherdev switch
```

Use the immutable named generation and final configuration worktree; preserve
configured auto-rollback and health checks. Inspect dry-activation service effects,
then verify `/run/current-system`, `/nix/var/nix/profiles/system` and installed
confctl source/input metadata against the prepared generation. A failed or
uncertain switch/profile publication prevents the dependent application action.
Do not silently substitute `current`, build during deployment, add reboot or
disable rollback/health checks.

Then use the then-selected ordinary `workspace-host switch --source` with the
final owned workspace feature checkout, exact held `DEV_WORKSPACE_CLAIM_ID`,
`DEV_SESSION_SLUG=2026-12-10-codex-goals-support` and
`DEV_SESSION_WORKSPACE=/home/aither/workspace/ai/vpsfree.cz`. Source must still
resolve to the frozen prepared application output. Preserve existing maintenance
settings; omitting `--enable-maintenance` does not mean idle-only. Do not select
`--from-candidate` without an actual source-owned admission need and bounded
review of that need. Default pause grace is300seconds; no shortened timeout or
new controller is needed.

Run the lead-owned activation driver from a named transient user service or
equivalent existing host execution owner outside the native service being
replaced. The documented `systemd-run --user` pattern with explicit verified
command PATH, exact cwd/argv/environment, full log and atomic exit-status file is
sufficient; do not use `nohup ... &` or rely on a child shell of this conversation
surviving the cutover. The lead launches it once and records its unit/command;
the independent watcher only observes unit/log/status. Do not put that driver in
a monitor `local` source that instructs the utility to execute it. The ordinary
switch may start its existing `workspace-maintenance@UUID.service`; record that
UUID and saved source owner separately from the outer launcher. No new framework
or application code is required. Reuse an existing prepared driver when its
exact inputs and recovery semantics still apply.

**Continuity, bounds and recovery.** Before the driver starts, settle own build,
check and tool sessions and preserve the useful checkpoint. Leave queued prompts,
goals, accepted/unknown receipts, Stop state and saved team models/settings intact.
If managed maintenance is required, it owns participant inventory, pause notices,
deadline interruption, native shutdown and stable-ID resume delivery. Other
sessions' work is handled by that existing admission/controller; do not manually
stop sessions or clear queues to manufacture idleness. No utility child is
automatically restarted. Participants inspect partial effects on resume.

The selected guide bounds inventory preparation to5seconds/service and native
owner proofs to30seconds/owner (no aggregate inventory deadline), then a saved
300second pause grace,30second interruption/reconciliation allowance and150second
service-stop bound. Resume attempts use30seconds each. These explain a multi-minute
update; they are not grounds for a blind outer kill at one total deadline. Report
the actual phase and escalate on a native refusal, expired phase, failed worker
or unchanged uncertain result. An ordinary no-restart system/profile switch is
expected in minutes; review progress around10minutes with the known phase.
Do not reissue activation just because the shell disappeared or output is quiet.

On uncertainty retain the claim, source/candidate roots, launcher unit/log/status,
confctl generation and original maintenance UUID. Inspect both system pointers,
profile token, worker phase and partial effects before retry. Use ordinary
`workspace-host maintenance status UUID` and the same operation's supported
`recover UUID` when recovery is required; the journal's `SourcePackage` remains
the interpreter across cutover. Preserve stable resume submission IDs and
accepted continuations. Before cutover, supported cancellation may restore the
source; after shutdown/selection, recover forward through the original owner.
Do not run a manual application rollback, replace uncertain jobs or edit receipts.
System auto-rollback remains enabled according to configuration; verify its actual
result rather than infer restoration from an error. A concrete unsupported
recovery boundary returns to lead/design before any repair mechanism.

**Post-deployment acceptance.** Require the exact new system and user-profile
identities and no unresolved activation/maintenance phase. Verify portal,
router/coordinator and naming availability through their ordinary health/status
paths; perform the existing bounded disposable naming check if readiness cannot
establish it, preserving the no-new-live-session boundary. Check retained native
thread/root/current-binding and tmux identities, unchanged model/effort/settings,
queued-work/Stop preservation and completed resume/client restoration. If native
was preserved, verify process/socket/marker continuity. If it restarted, verify
the new process/socket/launch marker and serving MCP helper are the candidate's
normal registration, including `maintain_goal`, with exact caller/role admission.
Do not create a real goal or send a product test prompt into live work for
deployment acceptance. Prior isolated native product/budget evidence covers
behavior; these checks establish actual selection and continuity.

Use the then-selected validated watcher catalog for a fresh observation only.
At this checkpoint s127 specifies `gpt-6-luna`/low/full_access; retained team47
settings remain unchanged. Settle the observer's own effects before reporting
deployment completion; monitor delivery is separate from system/profile success.
Keep the machine claim through the user's review and later authorized integration:
release only after verified settled deployment effects **and complete deployed
lineage integrated into approved remote defaults**. The instruction to merge only
after review means no default mutation now. Report deployed-and-awaiting-review,
not integrated or session-complete; no lifecycle action follows this handoff.

### Selected-source registration reader repair after the December 11 refusal

**Sufficient source-only release.** The system is already deployed; the held
machine claim and the user's deployment authorization continue. The ordinary
s127 workspace switch failed before maintenance preparation with
`agent team registration helper returned an invalid argv`. This is a concrete
predecessor reader incompatibility, not a goal-helper or native-protocol failure.
Final DW6077/workspace05df/configuration7a11 and the c818 application stay frozen.
No default integration is authorized.

Exact source provenance was established without executing helpers or Nix builds.
Selected `/nix/store/s127w4k6k3mdfcfhjvy28x1jdlzmviyh-dev-workspace-0.2.0` has
deriver `/nix/store/5xz6qspghp2j38ls674nwjdlnjj0rh68-dev-workspace-0.2.0.drv`,
whose `src` is `/nix/store/l85wnwf8ky038ykq8vj2cfwz8n7d21s3-source`.
Its workspace source input is
`/nix/store/cvfgrj20gb5av8666b2bg09m9bfl4qwj-source`; that flake and lock select
DW `c360567db432eb33fc7633094ec1f0e0489f7039` with NAR
`sha256-9hyReePmIn1UOVfqUaFV+Pio79t9aSIw+DXCdDCnLqA=`. The read-only Nix
ValidPaths hash matches exactly the l85 source. The installed host body equals
that source except its packaged shebang, and installed maintenance/profile
identity Ruby files are byte-identical. This binds the canonical repair base;
no source SHA was inferred from the profile name. The selected inputs retain
CW `d69f424f00757c503f34ec54aab0aa118ec137e4`, extension
`39470c642bace7a09d25194aea30100575c5efe2`, and llm-agents08b7.

The selected host's `validate_registration_values!` at1996 calls
`valid_reporting_registration_argv?` at2034, which expects policy4's three
tools. The target's goals1 declaration adds `maintain_goal` and its explicit
approval entry, so both exact-length validation and the fallback restricted to
`agents.*` refuse. Candidate `--from-candidate` alone is insufficient:
`workspace-maintenance.rb:739` retains the selected `sourcePackage`, and its
worker at797–810 re-executes that source. After pause it revalidates the target
through the same source parser before shutdown. Do not create a new operation
with this known later refusal.

P4 owns an isolated, registered c360-based DW repair branch/worktree and its
Git/index/publication window; do not rewrite the final goal branch. Once that
window returns, owner0 owns exactly `libexec/workspace-host`,
`test/workspace_host/agent_team_registration_test.rb` and
`test/workspace_host/maintenance_test.rb` on the repair branch. Backport only
the final target's strict `valid_reporting_registration_argv?` support for an
absent goal capability or exact integer goals1 with reporting4. Require the exact
four-tool order and approval entry when declared; keep unknown/malformed values,
wrong approval, missing/extra tools and foreign authority refusals. The repaired
package itself still has no goals1 declaration and still emits the original
three-tool plan. Do not change runtime-contract.json, the Go helper, native/CW
pins, package catalog, state schemas, maintenance policies, settings, provider
bindings, Pi callbacks or any operation journal. No parser relaxation or new
controller is needed.

Owner0's minimal modeled checks use the existing Ruby fixture owners. Extend
the registration family with exact old/no-marker acceptance, declared goals1
acceptance, malformed/unknown/wrong-policy and missing/extra/wrong-approval
refusal, and proof that the goal argv change still requires a native cutover.
Reuse the existing control-repair and pre-stop-worker fixture pattern for one
reporting4/no-goals source → reporting4/no-goals repair → reporting4/goals1
target sequence. Assert byte-identical launch evidence/native on the first
public switch and actual target activation path, no maintenance/quiesce/native
restart then, repaired source ownership on the later prepared operation, and
real repaired-parser validation of the goal target in the worker before native
shutdown. Fake the transport/effects as the existing tests do; do not bypass the
parser or claim this is a native run.

Use the source repository's declared Nix/Ruby environment. Quick syntax is
`ruby -c` for the three changed files. Run only the new reader/pre-stop case(s)
and existing `test_control_repair_public_switch_and_activate_preserve_complete_launch`,
`test_reporting_startup_argv_is_exact_and_requires_same_binary_idle_restart`,
`test_registration_plan_rejects_unbounded_or_noncanonical_output`, and
`test_registration_plan_rejects_unsorted_duplicate_or_foreign_state_inventory`
through the normal `test/workspace_host_test.rb --name` selector. Expect seconds
to under one minute; a failure returns to owner0 with its concrete cause, not a
broader native/product matrix. Source diff must contain only the reader and
these focused regressions. After source return, P4 owns normal hook/commit and
publication; independent affected review covers this repair diff and its exact
source lineage, first-selection preservation and later source-worker admission.
Commit and quick checks precede repair build/activation. These settled source
dependencies do not wait for later full-target activation planning.

For repair application composition, P4 preserves the selected workspace's
immutable cvf source/configuration/input graph, changing only its existing
nested DW selection to the published repair revision in a separate owned repair
source. If using a canonical workspace checkout, prove its nontracking source
and inputs against cvf first; do not infer its commit or copy other sessions'
tracking. Use the existing nested-pin generator and normal package source
binding, not command-line runtime overrides, a wrapper around private helpers,
or a modified installed store path. Keep final05df's goal pin unchanged. The
repair has its own one-purpose source/ref/output receipt and root; its temporary
pin must not be added as another superseded update in the final feature stream.
Its deployed source lineage must later be integrated or independently proved
equivalent to the approved integrated successor. Final6077 already contains the
same reader; record that exact relationship rather than falsely claiming the
repair commit is its ancestor. Later user-authorized integration owns that proof
and any necessary history refresh; there is no integration now.

After review, build/root that repair application only. Compare the selected and
repair native executable, CW/helper executable, full runtime-contract values,
catalog/settings and registration semantics: only the host reader changes.
Use ordinary selected-source `workspace-host switch --source REPAIR_SOURCE`
under the same held claim, from the existing independent host driver. The first
selection must be native-preserving with byte-identical actual launch marker,
PID/socket/helper continuity and unchanged maintenance startup setting. A
restart request or changed registration is a stop, not permission to force it.
No additional system build or configuration pin is needed for this reader-only
application repair. Once verified, the selected repair owns the ordinary
full-target switch and any maintenance journal/recovery; target goal registration
still requires the real managed cutover. No direct full-target retry is released
by this source brief.

Failure-state proof is retained with the original driver record
`deployment-workspace-7e857cf3-726a-4424-82ff-f12876f34bfb`. Its exit1 is at
workspace-switch and the profile remains s127. Read-only ordinary maintenance
metadata still points to old operation81c0dbf8 in `complete`; matching startup
state is enabled and not pending. All13 operation records are terminal and none
targets c818. In the exact source, the observed parser exception occurs before
candidate plan completion, prepared hash/operation UUID construction and
`start_maintenance_switch`'s prepare call. Thus this failed invocation created
no new maintenance operation; empty UUID output alone was not used as proof.
No helper/status/protocol/native rerun or journal mutation accompanied diagnosis.
Before a future selection, lead retains ordinary supported status/freshness
checks and stops if ownership/effects changed. Keep the system's held claim
through deployment verification and later approved complete-lineage integration.

### Monitor receipt refusal after the reader repair was selected

The source-owned full-target prepare request
`4b0e7a7f-1a2a-4c1b-bbfb-3ceb1b85b5a5` refused at monitor inventory in the
terminal host attempt721bf356. The reader repair remains selected and the
system remains deployed; no profile rollback or foreign state repair follows.
Sensitivity was checked before the exact foreign-owner metadata was read:
neither its manifest nor its private sensitivity record marks it sensitive.
No foreign file, team, message, receipt, outcome or utility was changed.

The refusal was genuine at its original time: one existing native utility had
not yet reported a terminal result. It later completed its original command
with exit1, delivered its terminal failed report, and acquired a termination
record. The bounded saved native trace proves 20 tool calls with 20 matching
outputs, no yielded function cells, and original command session21570's final
poll at13:47:23.393Z returning exit1. The terminal report was accepted at
13:47:51.363Z; the native turn completed at13:47:55.466Z and the durable
termination followed at13:47:55.614Z. Preserve the failed test outcome: it is
not an unresolved-execution result and needs no replacement resolution.
The compact monitor ID was rendered as `unknown` by the diagnostic's stricter
hyphenated-UUID display filter. This does not change receipt interpretation or
admission; no diagnostic source patch is needed for deployment.

No operation was created for4b0. Its directory is absent, the active pointer
still names old81c0dbf8 with phase complete/restoration completed, and startup
remains enabled/not pending for that old operation. In the exact selected
controller, `worker` validates target/services then calls `inventory` before
`Store.Create`; the observed refusal returns from that inventory call. The
request UUID in the error therefore identifies a refused prepare request,
not an operation requiring recovery. This conclusion combines source ordering
with current metadata rather than treating missing log output as proof.

Lead may now release one freshly guarded ordinary switch from the selected
repair, under the same held claim and existing host driver. The changed input
is the original utility's settled receipt/command effects. Ordinary admission
must still prove fresh native and tool/cell quiescence and all other owners;
the saved trace is not a bypass or a claim that the next switch will pass.
Use the normal new prepare identity after the failed request, never fabricate
or recover4b0. A new refusal returns its concrete original owner/evidence for
diagnosis; no blind loop, new proof runner, cancellation, record clearing,
foreign impersonation or repeat of the failed verification is authorized.

## Postdeployment goal access and manual creation — package 279a

**Sufficient source brief, 2026-12-11.** Architect0 owns this design; lead owns
release, final English wording, review and deployment. Owner0 owns the correction
after returning the separately released routing window 2213. Old Pi archive
diagnosis 134c stays parked. This package changes neither native goal policy nor
the deployed session's goal, settings or input. Preserve the deployed
CW162/DW6077/workspace05df/config7a11/c818 provenance and original completed
maintenance operation 3553. No default-branch integration is authorized.

### Established defect and independent repair

Owner0's single canonical read at 14:15:16 UTC returned HTTP 200 with the exact
current lead thread and `goal:null`. A second, distinct request at 14:17:49 to
the route actually constructed by the ordinary lead page returned HTTP 404.
The saved `p2-live-goal-read` receipts and owner0 report b7121ccb own this
evidence. The absence is genuine at the first observation; native unavailability
is not established.

`app.js` constructs the ordinary lead's shared conversation client with
`conversationPath: /api/sessions/<slug>`. Its goal methods correctly use that
path. DW `legacyConversationPath` omitted `goal` from both GET and POST, while
the canonical `/codex/conversations/<opaque-id>/goal` route works. The browser
correctly treated the 404 as a failed read, producing the unavailable row and
disabled editor. Owner0's released routing-only package adds those two existing
forwardings in `server.go` and proves real HTTP admission. Do not replace the
shared conversation client or special-case the browser's backend to repair it.

The user's proposed **Set goal** button is a new requested control, not a claim
that the deployed source already has one. Frozen `goal-ui.js` only edits existing
goals, and CW's mutation decoder requires a full nonnull expected goal. The
remaining change therefore needs a small additive CW mutation plus its DW
consumer. No further served-source or native inventory is needed.

### Exact creation contract

Extend the existing optional neutral goal writer with action `create`:

```json
{"action":"create","expectedGoal":null,"expectedThreadId":"last-read-thread","objective":"User objective"}
```

- Require the explicit `expectedGoal:null` property, a nonempty
  `expectedThreadId` and a valid trimmed objective. Keep existing UTF-8/4,000
  Unicode-scalar and bounded-body validation, exact unique keys and optional
  nullable positive `tokenBudget` semantics. Missing `expectedGoal` is invalid.
  The new field is legal only for `create`; all existing action shapes retain
  their present strictness and nonnull expected-goal requirement.
- `expectedThreadId` is a comparison guard against the independently resolved
  native thread, never a routing selector. Validate it before invoking the goal
  writer and in the native adapter's create admission. Reject a changed provider
  child/current thread, arbitrary routing fields, socket, origin or status.
  Keep the existing opaque route, authorization, exact-origin, current-owner,
  runtime lock, recovery hold and pending-policy admission.
- The adapter passively reads the current goal. Only a successful nil result
  permits creation. Any existing goal, including `complete`, conflicts; disabled,
  malformed, unavailable or uncertain reads are not absence. Apply the same
  existing `ActiveTurnID` idle requirement as Edit. Missing or failed idle proof
  and active work refuse before Set. No read/refresh/open action creates work.
- Reuse `SetGoal` once with trusted `origin:user`, the requested objective,
  server-selected active status and budget only as explicitly supplied. Native
  creation remains authoritative for counters, defaults and returned status.
  Blank creation budget omits the field and uses native configuration; existing
  edit blank/unchanged handling remains unchanged. No clear-then-set replacement,
  copied goal, synthetic counters, new native API or continuation engine.
- Keep semantic conflict checks and the documented native last-writer-wins
  limitation: this is not CAS against other native clients. Errors preserve
  `goal_conflict`, `goal_busy`, disabled/unavailable and unknown-outcome meanings.
  A lost write result permits an authorized reread, never automatic POST replay.
  Automatic goals off does not forbid an explicit user create; pending policy,
  held execution and unsupported/read-only contexts retain their existing gates.

The new action is additive for old consumers; a new consumer requires the
matching CW dependency. No persisted schema, marker, package contract, native
version, model/provider catalog, instruction, MCP or lifecycle change is needed.

### Composer and dialog behavior

Use the existing goal dialog and editor, with an explicit create/edit mode rather
than a fabricated goal object. Add a quiet, type-button **Set goal** control to
the existing `.composer-actions`, immediately after Queue next and before the
mode controls. Render it only on goal-read/write-capable pages. Pi and other
unsupported pages continue to have no goal controls or goal polling.

After a validated same-thread null snapshot, hide the inline strip completely
with zero reserved row. Show the Set goal action and enable it only for current,
idle, writable, unheld and nonbusy state. Initial/unavailable/malformed reads
cannot enable creation. A present goal retains its single truncated row and
existing details/actions; the separate Set goal action is hidden. Keep normal
composer wrapping, button sizes, focus, pending and disabled styling. No new
layout component is needed; change CSS only if the existing responsive rules
demonstrably fail this added button.

Unknown is not null: retain the existing unavailable feedback and last confirmed
goal when a refresh fails. When there is no confirmed goal, use the existing
single unavailable summary without appending a second unavailable suffix; the
warning suffix remains useful alongside an actual last confirmed objective.
Current-thread replacement continues to retire drafts and offer the existing
reload recovery; it cannot bind an old creation draft to a new thread.

Set goal opens an empty objective and optional budget in the existing form;
opening it sends no write. Capture the valid null snapshot's thread identity.
On explicit submit, re-read and require that same thread and null result, then
send the create shape above. Preserve the draft on failure or a goal appearing
elsewhere; do not silently convert create into Edit or overwrite that goal.
Use the existing bounded uncertain-write reread, epoch/cancellation handling and
normal notices. Restore focus to the visible Set goal action after closing an
unsaved creation form, or to the goal strip once a goal exists. Modal close,
Escape, active/busy restrictions and existing edit/pause/resume/clear semantics
remain intact. Creating an active native goal can start native continuation;
only the user's explicit save requests that effect.

Remove the general popup paragraph about native/lead token usage. Beside
**Token budget (optional)**, retain the native configured-default explanation
and add the lead's final supplied wording, with `aria-describedby` pointing to
that field-local help:

> A soft limit for the lead’s goal work. Team members’ usage is excluded.

This accurately limits the accounting scope and does not promise a hard cutoff.
Keep numeric usage, native status and time values unchanged. Lead applies any
remaining English refinements before commit; no broader prose rewrite is part
of this package.

### Source ownership and sequence

1. Owner0 completes and returns routing window 2213. Its exact source/test paths
   remain exclusively owned until then; this brief does not reopen that window.
2. In the next lead-released source window, owner0 owns CW
   `conversation/backend/goal.go`, `conversation/goal.go`,
   `conversation/goal_codex.go`, `conversation/goal_test.go`, and the small HTTP
   contract paragraph in `docs/reference.md`. No `codex/` native client change.
3. Owner0 then owns DW `portal/internal/web/static/{goal-ui.js,app.js}`,
   `templates/{session.html,index.html,automatic-archival.html}`,
   `goal_browser_test.{go,cjs}`, `browser_asset_versions_test.go` and the
   Session goals paragraph in `docs/workspace-portal.md`. Extend the returned
   `goals_test.go` fixture for actual create admission only as needed. The index
   and automatic-archival template changes are only synchronized app cache keys.
   `static/style.css` is conditional on a demonstrated layout need, not a
   restyling assignment. No creation/fork/settings/provider/native fixture edits.
4. The changed goal module gets a fresh child URL (both imports); the changed
   app gets one common version newer than deployed app105 in all three consumers.
   Add focused assertions to the existing asset-version test. Bump session CSS
   above39 only if its bytes change. Do not rely on a new app URL to invalidate
   independently cached goal-module bytes.
5. After source return, lead sequences owner2/P4's ordinary exclusive Git/pin
   windows: publish CW successor, update DW's single CW input stream
   (`flake.nix`, `flake.lock`, `portal/go.mod`, `portal/go.sum` and generated
   vendor hash only when changed), then the existing workspace/configuration pin
   streams. Preserve unrelated inputs, follows, extension and supported repair
   provenance. No source/index overlap, new repository, branch deletion, default
   integration or speculative pin now. Preserve old deployed refs/evidence
   before any normal history consolidation; later merge-readiness reviews cover
   the complete final history and absence of migrations.

### Required checks and evidence reuse

Quick checks are deterministic fixtures, with no live goal writes/native helper
or model calls. Use each repository's declared Nix environment, `-mod=readonly`
for DW, and its normal hook/pin checks after the corresponding release.

- CW: extend existing `TestGoalHTTPOptionalGrantsAndStrictMutation` and
  `TestScopedNativeGoalAdapterConflictAndIdleBoundary` (or narrowly named
  `TestGoalCreate...` cases in that same file). Prove explicit-null create,
  exact expected-thread guard, objective/budget validation, trusted user/active
  Set, and no Set for existing/complete goal, active/unknown idle, disabled/read
  failure, missing null, changed identity or unauthorized/malformed request.
  Existing Edit/Pause/Resume/Clear tests must still pass. One focused
  `go test ./conversation -run '^(TestGoal|TestScopedNativeGoal)' -count=1`
  batch, with a five-minute outer bound, is sufficient for this source boundary.
- DW: retain routing package's ordinary lead client plus real HTTP GET/POST
  regression. It must traverse `/api/sessions/<slug>/goal`, not only canonical
  routes or `legacyConversationPath` in isolation. Extend the existing scoped
  fixture to prove new create uses that route/current lead and retains pending,
  read-only/unsupported and wrong-thread refusals with zero unintended native
  writes. Member routes continue to use their existing canonical resolver.
- Existing `TestGoalViewProjectionAndBrowser`/`goal_browser_test.cjs` own view
  coverage: confirmed null hides strip; Set goal opens an empty editor; a
  successful explicit create sends one correctly bound mutation; remote goal
  appearance, unavailable read, stale identity and lost response preserve draft
  and cannot replay/overwrite. Verify no create while busy/held/nonidle and no
  controls/reads for unsupported pages. Keep existing edit and Stop tests.
- Extend the existing browser-contract fixture, if not already covered by2213,
  with the actual `createSessionClient` plus shipped conversation module and
  ordinary lead path. Existing geometry tests deliberately blank `app.js`; their
  success alone cannot establish that production routing works. Use the existing
  `TestShippedBrowserClientMatchesSessionAPI` harness or equivalent already owned
  routing test, not a new server/runner abstraction.
- DW quick batch: syntax-check changed JS, then
  `go -C portal test -mod=readonly ./internal/web -run
  '^(TestScopedGoal|TestGoal|TestShippedBrowserClientMatchesSessionAPI|TestBrowserAssetVersionsForRetryAndQuestionUI)'
  -count=1` with a five-minute outer bound, plus the exact routing regression if
  differently named. No silent skip for the shipped dependency module. Stop and
  diagnose a failure; do not expand into a confidence suite.
- After committed quick-pass source and affected independent review, run the
  existing `PORTAL_BROWSER_TEST=1` selector
  `^TestGoalViewProjectionAndBrowser$` once with its pinned Playwright setup,
  at1100/360 widths, bounded to three minutes. Extend it to assert the Set goal
  button's composer parent/order, no empty strip geometry, unchanged textarea,
  no horizontal overflow, keyboard/touch open/close/focus and budget help beside
  the optional field. Reuse its real shipped template/CSS/module fixture.

Recurring work is unchanged: one passive goal read joins the existing refresh,
with its same deadlines/cancellation; unsupported pages read none. Create uses
the existing explicit-save read/write/reconciliation pattern and adds no polling,
worker, history scan or background execution. Independent review covers the
additive HTTP decoder/adapter, DW route admission, actual browser composition,
UI accessibility and pin/history consequences. It need not repeat unchanged
native/provider/lifecycle lanes.

Historical G10 automatic-create/MCP/Stop and C11 native budget tests retain their
actual attribution. Their native protocol/accounting inputs remain unchanged;
this package does not justify another native product/budget matrix. The newly
exposed manual path instead needs the focused adapter/real-route/UI checks above.
After review, use the normal changed-input package/application build and aligned
pin checks; lead separately owns any necessary configuration artifact refresh,
rooting and ordinary forward selection under held claim55a. No host-module,
kernel, native version or service contract change is proposed. Postdeployment
acceptance must read the actual ordinary lead URL and confirm null/visible UI
behavior without setting a test goal in live work. Keep old operation3553
complete and preserve its evidence; any later activation has its own ordinary
operation identity. Own session remains active; old Pi archive stays parked.

## Goal dialog clarity and automatic-management discovery — 2811e00f

**Sufficient and settled, 2026-12-11.** Lead accepted the choices below; no
product question remains. Owner4 implements after lead release. Architect0's
investigation is complete; main owns final English copy, review and deployment.
Baseline is deployed DW `c2cf1cb61ce94a8d7606c153e4dc32efc1f921c1`, workspace
`9558c88d9acf9aaa62fd61a8a7163d1641f75052`, configuration
`698c71ae0e800bdf8b37b84194b9c0364e185d92`, CW `0c261a3f…`.
Preserve these receipts/refs, held claim55a and unmerged lineage. The screenshot
was viewed in its external upload location; do not copy it into Git.

The screenshot matches `session.html`: editor Cancel/Save and details Close
occupy two separate `.dialog-actions` containers. Nearby fork and plan dialogs
use a single footer with Cancel and a primary submit. Reuse that convention.
The existing optional budget and all 279a API/admission/no-replay invariants
remain authoritative; this package changes presentation only.

**Dialog.** Use one footer outside the editor form. During either create or
edit show only Cancel and Save, with Save associated to `goal-edit-form` through
its HTML `form` attribute. Cancel closes the dialog and discards the local draft
in both modes. In details mode show only the existing applicable
Edit/Pause-or-Resume/Clear/Close controls. Preserve pending disables, Escape
refusal during a write, status notices, uncertain-result draft retention,
fresh-read conflict checks, current-thread invalidation and focus return.
Two editor actions must share one row at the existing desktop/touch widths;
details may use the established responsive footer wrapping without an orphaned
second footer. Reuse current dialog/button classes; no new dialog framework.

**Budget.** Replace the always-visible empty number field with an ordinary
labelled select: **Default (recommended)** / **Custom**. Default is the normal
new-goal choice and hides/disables the numeric field. Custom reveals the existing
numeric field with tokens as its unit and requires a positive safe integer;
blank, fractional, zero, negative and unsafe values disable Save. Do not invent
a maximum, token presets, monetary conversion or time/completion estimate.
Keep a custom draft when switching choices within the open form; only the
selected mode participates in validation/submission.

Creation with Default still omits `tokenBudget`. Existing-goal edit initializes
Custom with the actual positive budget, or Default for nil; this is a projection
of its effective value, not knowledge of whether it came from configuration.
Unchanged effective budget still omits the update. Explicitly changing a finite
budget to Default sends null, preserving the existing native configured-default
semantics; changing Custom sends its positive integer. No counters/status reset
or automatic resume. Native remains responsible for a configured maximum; the
browser cannot display an unknown maximum as a proved value. The existing
details retain actual usage/status/time.

Main's accepted copy candidates, finalized before commit:

- Default help: “Use the configured limit, or no budget if none is configured.”
- Custom help: “A soft limit for the lead’s goal work. Team members’ usage is
  excluded.” Keep this beside the optional custom budget, with appropriate
  label/`aria-describedby`; no generic usage warning elsewhere in the popup.
- Dialog pointer: “Set a goal here manually. To let the lead manage goals, use
  Settings → Automation.” A static pointer suffices; no extra policy read,
  status badge, toggle or modal navigation subsystem is needed. Render the
  pointer only where the existing automatic-policy capability is available.

**Automatic management already exists.** The new-session checkbox is in the
main form immediately after Browser notifications, **before** collapsed Options.
Codex Fork and New session from plan dialogs also have it. Settings → Automation
contains its existing per-session switch. Relabel these four presentations
consistently **Manage goals automatically**, preserving IDs, field names,
capability checks, checked defaults for new capable Codex forms, immutable
accepted requests and legacy omitted/default-off behavior. Pi remains omitted.
Do not add a second preference or duplicate checkbox to the manual goal dialog.
Existing Settings reads, idle-only changes, pending status and explicit same-choice
Retry remain unchanged. A missing native goal says nothing about this preference.
Owner0's separate read at17:51:59 UTC found this session `enabled:false,
pending:false`; no live setting was changed and no saved opt-out provenance was
inferred from that projection.

**Owned files and sequence.** Owner4's DW source boundary is
`portal/internal/web/static/goal-ui.js`, `templates/session.html`,
`templates/index.html` (creation label plus app version),
`static/app.js` (both goal-module import versions only),
`templates/automatic-archival.html` (app version only),
`goal_browser_test.{go,cjs}`, `browser_asset_versions_test.go`, and the small
Session goals paragraph in `docs/workspace-portal.md`. Existing creation tests
need changes only if they assert old wording; no creation serializer change.
`static/style.css` is permitted only for a narrowly scoped goal-footer/layout
rule if existing classes cannot meet the measured layout; preserve other dialogs.
Lead sequences any shared source/index window. No CW/native/backend/store,
provider, registration, recovery, instruction, marker or schema edit is needed.
Use goal module version newer than2 and synchronized app version newer than106
for all consumers; bump applicable CSS URLs only if CSS bytes change.

**Quick checks:** syntax-check changed JS in the repository Nix environment,
then run the existing DW Go selectors
`^(TestGoalViewProjectionAndBrowser|TestBrowserAssetVersionsForRetryAndQuestionUI|TestAutomaticGoalCreationPredecessorBodyAndChoiceIdentity)$`
with `-mod=readonly -count=1`, five-minute outer bound. Extend the existing
goal JS fixture for create/edit footer visibility and Cancel/Escape/focus,
default/custom visibility/validation, exact omitted/null/integer payloads,
unchanged finite-budget edits and draft retention across refresh/conflict/lost
reply. Keep previous actual HTTP create/no-replay cases. Add template assertions
for the four existing automatic-management controls, capability omission and
the manual-policy pointer; no live policy write or new test server abstraction.

After committed quick-pass source and affected independent review, run the
existing `PORTAL_BROWSER_TEST=1` selector `^TestGoalViewProjectionAndBrowser$`
once with its pinned Playwright setup, three-minute bound. Extend its existing
1100/360 viewport cases to enter **both** create and edit: exactly one visible
footer, Cancel/Save on one row, Close hidden, no horizontal overflow, keyboard
and touch default/custom selection, required custom number validation, Escape
and Cancel dismissal/focus, and stable pending/uncertain notices. Also check the
details controls after leaving editor mode and the creation checkbox's placement
outside Options in the rendered fixture. Screenshot bytes stay outside Git.

No additional polling/RPC/native check is introduced. Existing route/native/
automatic-policy/creation evidence retains its exact historical attribution;
this visual follow-up requires the affected UI checks, not another native
matrix. Product docs change only to explain the new default/custom choice and
existing automatic-management location. Later owner2/P4 pin/build windows and
lead ordinary forward selection retain the current deployment procedure and
preservation checks; no host-module change or kernel rebuild is justified.
Preserve deployed history while consolidating the existing dependency streams
under normal final-history review. No merges, activation, policy changes or
session lifecycle actions were performed by this design package.

## Package-bound goal helper admission repair — 449ebf0a

**Sufficient independent source brief, 2026-12-11.** Lead may release owner0
now; original-request operational recovery below remains a separate dependency
before activation. The accepted UI9 changes stay intact. This package prevents
the demonstrated incompatible native preservation; it does not weaken either
goal registration or callback authority check.

The host currently normalizes the reporting command's package path in
`registration_argv_equivalent?`. That is valid for reporting helpers which
dispatch through the selected profile, but not for `codexAutomaticGoals: 1`:
`RequireAutomaticGoalRegistration` requires the actual launch package to be
selected, and `maintainGoalForCaller` in both the current source and immutable
c818 helper requires its own executable to belong to that selected package.
Thus a same-native goals1 package update must replace the helper through the
ordinary managed maintenance boundary. Native binary equality alone cannot
justify keeping it. No Codex version change or new forwarding protocol is needed.

**Owner0 files:** DW `libexec/workspace-host`,
`test/workspace_host/goal_registration_test.rb`, and the concise contract
paragraph in `docs/workspace-updates.md`. Existing fixtures in
`test/workspace_host/agent_team_registration_test.rb`, `live_switch_test.rb` and
`maintenance_test.rb` may be reused; change those files only if an actual
assertion needs updating, with lead ownership confirmation. No Go/browser/CW,
catalog, schema, runtime-contract version or generated pin change belongs in
this source window.

In the existing registration comparison, exclude package-bound goal helpers
from command-path-only equivalence when launch and candidate package roots
differ. Validate complete existing invocations/contracts; do not infer capability
from a substring or accept an arbitrary marker. Preserve exact same-package
goals1 matching, non-goal reporting compatibility, policy transitions, native
path/storage/capacity/authority/tool/approval checks and the unchanged original
marker. Keep both Go guards unchanged. Let the existing restart predicate and
source-owned maintenance select and prove the replacement. The documentation
must qualify policy4 preservation: goals1 callbacks are package-bound and require
helper cutover on a package change even with the same native binary.

**Acceptance and quick checks:** extend the existing goal-registration fixture
with two valid goals1 packages, identical raw native and complete normalized
argv, but different helper paths. Prove the old marker refuses semantic
preservation, `registration_restart_required?`/`codex_restart_required?` select
restart and `maintenance_switch_required?` selects ordinary source-owned
maintenance when supported. Prove exact same-package goals1 remains reusable,
non-goal policy4 path-only updates retain their previous behavior, and changed
authority/tools/approval remain refused. Marker bytes must remain unchanged
during decisions. These are modeled setup/admission checks, no live native.
Use the repository Nix environment for `ruby -c libexec/workspace-host`, then
`ruby test/workspace_host_test.rb --name
'/test_goal_tool_|test_reporting_startup_argv_is_exact_and_requires_same_binary_idle_restart|test_reporting_package_equivalence_preserves_authorities_and_tool_policy|test_reporting_package_update_preserves_active_codex_and_actual_launch_marker|test_control_repair_public_switch_and_activate_preserve_complete_launch|test_maintenance_same_package_enable_needs_no_mcp_restart/'`.
Keep the focused batch under five minutes; investigate a failed assertion before
any retry. Existing source fixtures own maintenance effects, so no new runner,
native matrix or broad product confidence rerun is justified. Commit and normal
affected independent review precede longer checks/build/selection.

**Original-request recovery boundary, still held:** owner0's exact evidence
establishes a persisted native root and no attempted initial input, not a fully
initialized session. Preserve the accepted body, receipt and initialization
attempt1/preparationAttempt1. After actual repaired launch admission, the ordinary
same-request retry with the original receipt and attempt1 owns initialization2;
it must reuse the persisted root and preparation1. No fresh creation request,
policy downgrade, duplicate root, fabricated completion or journal reset.

The current host blocks both the creating journal and failed schema3 receipt
before switching. Its stopped-creation exception applies only to Pi and forbids
native restart. `--from-candidate` does not replace the selected source's
maintenance worker: that worker repeats admission before shutdown. Consequently
the durable comparison fix alone is not yet a complete execution instruction
for this failed request. Architect is settling the smallest exact-target
administrative exclusion/snapshot/reinstatement plan under standing recovery
authority, or an existing original executor if one is found. No generic
stopped-Codex schema/migration is authorized by this brief. Lead owns all actual
recovery effects, new operation UUID, claim and activation; original3553 and all
accepted history remain unchanged.

### Exact-request administrative recovery and actual helper cutover

**Sufficient bounded operational brief for lead/review, not an execution
receipt.** Owner1's passive `thread require-materialized` proof for the original
root, exact registered socket and target cwd returned exit0 (0.033s). The owning
check requires a nonempty absolute rollout path and a regular persisted file.
Keep that durable root. No missing-root replacement or preparation ordering
change is required by this evidence. Owner0's accepted packet proves the first
input was not attempted; native history beyond that is not inferred.

The original request is `2b70a209-9e0b-42a3-9306-eaf178d55a65`, target
`2026-12-11-snajpagent-portal-integration`, receipt
`866486639070ea1a43e20cf477446af0769360c09d1c86fbc123c2fed64dca6a`, root
`01a26645-89c9-7a52-ac86-d9d8bd53693b`. Its accepted request is ordinary, not
sensitive. Raw copies and any prompt content remain outside Git. Main owns the
recovery driver and actual effects under held claim55a. No foreign team messages,
identity adoption, journal fabrication or completed-operation3553 reuse.

**Narrow administrative departure:** temporarily remove only the two exact
failed-creation blockers from the host's discovery paths, retaining their
original bytes privately, then reinstate them before any original retry. Do not
change their state to ready/cancelled or alter their contents. The paths are:

- `<workspace>/worktrees/.locks/<target-slug>.creation.json`;
- `<original portal operationStore.directory>/creations/<target-slug>.json`.

Use the exact original portal namespace/path from owner0's `p2-creation-2b70-*`
packet, not a newly inferred namespace. Snapshot those files plus the unchanged
handed-off `session-preparations/<request-id>.json`, accepted
`creations/<target-slug>.<receipt>.complete.json.request`, target `portal.yml`,
existing target authority/roster/settings references (or their proved absence),
and the native materialization evidence. Preserve modes, ownership and hashes;
record the absent `.complete.json` as absent. Keep the original marker/helper,
profile, service identity and operation references as evidence, not restoration
inputs to overwrite after cutover. No whole-session directory move is needed.

**Exclusion and sequence:** use a host-owned driver outside the native service,
with a durable exact-request phase/snapshot record. Before moving either file,
stop the one registered workspace portal cleanly, prove its process/creation
children have exited, and exclude reactivation until reinstatement. A temporary
instance-specific systemd condition/drop-in backed by the recovery record can
keep that portal stopped across driver/native interruption without masking its
unit or changing the package. Save the original unit/drop-in state and remove
only this owned condition on completion. The condition must allow ordinary
unit enablement during activation; it must not affect Codex or the maintenance
worker. This is temporary host administration, not a product feature.

Acquire the target's existing creation EX then runtime EX locks in the registered
authority directory (`<slug>.creation.lock`, `<slug>.lock`) in that driver, and
retain the same lock inodes throughout. Under those locks recheck original
receipt/attempt/body/native identity, no live target creation/CLI process, no
target agent/preset/queued input effects and the accepted no-initial-attempt
proof. If exclusion or any original effect is uncertain, do not move records.
Portal exclusion prevents in-memory receipt/preparation writers; the exact
locks exclude CLI creation/lifecycle writers. Keep the manifest `creating` and
root unchanged: maintenance still sees the root as its ownership anchor, while
ordinary terminal quiescence skips this not-yet-ready session. Do not hide its
manifest or native root from maintenance inventory.

Snapshot first, then atomically relocate the two blockers to private same-filesystem
holding paths outside their discovery globs, with per-file move intent/hash and
directory sync. Other records remain in place. Holding paths are evidence, not
discarded state. Retain the locks and portal exclusion until the same original
files are back at their original paths. Never hold the global transition lock
over the switch: normal maintenance must acquire it itself.

**Why the old selected source still performs a real cutover:** invoke the exact
reviewed candidate's ordinary `workspace-host switch --source <exact final
workspace source> --from-candidate` under the same claim and verified owning
environment. This entry is necessary because selected x23 still has the old
comparison. Candidate `start_maintenance_switch` uses the fixed predicate and
creates a NEW source-bound operation; `sourcePackage` remains actual selected
x23. The worker explicitly executes that retained source. Its readiness path
rechecks source/claim/preparation and the unchanged ordinary guards, so the two
blockers stay held outside discovery throughout. Once the source-owned managed
operation is admitted, the worker's `stop-intent` / service stop / proved exit /
`sources-stopped` sequence is unconditional; it does not recalculate the
candidate's restart choice to skip shutdown. It sets `@maintenance_drained`,
authorizes target startup, and starts the candidate native/helper from the exact
launch grants. The old comparison inside `activate_candidate` therefore does
not cancel this already-owned cutover. This is not a same-package startup-only
reconcile and needs no intermediate repair selection or source-worker patch.

The held activation defers portals. Because the portal was already stopped
before maintenance inventory, it is not an originally drained portal to restore
inside that operation. Keep its explicit administrative condition until after
records return. Lead follows the new operation's ordinary status and recovery;
no native watcher spans the daemon restart. Preserve pause/resume IDs, settings,
queued work, root identities, source and candidate roots and all journal history.

**Reinstatement and retry:** after the new operation is terminal complete and
actual target launch marker/helper/native readiness are verified, prove the
original durable root still exists at the same cwd. Restore the two files
byte-for-byte, refusing any unexpected replacement, then verify the accepted
request, receipt, initializationattempt1/preparationAttempt1 and initial flags
remain unchanged. Remove only the owned portal exclusion, release target locks
and start the portal in its original enabled/running disposition. Require a
fresh ordinary status for the same request before one ordinary retry POST:
`{"receiptId":"866486639070ea1a43e20cf477446af0769360c09d1c86fbc123c2fed64dca6a","attempt":1}`.
That path alone increments initialization to2 and retains preparation1, original
body/settings/preset/automatic choice and root. Verify ordinary completion and
the single accepted initial submission; uncertainty stays on the same receipt.

**Interruption:** the host driver and locks survive the native restart. On any
command failure, keep portal exclusion and snapshots; record the actual profile,
new operation UUID and remaining processes before deciding restoration. Before
any admitted native stop, a terminal refused/cancelled operation permits exact
record reinstatement and return to the still-selected source. After cutover
intent or target selection, recover that same operation forward first; do not
restore the old marker/profile or start another switch. An unexpected driver
exit/reboot retains the portal condition and durable move record: re-establish
both target locks, prove no target writer, reconcile the original maintenance
operation and finish exact reinstatement before reopening the portal. A live
source worker must not be handed back the blocking files halfway through its
revalidation. Changed files, an unexpected writer, unknown input effects or an
unresolved maintenance phase stop this plan and retain evidence.

Final affected review covers this administrative departure, the candidate-to-old-
source worker sequence and the source fix alongside UI/pins. Existing goal/native
proof remains attributed to its original inputs. No new native product matrix,
generic creation schema, callback forwarder, or lifecycle recovery framework is
needed. Actual maintenance and the original-request retry supply the relevant
operational acceptance after reviewed builds, with the established bounded
pause interval and original-operation recovery on overrun.

### Final operational review: passive proof invocation correction

**Settled narrow correction from owner1 diagnosis095a5711; frozen proof scripts
are not changed by this note.** Batch this with the completed operational review
findings before any proof execution. Keep both `thread require-execution-idle`
and `thread observe`: the former requires native metadata status `idle` or
`notLoaded`, a terminal/empty latest turn and empty queue, and propagates exact
retry-scope failures. Observation does not test that metadata status and can
skip a failed retry scope; it instead supplies the stronger unresolved
submission/deletion-attempt refusal and bracketed turn/rollout observation.
Neither check establishes native goal absence.

The shared preflight helper arguments for `require-materialized`,
`require-execution-idle` and `observe`, and the postflight materialization check,
must include `--user-state-root /home/aither/.local/state/dev-workspaces`.
The execution-idle command requires that canonical root. Its cold transition
constructor retains ObserverOnly/no implicit resume. `RequireTransitionStorage`
checks that the policy resolver exists but does not invoke it; its `RetryScope`
uses exact thread metadata/cwd and the nonarchived creating manifest/root,
without ready-policy admission or target creation/runtime/roster-lock reentry.
This is the supported creating-target read path, not a bypass.

Explicitly bind the child helper environment
`DEV_WORKSPACE_CODEX_HOME=/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz`
to the original launch marker's validated `storage.home`. Observation's archival
proof reader requires that canonical home; the CLI's `--codex-home` flag does
not populate it for `observe`. Keep exact thread, cwd and registered socket
arguments and all existing expected observation/token/target-reference checks.
Do not rely on an ambient shell export or infer a new native home.

These commands perform no native start/resume/send/set or policy mutation.
They are not strictly read-only filesystem operations: the selected submission
store can open/create SQLite/WAL, initialize schema, verify fences and perform
its supported legacy migration under its own storage locks. Permit only that
declared reader housekeeping, with helper completion before proceeding; do not
pin the global SQLite/fence bytes through it or treat unexpected target receipt,
policy, settings or input effects as housekeeping. Existing target EX locks,
portal exclusion, exact provider-target projection and no-input proof stay in
force. No product source, new helper, protocol probe or goal-absence test is
needed. Script corrections remain lead-released after the complete review,
followed by static/syntax checks and the affected review follow-up before live
execution.

### Provider selection projection after the refused preflight

**Sufficient narrow correction, owner1 diagnosis30dd2181.** The original
preflight refused before either record move or maintenance creation. Its
`sessions[target]` absence assertion was unsupported: the provider file's SHA
matches the earlier snapshot, so this is not newly appeared work. Preserve the
actual durable accepted selection, not an allegedly disposable cache:

```json
{"provider":"codex-lb","creationId":"3db7fca266c1fc0b1e7896926bf48acbaf268504f25b0ee68b5aa4ba318fa9f4","rootThreadId":"01a26645-89c9-7a52-ac86-d9d8bd53693b"}
```

`provider_bind_creation` writes provider plus original creation incarnation
before native creation. After the manifest records the native root,
`bind_provider_root!` validates the journal/provider/root/socket and adds that
root ID. Both precede goal preparation and the initial-input attempt. The three
fields match the original accepted provider, journal `tmux_identity` and
manifest root. Selection has no execution phase. Actual pending/uncertain
provider work is represented by reserved operations (`applying` or
`recovery-required`), workers and transition receipts.

Lead may release the existing proof owner to change only the private expected
provider projection and its PRE/POST assertions: require this exact three-field
target selection semantically, retain target binding absence, no target worker
selection/transition receipt, and refusal of a target reserved or unknown
operation. Strictly validate the supported schema/workspace/socket scope;
malformed or unreadable state is not absence. Preserve unrelated terminal
operations and global bookkeeping without whole-file hash equality. Do not
delete, rewrite or adopt the target selection. Keep the two-file hold, original
root/receipt/input flags, fresh native proof and ordinary provider admission
unchanged. No product-source, driver flow, schema or protocol change is needed.

Owner1's one authorized setup batch ran the corrected selected-source getters:
execution-idle exit0 (0.192s), observation exit0 (0.223s), exact identity,
known/idle activity, empty blockers/diagnostics and the expected empty
history/queue/submission token. All original request-record hashes remained
unchanged after each command. The only demonstrated failed predicate is the
provider selection's false absence assertion. This setup evidence does not
replace fresh PRE under the actual exclusion and locks. Raw evidence remains
in `p1-creation-2b70-provider-session-diagnosis.json` and
`p1-creation-2b70-native-getters-diagnostic.json`, outside Git.

After the one proof/reference correction batch, check syntax and the exact
positive-selection/refusal assertions using retained data, update frozen
artifact identities and obtain the affected operational review before another
portal stop. Reuse unchanged product/source/build/system evidence. No further
provider read, native probe or broad test suite is required by this brief.

### Cancelled pause9f6d: timeout meaning and bounded next path

**Bounded diagnosis682a856f; no execution or product change.** Original operation
`9f6d4177-b4ea-4fd2-ab2e-7f29af5194ee` cancelled automatically after
`pause-interrupt-timeout` in action `pause`. Its source worker then completed
notice cleanup, six accepted participant continuations and cancelled restoration.
No native stop, cutover intent or activation intent was recorded; source
profile/native/marker remain unchanged. Preserve this terminal operation and its
failed host-unit evidence. Owner0 exclusively prepares byte-identical restoration
of its held blockers; do not retry/recover that cancelled operation or rerun its
one-shot driver.

The saved pause deadline was `2026-12-11T19:59:27.821939698Z`; the worker started
at about19:54:25Z and logged the final refusal at about20:00:12Z. That final time
includes cancellation cleanup and does not measure the failing request.
`maintenance_pause.go` distinguishes three bounds: the public
`--pause-timeout` controls the saved cooperative grace (default300s), each logical
pause read/steer/interrupt/inventory operation is bounded by5s, and interruption
plus reconciliation/local scans share30s after the grace deadline. The latter
limits have no exposed command option. The saved deadline is not renewed during
recovery; explicit recovery may receive one bounded post-deadline allowance.

The reason is not a diagnosis of a particular `turn/interrupt`: it can result
from an expired post-deadline read or notice reconciliation, a bounded interrupt,
or the shared allowance expiring at a local-scan/final-progress checkpoint.
Neither the operation nor the inspected worker journal records the failing
thread/substep. Do not assign fault to a native child or infer a user Cancel.
Increasing the grace alone is not an established remedy for this failure and
must not be described as increasing native RPC/interrupt timeouts.

**Smallest supported next path:** after owner0/main finish exact restoration,
main may arrange a quiet source window using the existing maintenance workflow,
then run a new intentional ordinary candidate/source-owned switch with fresh
admission and a new UUID. Cancellation resumed participants, so the quiet window
must be established afresh; it is not proven by this cancelled receipt or by the
failed creation's separate idle proof. Settle owned commands/agents through their
ordinary owners, retain queues/goals, and do not start a watcher spanning cutover.
The existing pause code can advance after a fully settled pass before the grace
deadline; all current source/native/child/utility/Stop proofs still apply. Keep
the existing grace unless actual work establishes a reason to change it. This
is a supported way to avoid forced-interruption pressure, not a guarantee that
the unidentified timeout will disappear.

No new attempt is justified solely by a larger timeout. If a quiet window cannot
be established, or causal attribution is needed first, the one next bounded
observation is the existing native-service journal around the original saved
deadline through the refusal, restricted to timeout/method/turn diagnostic
metadata. Main must separately release that read; no new native request,
reproduction, probe matrix or controller patch is implied. If that log does not
identify a failing method/substep, preserve the uncertainty rather than invent
one. A repeated timeout under a proven quiet source would require a new bounded
diagnostic decision, not repeated switch attempts or relaxed admission.

All accepted product/browser/build/system/proof results remain attributed to
their original inputs. This design changes no getter, target projection, locks,
receipt, accepted provider selection or same-root original-request retry.

## Compatibility, deployment and recovery

- Keep native goal state in Codex persistence; no goal data migration or Codex
  upgrade is planned. New CW fields/operations are additive and default-denied;
  old embedders continue without goals. An unavailable or feature-disabled native
  service is distinct from a genuinely absent goal.
- New automatic policy must be absent/default-off for old sessions and fail
  closed on unknown versions. New-session defaults are creation behavior, not
  retroactive mutation. Fork policy recommendation: inherit the visible setting
  only after explicit new-session confirmation, but do not inherit an active
  objective or silently authorize a replacement lead.
- Freeze the policy/instruction/tool compatibility contract in P2, informed by
  P0's callback result. Retained
  instructions may mention a tool unavailable after a package change; revoke or
  refresh authorization through existing policy refresh before allowing future
  automatic goal work. A running turn may retain native creation authorization
  even after the custom tool disappears; do not claim effective revocation until
  a verified policy activation boundary. Do not add a package-transition
  framework for this setting.
- Publish CW feature revision, update DW's single dependency stream, validate
  code/schema/pin composition, review, then prepare the workspace user-profile
  candidate. Workspace/configuration selections must follow existing nested-pin
  and profile procedures when deployment is later requested. No production system
  package change is implied by this UI feature.
- Before any later activation/integration, read the selected installed
  coordination guide; lead owns claims, approval, final target/input checks and
  remote proof. Keep exact heads, input graph, store paths and deployment/recovery
  evidence in the existing rollout record. None was executed here.
- Operational recovery is forward selection of a corrected package under current
  workspace rules, not an unsupported profile rollback. For feature disablement,
  revoke automatic maintenance and pause affected active goals before removing
  controls/tool availability; native goals can otherwise continue without the new
  UI. Preserve native state, current work and original lifecycle recovery owners.
  Disabling the feature or finishing a goal does not authorize session closure.

## Open choices and suggested improvements

No product question blocks this plan: automatic mode is chosen, Pi omission is
explicit, and optional/native-config budgets are the recommendation. The lead can
present the new-session default and existing-session opt-in policy for adjustment
without holding the investigation open.

P0 established minimal scoped callback reentrancy. P2 must establish production
admission, explicit-resume handling and effective policy changes for retained
instructions, including late built-in creation. Idle-only setting changes are the
recommended first-release boundary, subject to proof of the existing refresh
mechanism. These are bounded implementation prerequisites and acceptance checks,
not already proven runtime behavior. Native
last-writer-wins and unknown write outcomes remain honest limits; stronger CAS
would require an upstream capability rather than a misleading local token.

Suggested first-release improvements are small: show status and native allowance
in details, make Stop reliable with native goals, and keep authoring in ordinary
chat. Defer wall-clock budgets, detailed progress schemas, goal history, aggregate
team spending and Pi support until independently requested.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/>.
