# Worker monitor visibility — design and implementation brief

Design owner: `architect0`. Updated 2026-11-30 after the user authorized
implementation and fixes for frequent activity/timing unavailability. The monitor
brief below is sufficient for release by the lead. Activity diagnosis is a
separate package; it does not block disjoint monitor work. Lead owns plan/state,
worktree/branch setup, allocation, acceptance and commit windows. Architect edits
this document only and makes no commits. Merge and deployment are not authorized.

## Current implementation brief (2026-11-30)

This section supersedes provisional implementation details in the accepted
2026-11-29 proposal retained below. The user-facing scope remains read-only
monitor visibility and a separate bounded activity/timing repair; no controls,
new wake behavior or new monitoring subsystem.

### Current sources and relevant changes

Verified session: `2026-11-29-worker-monitor-visibility`, trusted workspace
`/home/aither/workspace/ai/vpsfree.cz`; both shell identity markers absent.
`dev-session current` in the bound tracking directory agrees. Saved roster and
architect/implementer access checked. Workspace routed procedures are unchanged
since the prior read (latest relevant commit 2026-11-27, no local diff); repository
AGENTS and documentation skill were reread.

Canonical bare clones remain `repos/dev-workspace.git` and `repos/codex-web.git`.
Read-only SSH remote-master checks on 2026-11-30 matched:

- DW: `857b16b75e7958f7595a661a0c8779120cdf2e7e`.
- CW: `f7b22deccea4dad0bb222dc982e84f905ca3b88a`, also DW's current Go dependency.

Lead created the clean feature worktree
`worktrees/2026-11-29-worker-monitor-visibility/dev-workspace` at that DW base,
branch `2026-11-29-worker-monitor-visibility`. Implementation uses that worktree.
No codex-web change is needed for the monitor feature. If diagnosis establishes
a dependency defect there, return the additional repository scope to the lead.

Important new invariant: DW `portal/internal/monitoroperation/types.go:20` now
separates `RootThreadID` provenance from schema-3 `LeadThreadID`.
`Owner.LeadTarget()` selects the immutable saved recipient; `SameLeadOwner`
adds target equality to `SameOwner` (`service.go:38`). Current binding resolution
is in `NativeAuthority.Resolve` (`authority.go`) and is used by delivery. Never
attach an older root-target monitor to a newer provider child, or rewrite its
recipient. UI `app.js` and resource navigation remain as inspected yesterday;
activity.go and provider/binding paths changed materially and must be diagnosed
against today's head.

### Settled read API contract

Add `GET /api/sessions/{slug}/monitors`, routed beside `team-stats` in
`web/server.go`, with no mutation method. Implement a small typed projection in
the existing monitor domain and a portal adapter/handler. Do not expose MCP
`status`, `Store.Get`, delivery reconciliation or effect admission as a browser
operation. Reuse strict atomic snapshot readers `Store.List` and
`Store.ListObservers`; they support native, Pi and direct-CI records.

Response fields (names are the shared backend/UI contract):

```text
availability: available | unavailable | unsupported
observation: opaque current session observation identity
observedAt: RFC3339 time of this admitted projection
notice: optional {code, message} with safe bounded display text
items: MonitorView[] (empty only means none when availability=available)

MonitorView:
  id, label, createdAt
  owner: {member, threadId}
  recipient: {member, threadId, current}
  executionOwner: runtime-ci | native
  source: {kind, provider?, repository?, workflowId?, runId?, runAttempt?,
           commit?, revision?, url?}
  phase: starting | observing | terminal | detached | archived | unknown
  effective: boolean
  health: {state: current | pending | held | stale | unknown,
           observedAt?, lastAttemptAt?, supported: boolean, reason?}
  result: optional {outcome, conclusion?, exitStatus?, recordedAt}
  notification: {state: none | pending | held | submitting | accepted | canceled,
                 reason?}
```

Use absent/null values for unknown facts. `member` is the saved logical address
(`lead` in current registered contracts); `threadId` is an identity already
exposed by conversation/Team views, not a browser-supplied routing selector.
Only `recipient.current=true` matching the displayed thread may contribute to
its badge. Native IDs from retained previous recipients may appear in details
but never become an authority to load, send or retarget them. Derive summary
counts from these same items in the UI; no second endpoint or activity snapshot
field is required. A terminal result wins over observing phase and a launch
state; at most one count per monitor, independent of event count.

