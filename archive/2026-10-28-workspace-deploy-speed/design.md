# Workspace update implementation brief

Status: implementation authorized. This replaces the investigation-only proposal.
The HTTP, conditional-steer, host store/control and MCP packages below are READY
for their assigned implementers. Readiness adapters must fail closed until exact
native proof is verified; enabling actual maintenance requires the native checks.
Architect0 owns this brief; the lead owns tracking, assignment and rollout.

Current acceptance blocker: the selected stock-0.164 paginated history API cannot
prove the pending MCP item required below. The lead has accepted and released the
bounded retained-activity-observer replacement described below for source work;
it still requires committed quick checks, affected independent review and native
acceptance. Cooperative pause covers continuously observed turns only; uncovered
turns wait naturally. Neither design acceptance nor earlier READY labels establish
usable automatic pause.
The user has withdrawn deployment approval: "continue working, but deployment
approval is withdrawn". No live bootstrap, profile/system activation or machine
reservation is authorized without renewed explicit approval. No integration
approval exists. Native/VM acceptance remains separately held pending the revised
implementation and affected review.

## Accepted scope and decisions

Preserve the existing compatible live-switch path. First deliver the HTTP
request-lifetime fix, timing and restart-reason diagnostics with the exact
existing native launcher and launch arguments. A second package adds a dedicated
concurrent blocking maintenance MCP tool through ONE accepted natural-idle
bootstrap. Subsequent native changes use stock 0.164 graceful drain, not a native
fork. WAIT with visible progress and Cancel has no timeout-triggered abort or
force. Cancellation is accepted before the first native HUP; after that boundary
finish shutdown and recover. Never rewrite native queues/goals or perform session
archive/delete/stop as part of maintenance.

## Source baseline

Use this session's own worktrees. Runtime base is published
`2caa94192dcd058d7ba030d9ef7830a18c0ea0d6`, a descendant of origin/master
`4a002f52c3b55099540aa99708d5fcf29f7b2456`. Client base is
`58300182763a01de7248ddf7c6cb9a4f0c6216cb`; configuration base is
`2d6837f0b9582bbd812ecccf6cd59b5685029e0a`.

Selected package is `/nix/store/mw2fa43yyjar8hcl5h2zckrjg79rl915-dev-workspace-0.2.0`,
with source `/nix/store/m7nsrybwhd1x0iwqpxsz79ywgqi5v1c5-source`.
A complete 648-tracked-blob comparison found no missing or extra source files.
Five files differ: communication_browser_test.cjs, static/app.js and templates
index.html, session.html, automatic-archival.html under portal/internal/web.
Their complete differences are the published settings-tab scroll/history fix,
its browser checks and app.js cache version 63 to 64. All other runtime code,
helpers, contracts, native assembly and lock inputs match exactly. Therefore
2caa9419 preserves the installed supported contracts and is the recommended
base; it is not a byte-identical selected-source tree. Preserve its newer
reporting, communication, retry and UI behavior.

## READY: HTTP lifetime and close timing — implementer1

Owned files: portal/cmd/workspace-portal/main.go, associated command tests,
portal/internal/web/server.go Close spans and focused tests. Do not edit host,
MCP, launch registration or the generic client in this package. Reserve main.go
and server.go integration wiring until this first committed milestone.

Create an HTTP request-lifetime context linked to stopContext and cancel it on
every serve exit. Supply it via http.Server.BaseContext (or equivalent HTTP
composition). servePortalHTTP remains the lifetime owner: ordinary stop and an
unexpected Serve return both cancel active HTTP requests and drain/join HTTP
and application.Close. A small Handler()/Close() test interface implemented by
the existing portal server is acceptable. Keep ordinary request cancellation
separate from startup context and the application's owned operation lifetime.

The concrete defect is that ordinary conversation reads/resolver/Subscribe
setup can retain their 30-second request budget while Shutdown waits. The
admitted-send path deliberately survives browser disconnect and already links
server shutdown; retain its WithoutCancel/browser, deadline, receipt and
uncertain-outcome behavior. Cancellation is never proof that a send did not
happen. Do not close native/history clients before application workers join.
Preserve archive preparation parking and existing worker Close order. Keep the
130-second HTTP and 150-second service safety budgets unchanged.

Add monotonic spans for HTTP drain and Server.Close subjoins (coordination,
operation/display workers, preparations/catalog), plus deferred client/history
and naming close where locally owned. Report duration, outcome and counts;
never transcript or input text. One switch ID will correlate later host phases;
the standalone close path must also be observable without that ID. Do not
invent a global tracing framework or reorder joins solely for measurements.

Minimum checks: real net.Listener with shipped conversation handler, blocked
context-aware ordinary read, resolver and Subscribe setup; stop and unexpected
Serve exit cancel request/RPC contexts and complete promptly below the old
30-second budget. Preserve admitted-send browser-disconnect ownership,
shutdown/receipt reconciliation, established stream close, startup-context
worker lifetime and archive drain tests. Run focused Go checks in repository
Nix environment with -mod=readonly, then required package checks. Final review
precedes longer native/system integration under the normal lead workflow.

## READY: exact-turn conditional notice — implementer0

Owned client files: codex/conditional_steer.go and focused tests, minimal shared
ledger/client helper changes, protocol corpus and the client reference/submission
documentation. No conversation handler change is required for this package.

Public signature:

```go
func (c *Client) ConditionalSteer(ctx context.Context,
    threadID, cwd, expectedTurnID, text, clientUserMessageID,
    actionContext string) (SendReceipt, error)
func (c *Client) DiscardPreparedConditionalSteer(ctx context.Context,
    threadID, cwd, expectedTurnID, text, clientUserMessageID,
    actionContext string) error
```

Use existing SendReceipt, MessageNotSentError and UnknownSendOutcomeError.
All identity fields are required and immutable. The caller supplies a trusted
thread/canonical cwd, stable operation-owned ID and action context. Encode cwd,
expectedTurnID and the conditional-steer action into the existing action identity
unambiguously; use the normalized empty TurnOptions digest. No model/settings
parameters or new ledger schema are needed. Verify the trusted thread/cwd using
passive native reads. Never resume/load, update settings, queue, start an idle
turn, or retarget a successor. Issue only turn/steer with expectedTurnId and
clientUserMessageId. Native validates the expected regular active turn atomically.

Use a private never-subscribing transport for native I/O with the same socket,
ClientInfo and ObserverOnly policy and implicit resume denied; close it on return.
The receiver retains ledger/admission/receipt ownership and existing watches are
untouched. Do not change generic reconnect semantics. Reuse persistent submission
admission and per-thread serialization. Save
prepared then claim submitting before writer handoff. Accepted native response
must name the exact expected turn. Reconciliation must match saved ID, exact text
and that turn before recording acceptance. Reusing an ID with changed input,
cwd, action or expected turn refuses while its record exists. Concurrent callers
share the same claim/receipt. Native IDs are correlation, not deduplication.

Known no-effect refusal or proven pre-write failure returns MessageNotSentError;
restore only the exact claimed submitting attempt to prepared. DO NOT silently
delete its immutable identity. The maintenance owner first durably records the
terminal skipped/refused disposition and original input identity, then calls
DiscardPreparedConditionalSteer, which verifies the same full identity and
removes only a prepared attempt under admission. It is idempotent when already
absent; submitting/accepted must never be discarded. The owning operation must
never dispatch that terminal notice again. This explicit owner-bound retirement
reuses the existing discard contract and prevents both a false-busy idle gate
and changed-payload reuse between refusal and terminal persistence. Recovery
finishes a pending discard from the owner's terminal record. A brief prepared
record during that transaction is intentional, not permission to skip idle proof.

Proven pre-writer transient failures may retry the SAME immutable target before
terminal retirement. Explicit no-effect protocol refusals are terminal for that
notice. Do not infer no-effect from error text alone. After possible write,
EOF/cancellation/timeout/ambiguous reply or receipt persistence failure remains
Unknown/submitting. Reconcile without dispatch; absent history never authorizes
resending, deleting, queuing or changing turn. A matching accepted receipt is
transport delivery only, never safe-point acknowledgement. The guarantee is
one cooperating dispatch plus durable reconciliation, not arbitrary exactly-once
effects or unconditional automatic progress after uncertainty.

Minimum checks: exact active target and wire fields; idle/cold/completed/new-turn
races with zero resume/start/queue/settings calls; review/compact/refused target;
same-ID concurrent callers and changed-input rejection; successful lost reply
reconciled on exact turn; absent/mismatched history remains Unknown; pre-write
retry; refused prepared identity retained until explicit matching discard;
discard rejects submitting/accepted and wrong payload; receipt-store failure.
Include clientUserMessageId in the protocol corpus and use exact-native 0.164
disposable integration after final review. Existing generic SendWithOptions
keeps its current behavior.

## READY: host operation and shared MCP contract — implementer2/3

This is one durable package-update operation, not a generic workflow engine.
Implementer2 owns libexec/workspace-maintenance.rb, workspace-host hooks, new
portal/internal/maintenance package and maintenance-control command. Implementer3
owns maintenance_mcp.go and tests, its dedicated command dispatch and startup
registration additions; coordinate exact workspace-host hunks with implementer2.
Main/server HTTP ownership is released after commit 8c0b01c1. Implementer0 owns
runtime client pins (go.mod/go.sum, codex-web flake URL/lock and vendor hash);
other implementers must not touch them. Shared commit flock applies to all.

### Durable state and compatibility

Use one private operation directory under the existing host user-state root:
maintenance/<operation UUID>/operation.json, with one active-operation pointer
for the profile. Go maintenance.Store is the sole state writer; Ruby invokes
maintenance-control and never rewrites the JSON. Atomic replacement plus a short
operation flock serializes revisions; do not hold it across native I/O or waits.
Schema 1 is additive, permissions follow existing private operation journals.
Unknown schema/phase or conflicting operation refuses mutation.

Required top-level fields: schema=1, operationId, revision, phase,
sourceProfileToken, sourcePackage, candidatePackage, plansDigest, cancelRequested,
cutoverIntent, and services/participants. Services bind exact workspace, native
unit, source native realpath, PID/start identity and socket epoch (boot/device/
inode/ctime); record HUP intent, drain proof, exit proof and destination identity.
Phases: prepared, awaiting-ready, draining-writers, draining-native, activating,
resuming, complete, cancelled, recovery-required. A blocker is status within a
phase, not a timeout-triggered terminal transition. Persist cutoverIntent before
signal; uncertain delivery is conservatively irreversible until reconciled.

Participants bind workspace/session incarnation, root/member/thread, cwd,
expected source turn, operation nonce, notice ID/text/action and disposition,
ack ID, native tool item ID, readiness lease, stop revision, finish proof and
continuation ID/disposition. Separate notice accepted from ready and from resume
obligation. Only observed maintenance-finished actors acquire a resume obligation.
Keep immutable notice input when marking refused/skipped, before discarding its
prepared client attempt. Unknown remains pending and blocks ambiguous cutover.
Retain resolved operation receipts for retry; no auto-cleanup policy is added.

Add maintenanceStateSchema=1 and maintenancePolicy=1 capability checks to both
predecessor selection and candidate activation readers before creating live
records. Absence is compatible only when there is no maintenance state requiring
that reader. A candidate that cannot honor an outstanding operation refuses.
Preserve every existing reporting1/2, communication, submission, retry, archive,
cluster/provider/authority/coordination contract. No migration of their formats.
Phase1 publishes reader/control support without a new MCP tool or changed native
arguments; phase2 adds maintenanceMcpPolicy=1 and its launch registration.

Archive/failed-creation recovery comparison may allow only ABSENT additive
maintenanceStateSchema, maintenancePolicy and maintenanceMcpPolicy fields on a
predecessor for which the independent maintenance-reader gate finds no requiring
state. The candidate still equals the exact current contract, and all original
fields retain their existing exact comparison, including the existing limited
turnRetrySessionPolicy allowance. A present maintenance capability with the wrong
value refuses; other missing/different original fields refuse. No journal migration
or weakening of the independent reader gate is implied. Old test packages that
lack maintenance control must omit these capabilities rather than advertise it.

### Control interface and ownership

The private maintenance-control command accepts one bounded JSON request on stdin
and emits one JSON response, with explicit state root/profile/workspace flags.
Only the Go store/controller interprets records. Implementer3 calls this command
through the selected profile, preserving profile indirection; no portal HTTP
service, team-report delivery lock, package shared lock or native daemon lifetime
owns the wait. Requests bind schema=1, operationId and full trusted caller identity.
MCP supplies native metadata threadId; supplied tool arguments never choose a
workspace/thread/socket. Resolve that thread uniquely to a retained root or ready
member in the registered workspace and match the operation participant.

Stable actions and equivalent maintenance.Controller methods:

- status / Status: passive snapshot; no load, subscribe or implicit resume.
- ack-wait / Wait: validate nonce/ack, observe exact pending native tool, register
  or renew readiness, then block for cancelled, retry-wait or finish result.
- renew / Renew: same wait identity only, reprove native wait, extend bounded
  readiness. Usually internal to Wait; never model-controlled lease duration.
- revoke / Revoke: invalidate this exact wait on disconnect, cancellation or
  native proof loss. It does not cancel the whole operation or resume a thread.
- cancel / Cancel: idempotently request cancellation only before cutoverIntent;
  return too-late and finish/recover status after that boundary.
- suppress-resume / SuppressResume: record user Stop intent independently of the
  transition lock, bump the participant stop revision and revoke its obligation.
- finish / Finish: worker-only result publication after exact service drain proof;
  a tool caller cannot request this phase or manufacture a finish proof.

Controller Go structs may use idiomatic names but keep these action semantics
and JSON fields shared between implementers. Unknown/invalid/stale identity is a
structured refusal, never a successful readiness response. Commands accepting
only observation or stop intent must remain usable during package exclusion.
No lock is held while waiting for model/tool completion.

### MCP readiness, leases and the exact-native proof gate

Expose a separate dedicated maintenance MCP server with one tool
maintenance_ready(operation_id, nonce, ack_id). It is concurrent across requests,
uses serialized bounded output frames and handles cancellation notifications;
leave team_reporting unchanged. Acknowledge only after the actor has reconciled
its external tools, background commands and children and saved required context.
The call waits; a success response saying merely acked is forbidden.

Native metadata proves threadId ONLY. Observe the captured active source turn
through a dedicated never-subscribing client with implicit resume disabled.
Match exactly one pending native mcpToolCall item with status inProgress,
dedicated server/tool and exact operation_id/nonce/ack_id arguments. Native item
ID supplies the call identity. Verify no other executing tool/child/effect can
outlive the asserted safe point. Do not accept agent-supplied turn/call IDs,
transport receipt, live helper PID or persisted historical start item as proof.

A CodeMode nested MCP call can remain pending after its containing cell yields.
Avoid that mode by registering only server workspace_maintenance as DIRECT ONLY
in the accepted phase2 bootstrap. Use this owned-server setting:

```toml
[mcp_servers.workspace_maintenance]
omit_tools_from = ["deferred", "code_mode"]
```

This supersedes the earlier proposal to rewrite or compose
features.code_mode.direct_only_tool_namespaces. Leave that operator list and
features.code_mode_only_strict_3p_tools unchanged. No existing-namespaces flag,
TOML parser, cached replacement list or global default override is required.
Registration emits the one owned server setting with its other exact startup
arguments; its validator accepts exactly these two omissions and no direct
omission. It does not need a live daemon to reconstruct registration at startup.
Phase1 still keeps old argv exactly; phase2 changes its launch contract once.

Before cooperative notice/readiness, implementer2's passive native adapter uses
stock config/read with includeLayers=false and the trusted canonical participant
cwd on the exact source socket. Read only the returned policy projection needed
for maintenance; never log/save the full config or credentials. The JSON response
is the native layer reader, not input to a new host TOML parser. Require effective
maintenance server enabled with the expected command/allowlist/omissions and
reject strict-third-party=true, malformed policy, unavailable read, or an
unresolved custom profile/override that could change exposure. Absence of the
strict flag in a successful supported-0.164 config read has its documented native
false default; absence/failure of the response is NOT an empty policy. Keep a
bounded reason and policy digest for pre-HUP recheck. Never write operator config
to make the support check pass. Cold/disconnected startup can still start the
registered daemon; automatic maintenance stays unavailable until this support
check succeeds. Tests must include preserved nonempty operator direct-only lists,
strict=true refusal, malformed/unavailable reads and unchanged stage1 argv.

Exact upstream rust-v0.164.0 references: protocol/src/config_types.rs:397-406
serializes the surface names as snake_case; config/src/mcp_types.rs:263-266
publishes the per-server setting. core/src/tools/spec_plan.rs:255-286 removes
CODE_MODE and DEFERRED and selects DirectModelOnly; :849-874 keeps it visible
in CodeModeOnly. Strict enforcement at :242-251 and :602-624 would override the
setting, so unsupported strict policy refuses rather than being disabled.
features/src/lib.rs:1257-1261 declares strict's false default.
app-server-protocol/src/protocol/v2/config.rs:389-407 supplies config/read with
cwd/layers; app-server/src/config_manager_service.rs:124-150 reads native layers
and applies exact requirements. These are source facts, not executed proof.
Do not use non-prefixed naming for the dedicated namespace; validate its actual
name mcp__workspace_maintenance. Existing model/effort/access/settings remain intact.

Readiness requires this exact effective launch policy plus the matching pending
native call and no other executing effects. A nested/ambiguous call refuses;
do not build an arbitrary CodeMode parent checker. Exact-native tests must prove
the maintenance tool is visible directly and absent/uninvocable from CodeMode,
including models selecting CodeModeOnly, and that its pending call blocks source
sampling until release. Unproven/overridden exposure returns unsupported-wait-mode
and WAIT/cancel without HUP. VerifyWait returns verified native item/turn proof
or a reason; no permissive default. Implementing only the store/control is an
intermediate milestone, not the requested automatic-pause feature's completion.

Use a 30-second readiness lease, refresh at most every 10 seconds while the same
pending call and native proof remain valid. A blocking MCP call returns retry-wait
by 90 seconds unless it receives cancelled or finish; configure its native tool
budget to 120 seconds. Renew/re-ack is allowed indefinitely. Lease expiry,
process/connection loss or timeout revokes readiness and continues visible WAIT;
it never aborts the operation, forces a turn or implies an ack. Persist source
boot/epoch and expiry; restart invalidates all outstanding leases until reproof.
Before HUP require every live lease to cover the bounded signal/probe window;
if writer drain exhausts the margin, restore writers/release exclusion and renew.
An expired call must not return a stale finish result on a different turn.

### Native observation capability disposition — failed history proof retained

