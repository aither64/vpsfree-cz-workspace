# snajpagent in the workspace portal

## Proposed integration

Register snajpagent as a third portal backend. Select the backend when creating a
session and retain that choice for its lifetime. Changing the provider, model,
effort, or fallback changes settings on the same snajpagent conversation. Each
lead or team member has its own native session. The portal owns creation and
lifecycle. Both the portal and CLI attach to that same managed session.

Use the POSIX Semantic View protocol (SV/1) and the existing native session
owner. SV/1 already has a private same-user socket, an owner incarnation,
committed journal cursors, submit and queue operations, cancellation, command
receipts, and typed IRC routes. For the first proof, start a supervised native
owner with a PTY, connect the portal through SV/1, and verify native terminal
attachment to the same owner. Production should expose explicit managed start
and resume with exact identity and a ready response.
Use the PTY only if the existing owner reliably supports unattended operation.
Otherwise expose the in-process direct owner over a reconnectable private socket.
The current direct owner ends with its peer, and one-shot `-e` disables IRC.
Terminal output scraping and per-prompt worker launches cannot provide the
receipt, interrupt, and reconnect semantics this integration needs.
[SV/1 protocol](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md)
[Native owner entry points](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/src/app.c#L8271-L8628)

Prove CLI attachment in the supervised-owner prototype. Upstream
`snajpagent --attach` connects to the same live Linux owner using its native
session ID and dotdir. Keep both owner sockets in the private session state
directory, reachable by the workspace owner across the scratch mount
namespace. A workspace attachment command resolves the slug and member to the
exact live native ID. Start and resume stay with the managed lifecycle. The
native owner has one controller shared by the classic terminal and SV/1.
While the CLI holds it, keep the portal transcript readable and show who
has control. Preserve the portal draft and visibly defer actions that need the
controller. On detach, the portal can reacquire control with the same provider,
history and receipts. Check managed tool access, provider and goals policy,
and package/lifecycle fences at the owner boundary for both clients.
If the native PTY owner fails unattended launch, the managed direct-owner
extension must preserve both terminal attachment and SV/1. CLI attachment and
safe control handoff are required for delivery.
[Native CLI attach](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L1359-L1376)
[Shared controller](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L3008-L3020)

Put lifecycle, authorization, configuration, and dispatch in **dev-workspace**.
Reuse `codex-web/conversation/backend` for operations shared by Codex and
snajpagent. Extend shared contracts through optional capabilities or additive
fields that existing consumers can omit. Use Pi's host implementation as a
reference. Pi-specific changes, parity checks and migration are outside this
initiative. Keep the SV/1 client and native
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
| CLI attachment | Attach the workspace owner to the exact managed lead or member. Share transcript and provider settings with the portal. Exercise one controller, safe handoff, and explicit status while another client holds control. |
| Composer, queue, Stop, recovery | Reuse the existing composer, queued/accepted indicators and cancellation flow. Prove enqueue, steer, cancellation, and natural completion separately. For exact-turn Stop, compare and interrupt atomically at the owner and verify the outcome before reporting it. Preserve authorized pending questions, approvals and tool access where that worker requires them. |
| Settings, provider, usage | Reuse the worker provider switch and model catalog interfaces, including revision and receipt lookup. Display profile health and supported model/effort choices. Distinguish the primary selection, configured fallback and actual serving provider. Project usage and activity where native data supports them. |
| Session resources | Use the session view to show aggregate CPU, memory, process and I/O observations and temporary disk usage. Reads are passive and scoped to the current session instance. Use a last-observed timestamp for cached or stopped data and show incomplete observations explicitly. |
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

## Per-session process and storage boundary

Use one opt-in systemd service per workspace session incarnation. Run a small
supervisor as the workspace owner. It starts the lead, all team members, tool
children and any runtime-owned helpers inside the same cgroup v2 subtree and
mount namespace. The portal runs outside the unit and reconnects by the
verified host invocation and native worker identities. Keep the launcher
interface narrow and bind start, inspection and whole-unit stop to the
session, boot and invocation proof. Worker Stop uses the existing owner
control. Whole-session teardown fences new work and verifies the cgroup
drained, including descendants, before cleaning scratch or starting a
successor. This is a local process and temporary-storage boundary for the
trusted workspace owner. Keep IRC membership and egress decisions explicit.
[Pi host launcher reference](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/docs/pi-runtime-host.md#L1-L49)

Bind disk-backed, owner-private instance directories over `/tmp` and
`/var/tmp` in the session namespace. Point worker and tool `TMPDIR` at that
private scratch and put managed temporary caches there when practical. Keep
session journals, receipts, worktrees, and provider credentials in their
separate retained locations. Preserve scratch across portal restarts and
ordinary Stop. Remove it during authorized archive or delete after drain and
ownership proof. Revive uses fresh scratch and existing retained history.
Use a snajpagent host contract and its own service template if the existing
host pieces are Pi-specific. Install the compatible host prerequisite before
enabling the matching user-profile application.

Read aggregate CPU time, memory, process count and available I/O counters from
the verified cgroup. Counters belong to the unit invocation. Use bounded
scans of the owned scratch roots to report allocated disk bytes and, when
useful, logical file bytes. Count hardlinked files once and avoid following
symlinks or traversing unrelated mounts. Mark incomplete or stale results
explicitly and keep a last observation after Stop. Coalesce on-demand samples
per instance across browser tabs. Avoid starting owners or scanning every
retained session for a list or metrics view. Label the accounting scope in the
portal. It covers local descendants and visible scratch files. The portal,
shared Nix builds, remote workloads, separately launched host services,
worktree storage and deleted-but-open files are outside the corresponding
measurements. Directory totals are usage estimates, with no quota guarantee.
[Pi accounting reference](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/portal/internal/piruntime/resources.go#L217-L258)

## Provider profiles and fallback

| Profile or control | Proposal |
| --- | --- |
| Direct Codex subscription | Enroll once per workspace through snajpagent's CLI device login, with `auth=chatgpt` against its exact approved ChatGPT endpoint. All workspace workers use the same managed provider credential store and refresh locks. Report missing or expired enrollment separately from catalog/entitlement failures. |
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

Run `snajpagent --dotdir "$workspace_dotdir" login codex --openai-device-auth`
as the workspace owner after provisioning the writable, managed configuration
with a `codex` provider. Complete the displayed verification step on the
official site. The launcher must use the enrolled store for every worker,
including workers that only use it for fallback. Prove concurrent refresh with
two workers and apply a native config reload or restart to owners running
before enrollment or re-enrollment. Keep the portal to credential readiness
and provider settings. Browser-based enrollment is out of the initial scope.
[Authentication](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/authentication.md)
[CLI device login](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L4830-L4854)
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

## Feasibility checkpoints

1. **Managed owner and dual access.** In an isolated host fixture, start two
   sessions with a fake provider and more than one worker/tool in one session.
   Verify ready/start/resume, cgroup and namespace membership, private scratch,
   native history, and control handoff. Submit from each client to one owner,
   detach during a turn, and restart the portal and owner separately. Check
   stale control, preserved drafts, and uncertain receipts. Try the supervised
   native owner first. If it cannot meet the contract, scope and prove the
   smallest managed-owner extension with both sockets.
2. **Providers and Daybreak.** Prove the existing credential and routing APIs
   with loopback fixtures, then check the actual gateway and the subscription's
   model/effort/Daybreak availability with authorized, harmless live probes.
   Verify one shared CLI enrollment, two workers using the store and refresh
   locks, and native per-call fallback using an ordinary availability failure.
   Prove the minimal native Daybreak extension and a gateway transport variant
   if required. Use this evidence before committing to the full implementation.

Continue if a bounded implementation path meets both checkpoints and the
required portal workflows in the table have a credible native or adapter path.
If a required behavior remains infeasible after the applicable prototype and
minimal upstream option, stop and record the failing case, evidence, and
affected delivery requirement. An unavailable account, endpoint, or entitlement
holds the corresponding checkpoint until it can be verified. Treat a successful
prototype or pilot as an implementation milestone.

## Implementation packages

| Package and source area | Depends on | Deliverable and checks |
| --- | --- | --- |
| Managed host and native owner, dev-workspace host module and snajpagent owner/SV/1 | Managed-owner proof | Package the supervisor, cgroup/mount unit, narrow launcher, versioned transcript and durable receipt support. Add the managed CLI attach command and expose the existing readiness/lifecycle path. Verify restart, exact-turn Stop, stale host/owner generation, scratch accounting, and descendant drain. |
| Providers, snajpagent auth/Responses and dev-workspace adapter settings | Provider proof and approved launch contract | Validate CLI enrollment and reload, profile selection, custom codex-lb, per-call fallback and effective Daybreak state. Run native fixture tests for both profiles, no duplicate tool effects, auth separation and unchanged primary after fallback. |
| Core portal and lifecycle, dev-workspace backend/session/web and shared codex-web operations | Stable owner, history, and receipt contracts | Wire New, Fork, plan handoff, history, composer, queue, Stop, attachments, settings, resource use, archive, revive and delete. Verify passive reads, permissions, stale targets, browser reconnect, restart recovery and retained-state compatibility. Scope shared changes to additive operations with Codex and snajpagent consumer tests. |
| Goals, native goal controller and shared codex-web and portal goals | Accepted goals initiative contract and native owner policy | Implement typed multi-goal operations, accounting and budget enforcement, exact-lead automatic policy, edit guards, and pause/Stop/fork behavior. Exercise the same policy with portal and CLI input. |
| Team and IRC, dev-workspace Team/Communication and snajpagent SV/1 IRC | Stable worker identities, permissions and owner receipts | Deliver member lifecycle, assignments, reports, monitoring and opt-in same-team IRC. Verify room admission, reconnect/catch-up, stale routes, retention gaps and separation from formal dispatch. |
| Package composition and rollout, workspace pin and applicable host config | Completed feature heads, quick checks and independent review | Run candidate integration tests in disposable state. Install the matching host prerequisite, select the user-profile package, and enable one workspace. Verify the full acceptance scenarios below before declaring delivery. |

Confirm package boundaries and concrete test commands against the accepted
source revisions when implementation starts. Submit generic native changes
upstream when practical and pin the same tested changes in a maintained fork
when needed for delivery.

## Full integration acceptance

- Create a session in the portal, work from both clients, and see one history,
  provider selection and worker identity through attach, detach, portal
  restart, and managed resume. Verify exclusive input control, retained
  drafts, queue receipts and Stop behavior.
- Enroll once from the CLI. Use both the Codex subscription and the custom
  codex-lb in the same conversation. Exercise native fallback to the
  subscription with Daybreak effective and verify return to the primary.
- Use the shared portal workflows in the coverage table, including an
  implementation handoff, a fork, attachments, Team assignment/report,
  Communication, and monitor status. Exercise opt-in IRC exchange and reconnect
  without affecting formal delivery authority.
- Create, edit, pause, resume and clear goals with correct IDs, budget/usage,
  automatic-policy consent and stale-write handling. Prove Stop pauses
  continuation and a fork begins with copied goals inactive.
- Observe CPU, memory, I/O, process count and scratch disk usage for isolated
  sessions. Prove stop/drain, archive, revive, delete and rollback preserve the
  intended history and resources. Verify legacy manifests and existing Codex
  workflows with the candidate package.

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