The handler resolves the trusted session, backend and current recipient under
existing read admission, then rechecks the identity after the snapshot/probes.
Use the same session observation identity mechanism as resource reads; require
the page's `X-Session-Observation` header and reject a mismatch. For Pi, reuse the
current scoped read/generation checks (`scopedPiConversationRequest`,
`withPiSessionRead`); backend differences belong in these adapters, not UI
branches. Current target comparison must cover schema-3 provider binding and
Pi session/member incarnation. Historical records of a different incarnation
must not leak into the current session. A retained same-session previous lead
target can be shown with `current=false`.

List admission is separate from live execution proof. When the admitted retained
session/observation and strict saved root/incarnation match, stopped/archived
records remain visible even if `NativeAuthority.Resolve` cannot prove a current
ready schema-3 target. Mark recipient noncurrent and health held/unknown; retain
known outcomes. `ObservationIdentity` survives accepted tracking-directory moves.
Do not make the entire list unavailable solely because the runtime is stopped;
unreadable/conflicting session/backend/observation admission still is unavailable.
Probe only same-current-owner utility IDs on the selected matching socket under
current runtime admission. Old targets or provider/epoch uncertainty need no new
original-provider reader: show retained facts with unknown health and no probe.
For legacy owners, obtain the current provider from the existing disk-only
`providerState` and `State.Provider(slug, exact retained root)` when validated
catalog/state exist; bare `NativeAuthority.Resolve` leaves that field empty.
Missing or uncertain provider evidence keeps health unknown. Do not assume a
provider or add a native provider lookup; schema-3 retains its binding resolver.
R1 compatibility clarification: an absent optional legacy provider catalog/state
is not a failed recipient-identity proof. Continue the existing admitted
authority/recovery checks and preserve `recipient.current` when they establish
the exact retained target; this also preserves its **Result ready** indicator.
Unknown provider limits native execution-health proof only. Genuine malformed,
conflicting or held admission still refuses/degrades through its existing rules;
do not reinterpret those failures as optional absence or add a provider fallback.

`recipient.current` describes identity only: admitted current owner plus
`SameLeadOwner(saved, current)`, without epoch or provider equality. Those saved
fields are execution provenance, not a new recipient identity. Native probe/
effective eligibility separately requires original epoch/provider proof; failure
there does not make a known same recipient noncurrent. Direct CI may remain
effective after ordinary explicit runtime reactivation under current admission,
fresh validated source/poll evidence and the same exact recipient, despite a
changed registration epoch/provider. Never relax exact saved lead-target equality.

Absent store is supported-empty. Malformed/incompatible/unreadable state is
unavailable, never zero. A missing deployed route is unsupported to the new UI.
Read support is distinct from monitor-start support and health support. Map Pi
records to the same DTO, even if current live health is unavailable. Preserve
existing session privacy/access and exact method/path validation. Allowlist
source fields; omit raw brief/argv/environment, prompts, paths, policy, socket,
evidence text and receipts. Use generic safe diagnostic codes/messages, not raw
errors. Construct/validate GitHub HTTPS run-attempt links from validated identity;
escape all rendered text. No new store schema or migration.

### Passive health: bounded decision, no heartbeat subsystem

Effective means a current recipient's nonterminal monitor is actually observed
running, with continuation not canceled and no known observation hold. It is a
display fact, never permission to dispatch or proof an external command started.

- Direct CI: use its existing `Remote.ObservedAt`, poll receipt and phase. A
  validated nonterminal remote observation within **60 seconds**, no recorded
  poll failure, no detach/quiesce/archive, matching current owner and ordinary
  read-proven provider/runtime admission gives current health. Before the first
  valid observation use pending. Old observation or a newer failed poll gives
  stale/unknown with the last successful time retained. This is a conservative
  display threshold, not an SLA or command timeout. Do not poll GitHub on GET.
  A normal in-flight poll does not erase healthy prior evidence: intent/running
  receipts may retain current health only when their epoch matches the already
  initialized portal observer epoch and the existing mutex-protected
  `ciPollController.OwnsPoll(id, receipt)` proves exact current ownership, with
  fresh prior Remote and no known poll failure. Epoch equality alone is
  insufficient. Missing controller/unowned receipt is unknown; no first Remote
  is pending. Joined success requires exit status zero; nil/nonzero status is
  observation uncertainty/failure, never failed CI. GET must not call the lazy
  controller initializer, create an epoch, or perform a native/provider read.