Historical diagnosis and decision basis: the replacement below is now accepted
for implementation. The evidence and limits in this assessment remain unchanged.

Read [pending-proof-diagnosis.md](pending-proof-diagnosis.md) and the actual failed
batch/one-case diagnostic receipts. Runtime fb77a6099102fcee192b469b184fc66185c10bae
used stock codex-cli 0.164.0, native SHA256
d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae.
The diagnostic's first VerifyWait returned pending-maintenance-tool-absent;
only after retry-wait completed the tool did the matching completed item appear.
That observation is a failure diagnosis, not readiness or acceptance evidence.

Disposition: the existing history-only pending-call proof is unsupported for
this paginated path. Preserve WAIT/cancel with no readiness/HUP. More polling,
different decoding, artificial sleeps or forcing legacy history cannot repair
the missing surface. This also means that durable item pages alone cannot prove
absence of other currently unfinished items. The automatic-pause outcome remains
unfulfilled; the implemented state/control scaffold is not the complete feature.

Source-backed assessment of the existing stock interfaces, all at upstream
rust-v0.164.0/codex-rs:

- core/src/mcp_tool_call.rs:268-275,1019-1049 emits an exact inProgress item before
  dispatch. rollout/src/policy.rs:127-224 drops transient ItemStarted; protocol
  thread_history_projection.rs:78-98 creates rows from ItemCompleted only.
  thread_processor.rs:3612-3681 and 3684-3725 serve items/list and items/read from
  those rows. read/includeTurns and paginated turns/full hydrate the same store
  (:3226-3239,3273-3282,3396-3505). They do not attach a live observer; thread/read's
  handler at :911-930 only reads and optionally emits a deprecation notice.
- Live events exist, but are thread-scoped: thread_lifecycle.rs:340-387 selects
  subscribed connection IDs, and outgoing_message.rs:207-216 drops thread events
  when there are no subscribers and sends only to that list otherwise. Initialize
  capabilities (protocol/v1.rs:43-69) do not offer passive all-thread observation.
  The v2 request registry (protocol/common.rs) exposes no separate thread
  subscribe/observe RPC. server/diagnostics exposes process/gauge data, not pending
  item identity; it cannot supply this proof.
- thread/resume is the exposed attachment path. Its live handler does have an
  active-turn item overlay and subscribes the connection (thread_lifecycle.rs:
  732-775,846-870), so live data is not generally absent from native. It is NOT a
  nonmutating observation primitive: the RPC has no expected-turn/loaded-only
  guard; a failed live lookup falls through to cold resume
  (thread_processor.rs:3932-3950), and even the loaded attach emits idle lifecycle
  work after its response (thread_lifecycle.rs:962-969). Completion/unload between
  a passive precheck and attachment can therefore load or schedule work. Omitted
  setting overrides do not remove those effects. Do not use it as a maintenance
  observation workaround or silently relax the no-idle-activation rule.
- The current codex-web Subscribe implementation calls thread/resume and restores
  it on reconnect (client.go:1675-1708,1792-1846). ObserverOnly prevents replies and
  setting overrides but does not make Subscribe load-free. The private
  ConditionalSteer transport remains never-subscribing and unchanged. Public
  subscription notifications are coalesced wakeups; the existing ActivityRecorder
  retains only sleep/subagent-wait item classification, not exact MCP arguments
  and complete pending-tool coverage. Neither is already the required proof.

No inspected existing API gives a fresh standalone maintenance worker a safe,
atomic attach-only observation of an arbitrary captured turn. This conclusion
does not claim that every native API/mode lacks live data. In particular, an
already subscribed, continuously observed connection receives native item events.
That is a possible material redesign, not an approved or complete replacement:
tap only an already-owned subscription without another native Subscribe/resume,
retain its read-side lifetime beyond portal writer drain, and expose its exact
bounded evidence to the independent worker. A newly created worker cannot inherit
that subscription merely by opening the same socket.

Any such revision must prove continuous coverage of the captured source turn,
not just observe its new maintenance item: missing earlier ItemStarted events
could conceal a parallel tool. Bind thread/turn/native item/server/tool/exact
operation nonce and ack arguments to the same native PID/socket epoch and client
connection generation; retain started/completed/cancelled transitions for all
effect-bearing items. Missing start/coverage, decoding loss, buffer overflow,
disconnect/reconnect or observer-owner death immediately invalidates readiness;
history cannot reconstruct an outstanding start. Keep direct-only/no-CodeMode,
exact MCP still-outstanding and descendant/background-effect predicates. The
observer must survive the complete writer-drain-to-HUP interval; a saved last
event or expiring lease cannot replace that live ownership. Durable history is
still useful for completed effects and final checkpoint reconciliation.

Smallest decision to the lead: either commission that bounded already-subscribed
observation/lifetime design, accepting explicit WAIT for turns without complete
coverage, or explicitly accept natural-idle waiting for those turns. The latter
narrows automatic-pause coverage and must not be reported as the original full
outcome. Guaranteed cooperative pause of arbitrary already-running uncovered
turns is not established by these interfaces; it would require revisiting a
native capability constraint or another separately proved mechanism. No native
upgrade/fork, settings rewrite, unsafe resume, MCP-ack-only proof or source change
is authorized by this assessment. Lead acceptance of a material revision must
precede implementation release.

If the lead selects continuous observation, the necessary bounded owners are
implementer0 for exact event/generation exposure in codex-web plus focused tests,
implementer2 for NativeAdapter/controller evidence and observer lifetime through
host writer drain, and implementer1 for the existing production-path VM assertions.
Keep generic Send and ConditionalSteer unchanged. First settle whether the current
portal's owned subscriptions can supply complete coverage and survive its stop
contract; do not build a general stream framework. Focused review/acceptance must
cover missed-start and preexisting parallel tools, reconnect/overflow, exact
identity, zero extra resume/load/settings RPCs, direct-only blocking, portal drain
continuity, and no HUP on proof loss. Only after committed changes and affected
review may the lead release exact-native/VM tests. No further native experiment,
prototype or application edit was performed in this capability assessment.

### LEAD-ACCEPTED / RELEASED: retained activity observer and finite read-only tail

The lead accepted this bounded material revision and released implementer0's
client package and implementer2's cohesive runtime package. It supersedes the
history-only pending proof. Implementer0 supplies the exact tap/freeze API early;
architect0 reconciles it with this contract before dependent runtime hooks compile
against it. Routine naming and types remain author-owned. Fixture edits wait for
stable backend fields and lifetime interfaces and a separate lead assignment.
Native/VM experiments remain held, deployment approval remains withdrawn and
integration is unapproved. Supported cooperative coverage is deliberately exact:
only a source turn observed continuously from its native turn/started boundary
through its current foreground maintenance call. Other turns use natural-idle
WAIT with progress/Cancel and no timeout-driven abort. They never acquire a
maintenance continuation obligation merely by finishing naturally.

#### Existing owner and the necessary lifetime change

Use only portal/internal/web/activity.go's existing ObserverOnly codex.Client,
created by startActivityMonitor for service-owned activity observation. It is
independent of browser tabs and already watches eligible retained roots/members.
Do not tap the interactive client, history pool, transient CLI clients or create
a new native connection. The activity observer's normal subscription/recovery
policy remains authoritative outside maintenance. A newly subscribed current
turn is uncovered; a future turn gains coverage only when its turn/started is
received on that already-owned connection. Maintenance never subscribes, resumes
or asks normal observation to attach in order to improve coverage.

Current source ownership proves why a lifetime change is necessary: activity.run
belongs to Server.operationWG and operationContext; on cancellation its per-thread
workers unsubscribe, it closes the observer/recorder and the group joins
(activity.go:209-231,293-310). Server.Close parks archive preparations, cancels
operations, joins coordination/operations/display/preparations/catalog
(server.go:701-724). servePortalHTTP cancels requests and drains HTTP, then serve
defers close interactive client/history/naming (main.go:394-500). Host
drain_portal_services systemctl-stops the entire unit (:2449-2470), whose
KillMode=mixed/TimeoutStopSec=150s would kill a retained observer tail. Therefore
the cooperative path must drain the application's writers WITHOUT first asking
systemd to stop that process. Ordinary shutdown/live-switch keeps its current
process-stop path and budgets.

Add one process-local maintenance coordinator to the existing serve composition,
with one private Unix control listener beside the portal socket, same private
runtime directory/UID. It is not another service, child process, native transport
or durable event log. At most one operation can retain that process's observer.
The listener and observer tail belong to serve's process lifetime, separate from
the HTTP/application operation context. Bind the listener to the exact workspace,
profile/package token, portal PID/start/boot/systemd InvocationID and source native
PID/start/socket epoch. Worker checks these against the registered unit; a pathname
or copied response is not identity. No browser route accesses the listener.

Before notices, the worker asks the already-running owner to retain its current
watch set for this operation. This adds no native watch or RPC. Pause the activity
reconciliation/subscription loops and join their current actions; freeze native
writes/reconnects on that same observer connection and preserve its existing watch
references. If it was disconnected, a subscribe was in flight across the freeze,
or its generation/epoch changed, do not recover coverage by reconnecting. The
normal implicit-resume callback must also honor the maintenance admission fence
for the interval between operation publication and this local freeze. Coverage
unavailable during that interval remains unavailable for the captured turn.

Once all covered actors wait and all uncovered actors have become natively idle,
the worker takes EX, validates the exact operation and calls drain-writers on each
retained portal owner. This cancels public HTTP requests, closes its listener,
parks archive preparations and joins every application writer using the existing
Close order. Stop activity polling and unsubscribe defers, but transfer its exact
existing observer/read-loop ownership to the serve-level tail before the ordinary
operation group joins. Close/flush the activity timing recorder and history pool
only after their readers finish; the retained observer uses neither thereafter.
Close the interactive client and naming resources normally. The drain reply is
positive only after these joins/close actions complete; it records the same owner
and connection generation. No pending application writer may hide in the tail.

The systemd portal unit remains active with the SAME MainPID/InvocationID; HTTP
is closed and its only remaining application activity is native frame consumption
and the private bounded control listener. No service stop timeout is running.
Native observer is permanently read-only for this tail: no resume, unsubscribe,
responses, history reads, retry worker or reconnect. After confirmed source native
exit, release-tail closes it and exits serve successfully; worker verifies the
unit/process stopped before candidate activation/ordinary portal start. No FD
transfer, process reparenting or second ownership service is required.

Cancel/readiness loss before HUP releases the operation's waits and tail without
native action, exits the drained portal process normally, and starts its source
portal through existing restoration. Do not reopen a closed Server object. Lost
observer coverage means the still-running source turn becomes natural-idle-only;
restart does not rebuild pending proof from disk. The accepted client freeze is
irreversible: after a successful freeze, even pre-drain cancellation closes the
frozen owner through ordinary portal shutdown and restores the source portal;
there is no unfreeze or replacement native attachment inside the retained owner.
If retain never froze the client, ordinary observation may continue once the
operation fence permits it. Worker loss retains the finite tail bound to the operation; explicit
recovery reconnects to that existing local owner or treats missing owner as lost
proof. Ordinary SIGTERM/unexpected HTTP failure still closes the tail and exits
without waiting for maintenance, so normal shutdown is not held indefinitely.

#### Minimal event boundary and volatile proof

A small public codex-web tap is required because Subscribe exposes only coalesced
wakeups. Add an opt-in read-loop observer on ClientOptions for the existing
activity client, plus one exact-generation freeze-writes operation for that
ObserverOnly client. It must not affect generic Send, ConditionalSteer, normal
Subscribe/reconnect policy or other clients. The tap receives immutable detached
frame metadata in read order before coalescing, including connection generation
and a monotonic local sequence, subscription-established/removed, disconnect,
closed and malformed/oversize frame invalidation. A generation starts uncovered.
Do not silently discard a decode error for this consumer just because existing
UI processing can ignore it. Relevant unknown effect events fail closed.

Keep callbacks synchronous, bounded and memory-only; no store/native/network I/O,
client recursion or user callbacks under client locks. The runtime reducer owns
one finite map per currently watched turn, with bounded item count/argument bytes,
not a queue/log of every event. Overflow poisons that turn's coverage. Keep exact
native thread/turn/item identity, effect type and started/completed state; retain
only necessary maintenance server/tool/operation nonce/ack arguments and existing
command-exit/effect predicates. Do not copy transcript text or arbitrary tool
payloads into the journal or public status. Retire completed turn maps normally;
an unaccounted prior-turn effect poisons successor coverage until proven resolved.

The freeze method verifies the expected connected generation and joins any
already-admitted observer writes under its existing writer serialization. It then
refuses all further application RPCs/Ensure/reconnect/resume/unsubscribe/answers
for that frozen client while leaving its original read loop running. A failed
freeze grants no lease. It must not wait while holding a callback/reducer/store
lock. This is connection-local lifecycle control, not a global admission bypass.

Concrete client interface, reconciled with implementer0:

```go
ClientOptions.ObserveEvent func(ObserverEvent)
ObserverEvent{Kind ObserverEventKind; Generation, Sequence uint64;
    ThreadID, Method string; RequestID, Params json.RawMessage; Reason string}
FreezeObserverWrites(ctx context.Context, expectedGeneration uint64) error
ObserverGeneration() (uint64, bool)
ErrObserverWritesFrozen
```

Kinds are connected, notification (including server requests), watch-established,
watch-removed, disconnected, closed and invalid. Sequence is monotonic across
generations. Detached frame metadata is bounded to 256KiB, excludes RPC result
bodies, and invalidates on non-text/oversize/decode loss. Normal consumers retain
their existing behavior. The same read loop emits watch-established from the
successful internal resume reply before waking Subscribe/restoration or reading
another frame; that event does not cover an already-running turn. Local final
watch retirement and thread/closed invalidate coverage even if frozen transport
refuses the unsubscribe RPC. Runtime must preserve retained watch references.

Freeze requires ObserverOnly plus the opt-in tap and the exact ready connected
generation. It rejects any pending observer RPC; the activity owner must first
quiesce/join its normal actions. It never connects to satisfy this check. The
generation accessor reports connection readiness, including a still-connected
frozen reader, not proof coverage. The tap remains serialized, synchronous and
bounded without a dispatcher; no client state mutex is held during callbacks,
and callback code cannot do I/O or call back into the client. These are opt-in
contracts; generic Send, private ConditionalSteer and other clients are unchanged.

Coverage requires an actually observed turn/started after the watch was
established, uninterrupted frame processing, and no prior unresolved effects.
Thread/closed, turn end/abort, subscription removal, malformed relevant data,
overflow, native/portal identity change, disconnect or owner death invalidate it.
Changing connection generation can never retain old coverage. Reconnect during
normal use may enable coverage only for subsequently observed new turn starts.
Neither timestamps nor "last event was recent" establishes coverage.

VerifyWait combines a fresh local snapshot with independent passive native and
host checks: captured source turn still active, exact same source process/socket,
unchanged retained identity/Stop, direct-only effective registration policy, one
inProgress mcpToolCall with exact server/tool/nonce/ack arguments, and that exact
host MCP invocation still blocked. Every other observed effect must be terminal;
retain existing passive descendants/background-command reconciliation. Completed
item history remains useful for past cleanup/checkpoints but supplies no missing
pending event. Native foreground/direct-only invariants and the MCP bounded-call
lease remain required; a pending nested CodeMode call never qualifies.

#### READY amendment: exact terminal search/sleep membership

Status: lead-accepted and source-released. The lead read and accepted this full
amendment and released owner2's single source/tests/docs package in assignment
`6ba0af7b-1c9d-4a4c-a754-ebfe80c9fcf1`. Affected general/risk review follows
committed quick checks. Native/VM execution remains held, deployment approval
withdrawn and integration unapproved.

Reviewer0's Important finding at runtime1acfb443/clientb7940de0 is confirmed:
VerifyWait calls verifyDescendants before reading observation, and both its
parent-history pass and verifyCurrentCleanup reject statusless webSearch/sleep
in the still-active source turn. Aggregate Covered/WaitReady cannot exempt those
rows. The existing live reducer observes their start/completion boundaries but
currently retains no completed payload identity. Owner2 owns this bounded
correction and integrated regressions; no client or fixture API change is needed.
This additive private proof contract belongs in the affected general/risk review
delta after the correction is committed and quick checks pass.

Add only `TerminalStatuslessDigests []string` (JSON
`terminalStatuslessDigests,omitempty`) to the existing ObservationSnapshot.
Each entry is a lowercase 64-character SHA-256 digest of one completed webSearch
or sleep item, scoped to the exact thread and source turn. Use one shared private
helper for event production and history comparison. Its input is the JSON array
`["maintenance-terminal-statusless-v1", threadID, turnID, completedItem]`, where
completedItem includes the complete native object, including type, id and all
payload fields. Decode the object with encoding/json and UseNumber, then marshal
the array with encoding/json: recursively sorted object keys, array order
preserved, no float conversion, no field dropping or case/number normalization.
Missing and null remain distinct. Whitespace/object-key order are immaterial;
different payloads or numeric spellings can conservatively refuse. Require one
valid object, exact nonempty thread/turn/type/id and the existing stock
search/sleep shape checks, including rejection of an invented status. Bound
transient item encoding by the existing 256KiB observation limit. No raw query,
results or transcript are retained/exported with the digest, and no separate
canonicalization framework is needed.

Only a genuine matching item/completed after an observed item/started in that
continuously covered current turn may create a digest. Existing duplicate/reused
item ID, unmatched completion, type/turn mismatch and malformed-event poisoning
still apply. A start-shaped history row or late-attached completion cannot create
membership. Keep the digest on the existing observedItem entry; do not introduce
an event log or a second effect authority. The 2048-item map bound remains. Limit
terminal statusless entries to 512 per current turn; exceeding it poisons coverage
with the existing overflow refusal rather than evicting/truncating evidence.
Snapshots copy a sorted unique array only while live coverage is valid. Turn
replacement, disconnect (including typed normal-close), gap, poison, watch/owner
loss or generation change supplies no usable membership. A new ordinary turn
still follows the existing coverage/prior-effect rules.

The private snapshot consumer validates the cap, lowercase hex shape and unique
sorted order; malformed input refuses proof. The owner must keep the complete
encoded response, including its envelope/newline, within the existing 64KiB
limit. If it cannot, return a bounded refusal without proof, never a truncated
array or success. 512 digests consume about34KiB, leaving ordinary owner/native
identity room. This is the existing snapshot action and same-UID/exact-owner
transport, not a selector, new RPC, public capability or persistent field.

