# Current Codex goal and portal contracts

Package C, implementer1, inspected 2026-12-10. Investigation only; no application
edits, builds, live goal RPC calls, deployment, integration or lifecycle actions.
This report covers current sources, not the earlier implementation. Requirements
and design belong to architect0; old-code reuse belongs to implementer0.

## Inspected identities and evidence limits

| Component | Exact inspected identity |
| --- | --- |
| `dev-workspace` default | `c014e003e6b0d91dd812ea8b65bfc9dee91d7205` (`origin/master`, confirmed by fresh SSH `ls-remote`) |
| `codex-web` default | `d69f424f00757c503f34ec54aab0aa118ec137e4` (`origin/master`, confirmed by fresh SSH `ls-remote`) |
| Consumed codex-web | Same SHA in dev-workspace `flake.lock`; `portal/go.mod` selects `v0.0.0-20261208162023-d69f424f0075` |
| Selected workspace application | `/nix/store/gq59kakmvh6lwj97biziq072dfx78m8p-dev-workspace-0.2.0`; selected user-profile `workspace-host` and live portal executable resolve here |
| Application source snapshot | Derivation `/nix/store/jmmiy160744g0i848d18rm0wqph2acg8-dev-workspace-0.2.0.drv` names `/nix/store/bsyx40xlzl87gwkyqh8m2w410k8hlwaz-source`; recursive comparison with the archived current default source produced no differences |
| Running workspace App Server | `/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/libexec/codex/bin/codex`, read from the live service process executable |
| Installed schema generator | System CLI `/nix/store/xn8ymkwyjcvr2cw3f9fjl148aandma6h-codex-package-0.174.0/bin/codex`, reports `codex-cli 0.174.0` |
| Binary equality | Both package roots' `libexec/codex/bin/codex` have SHA-256 `76b6b93cf41c2733651133b109914e6cccb80a5e782564ee26e7c39e7590a186` |
| Native semantic source | Codex release `rust-v0.174.0`, peeled commit `2d42293d1d32079068f1e4ed8aa70fdbf146ec01` (annotated tag object `1aa9d8b4d3737552402b954ea6cd8a83e8307605`) |

Generated the installed binary's JSON schemas using
`codex app-server generate-json-schema --experimental --out …` in a disposable
local directory. This is offline schema export, not an App Server connection or
goal mutation. Native behavioral conclusions below come from the matching
release source; they have not been independently exercised against a live goal.
The generated wire shape and equal runtime/generator binaries are direct runtime
evidence. The upstream release source was inspected as release source, not rebuilt.

Source links below are fixed to these revisions. The session remains open:
<https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/>.

## Native wire contract