- Codex native utility: `ReadThreadMetadata(ctx, id, true)` is a read excluding
  turns; `ReadTurnState` is explicitly a bounded cold read (`CW
  codex/turn_state.go:36`, one latest turn). Under the original operation identity,
  verify saved project/thread/cwd and exact accepted launch turn. An in-progress
  matching turn in an active/idle native state is observed working/waiting;
  notLoaded, terminal, mismatched, unavailable or unknown evidence cannot be
  healthy. A terminal report or `terminatedAt` always overrides retained running
  labels. Use these existing reads directly, not `DeliveryService.Observe`,
  which publishes outcomes, and not activity-history backfill. Never load or
  resume a utility to obtain health.
- Pi: current `UtilityController` offers Create/Load/Bind/Lookup/Unload;
  `LookupUtility` proves a submission receipt, not present execution. Do not call
  effectful Bind/Load or infer health from Accepted. Read existing report,
  launch/termination and settlement facts; if no already-admitted passive
  health operation exists, return `health.supported=false`, state unknown,
  effective false. This explicit semantic limitation belongs beside the adapter;
  do not claim monitor reads themselves unsupported or invent new Pi execution.

Use request cancellation and a **5-second total snapshot/probe budget**;
concurrent native probes, if necessary, cap at the existing small read concurrency
(4). A failed health probe degrades that item without losing valid source/results
for others. Retain completed/history facts without probing their utility. No
persisted health, new background worker, retry loop or monitor engine changes.

Stopped/held/changed recipient and canceled continuation cannot imply an
automatic wake. A known delivery-only hold is shown separately as notification
held, leaving source observation distinct. Outcome accepted means notification
accepted, not resumed/complete. The existing activity model remains authoritative
for native activity, timing, questions and actual resumption.

### Settled UI and refresh boundary

Add a **Monitors** resource subtab and conventional table/expandable details in
`templates/session.html`, with styles reused from neighboring resource lists.
The existing hash handler already accepts any `data-resource-tab`; use
`#monitors`. Put nonterminal/attention rows first and terminal history behind a
disclosure. Keep multiple IDs/attempts distinct; show source, state, last checked,
recipient and outcome/notification details from the safe DTO. No action controls.

Implement rendering/count derivation in `static/monitors.mjs`, including its own
focused browser contract. Use one shared read per session page, the existing
page read cancellation/focus mechanism and admitted fetch function. Refresh on
first relevant display, focus and every **15 seconds while visible**; pause with
the page, abort obsolete selection reads and discard wrong-observation replies.
After **30 seconds without a successful snapshot**, the retained display is
explicitly stale and cannot contribute a healthy waiting badge. Use the existing
refresh-notice conventions rather than clearing known rows or flashing zero.

Place an adjacent small link beside the conversation activity label and in each
Team activity cell. For an idle recipient this reads visually as **Idle ·
Monitoring N**; working/approval/stopped statuses are preserved. Terminal pending
notifications use a distinct **Result ready** link; no terminal monitor remains
in the monitoring count. Retain zero-state list access via the resource subtab.
For unknown health show a monitor-status warning/link where relevant, not an
effective count. Selection and row thread IDs gate badges; unrelated idle members
never inherit the lead's monitors. Preserve keyboard navigation, link labels and
the existing status/timing DOM content.

### Package ownership and release boundaries

Lead accepts allocation and sequences Git/index operations; no package needs a
repository merge claim. Reconfirm capacity before assigning subsequent work.