VerifyWait obtains and validates its initial fresh live snapshot BEFORE the first
verifyDescendants call. Preserve all exact owner/native binding, generation,
source-turn, pending MCP item/server/tool/nonce/ack, current identity and policy
checks. Pass this immutable digest set to BOTH parent-history cleanup passes in
verifyDescendants and to verifyCurrentCleanup. Only a row in p.Thread's exact
p.SourceTurn, of type webSearch/sleep and passing shape validation, may use an
exact matching digest instead of a completed-containing-turn proof. A matching
ID/kind alone, empty projection or global WaitReady is never enough. Earlier
turns and descendant threads retain the positively completed containing-turn
rule; descendants cannot borrow parent evidence. All other effect, command exit,
background-command and complete child/lifecycle/loaded-state checks remain.
Reject duplicate current statusless identities within a history enumeration;
changed payload under the same identity cannot match the digest.

After both descendant passes, current cleanup and the existing repeated native
turn/identity checks, obtain the final fresh live snapshot. Require the same
owner/native tuple, generation and pending tool identity, Covered/WaitReady,
nondecreasing sequence, and exactly the same sorted digest set. A changed set or
any invalidation refuses this proof attempt; retry starts with new live evidence.
Every Renew/revalidation follows this ordering, including the final pre-HUP
check. No journal, lease or earlier snapshot can substitute. VerifyFinished and
the accepted typed-close/destination-final-flush path retain their independent
completed-turn/item/result/cleanup proof; these digests grant no post-close
checkpoint, lease, continuation or resume obligation.

Implementation is one owner2 package: observation.go/native.go/native_effects.go,
bounded owner.go response handling if needed, focused existing/new maintenance
tests and the owning workspace-updates explanation. No application edit is
assigned to architect0; no client/pin/VM dependency or new parallel package.
Quick evidence must exercise actual Controller.Renew + NativeAdapter + reducer
for both stock statusless types through BOTH cleanup paths; verify a lease only
for exact observed completion. Negatives include unobserved/pending/reused IDs,
changed payload/type/thread/turn, malformed shapes, final membership loss/change,
owner/generation/sequence loss, overflow and response bounds, plus unresolved
background/descendant effects. Check reordered object keys and lossless numeric
handling, and retain the existing independent VerifyFinished regressions. These
are source/unit checks, not real-native acceptance. The previously required
exact-native and VM acceptance remains held until lead release after review.

Missing projection on an older producer is an empty set, not permission; old
strict readers may refuse the additive field. Both outcomes fail closed without
new schema migration, durable proof, rollback authority or native/settings
change. Natural-idle WAIT/Cancel remains the fallback. Deployment approval is
withdrawn and integration unapproved; this READY design authorizes neither.

#### READY source mechanism: native terminal-sleep wire acceptance

Status: lead-accepted and source-released in assignment
`914409fc-c6c5-4ef3-9774-787bd014f0d2`. Owner0 owns the existing fixture edit,
source checks, commit, pure owning-fixture fold and preflight refresh. Native/VM
execution remains held until the committed fixture's affected-review disposition.

The lead reports no findings in the affected projection review at runtimee2a.
Its remaining acceptance gap is real: the five native cases do not generate a
completed statusless item before the pending maintenance call, so they cannot
prove full-item event/history digest equivalence. This mechanism is source-backed
and released for the assigned fixture edit; no native execution is released.

The unchanged fixture cannot offer sleep under stock defaults: its synthetic
ModelInfo has experimental_supported_tools=[], current_time_reminder is absent,
and sleep selection defaults to ModelDriven. Exact rust-v0.164.0 source:
features/src/lib.rs:1097-1102 defaults the stable SleepTool gate on, :1987-1992
defaults CurrentTimeReminder off; features/src/feature_configs.rs:473-481 defaults
SleepToolMode to ModelDriven; core/src/tools/spec_plan.rs:1365-1390 registers
SleepHandler when that gate is enabled and the model advertises "clock" (or the
explicit reminder policy selects it). Do not emit an undeclared call or force
features.sleep_tool/AlwaysOn/current_time_reminder to manufacture availability.

Smallest prerequisite: in ONLY the existing positive code_mode/strict=absent
case (otherEffect=false), set the disposable model catalog's already-used
experimental_supported_tools field to ["clock"]. Keep five cases and leave the
other four catalogs unchanged. This is a declared synthetic-model capability
input, not evidence that the previous empty-capability model offered sleep or
a change to any shipped model/settings. It also naturally offers curr_time,
which the fixture need not call. The lead accepted this one-case fixture-only
input in the assignment above. Its actual wire behavior remains unproved until
execution; product, native and operator settings remain unchanged.

Exact tool and lifecycle are defined in core/src/tools/handlers/sleep.rs:
:26-62 names namespace "clock", function "sleep", object arguments with required
numeric duration_ms and additionalProperties=false; :74-75 marks DirectModelOnly.
:95-106 accepts integer durations 1..43200000ms and binds SleepItem.id to call_id.
:107 emits the native start; :119-135 awaits the clock/input wake and emits the
native completion before returning its tool output (:149-158). Use duration_ms=1
and require the matching call's successful "Sleep completed." output before
emitting maintenance. This finite native effect is the subject of the test, not
a timing delay used as readiness evidence. No host sleep or elapsed-time proof.
core/src/current_time.rs:28-54 selects the local system timer without a reminder
config; no external clock callback is needed. ext/items/src/sleep.rs:6-14 emits
the statusless id/durationMs shape. The upstream app-server sleep test at
app-server/tests/suite/v2/sleep.rs:178-190,289-310 demonstrates the actual namespaced
Responses call and matching native start/completion notification shapes.
Paginated history uses that completed canonical item through
app-server-protocol/src/protocol/thread_history_projection.rs:78-84. These source
facts motivate the experiment; they do not establish packaged wire equality.

Extend the existing Responses driver in maintenance_native_integration_test.go,
without an additional case or helper framework. Preserve ordinary watch/turn
coverage and owner retain before releasing the initial direct-probe reply. On
that actual request, validate an offered namespace clock containing function sleep
with object parameters, required duration_ms of type number, and no additional
properties; missing/different declaration is a capability failure, never a skip
or forced configuration fallback. Emit a genuine function_call with namespace
clock, name sleep, a distinct call_id and arguments {"duration_ms":1}. On the
next request, match that call_id's actual function_call_output; only its successful
completion advances to the existing direct maintenance call. Preserve the final
finish-for-maintenance result check and all original positive drain assertions.

Before accepting readiness or sending HUP, require passive thread/items/list to
contain exactly one matching sleep row in the still-inProgress captured source
turn, with the emitted call_id, durationMs=1 and no status. Do not construct or
inject that row. Require the actual private owner snapshot to remain Covered and
WaitReady in the retained generation and contain exactly one terminal statusless
digest. With that real history row now present, call actual Controller.Renew and
require ready plus the exact persisted MCP item/lease; its production NativeAdapter
must pass both cleanup paths and final snapshot reproof. This jointly exercises
real event-created membership and history digest comparison without exporting the
private hash helper or adding a second hash implementation. Retain the digest
array across the existing post-writer-drain snapshot/pre-HUP revalidation. A real
payload mismatch, missing completion or projection must refuse and fail this
acceptance case; never drop fields or waive a refusal to make it pass.

Owner0's only edit boundary is the existing tagged fixture, then its ordinary
format/compile-only checks and commit for lead inspection/review disposition.
No production API, observer event injection, maintenance Subscribe, external web
search, feature override, native version/pin change or VM scenario is needed.
This closes the shared digest path with real native sleep only; native webSearch
wire equivalence remains separately unexecuted and must not be claimed. Until the
revised case actually passes, current-terminal wire acceptance remains pending.
Native/VM runs remain held; deployment withdrawn and integration unapproved.

#### f737 uncovered-idle failure: source diagnosis and missing evidence

Status: missing-evidence disposition lead-accepted; ONE diagnostic released to
owner0 under assignment `2f289149-8088-4ae3-879e-2498b7d84be5`. Scope is temporary
instrumentation in the existing fixture, compile and the anchored first case
described below, with production/native unchanged and initial VerifyIdle order
preserved. Retain the diagnostic patch/hash, then remove only instrumentation
to restore exact cleanf737; no diagnostic commit or acceptance claim. The trace
is now received and assessed in the disposition below; the diagnostic release
is consumed and authorizes no rerun.
No speculative implementation brief or other native/VM execution is released.
Deployment remains withdrawn and integration unapproved.

Read-only diagnosis against exact runtime
f7372e3f3bea6f8172f9369c866df1e49a56b680/tree65d0de4b9fedca59cfd2d5021b7a8c9ba2aceb07,
clientb794 and native16f481/SHA256d2af. The saved receipt prefix is
/tmp/workspace-maintenance-native-five-f7372e3f-84a4cc7e0f96. Actual exit1,
373.016903s total/Go363.340s; all four non-strict leaves fail at about90.3s,
strict refusal passes. The exact assertion at fixture:937 tests VerifyIdle's
err==nil. It does not report a native error string, response status, or time of
return. The reconciliation proves owned processes/groups/roots/sockets absent;
no current-turn sleep/digest/lease/drain acceptance was reached.

Settled source chain:

- Fixture:917-937 starts an unregistered native thread/turn, captures source
  process/socket identity and confirms the portal has no watch, then immediately
  calls VerifyIdle. It never establishes that the uncovered Responses handler
  entered its blocking branch before that call. The handler at :423-428 waits
  for uncoveredRelease or the shared90s context; normal release is only after
  the expected refusal (:945). No additional observer may be attached to repair
  that absence of diagnostic evidence.
- NativeAdapter.VerifyIdle (native.go:47-70) accepts only the exact ID/cwd with
  metadata status idle/notLoaded, clears its local SourceTurn, scans descendant
  and completed item cleanup, and rechecks process identity. It does not repeat
  parent metadata/latest-turn proof after that scan. A successful empty parent
  item page is not proof that no new source turn was admitted. Its fixture
  Identity callback checks the real source tuple but does not check ctx.Err().
- The actual client Request path (client.go:1107-1132,1238-1260) sends the given
  RPC and decodes its response; it does not map an RPC error to idle. The writer
  checks cancellation before sending; the response-vs-context select can still
  choose a successful response when both are ready. There is no cache or
  automatic Subscribe in this passive Request path. Therefore log the actual
  response and context state, not an inferred error or an assumed cancellation.
- Exact upstream rust-v0.164.0 turn_processor.rs:661-735 waits for Core's
  start-or-steer routing decision and returns a constructed inProgress response.
  core/session/mod.rs:1108-1139 explicitly waits only for that routing decision;
  session/turn_input.rs:444-450 returns Started after spawn_task. tasks/mod.rs:
  385-439 spawns the task and records its handle; RegularTask emits TurnStarted
  when that spawned task runs (tasks/regular.rs:48-52). Thus RPC acknowledgement
  is not an awaited barrier for that event or the provider's blocking branch.
- Native metadata read remains passive: thread_processor.rs:2996-3018,
  3022-3109 builds a stored/live view without resuming/loading a thread. It
  samples loaded_thread.agent_status()==Running plus ThreadWatchManager state.
  core/session/mod.rs:2743-2747 updates agent status from delivered events;
  app-server/thread_status.rs:147-153 updates the listener's running flag, while
  :290-303 promotes idle/notLoaded to active only when Running is already known.
  thread_lifecycle.rs:1074-1087 applies that result. This establishes a possible
  start-ack/pre-event window; it does not prove that the failed call hit it.
- Full leaf duration includes deferred cleanup. In the exact tested source,
  provider.Close already has cancel first (:518), so the earlier provider-close
  hypothesis is ruled out. However maintenanceNativeRun first runs its own
  native SIGTERM plus blocking command.Wait cleanup (:827-836), before returning
  to that outer cancellation. Its duration is unlogged. Neither an immediate
  false idle result nor a90s blocked proof is established by total duration.

Disposition: the existing receipts cannot distinguish pre-event metadata,
metadata/history changes during cleanup scans, provider/context expiry before
the return, or time spent after the assertion in teardown. A real causal source
window and missing final parent reproof are identified, but a fixture-only order
fix is NOT released and a production defect is not dismissed. Do not add a wait
for active, sleep/retry, relaxed idle rule or context-success exception to turn
this run green. A later active provider-bound idle success would be a production
proof/capability issue, regardless of fixture timing.

Lead-released ONE diagnostic: owner0 edits only the existing
tagged fixture, running solely
^TestNativeWorkspaceMaintenanceDirectWait$/^code_mode$/^strict=absent$ against the
same native and unchanged production code. Preserve the FIRST VerifyIdle call's
existing order and result; instrumentation must not gate it on provider entry.
Record monotonic offsets and ctx.Err()/remaining deadline at startTurn begin/end
(with returned turn), uncovered provider entry/wait/return reason, VerifyIdle
begin/end, and each actual passive Request begin/end. A fixture-local Requester
wrapper may capture the real bounded JSON response then decode it into the same
caller result; retain request thread/turn/cursor, response ID/cwd/status and
history/loaded IDs needed to explain this proof, plus exact native PID/start/
socket epoch. Do not print unrelated prompts/config or fabricate payloads.

Before asserting or tearing down, save that first result and context state. If
the context is still live, take ONE diagnostic passive metadata/latest-turn/
loaded-list sample (no poll/retry), record provider entered/released flags on
both sides, and keep it separate from the first proof result. Then intentionally
release the owned provider barrier and observe its normal completion for cleanup;
do not issue the maintenance direct-probe, notice, HUP, queue/goal mutation or
continuation. Log the existing cleanup entry/native-wait/outer-cancel/exit times
so a slow cleanup cannot masquerade as proof latency. Do not claim diagnostic
completion as feature acceptance. Preserve the failed assertion/result even if
the later sample is active or terminal. If the deadline expires, record it and
use existing failure cleanup without a new background-context proof.

That one trace decides the narrow follow-up package. If the active premise was
never established, owner0 may need an explicit genuine provider-entry fixture
barrier, but only after lead disposition of the demonstrated production idle
sampling window. If real active state is accepted, owner2 owns native.go and
focused VerifyIdle regressions for active/current-turn/metadata-transition/
cancelled-context refusal and existing cold/terminal positives; any new proof
contract returns to the lead before source edits. No client API, native upgrade,
general observer framework or VM change is proposed. No diagnostic, application
edit or test was executed by architect0. Native/VM remain held until a specific
lead release; deployment withdrawn and integration unapproved.

#### Diagnostic result and proposed bounded idle-proof correction

Status: diagnosis settled; the lead accepted and source-released ONLY the bounded
known-captured VerifyIdle correction to owner2 in assignment
`8576e703-125a-4eaf-be04-58fbf01f3550`. Complete exclusion of unobserved native
admission remains OPEN and NOT PROVEN by these read surfaces. Do not describe
the correction or a provider-entry fixture barrier as closing that separate
capability gap. Full acceptance, HUP and native/VM execution remain held. The
separate service-level capability assessment below grants no source release.

The actual diagnostic log is
/tmp/workspace-maintenance-uncovered-idle-diagnostic-14dcae9ba219.log,
SHA256128c873b7dc0357488f1592212421e1b31ac758bbe9a7785e83b68c5baa20c64.
The retained patch/source record is uncovered-idle-diagnostic.patch and
uncovered-idle-diagnostic-source.json. Baseline f737/tree65d was restored clean;
fixture SHA256d2ffeafee77bb56b8ddaa937061dd442a941bb9d7571e522e8dfa8c741a2832c
matches the tested baseline. The deliberate diagnostic exit1 is not acceptance.
Owned process/start/group/root/socket effects were reconciled absent.

Observed order, seconds from case start: turn/start returned1.549234;
VerifyIdle began1.549879; its real thread/read returned idle1.559620; loaded-list
included the source and history/descendant scans contained no entries; VerifyIdle
returned nil1.576922, with88.42s remaining and providerEntered=false. Separate
passive metadata returned active1.583722 and latest captured turn inProgress
1.589059, still before provider entry. Barrier release1.590845 preceded provider
entry1.705709/normal return1.705927; source completed1.765868. Subsequent native
cleanup took about52.7ms. This proves the acknowledged-task/pre-event idle view
was accepted with a live context. It does not prove nil while provider-bound,
nor measure the original batch's90s cleanup. The projected empty rows encoded
as null in the log do not prove raw native data:null; the unchanged full-response
decoder accepted the original response. No timeout/error swallowing caused this
observed nil result.

Owner2 runtime unit, preserving VerifyIdle's public signature and journals:

1. Reject ctx.Err() on entry, after the proof reads/identity callbacks and just
   before successful return. Cancellation and an unavailable/malformed response
   never become an idle result. Keep exact source process/socket, thread ID/cwd,
   launch/admission and existing host policy requirements; no new native call
   that attaches, resumes, loads or mutates a thread.
2. Retain immutable captured SourceTurn throughout proof. Obtain a bounded
   parent observation: passive metadata plus latest thread/turns/list
   (descending, limit1, itemsView=notLoaded) and loaded membership from the
   existing complete inventory. Require idle/notLoaded metadata and consistent
   loaded membership. An inProgress latest turn, active metadata, disagreement,
   missing/malformed page or uncertain state refuses. If SourceTurn is nonempty,
   require that exact turn's positive terminal record; use the existing bounded
   turn enumeration when a terminal successor is latest. Missing captured turn
   or empty history is WAIT, never evidence that the admitted turn finished.
3. Completed and failed are native terminal variants not synthesized by the
   inspected status normalizer. Interrupted is eligible ONLY with a real positive
   completedAt from that containing captured/latest turn; absent/null completedAt
   must refuse. The source normalizer at thread_processor.rs:6246-6259 changes
   inProgress to interrupted without adding a completion timestamp. Canonical
   TurnComplete/TurnAborted projection supplies its recorded terminal timestamp
   (thread_history_projection.rs:35-75). This is provenance, not a wall-clock age
   test. Unknown statuses refuse. A genuine failed/interrupted turn still needs
   all ordinary effect/child/background cleanup and supplies no continuation.
4. No captured turn plus positively notLoaded/absent-from-loaded state may retain
   existing passive cold-history/no-turn handling. Loaded empty history is
   uncertain and must WAIT; do not start a turn or unload the root to improve
   proof. Loaded completed history can establish the observed terminal record,
   but cannot by itself prove absence of a newer unpublished admission (below).
   Cold queued/paused-goal work stays unchanged and unloaded. No blanket failure
   of old cold histories merely because the current operation has no SourceTurn.
