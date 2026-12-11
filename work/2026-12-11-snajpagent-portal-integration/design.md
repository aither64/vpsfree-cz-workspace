# snajpagent in the workspace portal

## Proposed integration

Register snajpagent as a third portal backend. Select the backend when creating a
session and retain that choice for its lifetime. Changing the provider, model,
effort, or fallback changes settings on the same snajpagent conversation. Each
lead or team member has its own native session. The portal remains the entry
point for these sessions, including after a portal restart.

Use the POSIX Semantic View protocol (SV/1) and the existing native session
owner. SV/1 already has a private same-user socket, an owner incarnation,
committed journal cursors, submit and queue operations, cancellation, command
receipts, and typed IRC routes. For the first proof, start a supervised native
owner with a PTY and drive it entirely through SV/1. Production should expose
explicit managed start and resume with exact identity and a ready response.
Use the PTY only if the existing owner reliably supports unattended operation.
Otherwise expose the in-process direct owner over a reconnectable private socket.
The current direct owner ends with its peer, and one-shot `-e` disables IRC.
Terminal output scraping and per-prompt worker launches cannot provide the
receipt, interrupt, and reconnect semantics this integration needs.
[SV/1 protocol](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md)
[Native owner entry points](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/src/app.c#L8271-L8628)

Put lifecycle, authorization, configuration, and dispatch in **dev-workspace**.
Reuse `codex-web/conversation/backend` for operations shared by Codex, Pi, and
snajpagent. Extend the shared contracts only for behavior that requires a change
across adapters, such as multi-goal support. Keep the SV/1 client and native
provider/configuration translation in the snajpagent adapter. Propose generic
worker capabilities upstream first. Pin a small maintained fork if the release
needs changes before upstream can ship them. The workspace selects the package
and owns the site-specific profiles. Revisit host configuration only if the
managed owner needs host-level changes.
[Portal backend contract](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/portal/internal/agentbackend/README.md)
[Shared operations](https://github.com/aither64/codex-web/blob/d69f424f00757c503f34ec54aab0aa118ec137e4/conversation/backend/operations.go)

## Portal coverage and state

| Portal surface | Implementation and acceptance |
| --- | --- |
| New session, plan-to-implementation, Fork | Extend the existing forms and creation receipts. Bind the backend and accepted settings before startup. A fork needs a native snapshot at a proven history boundary, a fresh identity, and a fresh authority context. A plan handoff follows the existing accepted input/plan workflow. Gate each action until its prerequisites are available. |
| Workspace navigation, Files, Repositories | Keep the stable slug and the existing tracking, files, worktree and branch comparison workflows. Verify them from a new snajpagent session and its archive. |
| Conversation list, transcript, search, attachments | Reuse the conversation renderer, history paging and events. Project supported text, tool and attachment records from committed native history. Keep page/tail and stopped-session reads passive. Bind attachment access to the conversation and capability. Establish native upload/attachment semantics before enabling upload. |
| Composer, queue, Stop, recovery | Reuse the existing composer, queued/accepted indicators and cancellation flow. Prove what enqueue, steer, cancellation and natural completion mean separately. Map pending questions or approvals only where the native runtime can enforce them, including its access policy for tools. A worker requiring unavailable approval semantics must refuse the operation. |
| Settings, provider, usage | Reuse the worker provider switch and model catalog interfaces, including revision and receipt lookup. Display profile health and supported model/effort choices. Distinguish the primary selection, configured fallback and actual serving provider. Project usage and activity where native data supports them. |
| Team, Communication, monitoring | Reuse Team roster, role/access, assignment, report, member transcript and activity. Bind each address to the exact member state and recheck it at delivery. Existing Communication grants and receipts remain authoritative for cross-session messaging. Expose compatible monitor inventory and passively observed work state. Gate any Codex-native monitor action that has no equivalent. |
| Stop, archive, revive, delete, package rollback | Use the existing lifecycle and operation journals. Fence admissions, quiesce workers and goal continuations, preserve native history through archive/revive, and retire only verified owners. Prove interruption recovery and safe behavior for older packages before exposing durable session creation. |

Persist the backend and opaque native session binding in the portal's retained
identity, separately from the transient owner incarnation and socket. Trusted
server-side resolution binds workspace, slug, member, working directory,
generation and permitted effect on every call. Use private durable native state
and a single writer per worker. Reuse upstream history readers behind a
versioned, redacted projection. Keep native journal, checkpoints, indexes, and
retained files together. History reads, reconnects and status views must never
start a worker or arm a continuation.

Persist a portal operation ID before submitting. Distinguish transport pending,
native durable admission, deferred operation completion, and turn completion.
The upstream receipt lookup covers the same owner instance. After a worker
restart, reconcile against native evidence and surface uncertainty. Add durable
operation IDs correlated with native commits where the portal contract needs
safe restart retries. Keep approval, attachment and roster authorization at the
trusted boundary even though the socket is private.
[Owner receipts](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md#L88-L169)
[Native storage](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-storage.md)

## Provider profiles and fallback

| Profile or control | Proposal |
| --- | --- |
| Direct Codex subscription | Enroll once through snajpagent's operator device login, with `auth=chatgpt` against its exact approved ChatGPT endpoint. Let snajpagent own OAuth storage and refresh. Prove the credential-sharing/refresh arrangement across workers before enabling concurrent use. Report missing or expired enrollment separately from catalog/entitlement failures. |
| Custom codex-lb | Use its own bearer secret from a private file or managed credential source. Verify the actual configured base URL, Responses path, catalog and SSE shape. This revision's API-key path uses versioned generation even when a Codex-style URL selects a Codex-style catalog. If the gateway needs a different route or body, add an explicit Responses transport variant independent of how it authenticates. |
| Interactive switch | Use an explicit `provider/model/effort` selector through the native owner. Avoid rewriting the shared INI for a per-session change. For the pilot, apply at an idle boundary unless the existing portal interaction clearly requests interruption/continuation. Preserve the journal and the native selection through resume. |
| Native fallback | Configure the workspace default to direct subscription only after verifying profile/model/effort/Daybreak availability. Keep session overrides and Off through the native `/fallback` mechanism. Limit managed eligibility to appropriate provider availability failures. The engine retries one failing API call and returns to the primary for later calls, including a tool-result continuation. Preserve completed tool results and configured primary identity. Verify context boundaries before enabling any fallback destination. |
| Daybreak | The inspected snajpagent pin has no Daybreak setting. A Daybreak model name is insufficient to establish the flag. Add a scoped native option for the authorized direct-subscription fallback profile, validate advertised support at the selected model/account, and record its effective state without exposing credentials. A missing entitlement, unsupported option, or rejection needs visible status. |

Keep all secrets on the host. A subscription credential is valid only for its
bound official endpoint. The gateway gets its own bearer. Browser settings and
operation receipts use profile IDs and redacted status. Pin provider routing
with the worker configuration, resolve saved provider selections on resume, and
expose key rotation and managed config reload at safe boundaries. Keep the
existing Codex backend fallback under its current owner and use one fallback
engine for snajpagent calls. A harmless live probe must settle gateway
compatibility and verify the actual subscription entitlement before rollout.
[Authentication](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/authentication.md)
[Gateway and subscription request paths](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/src/provider.c#L422-L456)
[Fallback semantics](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L3412-L3465)
[Daybreak preference in Codex](https://github.com/openai/codex/blob/8703d32bd0ea5cf26768859a3dd476df906ba053/codex-rs/app-server-protocol/src/protocol/v2/thread.rs#L130-L135)

## Worker collaboration over IRC

Formal Team assignment and completion use the authenticated portal roster and
structured delivery path. Start with opt-in live coordination between workers
within the same designated team. A proposed pilot uses a dedicated loopback
listener and room for that team, with an explicit worker network boundary and
operator-managed membership. Use authenticated encrypted transport and scoped
membership for any later cross-host use. Built-in IRC has neither authentication
nor TLS. A nickname, membership flag, or server ACK is insufficient to identify
a portal actor, authorize work or prove completion.

IRC mentions and agent DMs can trigger or steer work. Enable that behavior only
inside the opted-in topology and present it as peer input. Deliver each formal
assignment once through the structured path. Use SV/1's typed IRC routes for
optional presence, messages and delivery status in the portal. Bind a send to the
current connection, generation, and membership. Resume public history by stream
and sequence, surface retention gaps, and require reconciliation when delivery
is uncertain. Preserve cross-session consent when Communication is involved.
[IRC design](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/irc-chat.md)
[SV/1 IRC routes](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md#L261-L289)

## Goals

Build on the goals initiative's shared GoalRead, GoalWrite and Stop contracts,
intent and draft guards, event invalidation, goal UI and exact-lead automatic
policy. snajpagent owns goal state and continuation. Add typed read and mutation
operations over its goal controller, using retained goal ID and revision to
reject stale edits. Keep the existing Codex singleton operation compatible.
Extend the common goal view to show and address multiple native goals and handle
optional accounting explicitly. Snajpagent's operator replacement creates a new
goal ID and its cancellation retains history. Preserve those distinctions in
the common workflow. Full parity for token budgets and accounting requires
native snajpagent work. Plan that work as part of goals parity. Until it ships,
declare budget and accounting capability separately and hide the unavailable
controls. Align accounting scope and exhaustion behavior with the goals
initiative before enabling those controls.

Automatic maintenance is separately opted in for the exact lead and takes
effect at a proved owner-policy boundary. Apply the goals initiative's ownership,
amendment, opt-out and no-auto-resume rules at the native mutation/continuation
boundary. Gate both user and model paths. Pause before interrupting on Stop and
report a partial result if either step fails. A fork may retain copied history,
with goals inactive until explicit user action. A goal finishing leaves the
development session open. Match absent/unsupported/failed reads and permission
boundaries across adapters.
[Shared goals contract at the inspected goals branch revision](https://github.com/aither64/codex-web/blob/0c261a3ff87ebaa6c76f08dc4d4651723c71774c/conversation/backend/goal.go)
[Native goal design](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/goals.md)

## Implementation order and verification

1. **Prove the managed owner.** Pin the source and build features. With a fake
   provider and disposable state, exercise ready/start/resume, private socket
   control, one turn, page/tail, stop, portal restart, owner restart, and unknown
   admission. Test launch and retained state before choosing whether the worker
   needs a no-PTY extension. Confirm how host configuration and credential
   references reach the owner. This proof gates the transport and package design.
2. **Implement worker and provider capabilities.** Add only the native gaps
   confirmed by the proof. Cover provider switching, entitlement readiness,
   native fallback and Daybreak, typed goals, durable receipt correlation,
   fork/snapshot, and history projection. Fake endpoints should prove routing,
   credential isolation, scoped Daybreak and ordinary failure eligibility,
   one-call fallback, return to primary, cancellation, and absence of duplicate
   tool effects. Use the existing fallback and SV/1 tests where applicable.
   Validate both real profiles later with authorized, harmless requests.
3. **Implement shared portal workflows.** Register and wire the adapter through
   existing creation, conversation, Team, Communication, settings, goals,
   monitor, and lifecycle actions. Extend shared contracts with Codex, Pi and
   snajpagent consumer tests. Cover stale receipts/identity, provider and policy
   authorization, read-passivity, withheld capability/UI states, stopped history,
   exact-goal conflict, Stop vs continuation, inactive fork and archive/revive.
   Run a browser check that creates a session, switches provider, consults
   fallback status, uses goals, opens a teammate conversation, and recovers
   through reconnect without losing durable history.
4. **Prove team IRC as an opt-in.** Use an isolated local test room to verify
   trusted admission, worker exchange, reconnect/catch-up, gaps, stale routes
   and formal assignment isolation. Prefer a local pilot before considering
   a cross-host deployment.
5. **Ship a compatible pilot.** After committed quick checks and independent
   review, run candidate integration tests with disposable workspace state.
   Roll out through the user profile with snajpagent disabled by default, then
   enable a single workspace. Confirm Codex/Pi and pre-existing manifests keep
   working. Verify live subscription enrollment/refresh, gateway contract,
   fallback with Daybreak, and package restart/rollback before expanding.

Keep current provider credentials, auth metadata, and worker state out of
tracking. An absent snajpagent binding on existing sessions keeps its existing
resolution. Packages must advertise what retained state and managed protocol
versions they can operate. Disable new creation as the first rollback action and
retain a compatible package for reading and recovery of existing snajpagent
sessions. Fence any downgrade that cannot read or safely quiesce the state.
Preserve history and provider references across rollback. Test both a fresh
workspace and one with legacy sessions and retained snajpagent work. Product
documentation belongs beside the runtime/backend contracts, with site profile
and rollout details maintained by their respective owners.

## Evidence and open points

- Public upstream source at
  [snajpagent 1cb45b3](https://github.com/snajpa/snajpagent/tree/1cb45b3babaa068cf8aba507ddd1a8508807423e).
- Portal baseline from the workspace package lock at
  [dev-workspace c360567](https://github.com/aither64/dev-workspace/tree/c360567db432eb33fc7633094ec1f0e0489f7039)
  and [codex-web d69f424](https://github.com/aither64/codex-web/tree/d69f424f00757c503f34ec54aab0aa118ec137e4).
  The goals initiative was read at dev-workspace `790e816` and codex-web
  `0c261a3`. Resolve its accepted revisions when implementation starts.
- Source inspection leaves the actual codex-lb route/stream compatibility, the
  subscription's available Daybreak model and entitlement, and unattended
  owner startup unverified. Resolve unattended startup in the managed-owner
  proof and account-specific behavior in the live pilot.