| Package / owner | Exclusive deliverable and file boundary | Dependencies / acceptance and checks |
| --- | --- | --- |
| M1 monitor read API / implementer0 | New `monitoroperation/view.go`, `view_test.go`; new `web/monitor_view.go`, `monitor_view_test.go`; the monitors GET insertion only in `web/server.go`; monitor reference subsection in `docs/workspace-portal.md` and adapter limitation in `internal/agentbackend/README.md` | Sufficient brief above; lead's feature worktree. Strict native/direct/Pi projection and current target/observation checks; no read effects; safe fields and error handling. Focused Go tests in monitoroperation/web, including legacy/schema3 old-target exclusion and passive no-load probes. Ready to release independently of activity diagnosis. |
| M2 monitor presentation / implementer1 | New `static/monitors.mjs`, new `monitor_view_browser_test.cjs` and matching Go launcher if existing suite needs one; `templates/session.html`, monitor-only style additions; narrow module mount/selection wiring in `static/app.js` | DTO above is stable. Pure rendering/fixture work can start with M1 in parallel; endpoint integration follows M1. Linked recipient-only counts, conventional Resources UI, multiple monitors, terminal/delivery separation, stale/focus/late-reply behavior, keyboard/mobile checks. Do not edit activity calculation/presentation helpers. |
| A1 activity/timing diagnosis and subsequent scoped repair / implementer2 | Initially read-only source/live own-session evidence in `activity-diagnosis.md`; probable repair boundary is `web/activity.go`, its focused tests, activity presentation/refresh helper functions in `static/app.js`, and dedicated activity browser fixtures | Diagnosis assigned separately by lead. Record exact failing request/snapshot/identity/timing condition and smallest faithful reproducer, then architect settles remediation and lead releases edits. Never hide errors, relabel unknown as idle, invent historical time or change delivery admission to improve UI. |

`app.js` overlap rule: M2 owns only import/mount callbacks and distinct monitor
DOM wiring; A1 owns activity helpers/rendering/read freshness after release.
Before concurrent edits, owners exchange exact anchors and sequence any shared
function hunk through the lead. M1 owns the one server route insertion; a
diagnostic fix needing the same file must agree an edit window. New dedicated
tests avoid concurrent edits to the large shared browser contract. Documentation
edits are section-scoped; lead orders any overlap. Git commit/index/rebase and
generated outputs use lead-assigned exclusive windows regardless of disjoint code.

Quick matrix: none/one/multiple monitors; terminal while pending/held/submitting/
accepted; poll failure versus failed CI; canceled/detached; old native running
with terminatedAt; native exact active turn versus cold/mismatched utility;
Pi known result/unknown live health; schema-3 saved old lead; wrong incarnation;
unsupported versus empty; partial probe failures; paused/stale/focus/late replies.
Assert every GET leaves records byte-identical and causes no sends, loads,
GitHub reads, settings changes or reconciliation. Compare shared UI values for
representative native/Pi records. Check real rendered composition, not only a
standalone formatter. Timing totals and activity semantics must stay unchanged.

Use repository Nix tools, focused `go test -mod=readonly` and Node/browser
contracts first; implementers supply exact head, files, commands/results and
known gaps. Final independent review follows all intended commits/quick checks.
Then run applicable packaged/integration checks through the monitor workflow.
Reuse existing deterministic monitor lifecycle tests; a visibility change alone
does not require launching live CI or native watchers. A1's evidence will select
its additional regression checks. No live deployment/restart is part of this
authorization.

### Compatibility and pending activity decision

API/UI are additive; persistent monitor, receipt, binding and activity schemas
remain unchanged. New UI handles old server missing-route support explicitly;
old UI ignores the new endpoint. Native health/receipt/history are never mutated
to manufacture support. Deploy API/assets together only after separate approval;
recover forward under existing compatible-package rules without deleting state.

A1 evidence from implementer2 (2026-11-30, own-session read at 10:40:53Z): both
thread/activity endpoints returned 200 with coherent current thread/turn and
active/working state. The selected package's inspected activity/server/browser
source and Go/Nix inputs match DW `857b16b...`. This does not prove every failure
has one cause, but no provider mismatch was observed in that sample.