5. Run existing full parent/descendant/effect cleanup between initial and final
   parent observations. Preserve the captured tuple separately when passing an
   empty SourceTurn into the cleanup helper, so idle cleanup does not inherit
   VerifyWait's current-pending-item exception. Repeat metadata/latest/captured
   terminal and loaded-state corroboration after cleanup and native identity;
   require the same terminal identities/status/evidence and no loaded-set change,
   then final exact identity/context. Any transition refuses this attempt.
   Keep pagination/duplicate/cursor limits and independent command exit/child
   checks. No delay, successful-retry fallback or atomically-idle claim.

Host integration remains part of owner2's same bounded package, not a new gate
framework. All natural-idle participant decisions and final pre-HUP corroboration
must call the strengthened predicate without losing the captured SourceTurn.
Existing RequireThreadIdle checks latest turns, prompts, queue and submission
attempts before the adapter; it is not enough to overwrite captured evidence.
Inventory must not treat a missing/latest-unknown turn or an unknown loaded
thread as proof of no admitted writer. Existing WAIT/blocker responses cover
uncertainty; do not suppress a participant or clear its obligation based on the
pre-event idle view. Cancellation remains available while before intent; existing
post-intent uncertainty is recovery-owned and never permits another HUP.

What the correction does NOT establish: paginated turns/list reads ThreadStore
then applies event-derived status normalization (:3396-3464); it has no atomic
pending-admission/current-task overlay. A previously completed latest turn can
coexist briefly with a newly admitted task whose start event is unpublished,
just as an empty page did in the diagnostic. Two matching samples cannot exclude
that window or certify a submitted task absent. The real host path does add
operation admission fencing, EX, joined portal writers, terminal quiescence and
final inventory before HUP (workspace-maintenance.rb:260-289;
maintenance_cutover.go:31-70). Those exclude subsequent managed writer calls;
they do not themselves wait for already-admitted native tasks to publish, stop
native queue/goal scheduling, or make passive history atomic. RequireThreadIdle's
queue-empty/terminal sample likewise cannot prove a queue item was not already
consumed into such a task. No such barrier was established by this diagnosis.

Honest supported boundary: exact captured unfinished turns must WAIT until their
positive terminal evidence and final cleanup agree, or use the existing covered
foreground MCP proof. Uncovered turns receive no notice/lease/resume obligation.
Cold absent roots remain passive; compatible updates not requiring native restart
retain their existing path. A still-running service with uncertain newly admitted
work, including unknown/loaded-empty roots or a possible unpublished successor,
must WAIT before HUP rather than infer safety from samples. Lost/uncertain proof
after intent remains recovery-required. The initial natural-idle bootstrap is
still required by the product contract, but this read-only correction does NOT
prove its general loaded-idle exclusion against native-internal unseen admission.
Do not silently substitute a stopped-service-only bootstrap, permanent loss of
automatic updates, or graceful HUP of possibly unparked work. The smallest open
decision is whether existing service-level admission evidence can establish that
boundary, or the supported launch/update contract needs an explicit limitation;
there is no approved limitation or native-fork/protocol solution here. This is a
specific boundary of the inspected metadata/turn/history guards, not a claim
that all uninspected stock APIs are incapable. Full safety acceptance stays held.

Owner0 fixture unit depends on the lead's proof disposition and owner2's committed
correction. Preserve the diagnostic evidence; separately synchronize the existing
uncovered-negative scenario on genuine entry into its fixture Responses handler,
held until the assertion completes. This proves the intended established active
premise without maintenance subscription or a sleep. The first pre-event failure
must also remain represented in owner2's deterministic regression: exact captured
turn missing despite idle metadata, followed by publication, cannot grant idle.
Keep a one-shot release for ordinary/failure cleanup before waiting for the owned
native process, so assertion failure cannot strand the fixture barrier; no force
or timeout-as-success. Retain the same five cases and source-only compile boundary.

Files/dependencies: owner2 owns native.go/native_effects.go and focused maintenance
tests, minimal maintenance_control.go/cutover consumer changes if required, and
owning docs; owner0 owns only maintenance_native_integration_test.go after that
contract is accepted. No new state schema/client API/pin or VM scenario. Unit
criteria: missing captured turn; idle+inProgress; normalized interrupted without
completedAt; real completed/failed/interrupted terminal variants with cleanup;
idle-to-active or successor changes during cleanup; context cancellation; loaded
empty/unknown refusal; cold/no-turn and genuine completed positives; no mutation
or implicit load. Include actual host callers/final pre-HUP use. Committed quick
checks precede affected independent material review; only then may the lead
release a focused native rerun. Architect performed source/receipt reads and
design edits only. Deployment withdrawn; integration unapproved.

#### Service-level admission capability disposition after the idle diagnostic

Status: read-only assessment complete; residual OPEN, no implementation-ready
passive exclusion contract found in the inspected stock0.164 interfaces. The
accepted owner2 correction above remains independently released under
`8576e703-125a-4eaf-be04-58fbf01f3550`. This disposition releases no source package,
fixture change, HUP or experiment. Initial natural-idle bootstrap remains a
required, unproved outcome; it has not been replaced by stopped-only bootstrap.

Scope is the exact upstream `rust-v0.164.0` App Server request registry, its
diagnostics and internal admission/shutdown paths, Core task registration,
queue/goal idle dispatch, and the actual managed writer cutover. Source was read
over HTTPS, without checking out, compiling or running native code. These source
facts supplement the actual selected-binary diagnostic above; they are not a new
wire observation or proof for uninspected modes/versions.

| Inspected interface | What it actually establishes | Remaining limit |
| --- | --- | --- |
| `thread/read`, `thread/loaded/list`, `thread/turns/list`, `thread/items/list` | Metadata, registry membership and stored/event-projected history | No pending-admission overlay or admission reservation; the demonstrated pre-event window remains possible. |
| `thread/queue/list`, `thread/goal/get`, `thread/backgroundTerminals/list` | Queue records, saved goal state and background-command state respectively | They do not enumerate all preparing/running turn submissions or fence their creation. Empty queue is not absence of an already-consumed submission. |
| Experimental `server/diagnostics` with `{}` | Process ID/memory and registered name/value gauges | No thread/turn identities, closed-admission state, coherent task-registry transaction or quiescence token. |
| Core `ThreadManager`/local agent-tree shutdown handles | In-process membership, shutdown fencing and completion handles | Rust internal APIs, not a callable passive App Server task-registry service. Shutdown/eviction mutates runtime state and is outside this proof route. |
| Managed-daemon probe/control | Version probe through initialize; separate termination mechanism | No passive task/admission snapshot in the inspected client/control implementation; changing daemon mode is not proposed. |

The complete callable method list in
[protocol/common.rs](https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server-protocol/src/protocol/common.rs)
was inspected, including `server/diagnostics` at508, queue/goal methods628-674,
background terminals763-775 and thread reads866-895. It exposes no
admission-close/read, quiesce, pending-turn-submission or exact active-task-list
method. Generic `process/*` controls operate spawned processes, not this registry.
This is a conclusion about that registry and the inspected daemon control path,
not every imaginable Codex interface.

Diagnostics are real additional visibility, but not the missing barrier.
`protocol/v2/diagnostics.rs:9-36` defines only process measurements and gauges;
`request_processors/diagnostics.rs:5-22` directly returns the library snapshot.
`diagnostics/src/lib.rs:25-53,89-105` registers gauges lazily and samples separate
atomic values; holding its registry mutex does not lock task admission.
`core/src/tasks/mod.rs:74,423-439` increments `core.turns.active` when constructing
the RunningTask, before `spawn_task` returns. Thus a still-running acknowledged
task can be counted before its public turn-start event: diagnostics are not
dismissed as merely the same lagging metadata. However, earlier preparation and
an automatic-start reservation precede that guard (`session/turn_input.rs:495-558`),
and another start can occur after any read. The count has no captured identity.
`app.requests.queued` tracks serialized requests, not all Core scheduling
(`request_serialization.rs:22,199-203`); the diagnostics test explicitly counts
the diagnostics request itself among `app.requests.in_flight`. Neither zero,
missing gauges nor several matching samples establish exclusion. No diagnostics
RPC is added to production by this assessment.