The [native protocol types](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/app-server-protocol/src/protocol/v2/thread.rs#L862)
and the freshly exported `v2/ThreadGoal*.json` agree:

| Operation / event | Shape and meaning |
| --- | --- |
| `thread/goal/get` | `{threadId}` → `{goal: Goal \| null}`; reads persisted state without loading/resuming a thread |
| `thread/goal/set` | Required `threadId`; optional `objective`, `status`, `tokenBudget`, `origin`; returns `{goal}` |
| `thread/goal/clear` | `{threadId, origin?}` → `{cleared: boolean}`; removes current goal |
| `thread/goal/updated` | `{threadId, turnId?: string \| null, goal}`; includes model-tool, accounting and external updates |
| `thread/goal/cleared` | `{threadId}` |

`Goal` contains `threadId`, `objective`, `status`, nullable `tokenBudget`,
`tokensUsed`, `timeUsedSeconds`, `createdAt`, `updatedAt`. Numeric fields are
signed 64-bit integers; timestamps are Unix seconds. There is no public goal ID,
revision, progress text, plan, next step, stop reason, deadline, operation ID or
idempotency key. A frontend-generated change token cannot become native CAS.

The exact statuses are `active`, `paused`, `blocked`, `usageLimited`,
`budgetLimited`, `complete`. Only `active` admits automatic goal continuation.
The model's three-turn blocked audit is a tool instruction; native execution
errors and repeated empty responses can also block a goal independently.

`objective` is trimmed, must be nonempty and is limited to 4,000 Unicode scalar
values (Rust `chars`), per [native validation](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/protocol/src/protocol.rs#L4585).
Do not substitute a UTF-8 byte limit or browser UTF-16 length for this contract.

### Enablement, identity and provenance

- [`features.goals`](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/features/src/lib.rs#L2423)
  is stable and enabled by default in 0.174.0. Goal RPCs/events have no
  experimental annotation in `protocol/common.rs:660` and `:2116`. The schema
  export's `--experimental` flag was used to export the complete protocol; it
  does not imply that these methods need experimental negotiation.
- Explicitly disabled goals return invalid request, `goals feature is disabled`.
  This is distinct from a missing goal or a failed/unavailable read. Existing
  codex-web `HasActiveGoal` intentionally treats only that exact disabled error
  as false.
- A goal is owned by one persisted native thread, not by a workspace/session
  slug or team as a whole. Ephemeral threads are rejected. Reads may inspect
  cold materialized threads without loading them. Native review subagents hide
  goal tools; mutation of native multi-agent-v2 spawned subagents is rejected by
  direct-input ownership checks. Portal direct-team member IDs must still be
  resolved through the retained roster and current execution authority.
- `origin` is `user` or `automatic`; missing provenance does not supply user
  authorization. [The processor](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/app-server/src/request_processors/thread_goal_processor.rs#L140)
  records objective/status edits or clear as user instructions only for
  `origin:user`. `automatic` avoids this user-context recording. This is
  caller-supplied provenance, not native proof that a human clicked a control;
  authorization must come from the application boundary.

### Budgets, edits, replacement and resume

The [goal service](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/api.rs#L146)
and [state writer](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/state/src/runtime/goals.rs#L274)
establish these distinctions:

- A token budget is optional. A supplied budget must be positive and no larger
  than configured `max_goal_token_budget`. That maximum is also the default
  when a new goal has no explicit budget. Without a configured maximum, a goal
  can have no token limit. No explicit budget is required by native goals.
- `tokenBudget` is a three-way update: omitted keeps the current value; integer
  sets it; explicit JSON `null` removes it only when no maximum is configured
  (otherwise it resolves to the configured maximum). Go adapters need an
  explicit optional/nullable representation; a plain pointer with `omitempty`
  loses this distinction.
- External `set` edits an existing goal in place, including a completed goal.
  Objective/status/budget edits preserve `tokensUsed`, `timeUsedSeconds` and
  `createdAt`. A completed goal can be set active again without erasing usage.
  At an exhausted budget, setting active returns `budgetLimited`; raising or
  removing the budget is a separate explicit decision. Raising a budget alone
  does not automatically resume a stopped goal.
- New external goals default to active. Existing status is retained when status
  is omitted. Editing an active goal can inject objective-update steering into
  the current turn; setting active on an idle loaded thread can immediately
  start native continuation. Edits must not be presented as inert metadata.
- Built-in `create_goal` can create after completion and starts fresh counters.
  External `set` is not that replacement operation: a fresh external reset
  requires `clear` then `set`, with an observable nontransactional gap. This
  report does not recommend silently resetting counters.
- The database uses private goal IDs for internal update guards. Callers cannot
  supply an expected revision or compare-and-set precondition. Native request
  serialization and a portal lock do not exclude an independent terminal/native
  client. Timestamps have second precision and are not unique revisions.
- Lost responses have no native operation receipt to query. Do not retry a
  mutation automatically on a transport timeout, or claim a later matching read
  proves which actor performed it. Reconcile current state and report uncertainty.

Token accounting is native: uncached input plus output tokens, with descendant
usage charged through native root accounting, rather than raw cumulative thread
tokens. See [accounting.rs:550](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/accounting.rs#L550).
`timeUsedSeconds` measures native pursuing time; it is telemetry, not a
wall-clock limit. No wall-clock budget/control exists in the inspected goal API.

### Pause, clear, Interrupt and Stop

[Runtime effects](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/runtime.rs#L268)
clear active goal accounting/continuation for paused/blocked/usage-limited/complete
and clear. They do not invoke turn interruption. A paused or cleared goal can
therefore leave the current tool/turn running. `budgetLimited` also takes
precedence over attempts to mark an exhausted goal paused or blocked; display
the returned native status.

Budget exhaustion is cooperative wrap-up, not a hard kill. The extension
[accounts tool completion and injects budget-limit steering](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/extension.rs#L514);
the [budget-limit template](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/templates/goals/budget_limit.md)
says to start no new substantive work and wrap up soon. Do not promise immediate
tool cancellation or an exact token ceiling.

Native [`turn/interrupt`](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/app-server/src/request_processors/turn_processor.rs#L1590)
only interrupts the turn. The goal extension's
[`on_turn_abort`](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/extension.rs#L378)
records the interruption without pausing persisted goal status; the idle hook
can invoke continuation again. The terminal UI therefore separately
[`pause_active_goal_for_interrupt`](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/tui/src/chatwidget/interaction.rs#L884),
which sends `SetThreadGoalStatus(Paused)`. Its exit path explicitly pauses before
interrupting (`tui/src/app/event_dispatch.rs:1468`).

Current codex-web `Client.Interrupt` (`codex/client.go:5982`) calls only
`turn/interrupt`; dev-workspace `static/app.js:7871` invokes only
`client.interrupt()`. Thus a future **Stop** meaning “stop current work without
immediate goal restart” needs pause-before-interrupt with an honest partial
outcome if either step fails. Pause, clear and Stop are different operations.
The two calls are not atomic against external native clients; keep that limit
visible in implementation acceptance. An idle thread can still need its goal
paused even when there is no active turn to interrupt.

### Native continuation and read/event behavior

[`continue_if_idle`](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/runtime.rs#L516)
reads the active persisted goal, respects native continuation deferrals and
starts through `start_goal_turn_if_idle`. It owns the turn trigger, accounting,
goal mutation permit and empty-response safeguards. The portal should consume
this behavior; a second continuation loop is unnecessary for native goals.

Cold reads and browser refresh must not resume a thread. Native resume restores
an active persisted goal into runtime state and emits a goal snapshot; this
means loading/resuming is potentially execution-releasing. A paused/blocked/
usage-limited goal is not resumed merely by `thread/resume`; the goal must be
explicitly activated. Do not replay saved goal setters on reconnect, especially
after a goal completed in another client. See processor
`emit_resume_goal_snapshot`, `restore_inherited_goal_runtime` and runtime
`restore_after_resume:492`. Fresh `get` remains the authoritative reconciliation
after events or reconnect; events are invalidations, not a durable event log.

## Ordinary-request goal management: native support and gap

The exact installed [native tool specifications](https://github.com/openai/codex/blob/2d42293d1d32079068f1e4ed8aa70fdbf146ec01/codex-rs/ext/goal/src/spec.rs)
match the tools visible in this conversation:

- `get_goal`: current goal/status/budget/usage.
- `create_goal(objective, token_budget?)`: create only on explicit user **or
  system/developer instruction**; do not infer from ordinary tasks. Set budget
  only when explicitly requested. Unfinished existing goals reject creation.
- `update_goal(status)`: only complete, blocked or user-requested paused. It
  cannot amend objective/budget, resume, or set usage/budget limitation. Its
  completion and repeated-blocking instructions must be preserved.

Therefore agent-maintained floating objectives from ordinary requests are not
fully supplied by the existing tools. A deliberate per-session developer
authorization can permit automatic creation, but cannot add an objective-edit
argument to `update_goal`. The external RPC setter does support such edits with
`origin:automatic`; it does not perform intent inference or grant authorization.

Architect0's proposed thin, exact-lead MCP `maintain_goal` adapter is compatible
with this RPC surface in principle, without a second goal engine/store or native
fork. It is an extension requiring its own authorization and narrow request
contract, not functionality already present. The native setter accounts and
updates under goal permits and returns before applying continuation effects;
`automatic` bypasses recording a new user instruction. No inspected goal-service
path waits for the current tool to finish. However this investigation does not
prove end-to-end App Server request/MCP reentrancy or portal lock ordering.
A focused disposable native fixture must establish that an active lead's MCP
call can amend its goal without deadlock, unexpected continuation or identity
drift before that package is released. Do not hold a lock across the model turn
that the MCP callback must reacquire. Automatic resume of user-paused or
usage/budget-limited goals needs an explicit policy decision; the grant cannot
silently override a later pause/Stop. Native-only integration is a suggestion,
not a restriction inferred from the user's request.

## Current integration points and likely file boundaries

| Layer | Current evidence / smallest likely boundary |
| --- | --- |
| codex-web native client | `codex/client.go:4710` has only `HasActiveGoal`, a validated cold boolean read. Add complete typed read/set/clear and nullable-budget handling in the native client, keeping protocol provenance here. `codex/recovery_test.go:219` already tests cold reads, identity and disabled-feature behavior. |
| Neutral contract | `conversation/backend/operations.go` separates optional providers from authorization, with required `Verify`; `types.go` has no goal value. Extend only the goal operations/value currently needed. No speculative backend framework or Pi goal controller. |
| HTTP capability/adaptation | `conversation/handler.go:44` capabilities have no goal grants; dispatch has no goal route. `conversation/backend_codex.go:25` adapts legacy `Target` to neutral operations; `legacy.go` contains the embedding client/target API. Optional goal providers must remain nil when unsupported and preserve existing embedders. |
| HTTP admission | `handler.go` resolves trusted identity on each request, verifies directory/current target, bounds/parses bodies, checks exact origin for mutations and uses `MutationLock`. Extend these mechanisms; browser inputs must never select native thread/socket/directory/origin provenance. |
| Existing events | `codex/client.go:1461` broadcasts every notification using top-level `threadId`, so native goal notifications already invalidate the matching subscription. `conversation/handler.go:953` turns watches into generic SSE `data: update`; no typed goal cache is needed to forward that signal. Add authoritative goal reads to the consumer's existing refresh ownership, including reconnect/stale-response guards. |
| codex-web browser | `conversation/assets/conversation.js` has client/mount helpers but no goal API/UI; `assets/sync.js` owns single-flight/cancelled/stale-guarded refresh and SSE backoff. Reuse these contracts for a compact goal control and avoid an independent timer/controller. |
| Portal root/member admission | `portal/internal/web/server.go:4350` resolves opaque session/member IDs, current profile, runtime/team locks, maintenance/recovery and interactivity. Capabilities are built at `:4514`, narrowed for held sessions at `:4610`, target returned at `:4667`. `member_conversation.go` validates retained roster/conversation identity; optional interfaces need explicit forwarding through wrappers. Never add native methods only on the unwrapped global client. |
| Portal shared UI | `portal/internal/web/templates/session.html:194` owns the composer context; `static/app.js:8483` owns its conversation sync and `:7871` the current Interrupt action. These are the natural one-line excerpt/details and Stop integration points. Common UI should consume capabilities; Pi keeps the optional goal provider absent. |
| Existing native lifecycle consumers | `workspacecodex/archive_explicit.go:180` already pauses native goals during explicitly authorized archival; provider-switch, recovery and turn-retry code fences active goals. These remain their current owners. New browser controls must not bypass or duplicate lifecycle machinery. |
| Dependency/contract proof | dev-workspace `portal/go.mod`, `go.sum`, `flake.lock`, `nix/check-codex-web-pin.sh`; codex-web `test/codex_protocol_contract.py`; dev-workspace `test/{selected_protocol_contract,workspace_protocol_contract}.py`. Keep browser/client/runtime versions aligned. |

The owning neutral-interface guide is
[`portal/internal/agentbackend/README.md`](https://github.com/aither64/dev-workspace/blob/c014e003e6b0d91dd812ea8b65bfc9dee91d7205/portal/internal/agentbackend/README.md).
It requires unsupported capability to remain explicit, reads not to load or send,
and current binding/generation checks on every operation. This report does not
change that contract or authorize Pi implementation.

## Focused future checks and compatibility risks

No implementation suites were run. Appropriate future coverage, selected from
existing owners rather than a new broad harness:

1. Extend the existing protocol request corpus for all goal methods, nullable
   budget cases and provenance; compare with the packaged generated schemas.
   Read the exact goal response/event shape and validate wrong-thread/unknown
   status, positive limits and Unicode objective bounds.
2. Extend codex-web client/HTTP tests for optional read/write support, denied
   capabilities/origins, strict payloads, legacy embedder compatibility, cold
   reads, unavailable versus absent goals and uncertain mutations without replay.
3. Use `test/conversation_browser_contract_test.cjs` and existing portal browser
   contracts for one-line rendering, safe text, current scope, late response
   discard, reconnect refresh, user edits, errors and unsupported Pi behavior.
   Pause must not claim it interrupted running work; Stop must expose partial
   outcomes and leave no immediate goal restart after successful pause+interrupt.
4. Extend portal admission/wrapper tests around `server.go`,
   `member_conversation.go`, recovery/maintenance and exact current lead/member
   identity. Browser serialization does not provide CAS against a terminal.
5. After implementation's quick checks and required independent final review,
   a disposable native fixture should cover active edits, completed-goal
   reactivation preserving usage, paused cold reads, native continuation, Stop,
   budget-limit wrap-up and any MCP callback reentrancy. No live session goals
   are needed for that evidence.

Important compatibility limits are the missing native CAS/idempotency receipt,
optional-versus-null budget updates, seconds timestamps, already-active goals
when a new UI first appears, and resume being an execution action. An old UI can
ignore additive goal fields/capabilities; an old adapter must remain unsupported.
Feature-disabled or failed reads must not fabricate a zero/no-goal state.
Native goal state should remain in Codex-owned persistence, so portal rollback
does not require migrating a second goal database. Any small authorization
setting or MCP interface still needs explicit mixed-version/rollback treatment
in the design. Avoid a native Codex upgrade solely to use APIs already present.

## Package completion

Evidence work completed: verified current session and roster; read applicable
workspace/repository guidance; inspected exact current defaults, selected runtime
source/package and release source; exported matching runtime schemas; traced
native control/events and present shared adapter/UI boundaries. No mutation
verification, build, application edit, product documentation edit or commit.
This revision-specific report is the appropriate documentation home; lead owns
state links, package acceptance and any later commit window.

Outstanding design decisions: scope/authorization of ordinary-request goal
management; exact Stop behavior/partial feedback; ownership of any tiny MCP
adapter; handling concurrent external native edits and unknown mutation results.
The MCP reentrancy test is a future implementation feasibility gate, not a
claimed result of this source-only investigation.