Source-proven refresh gap: `app.js` accepts transcript transitions in the sync
`apply` callback without invalidating activity. `refreshActivity` retains the
30-second idle interval even when a new active transcript contradicts old idle
activity. The server also caches idle for 30 seconds. Its observer forces only
the first event in an idle epoch (`idleWakeUsed`); if that event precedes the
actual transition and reads idle again, later transition evidence cannot force
another read. Thus a browser-only force is insufficient. This warrants a bounded
repair of read synchronization, not weakened coherence/identity checks.

### A1 settled remediation brief

Owner implementer2; sufficient for lead release once its compact diagnosis
record is delivered. Exclusive files: `portal/internal/web/activity.go`,
`activity_test.go`, activity transition/read helpers and conversation sync
`apply` in `static/app.js`, and `read_cycle_browser_test.cjs`. No codex-web or
API/schema change indicated. Coordinate exact app.js anchors with M2; monitor
mount callbacks remain M2's.

1. Key accepted transcript transitions by display binding, thread ID, latest
   turn ID and native status. Request an immediate activity refresh only when
   that key changes. Same-turn tool/transcript deltas do not force reads. If an
   old activity read is in flight, retain one latest transition invalidation
   and perform one follow-up after it settles; joining the old promise must
   not consume the invalidation. Keep existing single-flight, selection,
   pagehide/hidden/held and Pi scope/generation guards.
2. If fresh active transcript evidence still disagrees with an old idle
   activity result, use the existing active **5-second** cadence until coherent,
   rather than the idle 30-second cadence. No tight retries, repeated immediate
   loop or globally faster idle polling. Real failures keep normal backoff.
3. In the existing server activity cache, subscription events invalidate a
   **cached idle** display snapshot using minimal transient per-thread
   dirty/generation state. The subscription carries untyped notifications,
   including output deltas; events while cached activity is nonidle must not
   dirty that snapshot or force native reads. Continuous active output must not
   create perpetual stale/unavailable presentation. Active successor transitions
   retain the existing five-second cache budget and browser reconciliation above.
   Preserve last successful values/timestamp and failure/backoff. Coalesce
   events and bound event-driven native refresh to one per existing **1-second**
   observer cycle behind the existing per-thread read gate. Remove the rule
   that consumes the only idle wake before a meaningful transition. Do not
   reset nextRead to immediate on every event. An event during a native read
   must remain invalidated after that older read finishes; clear only the
   invalidation generation that read actually observed. A successful admitted
   nonidle read exits idle-event invalidation; later generic active events do
   not dirty it again. Return retained invalidated snapshots as stale until a
   successful admitted read refreshes them. Preserve current target revalidation
   and all execution-admission
   callers' requirement for independently fresh native evidence.
4. Distinguish transient refresh from genuine failure without inventing
   activity or timing. Preserve verified historical totals, coverage and their
   timestamps; do not extrapolate stale open intervals, reuse a previous turn
   as current, clear a genuine error, or infer idle from unavailable evidence.

Acceptance regression sequence: idle snapshot; harmless early event still
idle; actual new turn later; transcript observes it; coherent activity appears
without waiting an idle interval. Cover an old activity request in flight,
multiple coalesced transitions, same-turn deltas (no extra reads), an event
during a read, continuous idle events (1s floor), sustained active deltas (no
event-induced stale display or faster native reads), native failure/backoff, stop/hidden
and member/scope replacement. Assert unchanged historical totals/coverage and
late-response exclusion. Exercise real observer subscription/cache behavior in
Go fixtures and the composed browser sync in the existing activityPage fixture.
Focused Go activity and Node read-cycle tests are the initial batch; broaden
only for changed inputs or remaining concerns. This is a regression-tested
remediation plan, not a claim that it fixes all reported unavailability before
implementation evidence.

M1's DTO and read-only source model are independent; M2's adjacent indicators
avoid changing A1's activity calculations.

## Accepted proposal and original evidence (2026-11-29)

The following records the accepted suggestion and historical source basis.
Current implementation details and source heads are defined above.

## Recommendation

Keep the worker's actual execution state and add a linked monitoring summary:
**Idle · Monitoring 2**. Use the same summary beside the selected conversation's
activity and on the corresponding Team row. Clicking **Monitoring 2** opens
**Resources → Monitors** in that session, showing the monitors for that recipient.
Use the existing resource subtabs, badges, tables and expandable details. This
adds one resource category, not a separate dashboard or another activity system.