There IS a native admission fence, but it is internal and coupled to drain.
[turn_admission.rs:34-81](https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server/src/turn_admission.rs#L34)
holds the same mutex for `admit` and `begin_drain`, retains active permits, and
exports `subscribe_active` only inside the crate. `message_processor.rs:1006-1050`
uses those permits for client runtime/start requests and rechecks queued starts.
Core explicit/automatic starts also obtain the extension admission permit
(`session/turn_input.rs:394-450,495-514`); the documented delegated-parent
exceptions mean it is not simply a universal freeze of every action. The
connection RPC gate is per connection (`connection_rpc_gate.rs:32-60`), not a
service-wide passive barrier. `ThreadManager::request_agent_tree_shutdown`
fences/signals a local tree and explicitly leaves top-level load/resume
serialization to the caller (`thread_manager/shutdown.rs:152-169`). It cannot be
borrowed as a read-only proof or called through the current protocol.

The inspected entry to `TurnAdmission::begin_drain` is native shutdown handling:
SIGHUP selects GracefulOnly (`app-server/src/lib.rs:226-237,263-283`). The drain
loop watches active admissions and running-turn count (:1084-1092); it does not
export their fence to an external reader. Closing it by sending HUP first would
move the operation's irreversible boundary before the currently required proof.
That is a material contract change, not an idle predicate repair. The existence
of that gate alone does not prove the native drain's publication/finish ordering
for the demonstrated pre-event race, nor authorize HUP on possibly unparked work.

The external exclusion does not close this internal boundary. Actual
`workspace-maintenance.rb:260-289` holds EX, joins portal writers and quiesces
terminal clients before the final inventory/proof in `maintenance_cutover.go`.
This prevents later managed writer calls, but does not acquire TurnAdmission or
join all native-start preparations. Native queue dispatch calls
`start_turn_if_idle` and removes the record after Started
(`ext/queue/src/service.rs:405-448`); its watcher and thread-idle contributor are
native-owned. Goal idle handling calls `continue_if_idle`, which reads the active
goal and submits another turn (`ext/goal/src/extension.rs:180-201`,
`runtime.rs:436-502`). Neither path takes the workspace EX lock. Sampling saved
goal/queue state cannot turn EX into a native scheduling fence. No scheduler,
goal or queue rewrite is permitted to manufacture one.

Disposition and smallest decision: with the present stock/passive/pre-HUP-proof
constraints, general loaded-idle service cutover is NOT READY. The safer captured
predicate can reject a known unfinished turn; it cannot certify that a completed
latest turn has no unpublished successor. Continuous coverage of an exact parked
MCP actor likewise does not certify unrelated loaded-idle actors in that service.
Cold absent roots remain untouched, and compatible updates needing no native
restart retain their existing path. Uncertain running-service exclusion must
remain WAIT before intent, or recovery-required after intent, with no inferred
lease/HUP/continuation. This is a retained capability blocker, not successful
delivery of the original automatic update outcome.

The lead must choose whether to retain that blocker pending a suitable native
capability, or separately consider a change that uses native graceful drain as
the admission boundary before complete idle proof. The latter would require its
own source-backed safety argument and explicit acceptance of changed Cancel/
point-of-no-return semantics; it is not accepted or recommended as already safe
here. If both the present ordering and stock interface constraints are fixed,
there is no source-backed implementation solution from these inspected routes.
Do not silently drop natural-idle bootstrap, invent a task-registry service,
extend the protocol/fork native, force signals, or call a sampled counter a gate.

Verification implications: owner2's released deterministic captured-turn tests
and affected review remain useful and bounded. Owner0's provider-entry barrier
still depends on owner2's committed correction and lead disposition; it proves
the fixture's active premise only. No repeat of the five native cases can prove
the missing service exclusion. Any later accepted admission-order change needs
focused evidence for a task admitted before its event, an unpublished successor
after a completed turn, and native queue/goal starts across the actual fence,
with preserved work and no force or early activation. That would need affected
independent review before a separately released native/VM run. No extra owner
assignment or test was made by architect0. Deployment approval remains withdrawn,
integration unapproved, and the session remains open.

#### Evaluation of HUP as an earlier native admission boundary

Status: candidate REJECTED for the required lossless/unforced contract on the
inspected stock0.164 path. Design-only evaluation was authorized; no ordering
change, source release or execution was authorized or performed. The source
permits an admission-to-running-count handoff gap followed by explicit task
interruption. The prior diagnostic observed the pre-event state, but did not
send HUP; the destructive interleaving below is a source finding, not a newly
executed native failure. Keep the capability blocker OPEN/NOT READY.

The relevant launch is `workspace-host run-codex` at libexec/workspace-host:1757:
`app-server --listen unix://...`, without `--managed-daemon`. Stock
cli/src/main.rs:612-614,1302-1305 passes that explicit flag into runtime options;
the default is false (app-server/src/lib.rs:493-502). Consequently the selected
path has no managed-daemon shutdown snapshot barrier (`snapshot_finished` starts
true at:1080). Changing launch mode or relying on another mode's recovery file
would not be a repair of this contract.

The decisive source chain, relative to codex-rs at `rust-v0.164.0`:

1. `app-server/src/turn_admission.rs:35-81` atomically closes new admission under
   the admit mutex. Client request permits are acquired before serialization and
   kept through handler return (`message_processor.rs:1006-1071`). A queued
   start is rechecked at:1048 and can be refused before it starts. Core ordinary
   starts take an additional local permit; automatic starts take it before
   reserving active_turn/preparing settings (`session/turn_input.rs:406-450,
   495-558,622-628`). Thus preparation after those guards is counted, but the
   permit is not retained for the resulting task's complete lifetime.
2. Core starts a separate Tokio task and registers RunningTask before returning
   Started (`core/src/tasks/mod.rs:385-439`). The regular task itself emits
   TurnStarted when it runs (`tasks/regular.rs:48-52`). Core replies with the
   submission result at `session/handlers.rs:566-577`; App Server can publish the
   start response and return the handler (`turn_processor.rs:661-735`,
   `message_processor.rs:1932-1943`). There is no listener-acknowledged transfer
   of the admission permit to shutdown's running count in this chain.
3. Shutdown's count comes from ThreadWatchManager, not RunningTask or
   `core.turns.active` (`thread_processor.rs:3823-3825`). Its running bit is set
   when the asynchronous listener handles TurnStarted
   (`thread_lifecycle.rs:343-388`, `bespoke_event_handling.rs:159-188`,
   `thread_status.rs:147-153`). A legal schedule therefore has a registered,
   acknowledged unfinished task, both submission permits dropped, and no
   processed TurnStarted yet. The observed idle-after-start diagnostic is
   consistent with this state. An automatic successor can have the same handoff.
4. First HUP closes admission and marks shutdown requested. The loop reads
   active_admissions then running_turn_count and chooses Finish when both are
   zero (`app-server/src/lib.rs:263-306,1084-1112`). Reading them in that order
   protects only a correctly synchronized handoff; it does not create the
   missing listener acknowledgment. On the non-managed path Finish cancels
   transport, disconnects clients and leaves the loop. Later start publication
   does not make it re-enter the drain decision.
5. Non-forced cleanup then calls shutdown_threads (:1364-1373), which invokes
   `shutdown_all_threads_bounded(10s)` (`thread_processor.rs:1339-1349`). That
   submits Op::Shutdown to each thread (`core/src/thread_manager.rs:1466-1483`,
   `session/mod.rs:1169-1177`). The handler explicitly calls
   `abort_all_tasks(Interrupted)` and terminates unified-exec processes
   (`session/handlers.rs:293-318,353-354,723`). Abort cancels the task, waits at
   most100ms and aborts its handle (`tasks/mod.rs:943-984`). This can interrupt
   the still-running task missed at step4, even though the initiating signal
   was GracefulOnly and no second/force signal was sent.

This concrete permitted path is sufficient to reject moving HUP ahead of the
proof. It is not necessary to assume failed transport, observer loss, a second
signal or a hostile caller. Even if a particular scheduler run processes the
start event first and waits successfully, that does not establish the invariant.
The inspected exit path also reports ordinary Graceful after cleanup warnings
(:1340-1349 in thread_processor; lib.rs:1383-1386); successful process exit is
not evidence that no active work was interrupted.

`serverShuttingDown` is a request error, not a completion event or proof that all
old permits drained. `error_code.rs:10-13` supplies its exact structured reason
when admit rejects a closed gate. The existing host probe uses
`thread/queue/start` with an invalid owned probe ID, so rejection occurs before
thread handling (`maintenance_cutover.go:167-175`). Its receipt establishes the
gate was closed for that request; older admitted work may still be preparing or
running. The currently verified pending MCP call is not completed by begin_drain:
host Controller.Finish remains after every service's positive drain proof, and
the original exact call/owner checks remain mandatory. A covered, already-counted
parked actor can keep native running while that call finishes. It cannot supply
the missing lifetime accounting for an unrelated unparked actor.

Queue/goal preservation does not repair the gap. New automatic starts reaching
the closed Core gate return ServerDraining; the inspected queue dispatch removes
a record only on Started (`ext/queue/src/service.rs:439-457`). A submission admitted
before close may already return Started and have its queue record deleted, then
be interrupted by step5; there is no compensating requeue in that dispatch path.
Goal continuation also uses start_turn_if_idle (`ext/goal/src/runtime.rs:490-516`);
normal post-close refusal is distinct from an admitted continuation later aborted.
Abort performs goal accounting and removes TurnStartOptions
(`ext/goal/src/extension.rs:380-419`). Flushing an interrupted turn to history is
not preservation of its uninterrupted execution, and gives no authority to
reconstruct queue input, rewrite goals or blindly continue it. Delegated work
with existing-parent lineage has explicit admission exceptions; gate closure
alone never proves every possible descendant action ended.

User-visible and recovery consequences: the original contract already ends
Cancel at native drain, but only after covered actor readiness or genuine
natural-idle proof. Earlier HUP would end cancellable uncovered WAIT while an
unparked task may still be running, and the source path above can abort that task.
Keeping the label “Cancel ends at HUP” would conceal this behavioral change.
Neither a retained read-only portal tail nor typed normal websocket close can
prevent native DisconnectAll/teardown after the wrong zero-count decision.
Independent exact finished-item/turn/cleanup proof remains required before any
resume obligation; missing or interrupted evidence cannot be promoted to it.

Existing one-HUP intent, uncertain-signal ownership, Stop suppression, immutable
candidate, exact startup grants and effect-proven restoration remain unchanged.
Source recovery may restart the still-selected exact source under its existing
contract, but cannot undo an interrupted task or recreate a consumed queue item.
Unknown submissions stay unknown; no resend, synthetic acknowledgment or new
resume obligation is justified. These host journals cannot make this candidate
lossless after the native behavior has occurred.

There is therefore no proposed pre-proof HUP package or post-gate acceptance
shortcut. Conventional pre-HUP identity/writer joins/actor and effect checks
remain necessary, but the known idle predicate correction does not close the
unseen-successor gap. A future native capability would need an atomic admission
fence with continuous accounting through every preparing/reserved task into its
real running lifetime, and a drain that cannot enter interrupting teardown while
such work remains. Positive closure plus exact terminal/effect/persistence proof
could then be evaluated as a separate design; a rejection response or clean exit
alone would still be insufficient. Required native evidence would include the
pre-event acknowledged task, automatic successor handoff and queued-input
consumption across that fence, without interruption or reconstruction.

Smallest decision: retain the original safety requirement and leave general
natural-idle bootstrap/update blocked pending an adequate upstream capability,
or explicitly revisit the product/native constraint with the user. There is no
safe ordering-only option established for the selected pin. This is not approval
to upgrade/fork native or weaken preservation. Owner2's captured-turn correction
continues independently; owner0 remains held. No further speculative mechanism,
new service/API, source/test/prototype or native/VM run is proposed. Deployment
withdrawn, integration unapproved, session open.

#### Local control and cutover rules

The private control interface has only retain, snapshot, drain-writers and
release-tail actions. Requests bind schema1, operationId and expected owner/native
tuple; snapshots additionally select exact captured thread/turn/ack. Only the
host-owned current operation can retain/drain/release, validated from its existing
journal and caller UID. Return bounded identity, generation/sequence, coverage
reason and current pending proof, never a generic native RPC proxy. Readiness
snapshots are memory authority from a live owner; persisted lease/IDs are recovery
references only and cannot assert current coverage after death/restart. Status
must distinguish uncovered waiting from covered readiness and loss of evidence.

The proposed schema1 DTO may use `maintenance.sock` beside `portal.sock` and
separate immutable portal `owner` and native service tuples. Snapshot proof
requests require exact thread/sourceTurn/nonce/ackId; those fields are optional
only for control actions that do not claim a particular pending wait. A bounded
reply may omit the effects map, but must distinguish continuous `covered` status
from a currently valid wait proof. Return an explicit proof result/reason and
exactToolItemID only after the owner matches all requested identities/arguments
and checks the complete effects predicate. Echo the checked owner/native binding
and generation/sequence; callers compare these with their retained identity.
An item ID plus `covered=true` alone is not readiness. `retain` joins activity
subscription/reconciliation mutations and freezes the observer before notices;
the read loop stays alive. Full application writer joins happen at `drain-writers`.

Controller renews its existing 30-second readiness lease only after fresh proof;
retain 10-second renewal and bounded MCP call/retry-wait policy. Immediately after
writer/terminal drain and before cutoverIntent/HUP, require another snapshot from
each exact owner and revalidate callbacks/Stop/service epoch. Failure restores
writers and returns to WAIT before any HUP. Once intent is admitted, owner loss
or a signal uncertainty never reopens cancellation or authorizes a second HUP.
Keep observing through native drain proof and finish-for-maintenance/source exit.
Observed item completion cancels its pending readiness immediately. No old
snapshot can renew a lease or create a resume obligation.

After proven global native drain, release an originally verified still-owned MCP
call to finish even if Stop now suppresses continuation, retaining the existing
post-HUP rule. If observation dies after intent, preserve the captured identity
and recovery-required state: do not renew readiness from the journal or grant a
new resume obligation. The original blocked handler can finish only under its
already-admitted operation/call plus positive drain proof; final native history
must independently prove its checkpoint/termination. Uncertain call/finish stays
unresolved. This failure cannot be repaired by resuming a thread or signalling a
replacement process. Worker recovery reuses the same operation/activation/startup
and continuation receipts, with Unknown never resent.

The post-intent exception is local to the same still-blocked Controller.Wait:
only its own successful live VerifyWait/Renew may capture an immutable admitted
tuple (operation, participant/nonce/incarnation, source native epoch, source turn,
ToolItemID and AckID). Carry that tuple from the successful proof/admission path,
not a later journal read. It is not persisted or recovered. After observer loss,
that invocation alone may return finish when CutoverIntent, every exact service's
DrainProved and its FinishPublished remain true, the tuple still matches, and
fresh passive native identity/launch/active-source-turn checks succeed. Its call
context and existing bounded wait must still be live; cancellation, return or
deadline destroys this local permission. This is not a fallback for failed
identity/state checks. New Wait/Renew invocations still require live observer
proof, even with identical request fields. Do not renew a lease through this
exception or clear recovery-required; VerifyFinished remains mandatory before
any continuation obligation, and newer Stop still suppresses continuation.
Focused regressions distinguish that surviving call from a replacement/reused
ack, changed tuple/epoch, expired call and missing global drain/finish publication.

WaitCompleted is removed: no extra completion flag is needed. An explicitly
classified orderly WebSocket close remains pending reconciliation with the same
observer owner/generation and no earlier abnormal loss. Exact successful source
exit can precede final history proof, under the accepted ordering below. If the
source is positively observed still active after close, identity/exit is unproved
or the owner is lost, preserve recovery-required and continuation suppression.
An unavailable history reply because the exact source exited is not a positive
observation of active work. No readiness or
lease survives the close. Unknown events, sequence gaps, malformed/oversize data
and generation changes remain sticky; later source-turn-ended, disconnect,
terminal history or process disappearance must not erase them.

Provider distinction required for that benign-close branch: client9ff88ae
emitted invalid/read-error for every WebSocket Read failure, including
read-limit/protocol failures before tap decoding. It cannot mean ordinary close.
Published client90a22ddb retains Kind=invalid and sets Reason=normal-close
only for coder/websocket CloseStatus 1000 or 1001; the following disconnected event
is unchanged. EOF/untyped/size/protocol/unknown failures remain invalid/read-error.
Both paths invalidate coverage. Runtime preserves that narrow close provenance
through the subsequent disconnected event without erasing prior poison. No
message-text classification or public API expansion. Generic read-error remains
a refusal. Keep abnormal loss/suppression durable through generic
recovery errors; replacing a public blocker message must not erase the cause or
restore a participant's continuation permission. Regression cases must include
typed close with positive finish/exit, active/unproved finish, poison followed by
terminal/close, and transport-level oversized/read failure.

Lead-accepted material revision — final-flush/exit ordering: owner2 identified that an
orderly native exit can remove the source socket before the worker obtains
VerifyFinished. The public codex-web HistoryReader/HistoryPool is an RPC reader;
it cannot read source completion without a running native endpoint. The existing
continueParticipants already handles this final-flush race using passive history
on the normally activated destination, before creating any resume obligation.
The lead accepted this adjustment: an exact typed normal-close from the retained
owner with no prior poison remains unresolved through exact successful source
exit; it may then reach ordinary target activation with Finished=false and
ResumeObligation=false. Existing destination VerifyFinished must succeed before
any obligation or continuation admission. This is no new observer readiness,
extra proof-only native startup, thread resume or persisted live proof. An observed
active source after close, abnormal loss, changed tuple or unproved exit still
requires recovery; no later terminal row erases those failures. Preserve the
operation's admitted target and all Stop/Unknown/finalization rules. Negative or
absent destination completion proof withholds continuation and requires recovery;
source exit alone never proves a checkpoint. Do not add a tail completion-result
projection or offline native-history parser. This replaces the earlier pre-exit
VerifyFinished requirement for the benign-close branch. Owner2 may implement it
within the released complete runtime package. Include this new proof ordering
explicitly in the affected material-revision review packet; it does not qualify
for a narrow-fix review exemption. Focused evidence
must cover close → source exit before history reply → ordinary activation →
passive final proof → at-most-one eligible continuation, plus negative final
proof/Stop and poison-before-close. Native/VM execution is still held.

After abnormal post-HUP observation loss, the original worker may finish observing
the exact graceful native shutdown but stops recovery-required before activation.
Explicit recovery may use the existing SourceRecovered choice only before
activationIntent and with the exact still-selected source tuple. That latch is
a target choice, not an exit/proof waiver: reconcile every original service's
successful exit, retained portal closure and pending effects under the existing
checks, then admit source activation. No second HUP, replacement ack, lease from
disk or recreated local Wait permission is allowed. Affected participants stay
suppressed across recovery even if later passive history proves completion;
unaffected existing obligations keep their ordinary VerifyFinished/Stop/Unknown
rules. After any activationIntent, recovery retains its already-admitted target
instead. Final source recovery still means update not applied and requires the
existing restoration/finalization tail. Focused checks cover loss then worker
restart before activation, suppression retained after passive finish proof,
changed source/uncertain exit refusal and the post-activation target boundary.

Uncovered active turns receive no new synthetic pause notice or maintenance
continuation. Report their exact bounded waiting reason, allow their normal work
to complete, and re-inventory until every required actor is either covered/parked
or positively idle with no unresolved effects. Recheck at EX cutover; a new turn
invalidates idle proof. Native queued/goal work retains its existing semantics and
may postpone idle indefinitely. Cancel remains available before HUP. No timeout,
queue/goal edit or cold/idle activation is introduced. A warm future turn obtains
coverage from ordinary preexisting observation; no maintenance-created resume is
allowed to manufacture that opportunity.

#### Scope, compatibility and delivery packages

Phase1 keeps exact native argv and can install the event tap/control listener
without enabling MCP. Its restarted portal cannot cover a preexisting turn it
missed; that turn waits naturally. The accepted idle bootstrap still enables the
dedicated direct MCP tool once; subsequent updates cooperate only for positively
covered turns. Missing listener/capability on an older source means natural-idle
WAIT, never a new attach. Keep one directly introduced maintenance schema1; add
only necessary owner/generation references to the existing operation record and
reader/capability contract. These references do not make observations durable.
Candidate entry must read outstanding tail/operation state; unsupported rollback
refuses. Preserve all existing Stop, notice retirement, startup grant, terminal
disposition, finalization and source/target recovery contracts.

At most three dependent packages; the lead has released packages 1 and 2:

1. Implementer0: codex-web opt-in immutable event tap and ObserverOnly exact-
   generation write freeze, focused fake-transport tests/docs. No general stream
   service or Send changes. Runtime pin integration follows its committed API;
   implementer0 retains portal/go.mod, portal/go.sum, flake.nix, flake.lock and
   nix/workspace-portal.nix vendorHash ownership.
2. Implementer2: runtime current-turn reducer/control adapter, existing activity
   owner and serve/Close lifetime wiring, private Unix listener, cooperative host
   writer-drain path and controller proof/fallback. Files: maintenance package,
   cmd main/maintenance command, web activity/server, workspace-maintenance.rb and
   minimal workspace-host hooks/tests/docs. Ordinary systemd unit shutdown remains
   unchanged. This lifetime/proof package is cohesive; do not split its ownership
   to force parallel edits. Implementer3 may supply a disjoint status-copy hunk
   only if the lead assigns it after the backend reasons are frozen.
3. After those interfaces stabilize, implementer0 updates the existing native
   fixture and implementer1 the existing VM scenario as one acceptance package.
   No new framework. The fixture must use the real production retained owner,
   not manufacture event coverage or merely keep a helper process alive.

For that existing exact-native fixture, same-process composition of real
portalweb.NewContext(ObserveActivity=true), startMaintenanceOwner and
servePortalHTTP/finishPortalOwner is sufficient for the native/reader boundary;
use actual process identity and socket epoch, fixture-private profile/authority
and the production observer and adapter. Real systemd Invocation, service exit
and profile activation remain the VM's responsibility. Reuse activity_test.go's
ready-session setup and server_test.go's writeWebRuntimeAuthority conventions
with actual native root/socket/cwd, preserving ordinary recovery/admission gates.
Establish normal observation before publishing the operation. For deterministic
setup, the existing passive ActivitySnapshot may distinguish thread-unobserved
(no watch) from turn-start-unobserved (connected established watch, no captured
start). Neither grants coverage/readiness. This is a reason refinement, not a new
method, field or attach. Wait for the latter before starting the fixture turn,
then require actual Covered for its exact native turn. Activity timing/history
alone does not prove watch establishment. No manually injected Subscribe/events,
reducer state, slept delay or read of persisted observer proof is acceptable.

Quick checks: noncoalesced ordered events and exact immutable copies; no coverage
on late attach/missed start; invalidation on unknown/malformed/overflow/disconnect;
preexisting parallel effect and prior unfinished command refusal; freeze races
with write/reconnect/unsubscribe; no RPC after freeze; future ordinary turns gain
coverage without extra subscription; exact control identity/retry; HTTP/worker
drain joins all writers while the same native connection reads; ordinary stop
exits promptly; cancel/recovery/Stop on both sides of intent; missing owner cannot
be treated as readiness; mixed uncovered/covered and wholly idle operations.

Committed affected independent review must assess this new proof/lifetime before
native acceptance. Then exact0.164 tests must demonstrate actual turn/started and
MCP event proof, all-effect exclusion, genuine blocked sampling/direct-only modes,
no extra resume/load/settings calls, loss revocation, and unchanged cold work.
The real-profile VM must prove same portal owner remains active with HTTP closed
and writers joined through exact HUP/drain/finish/native exit, then exits before
activation; include pre-HUP observer loss/noHUP and worker-loss recovery with no
stale lease reuse. Existing same-native, idle bootstrap, startup-grant fault,
selective continuation, terminal result and source-recovery acceptance remains.
Failure of actual owner lifetime or complete event coverage is a capability
failure requiring disposition, not a reason to substitute sleeps or fixtures.

READY source-only native other-effect negative, under the lead's existing owner0
fixture assignment: add one ordinary code_mode/strict-absent variant to the same
driver. After ordinary watch, captured native turn and owner retain, emit the
real exec_command Responses input convention from live_switch_integration_test.go.
Parent creates a private 0600 FIFO and opens it RDWR before the turn. The native
shell prints a marker, blocks reading that FIFO, then prints a completion marker;
yield_time_ms=250 lets the next model request receive actual output plus a live
process/session ID. Validate the actual offered exec_command schema before use;
missing resumable exec is a capability failure, not permission to override tools
or features. Resolve and validate the executable shell from the repository's Nix
environment (absolute executable resolved bash/runtime shell), not an assumed
/bin/sh. Keep login=false, bounded output and the existing read-only sandbox.

Exact upstream rust-v0.164.0 source establishes the expected item lifecycle:
tools/handlers/shell_spec.rs:22-73,101-106 and unified_exec.rs:25-47 define those
arguments; unified_exec/process_manager.rs:588-595 emits Begin, :606-639 retains
the running process, :642-657 yields and :728-740 returns its live process ID.
core/tools/events.rs:185-188 starts the command item InProgress with no exit code.
unified_exec/async_watcher.rs:179-181 waits for process exit and output drain before
:224-240 emits completion. The short-lived completion branch at
process_manager.rs:785-831 does not apply while the FIFO remains held. These are
source facts; the packaged native's actual behavior still requires acceptance.

On the following actual provider request, emit the existing direct maintenance
call while the FIFO remains held. Require same-generation Covered=true,
WaitReady=false and WaitReason=other-tool-effects-unresolved from the production
live snapshot, and actual Controller.Handle retry-wait with that reason and no
lease, HUP or continuation obligation. This reason is from the outstanding live
command item; background-command-unresolved is the separate completed-history
cleanup guard and is not the expected branch here. Capture the real response
before Revoke changes its displayed reason. A pending history row is neither
required nor available; use genuine yielded output/process identity and the live
reducer refusal, then match actual completed command history/exit0 after release.
Hold the model's final reply while asserting refusal, release the FIFO exactly
once, verify cleanup, then allow natural completion and release the tail without
HUP. Failure cleanup uses the same one-shot FIFO release and existing owned
fixture cleanup. No injected events, extra native subscription/polling tool,
service, production API or new fixture framework. Only the existing fixture file
and quick source/compile checks are released; native/VM execution remains held.
Until executed successfully this acceptance gap remains unproved. VM recorder
connection/state is only a setup hint; actual live exact-turn Covered/WaitReady
proof remains mandatory.

### Stop intent, scheduling fences and cutover

Publish the operation admission fence before notices. It blocks NEW app-owned
turn starts, assignments, queue delivery, automatic retry/goal activation and
reconnect activation for affected services while allowing existing source turns
to finish effects and call ack. Native-internal queue/goal scheduling is NOT held
by this fence; re-inventory all affected services and reject newcomers until the
native drain is proved. Passively discover loaded active turns plus retained
identities; ready roster/recovery permissions alone are not activity. Sleeping
and waiting turns count; cold histories with saved queues/goals stay cold.
Unowned writers or temporary descendants without their own verified safe state
block and are shown explicitly. No normal notices to idle sessions.

Before forwarding an app-owned user Stop during maintenance, durably record its
stop revision through suppress-resume. This narrow intent path stays usable under
EX; native interrupt may wait for normal admission. Any observed external stop,
incarnation change or ambiguous interruption also suppresses continuation. This
is user intent recording, never session lifecycle mutation. Natural completion
before notice or wait creates no synthetic resume obligation.

Before HUP, a changed StopRevision withdraws readiness and suppresses future
maintenance continuation. After HUP, Stop still persists that suppression
immediately, but it must not make the operation-owned pending MCP call loop on
retry-wait forever. Once drain is proved, release that exact captured call to
finish its current source turn with NO resume obligation; validate its original
operation/turn/call/epoch ownership without requiring a new acknowledgement at
the newer StopRevision. Forward an explicit user's normal interrupt for the exact
owned turn when admission permits, if still needed; reconcile an uncertain
interrupt. Never force-stop native or silently restore the resume obligation.

The worker survives portal/native restart, using the existing systemd-worker
pattern. Build/check candidate first. Await safe points without package EX.
Once ready, acquire transition exclusion, recheck generation/participants/leases/
stop intent, drain/join portal writers and quiesce terminal clients. Parked turns
are active: use this narrow operation proof, never weaken generic require-idle
or require-execution-idle. Ordinary native-transition proof still requires empty
queues; maintenance retains native work under its separate drain contract.

Persist irreversible cutoverIntent, then send ONE SIGHUP to each exact verified
direct App Server MainPID. A package can affect multiple registered services;
all their readiness must precede the first HUP, which ends cancellation globally.
Do not run systemctl stop/restart against these active turns: its service timeout
could force them. Candidate must retain direct app-server mode, not managed-daemon
snapshot restoration. Observe and fence any unexpected automatic restart/new epoch.

Confirm drain on the same source socket/PID using initialized experimental RPC
thread/queue/start with invalid native ID maintenance-drain-probe. Before drain,
ThreadId parsing fails before effects; after drain admission returns structured
error.data.reason=serverShuttingDown. Accept only that structured reason, never
message text, time elapsed, signal delivery or disconnect. Only then publish
finish results to pending tools, instructing checkpoint/final completion without
new work. Completion must not require app commands blocked behind EX.

Transport prerequisite: implementer0 preserves decoded rpcError.Data in the
existing client path and provides this shared public accessor:

```go
func RPCErrorData(err error) (json.RawMessage, bool)
```

It follows errors.As wrapping and returns a detached copy; false means non-native
RPC error or absent data, while explicit null remains present. Existing Error()
text and codes stay unchanged. Implementer2 and the native fixture use this same
accessor; do not add a second raw production transport. The drain adapter accepts
only a JSON object with string reason exactly serverShuttingDown from the exact
source probe. Identical error text without that reason, absent/null/malformed
data and disconnect remain unproven drain. Retaining data never grants resend
authority and raw error data must not enter general logs.

The accessor is a separate logical client commit. Implementer0 publishes it and
updates the runtime pins; the initial un-deployed dependency commit 126d432f is
superseded by the final client pin. The lead consolidates that generated history
only at a clean boundary and retains provenance; other source owners continue.

Wait visibly without force for exact source turns and owned effects to finish
and native to exit successfully. No second signal/kill or deadline substitution.
Then ordinary forward profile activation starts new direct native services,
verifies identities/semantics and restores terminals/portals in existing order.
Maintain the existing drained-writer barrier and deferred portal startup.

Before cutoverIntent, Cancel releases only owned waits into their same turns,
clears owned fences after reconciliation and restores prior writers. After HUP,
the normal accepted worker continues toward its immutable candidate. Explicit
maintenance recover chooses a different outcome only before target activation
intent: finish the owned shutdown and restore the exact still-selected source.

The implemented field is activationIntent, paired with immutable activationPackage,
activationNative and activationPlansDigest. Persist that tuple and intent BEFORE
any activation, startup grant or profile-selection effect. It is distinct from
cutoverIntent (HUP). Before the first activation intent, explicit recovery may
latch sourceRecovered=true only when exact source profile/native-effect evidence
agrees; the later activation tuple then names the source. Without that choice,
the tuple names the original candidate. Preserve the chosen tuple on retries;
candidatePackage and original preparation remain immutable. No separate
recoveryTarget field is needed. Once candidate activation may have happened,
recovery retains the candidate tuple. Same-package MCP enable can cross
activationIntent without changing the profile link; unchanged link is not proof
of source recovery.

Successful explicit source recovery uses phase cancelled, sourceRecovered=true
and persisted/public outcome source-recovered, rendered as update not applied. It
restores acknowledged participants once using their existing continuation IDs
and current Stop admission, and sends no second HUP. It does not claim the
candidate update completed. After activationIntent, recovery stays with its
already-admitted activation tuple. Unknown signal/effect or journal contradictions preserve
recovery-required state, never signal a replacement PID or infer a rollback.

Resume only proven maintenance-finished acknowledgers with unchanged stop and
incarnation revisions at a durable admission claim. Under the short operation
lock, compare current StopRevision/incarnation and atomically record the immutable
exact activation/continuation target and admitted/submitting state. This claim is
the linearization point; perform no native I/O while holding the operation lock.
Stop that wins before the claim suppresses dispatch. Stop after the claim is an
ordinary interrupt of already-admitted work: suppression persists immediately
through the lock-independent Stop route, then interruption is forwarded or
reconciled when admitted. It cannot turn an admitted/uncertain send into not-sent
or authorize retry. Stop after the admission claim is not guaranteed to prevent
the native write, even when it has not happened yet; arbitrary external effects
have no exactly-once guarantee. Do not add a wire-admission callback
framework or another client API to move this boundary.

Existing queue or current active goal needs activation only, without goal/set or
a synthetic message. Empty participants get one stable operation/thread
continuation through the persistent ledger after a controlled load proves
idle/no queue/no active goal. Each potentially executing load/activation also
requires the owned admission claim. Unknown write stays pending; never new UUID
or resend. No queued-input deletion/reorder, no goal-status rewrite, no
archive/unarchive. Inactive, cold, stopped-before-admission and merely notified
actors receive no new maintenance work. Barrier tests must cover Stop winning on
each side of the claim, late Stop plus uncertain dispatch, and post-HUP Stop
releasing the original call to finish without a resume obligation.

### READY next: reason/timing package — implementer1

After its HTTP milestone, implementer1 owns new isolated host decision/timing
helpers and tests (libexec/workspace-switch-diagnostics.rb and test counterpart).
Return keep-native/restart-native with exact reason codes: launcher, argv,
registration-policy, capacity, missing-contract, unsupported-predecessor. Separate
state-integrity refusal from execution-idle wait. Instrument existing phase spans
with one operation ID and monotonic durations, counts/outcome/package/native IDs;
never session text. Implementer2 owns workspace-host integration calls, so send
it helper API/hunks rather than both editing that file concurrently. No generic
tracer, removed rechecks or probe caching in this initial package. Immutable probe
reuse is later only after spans show benefit and exact verifier/native/candidate/
plan/input identities are bound; mutable checks stay fresh.

### Acceptance and dependency order

Store/control/MCP unit work can start now against strict native adapter fakes;
readiness is never enabled from a fake or absent proof. Client pin precedes actual
notice integration. HTTP/reasons and phase1 same-native package can be checked
independently. Initial MCP bootstrap waits for natural execution-idle with visible
blockers/cancel; no forced first migration. New tool/allowlist is an intentional
launch-contract change, not an ordinary compatible live switch.

Quick cases: active lead, idle lead with active member, waiting turn, cold queued
history, stale nonce/turn/epoch, duplicate call, lease expiry/reconnect, terminal
notice retirement, Stop at every phase, partial writer drain restoration, worker
loss before/after HUP/profile and Unknown continuation. Verify controller/MCP
concurrency and no generation/report-lock dependence. After committed changes,
quick checks and independent review, run disposable exact-native 0.164 tests for
pending-call proof including CodeMode yield/parallel calls, no-effect drain probe,
queue/goal retention and graceful no-force exit. Then whole profile/systemd tests:
same-native preserves PID/socket/turn; bootstrap only at idle; selective restart
resume or Unknown pending; forward recovery. No live occupied-session experiment.

## READY: Operations status and Cancel — implementer3

Use the existing Operations page; add no update/deployment trigger. Owned files:
new portal/internal/web/maintenance.go and tests, existing operations.html and
coordination.js presentation with existing cards/buttons/badges. Implementer3
owns one server.go route insertion only, then returns server/main wiring to
implementer2 for admission/Stop work. No new Config fields are required.

Backend constructs maintenance.Store{Root: s.config.UserStateRoot,
Profile: s.config.HostProfile}; Active() supplies the current operation ID and
Controller{Store: store}.Status(id) supplies its snapshot. Native is nil: these
routes must never load/subscribe/read native threads, create an operation, resume
work or acquire package EX/shared admission. Preserve existing portal auth and
same-origin checks. Check portal profile identity before/after observation and
require the operation to affect s.config.Workspace through its services. Do not
accept state roots, profiles, workspaces or native identities from the browser.

GET /api/maintenance returns {operation:null} when absent/unrelated, otherwise an
explicit public projection: operationId, revision, phase, cancelRequested,
canCancel, aggregate counts and bounded progress/reason codes. Controller.Status
is private redaction, NOT a browser DTO: never serialize its whole Operation.
Omit preparation, notice inputs, nonces, submission IDs, call/turn/socket/PID
identities and private paths. Map known reason codes to safe descriptions; raw
native error strings and free-form blockers are not public text. Counts/labels
may describe current-workspace participants and total affected services; do not
expose another workspace's session details. An expired/unproved lease cannot be
displayed as currently ready. Missing/malformed state is unavailable, not idle.

POST /api/maintenance/cancel accepts only a bounded body {operationId: UUID}.
Validate exact current active operation, workspace/profile and ordinary mutation
origin before Controller.Cancel(ctx,id). The controller's atomic cutoverIntent
check is authoritative; no native or package-lock work belongs in the handler.
Return cancel-requested with the current public snapshot on acceptance; the
controller's current cancelled response does not mean phase cancelled until the
worker restores owned waits/writers. Too-late becomes HTTP409 with fresh status;
changed operation ID refuses rather than targeting a replacement. Never expose
ack/finish/prepare/suppress-resume through this browser endpoint.

Reuse the existing five-second visibility-aware Operations refresh and request
cancellation. Keep the previous snapshot visibly stale when unavailable; disable
Cancel while unavailable, pending or after cutover. A lost POST reply is unknown
until the same operation is reread, never proof of cancellation. Portal shutdown
may temporarily remove the view; the external worker/status CLI retains ownership
and reconnect refreshes current state. No new persistent browser operation store,
polling daemon or transport. Lead owns the final user-facing writing pass.

Checks: absent/current/malformed/wrong-workspace/stale-profile GET; no private DTO
fields and zero native calls; invalid origin/wrong op ID Cancel; pre-intent request
versus eventual cancelled phase; CutoverIntent race/too-late; existing card styles,
stale-refresh/pending button behavior, and no deployment trigger. This independent
package is already released by the lead; no additional design gate applies.

## Persistent one-time MCP bootstrap selection — implementer2

Accept the bounded Go-owned maintenance/startup.json sidecar proposal. Schema1
binds the exact host profile and records enabled, targetEnabled, pending,
operationId, candidatePackage and sourceProfileToken. Package maintenanceMcpPolicy1
declares support, not implicit enablement. Missing selection means disabled on a
legacy/no-pending installation; malformed or contradictory state refuses.

Phase1 installs readers, controls and diagnostics while selected enabled=false
preserves exact old argv. Explicit workspace-host switch --source PATH
--enable-maintenance records targetEnabled=true as part of the existing prepared
switch. Candidate plan uses that target; source/actual-launch plan retains its
existing enabled choice. The first change therefore waits for natural idle,
with progress/Cancel; it cannot use the absent MCP tool. A successful bootstrap
finalizes enabled=true. All later ordinary switches read it automatically and
retain MCP registration, without a repeated flag or environment override.

Persist the pending target only after idle proof and before profile selection,
bound to existing switch pending evidence. Preparation of candidate argv may use
the explicit immutable target but must not change the live source selection.
Do not resolve target merely from package-path equality: enabling against the
same package can still change launch semantics. While pending, run-codex and
automatic restart may launch the target ONLY through the exact owning activation
or forward-recovery authorization; an unrelated invocation refuses. Ordinary
plan generation must distinguish selected-source choice from candidate-target
choice and cannot silently consume a pending target as the selected policy.

Preselection rollback of the sidecar is allowed only after proving no target
native launcher/startup effects occurred and original launch provenance remains
intact. Profile-not-yet-selected alone is insufficient. Unknown effects or a
possibly selected target retain pending evidence and complete existing forward
recovery; never restore old argv speculatively. Verified candidate native marker,
profile token and startup semantics finalize selection. This preserves the
existing operation/claim/recovery ownership and does not introduce a scheduler.

Both startup selection and outstanding operation records require matching
schema/policy/MCP capability checks on preparation and candidate entry. A package
that cannot read/honor enabled or pending selection refuses. Tests cover absent
legacy state, explicit first enable/natural-idle wait, cancel before effects,
same-package enable, pending automatic restart refusal, crash before/after
selection/native launch, and future switches retaining the tool automatically.

Pending startup authorization uses a bounded durable per-service grant, since the
ordinary systemd ExecStart has no operation argument. After proven source exit
and selected-profile-token validation, the owning worker records operation ID,
exact unit/workspace, candidate package/native/argv digest and selected profile
token. run-codex validates and atomically consumes that grant for the exact
registered unit's invocation before target exec, retaining consumption/launch
evidence. No grant means pending ordinary/autorestart refuses. Use existing unit
and invocation identity checks; do not add a secret process-token framework.
Successful source graceful exit does not trigger Restart=on-failure. Unexpected
replacement epoch or uncertain consumption/exec requires the same operation's
reconciliation before another grant; it cannot silently reissue authorization.
Finalized enabled=true returns to normal startup without a permanent grant flag.

## READY: one production-path VM acceptance scenario — implementer1

Add one conventional checks.x86_64-linux.workspace-maintenance scenario in
nix/tests/workspace-maintenance.nix, following the existing session-creation.nix
and session-recovery-boot.nix runNixOSTest fixture patterns. It owns its small
test/maintenance_model.py synthetic Responses responder and, only if needed,
a maintenance-specific driver beside creation_transport.py. Reuse the existing
native JSON transport/fixture conventions rather than adding a harness. No
Chromium campaign or broader VM suite. Implementer0 retains the tagged Go native
MCP/Controller fixture; this VM adds the missing real host/systemd/profile layer.

Use the real host module, lingering developer user, private disposable workspace,
production portal/native/tmux units and stock selected native binary. Pre-realize
three package closures and their local flake sources outside the guest: A with
maintenance disabled by absent startup selection, B a distinguishable package
using the identical native launcher/argv, C with a genuinely distinct packaged
launcher identity delegating to the same stock native executable. The C fixture
must satisfy ordinary package/protocol checks; never fake restart_required.
Include all closures/source inputs via virtualisation.additionalPaths so guest
nix build can resolve the local sources without network/build surprises.

Call shipped workspace-host through the selected user profile for every switch:
switch --source PATH, then switch --source PATH --enable-maintenance for the
one-time bootstrap. Observe maintenance status [UUID], cancel UUID and recover
UUID plus real service/marker/profile state. These are the frozen host contracts;
implementer2 owns their remaining wiring. Do not replace activation, systemctl,
profile selection, controller state or the worker with mocks, nor seed ready or
drain proofs. Normal fixture coordination admission applies when configured.

One guest, focused ordered subtests:

1. Hold real lead/member native turns with the synthetic provider; A to B leaves
   native PID/socket epoch, terminal and captured turn IDs intact. No MCP startup
   selection appears. Verify portal health and report-helper continuity.
2. Request --enable-maintenance while work is active: visible natural-idle wait,
   no HUP/profile change; cancel and verify restored source state. Let work finish,
   retry ordinary bootstrap, and prove exactly one startup change, enabled=true,
   direct-only tool exposure and stable retained settings/identities.
3. Start active lead/member work plus an idle cold retained participant with saved
   native work. Ordinary B to C (no repeat enable flag) must drive the production
   notice, real blocking MCP, controller, writer drain, exact HUP/drain probe,
   graceful source exit, profile activation and selective continuation. Assert
   stable IDs/queue-goal content and no cold/merely-notified activation. Native
   turn/goal input remains fixture-owned; no arbitrary external-effects promise.
   A paused goal is sufficient saved work for the cold-member case; queue/active
   goal retention on an acknowledger is covered by the tagged native fixture.
   If goal/set loads the cold fixture, prepare it before the already-planned idle
   bootstrap and prove it is cold afterward. Never manufacture coldness with
   archive/unload/private-state edits or label a loaded member cold.
4. Exercise one worker-loss recovery after the first HUP using the synthetic
   provider to hold final completion long enough to observe the persisted phase.
   Kill only the disposable maintenance worker, retain the original operation ID,
   then recover via the shipped command BEFORE activationIntent. For this
   C-to-B fault case, assert source C remains selected, original candidate B is
   unchanged, phase cancelled/outcome source-recovered and sourceRecovered=true,
   acknowledgers resume once
   and no second HUP occurs. Do not add another update retry: the earlier normal
   B-to-C case already proves application. Add one post-profile
   startup failure using a guest-only service failure/drop-in if required to prove
   pending target launch authorization; remove that fixture cause and recover the
   same selected target. Do not add production fault-injection switches.

Inspect real systemd Result/MainPID/InvocationID, profile symlink token, startup
selection, registration marker, operation outcome and native receipt/turn evidence.
Unexpected state fails with bounded fixture diagnostics, not journal rewriting.
VM test deadlines fail the check; they are never maintenance force deadlines.
Use no live session, token or provider. Source-only now: syntax/compile checks are
allowed, but run the VM/native integration only after complete committed changes,
quick checks and required final review, through the existing verification watcher.
Implementer1 owns the one flake check-registration hunk after coordinating with
the client-pin owner; application host/worker source remains implementer2's.

## READY: final-review corrections — implementer2

This section supersedes earlier completion/retry details where they conflict.
It resolves findings 1–5 and A1 in [final-review.md](final-review.md), reviewed at
runtime d25b346de208a88e7113b4196b24a3f8a751f594. The lead chose to fix every
finding. This is implementation-ready design, not acceptance of the uncorrected
branch or permission to run native/VM checks. Implementer2 owns the complete
corrective source/test/documentation package below; no further per-step design
release is needed within these boundaries. Material deviations go to the lead.

Keep the sole Go state writer, short operation lock and directly introduced
schema1. These fields have no deployed intermediate format to migrate. Preserve
reader gates, Stop admission, immutable candidate/activation tuple, HUP boundary,
forward recovery, no-force waiting and the existing ordinary admission fences.
Do not add a global bypass, native fork, process-token service or client API.

### 1. Restoration owns the last nonterminal step

Persist restoration intent with its exact package/profile token, intended final
outcome and existing owned terminal/portal set BEFORE restoration effects. Keep
phase nonterminal (resuming, or recovery-required after failure). Continue marks
continuation obligations settled; it no longer publishes complete/cancelled.
Pre-HUP cancellation first records its cleanup/restoration intent and releases
only its waits, then uses the same finite restoration tail. Preserve updated,
cancelled and source-recovered as distinct intended outcomes.

Ruby performs the recorded restoration under transition EX, checking the selected
profile, workspace/root/incarnation and current Stop state. Authorize only the
exact operation-owned terminal sync/portal start required by that intent through
the existing admission checks. This narrow restoration proof must not authorize
new sessions, native activation, arbitrary commands or another operation. A
successful process exit alone is insufficient where the existing restoration
contract also requires a state check. Repeating a confirmed owned writer start
is idempotent; changed ownership or an uncertain effect remains nonterminal.

After successful restoration, an explicit Go finalize action validates the
unchanged intent and settled obligations, records restoration success and only
then publishes the terminal outcome/opens ordinary admission. Failures retain
the restoration intent. Recover branches to this tail before activation/continue:
it rechecks/retries outstanding restoration, without selecting a profile again,
reissuing a continuation or sending another HUP. A crash after effects but before
finalize reconciles existing writers and finishes the same intent. Rescue must
preserve ownership rather than hide restoration failure behind terminal state.

#### Terminal eligibility and completion receipts

Preserve reconcile_native_client!'s existing recovery_held? gate. A native
restart can leave an idle root cold/held; maintenance has no authority to load
that root just to restore its former TUI. Restoration.completed means every
owned writer obligation reached its eligible intended state, not that every
owned terminal contains a native client. An ordinary sync exit or a live shell
alone cannot prove that result.

Keep restoration.terminals as the immutable original TerminalIntent set. Add
restoration.terminalResults, one uniquely keyed record for each owned
workspace/slug/root/incarnation. Freeze these shared JSON fields for owner1/2:

```text
workspace, slug, root, incarnation
tmuxSessionId, paneId, socketEpoch
eligibility: reattach | held | cold | stopped
stopRevision: revision at the eligibility/admission decision
disposition: pending | reattached | shell-preserved
```

Go owns these records. The exact-owned terminal-sync path records eligibility
before any attach effect under the existing short operation transaction, with
the current Stop comparison. Native/tmux/recovery observations stay outside
that lock and are revalidated against the same identity/revision. Existing
trusted helper observations supply pane/session identity and actual process
state; do not infer them from a client request or a shell command's exit status.
The early recovery-held return must report its positive held proof to this path
without passing through native reconcile/load. A separate narrow observation
action or completion receipt in the same private control command is sufficient.

- reattach requires the exact root already loaded on the intended epoch,
  ordinary recovery/provenance admission satisfied and no prior suppressing
  Stop. Its result is reattached only after the owned tmux session/pane actually
  runs the verified native client. Preserve existing client/provenance checks.
  After cutover, maintenance may have loaded that root only through its already
  admitted acknowledgement continuation; terminal restoration grants no load.
- held requires a successful existing recovery-status observation for that
  exact root; cold requires a successful complete passive loaded inventory
  proving its absence on the intended epoch. stopped requires the durable Stop
  revision suppressing this action. Record the applicable positive reason (Stop
  takes precedence, then held, then cold); none is a fallback for failed proof.
  Their result is shell-preserved only after verifying the same managed pane
  contains its expected shell and no terminal attach was admitted. Preserve
  native held/cold state and saved work. Do not call such a shell restored TUI.
- Unknown/failed observation, changed root/incarnation/pane/epoch, an unexpected
  command or a missing eligible native client remains pending/recovery-required.
  Once reattach is admitted, its missing client cannot be reclassified held/cold
  to finalize. A newer Stop before attach admission may supersede eligibility;
  after admission it retains the established normal-interrupt semantics, not
  an assumption that attach never occurred. Reconcile an already attached
  client as reattached, preserve Stop and never force it into a shell.

Recovery reuses the saved eligibility/admission and reconciles its effects. It
does not turn a previously suppressed terminal into a new attach permission.
Before finalization, revalidate all result identities, the current Stop state
and actual pane state; require one nonpending result per original terminal.
Compare-and-finalize under the operation lock must not lose a newer Stop.
The original pre-maintenance TUI state is restored only where these ordinary
gates permit it; otherwise the recorded shell state is intentional completion.

Owner1 replaces the VM's all-owned-terminals-native assertion at the first
observed terminal operation with exact terminalResults coverage/identity and
per-disposition checks. reattached must be an eligible loaded root with actual
native client; shell-preserved must have its recorded held/cold/Stop proof and
actual expected shell. A cold root stays absent from loaded inventory with
unchanged history/goal and no new participant/continuation. Acknowledgers that
remain held are not automatically eligible. Assert portal restoration as before.
Owner2 adds focused missing-result, eligible-missing-client, held early-return,
cold/Stop suppression and recovery-after-effect tests to the existing finite-tail
coverage. No cold load, hold clearing, lifecycle action or global admission bypass.

### 2. Reconcile consumed startup grants before replacement

Move fallible provider/argv/preflight work before consumption where possible,
but retain recovery for a crash, exec failure or early native exit afterward.
Consumption records the actual run-codex process PID/start identity/boot together
with systemd InvocationID, validated against its exact unit. Exec retains that
process identity. Keep consumed attempt evidence and a monotonically identified
replacement attempt in the existing StartupGrant, rather than clearing Invocation
and forgetting history. Bound retained attempts using the existing state limits;
exhaustion is visible recovery-required, never automatic deletion/reissue.

The owning worker reconciles under package EX using existing systemd/proc/socket/
marker observations; Go remains the writer. Bind every decision to the unchanged
operation, selected-profile token, activation package, unit, workspace, native
realpath and argv digest. Perform observation outside the short store lock and
compare the exact grant/attempt revision again when recording its disposition.

- A matching live consumed invocation is never replaced. Verify its actual
  native/socket/registration marker and startup semantics; adopt successful
  startup into the normal completion path, or wait while it is still starting.
- Replacement is allowed only after positive proof that the consumed PID/start
  identity is gone, the unit is settled inactive/failed with MainPID=ControlPID=0
  and no queued start/stop job, its service cgroup contains no surviving process,
  and no source/destination native socket listener or other owned startup effect
  remains unresolved. A stale socket pathname alone is not a listener. Reconcile
  any previously observed successful startup and admitted continuation first;
  neither a marker file nor a unit Result alone establishes failure or no effects.
  Preserve the terminated attempt and atomically authorize one replacement for
  the SAME tuple. A retry of that authorization is idempotent; consumption remains
  one-use for the replacement invocation.
- Changed invocation with a live process, missing process identity, conflicting
  marker/profile/argv, unfinished unit work or ambiguous success stays
  recovery-required. Never reset a grant because a timeout expired. Later refused
  autorestarts may replace systemd's last-result fields; they do not erase the
  consumed process proof. An unexpected live epoch cannot be adopted by package
  equality alone. No force signal is introduced to manufacture termination proof.

The exact grant may be reconciled independently of other services; successful
ones remain adopted and are not restarted. This does not reset activationIntent,
sourceRecovered, original preparation or continuation receipts. Candidate startup
still starts direct/cold; this correction grants no thread load or new work.

### 3. Classify history and prove descendants passively

Replace the universal item-status test with a closed stock-0.164 classification.
Known inert items include userMessage, agentMessage, reasoning, plan, hookPrompt,
functionCallOutput, imageView, enteredReviewMode, exitedReviewMode and
contextCompaction. They need no invented status. functionCallOutput is not proof
that its originating command ended. subAgentActivity is a historical event, but
its referenced child must enter the descendant proof. Effect-bearing items use
their own supported terminal variants (including collab interrupted), with the
existing command exit/background-effect checks. Unknown types/statuses, missing
required fields and pending parallel effects continue to refuse readiness.

Enumerate bounded complete descendant pages, not merely the existence of one
unarchived historical edge. Use passive thread/read, turn/item history and the
complete loaded-thread inventory on the exact source epoch. An old child is
resolved only with positive shutdown/terminal evidence plus its absence from
loaded state; notLoaded by itself is insufficient. The supported closed-child
proof is a completed native closeAgent receipt naming that child, no later
resume/start evidence, current notLoaded/absent-loaded observations and terminal
child turn/tool cleanup with no unresolved owned effect. Check descendants of
that child too. A completed close receipt is not itself cleanup proof; any
contradictory/pending child evidence still blocks. Passive terminal/effect proof
may also establish a resolved cold child without a close receipt, provided it
accounts for all potentially unfinished owned work rather than only the last
message. Do not treat a loaded idle child as closed.

Bound history/page traversal and reject missing, truncated or inconsistent proof
explicitly. Recheck the captured parent turn, descendant/loaded set and source
epoch before accepting/renewing readiness and at cutover. No native DB parser,
load/resume/archive/close operation or child scheduler belongs in this fix.
Exact upstream item.rs defines closeAgent and collab terminal states; legacy.rs
close_agent awaits shutdown_agent_tree but retains the historical edge. A
historical edge's presence therefore cannot be the blocker by itself.

### 4. Cancellation retires only atomically proven prepared notices

Before cancellation can finalize, durably mark each terminal notice's dispatch
permission withdrawn and save retirement intent plus its full immutable client
identity. Keep this cleanup intent separate from the original transport
disposition: a journal prepared value can race with a submitted client claim.
Call the existing DiscardPreparedConditionalSteer with that exact identity; its
atomic ledger check, not the journal label, proves prepared/absent. Mark retired
only after successful discard. A crash before or after discard retries the same
cleanup intent. The owning journal remains the durable terminal identity even
after the client record is removed, and that notice is never dispatched again.

If the client reports submitting/accepted, preserve and reconcile that outcome.
Unknown is never erased, relabelled unsent or retried; absence of history grants
no dispatch authority. Accepted receipt reconciliation can settle transport
cleanup without pretending it acknowledged maintenance. Restore owned writers
when safe even if an unresolved notice keeps finalization in recovery-required.
Use this path on early Cancel, known refusal and recovery, not only another
await-ready iteration. No change to client ledger schema/API is necessary.

### 5. Repair exact initial publication through shipped recover

Expose Store.RecoverPointer(ctx, operationID) through worker-claim/recover before
any Active-dependent admission. Under the existing store lock, validate the
named operation/profile/CreateDigest and complete its missing active-pointer
publication only if no foreign active pointer or other nonterminal orphan
competes. The same pointer is idempotent. Malformed/foreign state refuses. Do
not pick an arbitrary orphan, create another operation ID, or interpret a
missing pointer as no active work. Keep Create's exact-retry behavior consistent.

### A1, file boundaries and required evidence

For A1, narrow the documented claims and remove the unused Recorder.status and
state-integrity-refusal/execution-idle-wait categories, as selected by the lead
and implementer2. Preserve the existing ordinary-switch lock timing; do not
claim maintenance-worker EX timing. Wait progress remains available through
operation status. Do not add telemetry or restore the removed surface.

Implementer2 owns libexec/workspace-maintenance.rb, affected workspace-host and
dev-session admission/restoration hunks; portal/internal/maintenance store,
startup/native/control types/tests; maintenance_control.go and
maintenance_cutover.go/tests; existing host/diagnostic regression tests and
owning feature/operation docs. Keep the existing package/helper install contract
and sole writer. Minimum focused evidence before commit/review:

- Crash/failure before restoration, after one writer restores and after all
  effects before finalize, on cancel and successful/source-recovered paths;
  recover retries only owned effects and ordinary admission remains fenced.
- Consumed launch before exec failure, live exact adoption, proven terminated
  replacement, repeated recovery, stale/foreign tuple, PID reuse, ambiguous
  listener/cgroup/unit state and multiple services without restarting successes.
- Compaction/image/inert history plus genuine wait; historical closed child
  accepted passively; pending/loaded/missing child or command proof refused.
- Cancel after refusal persistence/before discard and after discard/before
  receipt; prepared-journal/submitting-ledger race and Unknown retained.
- operation.json/active.json interruption recovered through the shipped
  worker-claim path, with foreign/malformed/competing orphan refusal.
- A1 documentation matches ordinary-switch lock-only timing and operation-status
  waits, with unused status categories removed. Retain the reported focused
  diagnostics result (15 tests, 638 assertions) and completed lead writing pass;
  no additional telemetry implementation or category tests are required.

Implementer1's existing VM file needs a bounded replacement of its unconsumed
ExecStartPre fault: fault AFTER durable grant consumption and BEFORE successful
startup/finalization, prove the consumed invocation terminated, remove the
guest-only cause and recover the same operation/activation tuple. A guest-only
barrier after observing the consumption record may terminate that exact fixture
process; never add a production fault switch or signal any source/live session.
Assert retained old attempt, one authorized replacement/new InvocationID, exact
target/argv/profile, no second source HUP, successful native verification and
restoration-before-terminal. Keep the earlier pre-activation source-recovery
case unchanged. Lead assigns this VM edit after owner2 freezes emitted fields;
architect performs no application edits or execution. Quick checks, committed
independent rereview, then exact-native and real-profile VM acceptance remain
required in that order. None of those longer checks has run or been waived.

## Baseline refresh assessment: default 76c9ad4f

Read-only assessment against clean feature
3f29d53c209c0f964a68eb49581694c892a07744, tree
7ba47bdcdf8c6b5f258b0bfdc0005701056c3bc2. The locally fetched origin/master is
76c9ad4fbd877992464d2a7f2a1a2fe60db043b1; its sole parent and the feature's
merge base are 2caa94192dcd058d7ba030d9ef7830a18c0ea0d6. This assessment did not
fetch or claim a new remote observation; owner0 supplied the fresh SSH receipt.

That one default commit changes only docs/session-archive-recovery.md,
portal/cmd/workspace-portal/archive_explicit_test.go and
portal/internal/workspacecodex/archive_explicit.go/test.go (+312/-37).
None overlaps the feature's changed files. Recommendation: ordinary rebase
preserves both supported behaviors without an additional application change.
No merge simulation/rebase or checks were executed for this recommendation.

The change gives only ancestry-proven native utility descendants the embedded
client's raw Interrupt callback, after rechecking exact child ID/cwd/parent.
Retained roots/members still call workspacecodex.Client.Interrupt. On our branch
that wrapper first persists maintenance SuppressActive, then preserves managed
retry cancellation and uncertain-submission refusal before native interruption.
The new descendant path skips managed membership/retry enrollment; it does not
skip a maintenance participant's Stop record: temporary utilities are not
retained participants and have no maintenance resume obligation. Maintenance
inventory blocks unowned active descendants, while its passive descendant proof
still requires resolved effects. Do not put utilities back through managed retry
admission or use archive's destructive helper for maintenance readiness.

The callback changes no outer lifecycle/package locking. Shipped explicit archive
executes under with_lifecycle_transition's shared package lock; maintenance takes
EX and checks unfinished lifecycle journals before draining writers/HUP. Retained
identity/readiness rejects PendingLifecycle. Browser mutation admission also
fences a new archive request during maintenance. An already admitted CLI archive
can finish while maintenance is waiting, invalidating its participant/lifecycle
proof; it cannot run through maintenance's EX cutover. An uncertain archive keeps
its own journal and blocks cutover until its original recovery finishes. Direct
internal helper invocations do not acquire these outer locks by themselves; the
new callback neither adds nor changes that existing caller contract.

No archive/retry/maintenance schema, capability, native input, launch policy or
client API changes in the new default. Held prompt capture before queue deletion,
goal pause, parent-first shutdown/resampling, child-first retirement and uncertain
managed-submission fences remain archive-owned behavior. Maintenance retains its
distinct no-queue/goal-rewrite/no-lifecycle contract. Original archive recovery and
the additive maintenance capability comparison remain intact.

Minimum affected verification after the lead-owned rebase/fold: run the new
TestExplicitArchiveCommandInterruptsNativeWatchers cases (root/member ownership,
lost reply, uncertain managed submission and changed descendant identity),
TestExplicitArchiveNativeDescendantsStopsParentsAndResamplesConcurrentSpawns,
existing explicit-archive queue/SQLite recovery tests and teamruntime explicit
archive consumer tests. Include current maintenance Stop/continuation barrier,
descendant proof and host archive-recovery compatibility tests in the planned
quick batch. Existing package compile/pin checks and final affected-lane review
must use the new exact head. No new test framework or native/VM scenario is
required solely by this baseline change. Preserve rebase range-diff evidence;
old full-tree/package derivation evidence is not new-head verification.

## Baseline refresh assessment: default d0e4318c

Read-only assessment while feature HEAD remains
fb77a6099102fcee192b469b184fc66185c10bae with owner2's observer/lifetime edits and
owner0's reserved dependency pins in progress. Exact default ancestry is
76c9ad4fbd877992464d2a7f2a1a2fe60db043b1 →
dd445cb0627f93375f1378af6b59d30ef8b34875 (lazy session directories) →
d0e4318cb1872feb69f3109f032870c310f14bdf (passive archive-repair corroboration).
The two commits change 18 files, +1441/-123. Only server.go and
docs/workspace-portal.md overlap the committed feature's changed paths; their
actual hunks are separate. No rebase or merge simulation was performed.

Recommendation: an ordinary rebase after all owned source/pins are committed and
clean can preserve both behaviors. No semantic source fix is required by the
inspected upstream delta. Owner2 owns any lifetime/admission conflict resolution;
keep both the new GET directory route and maintenance admission/control routes,
and both directory documentation and maintenance/shutdown documentation. Preserve
upstream app.js/templates and their coordinated v65 cache key; this feature's
maintenance UI uses separate assets, so these are not competing implementations.
Recheck the final committed patch rather than assuming today's dirty snapshot is
the eventual rebase input.

The archive change replaces a direct latest-turn read with the existing
ReadTurnState and a fresh ReadThreadMetadata(excludeTurns=true) after terminal
history. Exact accepted turn identity remains mandatory; either active activity
sample keeps repair pending, completed needs idle on both sides, and cold/unknown
or unsuccessful inactive results refuse. This is terminal-outcome corroboration,
not a pending-MCP proof and not a substitute for continuous event coverage.
ReadTurnState already exists in selected codex-web and is promoted through
workspacecodex.Client; it uses the existing HistoryReader, not the retained
activity observer. The repair still uses its original 30-second admission call,
message identity, polling and operation context. No new subscription, independent
worker, shutdown join or durable format is introduced. Preserve Close's park
archive preparations → cancel operations → join → close native/history ordering;
the new passive reads must finish/cancel before the writer-drain reply. Never keep
archive polling alive as part of the read-only observer tail.

The directory route uses r.Context(), the existing four-slot review reader and
its four-second deadline; directory descriptors and cursors are request-local,
with context checks during scanning. It has no native client, activity map,
background task or private-control dependency. It remains available as a read
before drain; HTTP cancellation/draining must include it before tail-only mode.
Neither upstream commit changes Server.Close, activity.go, main.go, systemd
units, maintenance journals, native launch inputs, package capabilities or pins.
The additive directory cursor/API is request-only; the legacy files endpoint is
retained. No new client API, persistent reader gate or migration is needed here.

Minimal affected checks after the eventual clean rebase: the existing archive
preparation suite (including the added status matrix, observation refusals,
active cancellation and restart/accepted-delivery cases), HTTP shutdown and
retained-tail quick/race tests, directory reader/handler tests and the shipped
source-files browser/asset-version checks. Keep the existing cancellation/join
case for an admitted archive read within owner2's lifetime coverage; do not add
a new VM scenario solely for this baseline. The upstream archive VM change adds
an assertion that its held repair is running before restart; preserve it. Existing
maintenance native/VM acceptance and affected final review remain required at
the eventual committed head. None was executed for this assessment. Deployment
approval remains withdrawn and integration remains unapproved.

## Evidence limits

A prior read-only service metadata sample measured portal stop 29.647147 s,
Codex 3.397951 s, router 0.008458 s and coordinator 0.035227 s. Samples may be
from different operations; never sum them or call them total activation.
Portal's later 144.100575 s inactive gap is downtime, not stop work. The HTTP
cancellation gap is consistent with the portal sample, not proven attribution.
Installed portal drain and deferred startup already avoid the old source's
repeated restart problem; preserve these behaviors.

## Shared implementation and deployment boundaries

Source edits and checks use disjoint ownership. Serialize each runtime whole
stage+commit batch with operation-scoped flock at
`/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed/runtime-git.lock`,
using exact owned paths, normal Git locks and hooks. Tests remain unlocked.
No per-command lead approval or commit slot is needed.

Configuration owns privileged host substrate through channel dev-workspace,
role/input devWorkspace. Workspace application selection remains
inputs.vpsfree-dev-workspace.inputs.dev-workspace and the workspace USER
PROFILE. Preserve the extension and sibling input graph. Prepared system
substrate is deployed first, then user-profile application, with matching
runtime selections and bin/check-dev-workspace-deployment verification.
Builds/copies and applicable review precede machine reservation/activation.
The lead records exact system/profile/native/full-input identities and handles
reservations, actual deployment and separate integration approval. This brief
performs no deployment or session lifecycle action.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/

## Moved-workspace baseline assessment, 2026-10-29

Status: READY for lead release of ordinary baseline adaptation, with the bounded
owner routing below. This is not native acceptance or a release of HUP, VM,
deployment, integration or live home migration. The separate admission capability
question remains OPEN. User scope is “workspace has moved, look over changes and
rebase accordingly”; it does not authorize a native fork or unsafe drain order.
Deployment approval remains withdrawn and integration unapproved.

Session/current and absent environment markers agree with the trusted binding;
the workspace root is unchanged. The same-session roster retains Astra/xhigh/write
for architect0. Installed skills now resolve below
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/skills`.
Current workspace procedures, repository instructions, package/switch guides and
the update-skill chain were read as compatibility guidance, not execution
authorization. Cross-session communication remains lead-only and separately
approved; no peer-session records or transcripts were used.

### Exact comparison and provenance

The fresh SSH/default and preservation authority is owner0's
[inventory](moved-baseline-inventory.md), with full trees, patches and graphs in
[before.json](moved-baseline-20261029/before.json) and
[inventory.json](moved-baseline-20261029/inventory.json). All four old bases remain
the merge bases; all four registered worktrees were clean at that checkpoint.

| Repository | Old base → reviewed feature head | New exact default |
| --- | --- | --- |
| codex-web | `58300182763a01de7248ddf7c6cb9a4f0c6216cb` → `b7940de051e56a2d98f109bc8149544312bc21ba` (3 commits) | `f6f4a187509b3bebfc81585c535be856eaab0d04` (2 upstream commits) |
| dev-workspace | `d0e4318cb1872feb69f3109f032870c310f14bdf` → `55b878732f1b713173b1d22a67d86ba122f41133` (7 groups) | `cc0d452a0653a112c8a013492c1734d9554bb909` (2 upstream commits) |
| workspace | `668291226733ffdb18fe94588078994af02a8594`, no feature commits | `5fc7000f8a5fd1aa1f60c9731cbbb4b8c59a2e13` |
| vpsfree-cz-configuration | `2d6837f0b9582bbd812ecccf6cd59b5685029e0a`, no feature commits | `584691d9b96ce1555a5787a0a1d999eeb528811f` |

Preserve old reviewed ranges/reports, diagnostic failures and preservation refs.
The old runtime tree is `86bd5d2994012b2c495e461f19e6a63a5beff494`;
client tree is `39c2892dca3e7745fe7f888c04bf3ca66e633624`. Compare each eventual
new range with these ranges, separately accounting for upstream content,
regenerated pins and the semantic corrections below. A new base is not blanket
patch equivalence or inherited runtime acceptance. Maintenance schema1 remains
introduced directly in unreleased/undeployed feature history; do not add a
transitional migration. The upstream private-home/native-state migration is an
independent existing baseline contract, not a feature migration to rewrite or
repeat. Preserve all recorded predecessor/deployed identities without claiming
rebased nonancestor commits were literally merged or deployed.

### Compatibility findings and required merge behavior

1. **Private storage is registry-owned.** Runtime `7d116358` derives home from
   state root plus registered workspace name, explicitly pins CODEX_HOME,
   CODEX_SQLITE_HOME, sqlite_home and log_dir, and adds launch.storage to the
   schema1 registration marker. Missing storage remains decodable but requires
   restart; present incorrect storage is malformed. Keep the missing retained
   database/rollout and symlink refusals, private skills installation and all
   portal, terminal, provider and archive-recovery environment changes. Do not
   fall back to ~/.codex, inherit caller storage overrides or create empty state
   for retained roots. Recovery is forward-only; rollback to a shared-home
   package is unsupported. This rebase runs no migration or service action.
2. **Actual restart admission survives; diagnostics need alignment.** At old
   feature `libexec/workspace-host:2360`, codex_restart_required? calls
   registration_restart_required? → marker_has_semantics?. Preserving upstream's
   new storage check in that function therefore preserves the real restart
   predicate. Contrary to the preliminary hypothesis, switch_decision is only
   diagnostic output (`:747`), not restart authority. Its separate projection in
   `libexec/workspace-maintenance.rb:486` and closed checks/reasons in
   `workspace-switch-diagnostics.rb` omit storage and can falsely print
   keep-native for a missing-storage marker. Owner2 must align this projection
   with the existing authoritative comparison, with a truthful bounded storage
   mismatch reason. Do not change restart admission, add telemetry or expose
   storage paths/credentials. Preserve the upstream missing-storage regression
   and test the actual decision plus its diagnostic for exact/missing/wrong
   storage, including otherwise identical native/registration inputs.
3. **Combine launch preparation before grant consumption.** The textual overlap
   in run_codex must retain maintenance_native_admission! first, upstream
   prepare_codex_home!, exact registration and provider/storage preparation,
   and the storage-aware marker. Resolve these fallible launch inputs before
   maintenance_native_startup consumes the one invocation grant, then exec the
   selected native with upstream's explicit environment and storage arguments.
   Preserve the registration-target selection and provider-reservation gate.
   Do not drop the startup grant, move its consumption before private-state
   validation, or substitute a separate launch. Storage is derived from the
   existing state/workspace identity; no new persisted grant field or schema is
   required by this merge. Existing exact operation/package/profile/unit/native/
   registration-digest plus consumed PID/start/boot/Invocation/cgroup/listener
   reconciliation remains unchanged. Native proof captures the raw launch
   object, so its exact comparison also includes storage. The passive maintenance
   client remains socket-bound with state-owned submission ledgers; it is not a
   native-home reader and needs no new attachment or HOME-based authority.
4. **No observer/provider API or tail-lifetime conflict was found.** Client
   `ba8dfdd` extends prompted naming and state-upgrade fixtures to 0.165;
   `f6f4a18` changes an asynchronous upload test. Only docs/reference.md overlaps
   the feature. Preserve both upstream support and the observer/freeze,
   structured-error and ConditionalSteer contracts; no generic Send change.
   Runtime `cc0d452a` allows existing cold activity reads for verified idle
   recovery holds. It changes browser scheduling/tests, not Server.Close,
   native subscription, retained observer ownership or shutdown joins. Keep
   unavailable-recovery refusal and no activation on timing reads. These reads
   never supply maintenance coverage or remove a recovery hold. Preserve the
   shared transition/admission locks, writer drain, Stop/Unknown and observer
   same-PID/read-only-tail invariants.
5. **Fixture assumptions need owned adaptation.** The maintenance VM still seeds
   token/config under ~/.codex. Owner1 must use the exact registered fixture home
   `~/.local/state/dev-workspaces/codex-homes/fixture`, matching upstream
   nix/tests/session-creation.nix, including the host tokenFile path. This is
   disposable setup, not migration of live state. Retain every scenario and
   state/continuation/Stop assertion. The tagged native fixture has exact0.164
   version, authority and schema/source assumptions. Owner0 must keep historical
   evidence separate and adapt the selected-version prerequisite consistently
   before any future0.165 run; do not weaken the exact-version guard or globally
   relabel old sleep/command/event observations as0.165 evidence. Any actual
   protocol difference returns for design disposition; it is not a reason to
   hold the ordinary rebase.

### Owner packages and dependency order

- **Owner0, mechanical baseline and pins:** rebase the three client commits onto
  exactf6f4, preserving both reference sections; check and report the new range.
  Feature publication remains lead-released after checks. Rebase the seven
  runtime groups onto exactcc0, coordinating substantive conflict resolution
  with owner2 under one serialized Git operation. Regenerate one final client
  pin stream against the published rebased client in exactly flake.nix,
  flake.lock, portal/go.mod, portal/go.sum and nix/workspace-portal.nix using the
  standard Go/scoped Nix/vendor workflow. Retain every non-client cc0 input,
  especially llm-agents `91ff550fe42d4dd51dcf8b6bad87a0134fe7f314` and native0.165;
  never replay the old ea188/native0.164 graph over it. No local provider override
  or invented checksum. The empty workspace/config branches can advance to
  their exact defaults independently; shared master/records stay untouched.
  Later composed feature pins remain a separate lead-assigned step through the
  existing nested workspace input and configuration channel, preserving extension
  `767dfd587e346168e1443e65ccdb67ce748f3fe3` and the private credential path.
- **Owner2, bounded host integration:** owns the run_codex merge semantics and
  storage diagnostic correction above, their Ruby regressions and relevant
  runtime guide text. Preserve archive recovery's exact original fields and
  maintenance-reader gate while accepting upstream home argument changes and
  its test fixture path. No new native protocol, maintenance schema, recovery
  mechanism or public client API is justified by these deltas. Coordinate
  overlapping hunks with owner0; no simultaneous index/ref operations.
- **Owner1, existing VM file:** after baseline paths/selection are settled, adapt
  only the guest private-home setup in nix/tests/workspace-maintenance.nix and
  source-only receipts. No VM/native/build execution. Owner0 retains the tagged
  native fixture; no extra scenario or fixture framework is needed for rebasing.

### Checks, review and unresolved acceptance

After owner release, minimum quick evidence is new-range/whole-tree comparison,
normal formatting/hooks, focused client observer generation/freeze/typed-close/
steering checks, runtime all/tagged compile, pin consistency and fresh vendor
derivation evidence. Owner2 covers private-storage restart/diagnostic agreement,
run-codex refusal-before-consumption and explicit storage arguments, existing
startup recovery, maintenance restoration and archive-recovery regressions.
Retain upstream idle-timing browser/held-read tests and existing HTTP drain/tail
checks. Owner1 uses format/parse/embedded-Python AST/evaluation only. Select the
smallest established commands in each Nix environment; long or uncertain checks
use the required watcher after lead release. No checks were run by this design
assessment.

Affected independent review must assess the combined host launch/storage/recovery
contract, diagnostics, fixture paths/version assumptions and complete new history/
pin/migration provenance. Prior reviews can identify unchanged feature behavior;
they do not cover these semantic baseline interactions. Native0.165 source/schema
and actual maintenance evidence remain separate prerequisites before claiming
support. The0.164 pre-event false-idle diagnostic and source-permitted destructive
HUP interleaving remain historical facts at their exact revisions. Neither their
presence nor absence in0.165 was established by this initial rebase assessment;
the separately commissioned source comparison below supplies the later scoped
conclusion. No native investigation was needed to route the rebase itself.
Keep unseen-successor admission OPEN, with no
new HUP ordering, forced signal, sample-as-atomic proof or acceptance waiver.
Native/VM execution, live bootstrap/profile activation, deployment, integration,
reservation and lifecycle actions remain held. Lead owns release and tracking.

### Selected 0.165 admission/drain source comparison

Status: bounded source assessment complete. The known admission-to-running-count
handoff gap and interrupting teardown remain source-permitted in the selected
0.165 source recipe. Safe general natural-idle/bootstrap cutover remains
OPEN/NOT READY. This is not an executed0.165 failure, a broad assessment of every
native mode, or a reason to hold the independent ordinary rebase/pin work.
No HUP ordering change, source package or native experiment is released.

The comparison used HTTPS reads of the previously cited chain only. Annotated
tag rust-v0.164.0 resolves through tag object
`fe3b29455488c2e189e43ad5526a107900c5e1b7` to commit
`6aaac694803004a63c6f393d153c96d22521a6b9`; rust-v0.165.0 resolves through
`e374836b2728d9b7aa981c2902649e640a2edaa8` to commit
`360319d8dee62d87e2d59fc0c21805d79519cfed`. Final file comparisons were repeated
at those immutable commits. Paths and line numbers below are relative to
[0.165 codex-rs](https://github.com/openai/codex/tree/360319d8dee62d87e2d59fc0c21805d79519cfed/codex-rs).

| Link in the previous chain | Exact 0.165 source and comparison |
| --- | --- |
| Close admission and retain submission permits | `app-server/src/turn_admission.rs:35–81` is byte-identical. `message_processor.rs:1006–1071` retains the request permit through handler return; that block is identical. The only file change adds ThreadMemoryRead dispatch. |
| Register task before acknowledgment, without a listener handoff | `core/src/session/turn_input.rs:406–447,492–622` still scopes the permit to preparation/start and returns Started after spawn/start_task. `core/src/tasks/mod.rs:385–439` is identical: Tokio spawn and RunningTask registration do not await the App Server running-count update. `tasks/regular.rs:48–52` still emits TurnStarted from the independently running task; that file is identical. |
| Return start response | `core/src/session/handlers.rs:566–577` sends the Core submission result; this file is identical. `app-server/src/request_processors/turn_processor.rs:661–735` returns an InProgress start response, also in a byte-identical file. `message_processor.rs:1935–1946` sends it and returns, permitting the outer admission guard to drop. |
| Count only after asynchronous event handling | `request_processors/thread_lifecycle.rs:343–388` dispatches the event; `bespoke_event_handling.rs:160–165` calls note_turn_started. `thread_status.rs:147–153` sets running=true and is byte-identical. `request_processors/thread_processor.rs:3849–3851` still returns that watch count, not Core RunningTask/diagnostics. |
| Finish graceful drain on two zero counts | `app-server/src/lib.rs:226–237,263–306,1080–1112` is unchanged: first HUP is GracefulOnly, begin_drain closes admission, active permits are sampled before running count, and zero/zero selects Finish. All production lines1–1573 are identical; the file change moves tests out. |
| Interrupt any missed task during ordinary teardown | `lib.rs:1364–1373` still calls shutdown_threads when not forced; `request_processors/thread_processor.rs:1340–1350` invokes bounded shutdown. `core/src/thread_manager.rs:1466–1485` calls shutdown_and_wait; `session/mod.rs:1176–1184` submits Op::Shutdown. The unchanged handlers at293–318,353–354,723 abort all tasks with Interrupted and terminate unified-exec processes. `tasks/mod.rs:957–998` still cancels and aborts the task handle after its bounded wait. |
| Queue consumption and goal continuation | `ext/queue/src/service.rs:439–457` and `ext/goal/src/runtime.rs:490–516` are in byte-identical files. Queue records are deleted on Started, without waiting for listener accounting or turn completion; a later abort has no compensating requeue in this dispatch. Goal starts use the same start_turn_if_idle path. |

Relevant changes do not repair the handoff. The0.165 pending-message-wake change
revalidates a reserved wake's configuration before consuming mail
(`turn_input.rs:728–758`, `tasks/mod.rs:485–530`) and marks interrupted reserved
wakes as well as tasks (`tasks/mod.rs:922–936`). It does not transfer the turn
permit into RunningTask or synchronize acknowledgment with ThreadWatchManager.
The new PrivateSessionEvent branch/filter affects private-review observer events,
not the TurnStarted count path. Thread resume/model-context and attached-thread
changes do not change the cited count source or shutdown function. No new
capability search or proposed use of these additions was undertaken.

The resulting permitted schedule remains: a client or automatic start registers
unfinished work and returns Started; its permits drop before the listener
processes TurnStarted; first HUP closes admission and observes zero permits and
zero watched running turns; Finish disconnects and proceeds into Op::Shutdown,
which interrupts that task. No second signal or forced shutdown is needed.
Sampling permits first does not create the missing ownership transfer. A queued
input can already have been deleted on Started. Source-recovery journals cannot
undo that interruption or reconstruct consumed input. Clean process exit still
does not prove uninterrupted work. The actual0.164 false-idle diagnostic remains
the only executed evidence cited here; it sent no HUP and is not relabeled0.165.

**Selected package provenance and limit.** Runtime cc0's flake selects
llm-agents `91ff550fe42d4dd51dcf8b6bad87a0134fe7f314` and directly consumes its
packages.x86_64-linux.codex. That revision's package dispatch calls
packages/codex/package.nix without source/version overrides; hashes.json selects
0.165.0, source hash `sha256-b9PpwNQeZsJIN4wbGA3FLfWAKd2EDMN5E/zj/Y62/vk=` and
cargo hash `sha256-KKC/uHE2RWq0U7FmXA+TKTlFf/d8vYe6/G8gl78bW+g=`.
The sole selected source patch, daemon-nix-store.patch, changes only
app-server-daemon/src/prepare_install.rs (store package selection/updater/GC
root), not the inspected chain. The webpki cargo patch is conditional on
version<0.164 and is not selected. postPatch changes that install file and a
chatgpt recursion limit; preBuild changes compilation settings. Runtime
nix/codex-package.nix copies/materializes the executable/resources without a
Rust patch. The ordinary cc0 run_codex invokes app-server --listen without
--managed-daemon; CLI mapping is unchanged and runtime options still default
managed_daemon=false (`lib.rs:493–502`), so snapshot_finished starts true.
Private-home/storage arguments do not alter this shutdown mode.

This establishes applicability at the selected source-recipe level. No binary
was executed, no fetched-source NAR or built executable was independently
matched, and no currently running daemon identity was inferred from the package
pin. Those remain separate exact-artifact acceptance obligations. Reproducible
source fingerprints: identical turn_admission.rs SHA256
`ef33c73b7d69b32766471eb998489564585bd484d0e2ef49e4833065f02d84af`;
0.165 app-server/src/lib.rs SHA256
`314e9b2fe129e053b8c7cf261c366a19f9df681f9bc2c7288761d695152fad2f`;
selected daemon-nix-store.patch SHA256
`5956d86812387d67a377a853e1939f90f4fdf886440ed80b2326e43c99d4cc1a`.

Final rebase receipt/review should retain this version-scoped blocker alongside
the historical0.164 diagnostic, without claiming native acceptance or reopening
the rejected earlier-HUP proposal. Existing managed-writer exclusion, captured
idle reproof, continuously covered actor proof, Stop, Unknown, one-HUP intent and
immutable-target recovery remain necessary but do not close this native gap.
No further search, implementation or experiment is proposed by this appendix.
Native/HUP/VM holds remain; deployment withdrawn, integration unapproved.