Example (illustrative names, not observed runs):

- Before: `lead — Idle`, with the detail “Idle · waiting for instructions”.
- After: `lead — Idle · Monitoring 2` → `GitHub · example/project · run 123,
  attempt 1 · Running · last checked 12 seconds ago · resumes lead` and a second
  independent row.
- Once that run finishes: `Passed · notification pending`, then `Passed ·
  notification accepted`. It stops contributing to **Monitoring** as soon as
  its terminal result is recorded. The other monitor remains counted.

The label explains a reason for being idle; it does not turn idle time into
working/waiting time. Existing answer/approval, stopped, stale activity and team
activity indications retain their meanings. A working lead can retain the small
monitor link without being called idle or waiting. Other idle members do not
inherit the lead's badge.

## Verified current behavior and source

Read-only canonical source inspection on 2026-11-29 used these exact revisions;
SSH `ls-remote origin refs/heads/master` matched both local remote-tracking heads:

- **DW:** `aither64/dev-workspace`,
  `e5b83540e8de9f9f787308675fb212e497afc233`.
- **CW:** `aither64/codex-web`,
  `2547d535eefd4154afef4125ea0fb76e5894a8b6`.
  DW's `portal/go.mod:7` selects this same codex-web revision.

Paths below are relative to those repositories at those revisions. No other
session content was needed. These are source facts, not verification of the
currently deployed package or a live monitor.

| Current fact | Evidence |
| --- | --- |
| New GitHub observations persist exact repository/workflow/run/attempt/commit and poll without a model utility. A terminal event stops further polling independently of notification delivery. Poll errors retain the last validated remote result. | DW `portal/internal/monitoroperation/observer_service.go:100` (`StartCIObservation`), `:224` (`ClaimCIPoll`), `:270` (`CommitCIPoll`); `observer_types.go` |
| Registration is owned by the exact current lead. Creator/owner and wake recipient are that lead; execution owner is separately `runtime-ci` or a native utility. Utilities are not Team members. | DW `portal/internal/monitoroperation/types.go` (`Owner`, `Launch`, `Operation`); `observer_service.go` (`StartManaged`); `docs/dev-sessions.md:248`; `docs/workspace-portal.md:1812` |
| Results have independent delivery states: pending, held, submitting, accepted and canceled. Eligible idle leads receive a new turn; active leads receive steering. Stops, prompts, provider pauses and uncertain/native-restart state can hold delivery. A saved event or queued input is not proof the lead resumed. | DW `portal/internal/monitoroperation/delivery.go`, `native.go:69` onward; `docs/workspace-portal.md:1880` onward |
| Cancellation suppresses unsent continuation but does not necessarily stop observation or external work. Native terminal `incomplete`, unknown receipts and unresolved effects retain their original recovery meanings. | DW `docs/dev-sessions.md:308` onward; `observer_service.go:175`; `types.go` |
| Durable native/Pi operation records and direct-CI observer records already have strict read-only listing paths. Their read snapshots do not prove effects settled. Absent stores read as empty. | DW `portal/internal/monitoroperation/store.go:284` (`List`); `observer_store.go:100` (`ListObservers`) |
| Pi has its own typed monitor owner, utility, report, delivery and settlement records. Owner validation requires the lead. Its utility tool factory exposes bound status/report only; these facts do not establish general Pi monitor-start support. | DW `portal/internal/monitoroperation/pi_operation.go:61` onward; `docs/pi-teams.md:418` onward |
| The visible idle explanation currently says “Idle · waiting for instructions”. Shared activity presentation has no monitor input; Team stats contain per-member activity snapshots. No verification-monitor browser list exists in the inspected templates/static code. | DW `portal/internal/web/static/app.js:835`–`:867`, `:5147` onward; `team_stats.go:19`; `templates/session.html:70`, `:349` |
| Shared backend operations expose native activity separately from application-owned features. Optional operations distinguish unsupported from unavailable, and display reads must not load workers or send input. | CW `conversation/backend/operations.go:56`–`:97`; DW `portal/internal/agentbackend/README.md`, “Identity, support and admission” and “Adding or removing a backend” |

## Ownership and display rules

Use three distinct concepts in the read model:

1. **Owner/requester:** the recorded lead and originating turn/input. Do not
   infer a different creator from a brief, transcript text or the current viewer.
2. **Observer:** runtime CI reader or the operation-owned native utility. Show
   this in details; do not add a fake Team member for a runtime observer.
3. **Recipient:** the exact retained conversation that will receive the event.
   Map it to the current `lead` row only after checking session/conversation
   incarnation and current binding. A reused slug, replacement member or newly
   selected conversation must not inherit an old monitor.

The existing registered contracts target the lead. Member-owned checks using
unregistered native delegation are outside this inventory: do not infer monitors
from sleep, tools or messages. This proposal adds no registration mechanism.

The following are **recommended presentation rules**, not new durable states:

| Evidence | Presentation / count |
| --- | --- |
| Current recipient, nonterminal source, unsuppressed continuation, and fresh evidence that its observer is effective | **Monitoring N**; when native activity is idle, **Idle · Monitoring N** |
| Registered but not yet observed/launched | **Starting monitor** or **Awaiting first observation**, visible in the list; no claim that monitoring is effective |
| Observation held, stopped, detached, or owner no longer current | Explain that state; exclude from current waiting count. Retained records may remain visible as history. |
| Observation still effective but automatic continuation explicitly held | Show **Auto-resume paused** with the known reason, separately from observer activity; do not promise that completion will immediately wake the worker. |
| Terminal event, delivery pending/held/submitting | Show result plus **Notification pending**, **Notification held** or **Delivery unconfirmed**; never count as monitoring. A terminal incomplete result says **Incomplete**, not successful completion. |
| Terminal event accepted | Keep result in completed disclosure; say **Notification accepted**, not “task complete” or “worker resumed”. Native activity remains authoritative for actual work. |
| Continuation canceled | **Notification canceled**; exclude from waiting count even if observation continues. Do not say the command or remote workflow was canceled. |
| Poll/read failure or stale evidence | Preserve the last known source state and its timestamp with **Update unavailable**. Never turn a read error into failed CI or missing data into zero. |

Freshness must use the evidence it describes: CI `Remote.ObservedAt` is last
successful source observation, poll timestamps describe attempts, and HTTP
response time only describes this read. `UpdatedAt`, record creation time and a
saved native `launch.state=running` are not ongoing health proof. Native
`terminatedAt` overrides legacy retained `running` labels. Use an existing
passive observer/native snapshot when available; otherwise show **Activity
unknown**, not an indefinitely healthy monitoring badge. Choose the explicit
display freshness budget with the existing refresh policy during implementation;
15 seconds is the current CI minimum poll interval, not a guaranteed SLA.

Multiple operations remain distinct by ID, including different attempts of the
same run. Count effective monitors, not delivery events. Put current and
attention-needed rows first, then a collapsed completed section. Use bounded
pagination if needed; summaries must cover the full eligible set, not just the
visible page. No global monitor history/search feature is needed.

Each row should show source label/link, current source state, last successful
observation (or unknown), and recipient. Expand details for exact run/attempt and
commit, operation ID, registered time, observer kind, outcome, delivery state
and a safe diagnostic. For local monitors use a useful bounded source label and
revision; do not return raw argv/environment, launch envelope, policy prompt,
socket paths or receipts. Direct-CI records do not retain a human brief, so derive
their label from the existing source identity; a display name migration is not
required. Use the validated GitHub run-attempt URL already available, with safe
external-link handling. No cancel, retry, restart or wake controls.

## Smallest contract and implementation boundary

Keep this in **dev-workspace**. Its monitor domain owns the records and the
portal owns the status/list UI. No codex-web change is currently necessary;
changing native `ActivitySnapshot.currentState` or adding a new wait reason
would conflate between-turn monitoring with native turn timing.

Add a narrow read projection over existing strict stores and adapters, exposed
through the session API, for example
`GET /api/sessions/{slug}/monitors`. The example route is proposed, not present.
Return an application-neutral snapshot with:

- explicit read support and availability (`supported`, `unavailable`,
  `unsupported` kept distinct from an empty successful list);
- the admitted opaque session/conversation scope, observation time and stale
  indication;
- a per-recipient summary and bounded items with opaque operation ID, owner,
  recipient, observer kind, source label/link, source/observer/outcome/delivery
  states and their actual evidence timestamps.

Keep monitor read support separate from monitor creation/control support.
Codex native records, direct CI records and Pi records map to the same values
behind the existing backend/admission boundary. Reuse `List`/`ListObservers`
rather than invoking MCP `status`, which is an agent-authorized operation and
can enter receipt recovery. Browser code consumes common values and capabilities,
with no backend-name branches for this feature. The shared projection feeds both
the list and worker summaries so their counts cannot disagree.

Read authorization must use the trusted workspace/session and current identity
bindings, including existing Pi browser-scope/generation checks; operation IDs
alone confer no access. Preserve sensitive-session access and escape all remote
labels/diagnostics. Return only a deliberate safe projection, never serialized
private records. Malformed or incompatible state is unavailable, not empty.
Use bounded, cancelable reads and existing page refresh/focus handling. Do not
poll GitHub, load a runtime, reconcile receipts or mutate state in an HTTP read.
Late replies from an old member/session selection must be discarded.

## Future packages and verification

These are proposed boundaries for a later implementation request, not released
assignments. Lead confirms capacity/ownership and accepts each release.

| Package / proposed owner | Deliverable and likely files | Dependency, acceptance and evidence |
| --- | --- | --- |
| Read projection / implementer0 | Monitor projection beside `portal/internal/monitoroperation`, read adapter/handler in `portal/internal/web`, session API routing; owning monitor/backend docs | Approved scope; existing identity/admission contracts. Strict current-owner mapping, native/direct/Pi normalization, effective/terminal distinction, safe fields, empty/unsupported/error semantics, no read effects. Supply focused fixture results and exact diff/head. |
| Presentation / implementer1 | `templates/session.html`, shared activity/Team composition and resource navigation in `static/app.js` (small module if useful), existing styles and browser contracts; portal docs | Accepted read contract. Linked count on recipient only; conventional list/details, multi-monitor and result-delivery handling, responsive/keyboard behavior. Supply rendered fixtures and exact diff/head. |

Quick acceptance checks should use existing Go/Node fixtures in the repository
Nix environment: no monitor; one direct CI; multiple runs/attempts; native utility;
Pi retained record; unsupported reader; source failure versus poll failure;
terminal result with pending/held/unknown/accepted notification; canceled and
detached records; old `running` plus termination timestamp; stale identity and
late UI reply. Assert unchanged activity durations and zero launch/send/poll/write
effects from listing. Compare the same shared consumer for supported adapters.

For later implementation, use focused `go test -mod=readonly` packages and
browser contracts first, then ordinary final independent review and applicable
package checks. A disposable integration fixture can drive a saved observer
through observing → terminal/pending → accepted to verify refresh and counts.
This presentation-only change does not justify a live CI run or long native
launch/wakeup test unless implementation changes those mechanisms.

No tests/builds were run for this investigation; source inspection established
feasibility. No application edits were made.

## Compatibility, deployment and remaining uncertainty

The recommended change is an additive read API/UI with unchanged monitor,
receipt, lifecycle and activity schemas. Old records remain readable; absent
fields retain honest unknown values. Old clients ignore new optional data. A
new UI talking to an older server treats a missing capability/route as
unsupported and preserves ordinary worker status. Deploy the portal/API/assets
as one normal dev-workspace package. Recovery is the existing compatible
forward package procedure, not record deletion or lifecycle action. No actual
deployment is part of this proposal.

Settled: linked recipient-specific monitoring summary, one resource list with
details, separate terminal/delivery status, no timing changes, controls or new
framework. Remaining implementation detail: the exact passive native-observer
health seam and freshness budget, Pi runtime availability for such observations,
and the final resource hash/refresh wiring. The inspected Pi records support a
read projection but do not prove every installed worker can currently create or
actively run those monitors. Where fresh effective-state evidence is unavailable,
the contract already specifies **Activity unknown**. These uncertainties do not
block choosing the proposed UX and scope; no implementation readiness is claimed.
