# Worker monitor visibility — design and implementation brief

Design owner: `architect0`. Updated 2026-11-30 after the user authorized
implementation and fixes for frequent activity/timing unavailability. The monitor
brief below is sufficient for release by the lead. Activity diagnosis is a
separate package; it does not block disjoint monitor work. Lead owns plan/state,
worktree/branch setup, allocation, acceptance and commit windows. Architect edits
this document only and makes no commits. Merge is not authorized. Deployment was
subsequently authorized conditional on successful checks. D0 resumed after M3
implementation; its sufficient preparation/activation brief is in [rollout.md](rollout.md).

## A3 sufficient fix brief: initial activity recovery (2026-11-30)

**Ready for lead release to implementer0**, one complete package from clean DW
`09435b1301b956aa0965f4145083ce29f7ec554c`, pinned CW
`3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` (app90/CW33). Lead grants the sole DW
source/index window. Architect retains clarification ownership; implementer2's
existing-log evidence is complete. No second live capture is required to start.

The user now specifies that Activity/Timing unavailable lasts **more than 20
seconds immediately after opening/reloading the page**. Image 4 is this session,
not the earlier livepatch session; it shows all three unavailable labels beside
IDLE and Monitoring 1. Its acquisition time remains unknown. The user had already
confirmed reloading after deployment. See [A3 occurrence evidence](availability-recurrence.md#a3-post-d4-image-4-and-existing-log-metadata);
the one attributable canceled transcript request does not establish the failure's
cause, nor do unscoped successful reads establish recovery.

### Demonstrated cause and correction

At this source, `web/activity.go:240` returns cached idle data with `Stale=true`
when an event invalidated it within the existing one-second read floor, even
without a native read failure. The invalidation is legitimate uncertainty:
CW's untyped subscription hints may indicate new work. It cannot be ignored or
relabeled fresh. However, the remaining floor can be awaited as part of the
pending read instead of immediately returning an unusable observation.

Separately, `static/app.js:5267` selects the 30-second idle cadence from HTTP
success/currentState, even when `projectActivityDisplay` rejects the snapshot
as stale or from another turn. That predicate drives Activity unavailable,
Timing update unavailable and the aggregate Update unavailable suffix together
(`:869`, `:5191–5247`). Initial transcript application and connection callbacks
can join the first activity read; its queued follow-up can hit the same floor.
Once that follow-up returns stale idle, neither has another transition debt,
and the browser waits 30 seconds. This is a demonstrated avoidable response and
retry-selection defect compatible with the user's delay, **not proven image-4
attribution**. It is distinct from A1 transition debt and A2 monitor clock fixes.

1. **Producer:** in `readSnapshotValidated`, absent a genuine failure/backoff,
   await only the remaining existing one-second invalidation floor before the
   single permitted fresh display read. Release `readMu` during the wait; honor
   context cancellation promptly. Recheck validation/current binding,
   failure/backoff and cache eligibility afterward, and capture the current
   invalidation generation before the native read. Events during the wait are
   covered by that later observation; an event during the read still invalidates
   its result. Do not restart the wait indefinitely, loop native retries or
   clear failure evidence. Genuine failure/backoff retains the existing stale
   fallback. `readFreshActivity` execution/wake admission is unchanged.
2. **Consumer:** select idle30s only when `currentActivityDisplay().available`
   and the snapshot is idle with no active transcript; otherwise use the
   existing active5s cadence. Apply this one predicate to both local throttling
   and next-read scheduling. Preserve single flight, transition follow-up,
   binding/identity/cancellation guards and all current failure/stale predicates.
   No timeout increase, warning suppression or readiness change.

This keeps a routine revalidation pending: the existing renderer shows Loading
activity on first load, or retains same-target values with Refreshing activity.
Only a coherent successful observation produces Idle and current timing. Real
stale/failing/mismatched responses remain unavailable and recover on existing5s
cadence; healthy idle remains30s. The wait occupies the already-held per-thread
gate and one of four read slots for at most the remaining1s, within the existing
request context (background4s). Preserve that bounded concurrency/cancellation
cost; do not introduce a scheduler or new subscription interface.

### Files, verification and compatibility

Owned files: `portal/internal/web/activity.go`, `activity_test.go`,
`static/app.js`, `read_cycle_browser_test.cjs`, a short correction to
`docs/workspace-portal.md`'s activity-refresh explanation, and the existing
template app asset references for the normal cache bump. No CW change/pin,
monitor code, API/schema, persisted timing, historical totals, receipts,
authorization or native wake behavior changes. Lead owns visible wording.

Diagnostic evidence: ignored/untracked [actual-consumer prototype](verification/a3-activity-cadence.cjs)
extracts the existing `activityPage` fixture and shipped renderer/read lane,
loads actual CW refresh policy, and changes only the candidate predicate in
memory. It does not execute the suite or modify source. Current stale/wrong-turn
idle stays unavailable at21s and recovers after the30s read; candidate recovery
uses5s. Modeled producer pending/fresh responses preserve Loading/Refreshing
then Idle, including native/Pi and initial transcript/connected follow-up order.
The Go producer itself is still to be implemented and tested. Fixed client
clock offsets are not a cause at this predicate: it uses local request duration
and local time since receipt, not client time minus server observation time.
No further clock investigation is needed.

Required regression/check batch:

- Server fixture: idle cache + event + read within1s remains pending until the
  allowed refresh, then returns one fresh result; simultaneous readers share
  the gate/cache. Cancellation exits and releases slots; failed reads/backoff,
  changed admission and events during the native read keep their existing
  failure/stale semantics. Ordinary active output retains its existing budget.
  Use the existing clock/observer fixtures and bounded synchronization, without
  a general test framework or arbitrary sleep-based ordering.
- Actual browser consumer: initial transcript/activity/connected ordering,
  follow-up behind the older read, no unavailable flash from a successful floor
  wait, stale/wrong-turn HTTP200 chooses5s, coherent idle chooses30s, genuine
  failure remains visible, and hide/resume/replacement cancels/fences old work.
  Cover both adapters and preserve current totals/partial coverage/readiness.
- In the repository Nix shell, run focused `TestActivity` Go tests with
  `-mod=readonly` and the existing host-test provider-catalog setup, plus the
  existing `read_cycle_browser_test.cjs` and JS syntax checks. Then intended
  commit and affected independent review; final package/CI follows review.

Prototype execution used `nix develop --no-update-lock-file --command node`
with the linked file; its diagnostic scenarios completed successfully. No
production source check/build or live mutation was performed by architect.
After reviewed final-source deployment and asset reload, lead assigns an
initial-load check of this session; it must distinguish Loading/Refreshing from
real failure and confirm truthful recovery. No new monitor/input is needed.
If the user's post-reload symptom persists, the remaining discriminant is the
contemporaneous failed display plus activity payload stale/turn state and
transcript/request/abort identity, not another broad healthy polling window.
Deployment uses the existing profile/pin procedure and recovery contract;
this package introduces no stored-state migration or new rollback constraint.

## A2/M4 postdeployment follow-up (2026-11-30)

Availability acceptance is reopened by the user's affected-session reports.
Deployed source is DW `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` with CW
`3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` (configuration `46757a10`, workspace
`e19b7810`, profile prefix `xh9kk`). Earlier own-session browser evidence does
not establish behavior in `2026-11-18-livepatch-backport-process`.
Implementer2 exclusively owns its one bounded passive availability observation;
architect owns source/contract diagnosis and this brief. No additional live
observation, source implementation, test/build, service action or claim is
authorized for architect. S1's accepted one-line spacing correction remains
implementer1-owned and is not reinvestigated here.

### M4 ready for independent release: blue monitor results

The user's current requirement is a subtle **blue background** distinguishable
from ordinary user messages. Messages placement is acceptable; do not broaden
this package merely to force Activity placement.

Actual evidence: one recent retained runtime-owned result in the affected
session's deployed `/thread/page` response already has `kind=userMessage`,
`summary=GitHub Actions monitor`, readable `displayText`, original full `details`
and `activity={status:passed,links:[...]}`. Its canonical envelope matches M3's
exact prefix/shape. Source sensitivity was checked (manifest marker absent,
ordinary under `session/sensitive.go`); the minimal raw entry is retained only
in ignored, untracked `verification/monitor-format-sample.json`. No unrelated
prompts were saved. The page request uses its existing default page size;
unsupported `limit` query attempts returned `transcript_cursor_invalid` and
provided no sample. No monitor launch/input/redelivery occurred.

The sampled deployed projection is working. CW `conversation.js:80–109` at
`3360e1bc` classifies its typed activity as an event; DW `app.js:704–727`
delegates that classification and `appendMessage` at `:5874` renders the shared
typed body. Current source imports module revision `v=33`. This does **not**
prove what code was loaded in the user's tab or classify every historical entry.
The user explicitly confirmed, "I had reloaded it after deployment"; simply
leaving the old tab unreloaded is excluded. Actual loaded assets and request
state at the reported failure remain unobserved, so no cache cause is established.
No speculative legacy-envelope parser is justified by this sample. The cause
of its reported filter discrepancy remains unproven,
and the user's revised requirement does not require resolving it first.

Smallest implementation: in both existing DW monitor projection assignments,
set the already-supported `Activity.Action` to a fixed semantic value
`monitorOutcome`, alongside status/links. The existing native-to-neutral
projection carries this field; no CW type/module change, new schema or transport
marker is needed. It is presentation metadata, not trusted provenance. Preserve
M3 exact-envelope recognition, canonical Kind/Text/IDs/digest/copy, Details,
safe links, existing metadata priority and native/Pi parity.

DW `appendMessage` adds the semantic class `monitor-outcome` when that typed
action is present, independently of the ordinary `user`/`event` class. Add a
rule after the existing semantic message rules in `static/style.css`, using the
normal `.message` padding/radius/layout and a subtle dark blue background,
blue border and existing readable text color (for example `#162b45`, `#355f86`,
`var(--text)`). The background must visibly differ from `.message.user`'s green
`#183328`; a border alone does not satisfy the request. Reuse normal details,
copy, timestamp and link behavior; no new renderer, inline HTML/style or controls.
Ordinary user messages, arbitrary JSON, malformed envelopes and unrelated typed
activities retain their colors.

M4 deliberately preserves current filter behavior: correctly projected monitor
entries remain in All/Activity under the current shared module. Blue treatment
does not depend on that filter category and must also work if the host renders
the tagged entry with ordinary message placement. Do not regress a working
Activity presentation or add a filter migration solely for this request. A
normal reload is needed to pick up new browser assets; old tabs cannot be
retroactively restyled by server metadata alone.

Owner/package: `implementer1`, after lead release. Files are
`portal/internal/web/monitor_transcript.go` and its focused tests,
`static/app.js` only at message-class assignment, `static/style.css` including
the already accepted S1 line, relevant shipped-consumer cases in the existing
browser/native/Pi test files, and a short `docs/workspace-portal.md` update.
Lead grants the combined S1/M4 cache-version/commit window for the existing
session/index/automatic-archival template references. No dependency pins or CW
work. A2 may later touch app.js in different functions; sequence its mutations
and commits explicitly, without holding this independent package for diagnosis.

Quick acceptance: actual M3-shaped native and Pi projected entries reach the
shipped append/render path with the blue class, readable body, complete Details
and unchanged copy/IDs. Assert ordinary JSON/user text and other typed activity
remain unstyled. Check color contrast and desktop/mobile rendering through the
existing browser fixture, including the accepted S1 geometry. Preserve existing
filter assertions instead of requiring a new placement change. Use the existing
focused monitor projection and browser contract commands below in the repository
Nix shell, followed by intended commit and affected independent review. Affected
longer verification is ordinary final-head package/CI plus a postdeployment
reload of this affected session and inspection of its retained result; no
synthetic monitor or result redelivery. Lead owns visible wording and deployment.

### A2 monitor freshness correction ready for release

Implementer2's [single 180.67-second observation](availability-recurrence.md)
captured eleven monitor responses, all HTTP 200 / available with the same
identity and 38 records. One of two current-recipient runtime-CI monitors was
stale/ineffective in the first four, then current/effective in the remaining
seven. In each false-stale response its successful source observation was
407–665 ms after GET start and only 859–1085 ms old at response completion.
This establishes a backend contribution to the changing count; the screenshot's
actual browser frame was not captured.

Source at DW `6249cc4` establishes the cause: `web/monitor_view.go:39,80`
captures request-start `result.ObservedAt` and passes it into
`monitoroperation.ViewReader.Read`. That reader obtains strict List and
ListObservers snapshots before `view.go:161` requires
`now.Sub(Remote.ObservedAt) >= 0`. A valid observer update during those reads
therefore appears future-dated relative to the earlier request-start clock.
The handler later updates the response timestamp, explaining why the returned
source observation is already fresh. The API did not fail during the capture.

Correction: sample the evaluation clock **after both strict store snapshots
have been acquired**, then derive their freshness. Replace the internal
`ViewReader.Read(ctx, scope, now time.Time)` argument with a clock callback,
called at that boundary; the two web adapters pass `time.Now`. Tests can supply
a controlled clock through this existing internal seam. One sampled time is
sufficient for a projection. Keep the final response's observation timestamp
and existing admission rechecks. This changes no public DTO, persistent state,
poll schedule, controller ownership, source I/O or native/Pi behavior.

Preserve the negative-age guard for genuinely future-dated evidence, the
60-second age limit, failed/unknown-poll behavior, exact recipient/controller
proof, terminal-result precedence and bounded request cancellation. No clock
clamping, new tolerance window, increased deadline or warning suppression.
`monitors.mjs` already derives the count from returned effective health and
needs no change for this source-proved fault.

Owner/package proposed to lead: `implementer0` after capacity confirmation.
Files: `portal/internal/monitoroperation/view.go`, `view_test.go`,
`portal/internal/web/monitor_view.go` and relevant `monitor_view_test.go` cases.
No app.js/CSS/template edits or extra browser module. This is disjoint from
M4's source files; lead still sequences shared index/commit operations. The
existing documented freshness semantics remain correct, so a nearby code
comment and this causal record suffice without another product-doc edit.

Meaningful regression: exercise the strict reader with a controlled store-read
boundary and clock so `request start < newly captured Remote.ObservedAt <=
post-snapshot evaluation time`. A valid current poll must produce current health
and effective true; the handler/real consumer count remains two. Cover a truly
future timestamp and an observation older than 60 seconds with the same fixture,
plus existing failed/unowned poll and terminal exclusions. Coordinate any race
with the existing store locking/fixture mechanisms; do not rely on timing sleeps
or introduce a production callback framework solely for the test. Verify both
native and Pi callers compile against the same internal signature.

Quick checks in DW's Nix environment: focused monitor view tests in
`go -C portal test -mod=readonly ./internal/monitoroperation ./internal/web`
using the existing View/MonitorView test-name selections, with the documented
absent provider catalog for host-side web tests. Reuse unchanged browser count
coverage; extend its fixture only if the owner finds a missing boundary.
After intended commits and affected independent review, ordinary final-head
package/CI plus one bounded postdeployment affected-session observation should
confirm no false stale transition when a valid poll lands during the read.
Real terminal transitions, old observations and failed polls must still change
the display truthfully. Lead assigns that verification; architect launches none.

### A2 activity/timing failure captured; cause remains unresolved

Implementer2's [image 3 evidence](availability-recurrence.md#subsequent-supplied-image-3-activitytiming-failure-captured)
confirms a visible failure in the affected session: the totals show **Update
unavailable**, and the lower bar shows **Activity unavailable · Monitoring 2**
with a truncated **Timing update unava...** label. This establishes the reported
UI symptom, but the IDLE badge, green styling and monitor count do not prove
contemporaneous native, activity or monitor freshness. Screenshot acquisition
time is unknown; visible transcript entry times do not date the screenshot.

The user subsequently confirmed, **"I had reloaded it after deployment"**.
The Activity/Timing failure is therefore a post-reload report; it must not be
attributed to simply never reloading an old tab. The reply does not identify
the assets actually loaded or the failure-time request/display state. Whether
the tab stayed visible or the warning followed a return remains unanswered.

The earlier passive window had six successful activity reads and three successful transcript
reads, all on the same thread/turn and coherent idle/completed state, without
stale/refreshing flags or a turn transition. It did not reproduce the separate
Activity/Timing warning. HTTP success alone does not establish what the browser
rendered. It cannot be described as recovery from the screenshot or evidence
that the activity/timing warning shares the monitor timestamp race. A1's
idle-only invalidation and transcript-transition follow-up remain in place;
current evidence justifies no activity source or UI mutation.

The authorized [A2-B fresh-browser capture](availability-recurrence.md#a2-b-one-fresh-https-browser-window)
is now complete: 170.002 seconds on deployed assets, visible and focused,
with no Activity/Timing/Update-unavailable frame. Ten busy refresh samples kept
the Idle presentation. Activity and transcript responses were successful and
coherent, but are network evidence rather than the renderer's consumed pair;
private clock/request-age/display bindings were inaccessible. Nine automatic
queue-reconcile POSTs were deliberately blocked and produced artificial aborts,
so this browser differs from the user's unobserved existing tab. No effect on
other UI bookkeeping is assumed away. No failure/recovery transition was
captured, and this result neither disproves image 3 nor establishes its recovery.

The smallest remaining measurement is **one failing browser frame with its
contemporaneous request and paired display state** in
the affected session: record loaded app/shared-module revisions, visible/focus
state, relevant request status/latency/abort and `X-Portal-Read` value, plus the
currently paired transcript thread/turn/status and activity state/turn/status,
stale flag, request age and local freshness state. No entries/prompts are needed.
That distinguishes transport failure, pending/superseded reads and the exact
display-consistency predicate, to the extent those values are exposed without
instrumentation. The confirmed reload does not change this smallest diagnostic
requirement. Only the user's visibility/return clarification remains pending;
there is no automatic second browser or passive window. Lead can allocate
trigger-based evidence when the warning recurs; do not change failure
backoff/freshness merely to hide the message. Availability acceptance remains
open for this separate symptom. Existing historical timing/partial coverage and
truthful stale/error display must be preserved.

## M3 sufficient implementation brief (2026-11-30)

The user now requests that monitor outcome notifications appear as formatted
**Activity**, rather than raw JSON under **Messages**. M3-I evidence at the end
of this document establishes the producer and both consumers at DW
`8fe8db89ad4d4ee98258b57b6efe5cb1238040a6`, with CW
`f7b22deccea4dad0bb222dc982e84f905ca3b88a`. The following is the settled design,
ready for lead release to `implementer1`; it is not an implementation result.
No further source trace is needed. Existing source CI remains foundation evidence,
not evidence for the future M3 head.

### Presentation contract and invariants

Use DW's existing native `presentTranscript` and neutral `presentPiTranscript`
hooks to project the same envelope into the existing `Summary`, `DisplayText`,
`Details` and typed `Activity` fields. One small pure DW parser/projection helper
owns the interpretation; thin native/neutral assignments use their existing
types. No monitor-store lookup, provider query, provenance reader or new API.

Recognition applies only to an otherwise unannotated `userMessage` whose entire
canonical text begins with the exact producer prefix
`Monitoring operation outcome (runtime-owned):\n\n`, immediately followed by one
complete JSON object. Require a valid operation ID, object-valued `source` and
`report`, known source kind (`local` or `ci`), known report slot (`terminal` or
`escalation`) and outcome (`passed`, `failed`, `incomplete`), and correctly typed
required source/result fields. Validate the known envelope shape with bounded
pure checks; do not call effect admission or impose newer start/event rules on
retained history. Additional unknown JSON fields may remain in Details. Invalid,
truncated, quoted, code-fenced or surrounding prose, other prefixes, unknown
shapes and ordinary JSON keep the existing message fallback. Preserve existing
communication, attachment, question and presentation metadata rather than
overwriting another recognized presentation.

This is display classification, not authentication. An exactly pasted valid
envelope is indistinguishable under the present transcript contract and may
receive the same formatting. Record that limit beside the helper; it grants no
identity, monitor control, navigation authority or wake permission. Do not add a
transport marker or ledger to distinguish the paste.

Keep `Kind=userMessage`, canonical `Text`, IDs, digest, timestamps, turn and
attachment fields unchanged. These remain real received inputs for receipts,
history and statistics. Full history, older pages, live refresh, lead/member
views and retained read-only history use the same projection. Copy continues to
return the original canonical notification, including all evidence.

CW owns the two small generic consumer corrections:

- In `transcriptEntryPresentation`, a typed activity object uses event/Activity
  presentation before ordinary user/agent kind classification. Keep error and
  explicit communication precedence, including DW's existing session extension.
  Use the same object validity boundary as the existing typed body; malformed
  metadata keeps the ordinary fallback. CW does not parse monitor text or know
  monitor-envelope fields. **All** and **Activity** include the notification;
  **Messages** and **Team** do not. Errors retain their existing filter behavior.
- `createTranscriptActivity` renders `displayText` when it is a string, including
  an explicitly empty string; otherwise it renders canonical `text`. Preserve
  the existing text-node renderer, status, safe links and Details disclosure.
  `transcriptEntryCopyText` remains unchanged for `userMessage`.

No DW copy/fork of the shared module and no parallel filter or body renderer.
The existing DW `appendMessage` already consumes the shared typed body. Use the
ordinary asset revision convention so a reloaded page selects the new module.

### Readable result and evidence

Use a short source-specific summary such as **GitHub Actions monitor** or
**Local command monitor**, with **Passed**, **Failed** or **Incomplete** as the
reported outcome. The shared status renderer may add the missing generic labels
for `passed` and `incomplete`; it must not translate incomplete into success or
failure. DisplayText gives the repository/run/attempt for CI, or the command
name for a local invocation, and useful reported conclusion/exit status.
Show **Reported duration** only when `elapsedMillis` is positive; omit zero
because the runtime-CI producer may leave that field at its default. Retain the
typed nonnegative field and original value in Details, without inferring another
clock. Cover zero omission and positive reported duration in focused fixtures.
For an escalation, identify it as an update and retain its
reason/still-running report as reported text; never imply that work finished.
An incomplete terminal report likewise does not prove the command stopped.
Keep lengthy detail and complete source/report evidence in the normal collapsed
Details block, using the original envelope or lossless pretty-printed JSON.
Do not substitute the monitor inventory's narrower DTO: this already-admitted
transcript contains the original source/evidence, including local paths/argv.

Provider clarification: a well-shaped retained `ci` source with a non-GitHub
provider still receives Activity presentation, using **CI monitor** and plain
source/provider text. Existing source semantics permit such providers; display
support does not imply an available observer adapter. Reserve **GitHub Actions
monitor** and constructed run links for the known GitHub provider. Unknown
provider text alone is not a malformed envelope. Add one focused non-GitHub
fixture proving Activity classification, generic label and no constructed link.

Only the exact validated GitHub repository/run/attempt identity may produce a
constructed HTTPS run link, using the existing monitor-view convention. Other
evidence remains text in Details; no path access or automatic linkification is
needed. Preserve browser URL validation, credential/control-character rejection,
`noopener noreferrer`, text escaping and sanitized Markdown fallback. Neither
source labels nor report detail may become raw HTML.

For example, a notification currently shown in Messages as the runtime-owned
prefix plus JSON will appear in Activity as **GitHub Actions monitor · Passed**,
with `aither64/dev-workspace · run 46432160886 · attempt 1`, its reported
conclusion and elapsed time, a validated run link, and expandable **Details**.
This is illustrative wording and outcome, not a claim about that pending run.
It reports the monitor outcome, not notification acceptance or worker resumption.
Lead performs the required visible-wording pass before commit.

### One execution package: M3, owner implementer1

Lead has registered the clean CW worktree
`worktrees/2026-11-29-worker-monitor-visibility/codex-web` on the session branch
at `f7b22deccea4dad0bb222dc982e84f905ca3b88a` (fresh origin/master agrees).
Keep the existing DW worktree at `8fe8db89`. Lead grants commit windows.
Implementer1 owns both sides sequentially; no other member
edits these files during that package. Architect retains this design record.

| Repository | Owned files and deliverable |
| --- | --- |
| CW | `conversation/assets/conversation.js`, `test/conversation_browser_contract_test.cjs`, and the transcript-presentation paragraph in `docs/reference.md`: generic typed-activity classification and DisplayText rendering, with consumer regression coverage. No protocol/native-client changes. |
| DW | New `portal/internal/web/monitor_transcript.go` and focused companion test; small calls in `server.go` and `pi_workflows.go`; relevant cases in `server_test.go`, `pi_workflows_test.go` and `browser_contract_test.cjs`; a short `docs/workspace-portal.md` presentation explanation. `static/app.js` is limited to the existing module version/import convention if needed, not a renderer fork. |
| DW dependency | `flake.nix`, `flake.lock`, `portal/go.mod`, `portal/go.sum`, and `nix/workspace-portal.nix` vendor hash as required: one final coherent CW revision, no unrelated dependency upgrades. Existing `nix/check-codex-web-pin.sh` is a check, not a planned edit. |

Complete CW quick checks, commit, affected independent review and publication
before selecting its remote feature revision in DW's Go and Nix inputs; lead
sequences those steps. Verify the real consumer against that exact revision;
do not introduce a local replacement/distribution path. Lead controls worktree,
index/commit/publication scheduling and review. There are no new records,
migrations, backend capabilities, notification schemas, deliveries, native/Pi
worker operations or wake behavior. Pi uses identical display semantics when
the envelope is present; the evidence does not establish live Pi outcome
dispatch, and this package must not implement or claim it.

### Acceptance and focused checks

In each repository's Nix environment, run syntax checks for changed JS and its
existing focused browser contract. CW tests must cover typed user input filter
membership, DisplayText absent/empty/present, original copy and existing typed
activities/communication/errors. In DW run focused Go web tests for the new
helper and actual native/Pi presentation hooks, plus the existing browser
contract. Include the already identified Pi full/page/live consumer test.

Concrete focused entry points (not run by architect): CW
`nix develop --command node test/conversation_browser_contract_test.cjs`; DW
`nix develop --command node portal/internal/web/browser_contract_test.cjs` and
`nix develop --command go -C portal test -mod=readonly ./internal/web -run 'Test(MonitorTranscript|CommunicationTranscriptProjection|CommunicationPresenterPreservesExistingMetadata|PiTranscriptUsesSharedSanitizedMarkdownForFullPageAndLive)'`.
Use `TestMonitorTranscript...` for the new real-hook cases. Set the documented
absent test provider-catalog path for focused host-side DW web tests. Run the
existing DW pin consistency check with its declared arguments after pinning.

The central regression must feed genuine producer-shaped native and Pi
notifications through those hooks and the **shipped pinned CW** filter/body/copy
functions. Assert readable default body without raw envelope JSON, accessible
complete Details, unchanged canonical text/IDs/digest/attachments, original copy,
all four filters and repeat-projection/history parity. Include terminal CI,
local result and incomplete escalation; ordinary/quoted/malformed JSON and
unsafe text/links must preserve fallback or safe display. Do not settle for a
test that replaces the shared renderer/filter with stubs.

The owner reports exact CW/DW heads, changed files, focused commands/results and
dependency consistency. After quick green and intended commits, lead requests
affected independent review, then ordinary final-head package/CI checks under
existing verification ownership. No live monitor launch, synthetic wake or
deployment is required to prove this presentation change. Older servers without
the annotation retain their old display in a newer browser; older browser assets
may retain old classification/raw body until reload. No persisted content is
rewritten, so mixed assets degrade presentation only. Runtime package recovery
keeps its existing forward-only contract; this design grants no activation.

## D0 deployment brief ready (2026-11-30)

The resumed D0 read-only refresh and sufficient execution boundary are in
[rollout.md](rollout.md), including refreshed registered bases, the pending final
M3 DW source dependency, exact channel/nested pins, artifact checks, system then
profile activation, continuity and recovery/claim rules. The earlier checkpoint
below is historical; its config base and parked status are superseded there.

### Earlier parked checkpoint

Lead parked D0 after the user added M3. No config/source pins, builds, checks,
claims or activation were performed by architect0. Established read-only bases
were configuration master `7093211ef3e708ab4e24c4e4055c376a92d2f342` and workspace
master `285ea61e583249802762c52814d1470fd2ab60e4`. The observed selected profile was
`/nix/store/zzb605qj57njx5bdhmjpawk8fi8qvwyr-dev-workspace-0.2.0`; the observed
system was
`/nix/store/piq4jqfddv3mdmbz00fdajkxp52n9knk-nixos-system-aitherdev-26.05.20261127.2ced669`.
Future preparation must recheck freshness and select the final accepted M3 DW/CW
graph. Configuration's `dev-workspace` channel/`devWorkspace` role and workspace's
nested `vpsfree-dev-workspace/dev-workspace` input must agree; the application
remains in the workspace user profile, without a new system application pin.
Exact candidate/store paths and activation evidence remain unset. Conditional
deployment approval is neither default-branch integration nor lifecycle approval.
Lead owns renewed package release and claims. The later [rollout brief](rollout.md)
distinguishes its current site release rule from architect0's member-local
higher-priority instruction conflict. No further
D0 work is needed before M3 delivers its final source.

## Accepted M1/M2/A1 implementation brief (2026-11-30)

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
No codex-web change was needed for the original inventory/activity packages.
The later M3 presentation addition above deliberately extends that scope.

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

## M3 source evidence — monitor outcome notifications (2026-11-30)

M3-I owner: `implementer1`. Evidence only, for `architect0` to settle the next
brief; this section makes no final normalization or rendering choice. Inspected
DW `8fe8db89ad4d4ee98258b57b6efe5cb1238040a6` and its pinned CW
`f7b22deccea4dad0bb222dc982e84f905ca3b88a`. Session/current, absent shell identity
markers, saved roster/write access, project/verification routes and both local
repository guides were checked. No product edits, builds or tests were made.

### Producer and transport

- DW `portal/internal/monitoroperation/service.go:137–176` (`AddEvent`) creates
  exactly `Monitoring operation outcome (runtime-owned):\n\n` followed by
  `json.Marshal({operationId, source, report})`. The event/client message ID is
  `derivedID(operationId, report.slot)` (`service.go:32–33`); action context is
  `monitor:<operationId>:<eventId>`. Report slots are `terminal` or `escalation`;
  outcomes are `passed`, `failed`, `incomplete`. `types.go:125–134` defines
  `exitStatus?`, `conclusion?`, `elapsedMillis`, `evidence?`, `stillRunning?`,
  `detail?`. Validation/bounds are in `service.go:102–132`; new terminal-report
  invariants are separate from identical historical-event replay.
- `observer_service.go:315–324` feeds an exact terminal CI attempt into that same
  `AddEvent`: outcome/conclusion, run URL evidence, and runtime-observed detail.
  `delivery.go:81–136` keeps notification admission/receipt state separate;
  `native.go:131–139` sends the frozen envelope to the saved lead using
  `SendWithOptions`, the stable client message ID and action context. These are
  actual native user inputs, not new protocol activity items.
- Pi `pi_service.go:24–59` creates the same envelope, IDs and report shape.
  `PiReportService.Report` (`:181–194`) persists the authenticated utility report;
  its comment at `:22–23` explicitly separates publication from lead delivery.
  `PiDeliveryRecord` is declared in `pi_records.go:93`. The bounded source trace
  did not establish a current Pi outcome-to-lead dispatch path. Do not infer one
  or add one for presentation. If the envelope is present in a Pi transcript, its
  shared presentation can still be covered independently of live delivery.

### Why Message-only currently contains the JSON

- CW `codex/client.go:4483–4509` maps native `userMessage` content to canonical
  `Text`, preserving `ClientUserMessageID` and its digest; it has no monitor
  envelope normalization. DW selects `PresentTranscript: s.presentTranscript`
  in `server.go:4588`. That hook (`:4610–4634`) annotates only existing team and
  session communication, then renders user text with the shared sanitized
  Markdown path (`:4648–4656`). The monitor prefix has no recognized metadata.
- Pi `piruntime/adapter.go:263–283` maps native user role to `userMessage`.
  `transcript_snapshot.go:47–59` attaches accepted-input identity/digest without
  rewriting text. DW's `presentPiTranscript` (`pi_workflows.go:1718–1733`) applies
  the same team/session recognition and sanitized Markdown; the backend target
  supplies it at `:1389`.
- CW `conversation/assets/conversation.js:80–103` classifies an unannotated
  `userMessage` as `user`; Message-only includes user/agent presentation, while
  Activity includes `event`. DW `static/app.js:704–727` delegates to these shared
  functions (with an existing session-communication extension). Its
  `appendMessage` (`:5871–5900`) falls through to Markdown for this envelope.
  Consequently the prefix plus JSON is ordinary visible message content.

### Existing extension seams and constraints for the designer

- Application-owned normalization already has a suitable boundary in the two
  DW presentation hooks above. CW native `TranscriptEntry` (`codex/client.go:207`)
  and neutral `backend.TranscriptEntry` (`conversation/backend/types.go:78`)
  already carry `Summary`, canonical `Text`, optional `DisplayText`, `Details`,
  and typed `Activity`. The native-to-neutral projection preserves these fields
  (`conversation/backend_codex_projection.go:22–46`, `:102–112`). No new monitor
  engine, delivery mutation, persisted-message rewrite or general JSON classifier
  is necessary to reach a shared consumer seam.
- Both full reads and pages run the hook: CW `backend_codex.go:70–108`, and
  neutral `handler.go:334–340` / `:393–399`. A display projection can therefore
  cover saved history and live refresh alike. Preserve IDs, timestamps, canonical
  text/digest and existing communication/attachment metadata; raw content still
  participates in receipt reconciliation and copy/history behavior.
- Typed body rendering already exists at CW
  `conversation/assets/conversation.js:120–173`, consumed by the standalone
  conversation (`:1312–1326`) and DW `appendMessage` (`app.js:5879–5889`). It uses
  text nodes, a status/summary, safe links and ordinary Details disclosure. But
  setting `Activity` on a `userMessage` alone does **not** change its shared
  filter classification, and the typed renderer's line 135 reads `entry.text`,
  not `displayText`. The designer must settle these together; otherwise the raw
  JSON remains visible or classification/copy semantics diverge. Existing copy
  behavior is at CW `:178–202`, including canonical text for `userMessage`.
- Restrict any recognition to this exact envelope and a valid monitor shape;
  an arbitrary JSON object, a quoted/discussed prefix, malformed/truncated text
  or unrelated user request must retain ordinary fallback. The prefix and
  presentation labels are not authentication or routing authority (the existing
  communication precedent says so at DW `server.go:4599` / CW module `:78–79`).
  `Source` (`monitoroperation/types.go:73–87`) includes local argv/cwd and input
  references as well as CI identity, so inventory allowlist assumptions must not
  silently become a new transcript-disclosure contract.
- Keep result versus notification versus resumed-worker claims distinct.
  Evidence strings may be local paths or URLs; they are not automatic links.
  The existing typed renderer rejects non-HTTP(S), credential-bearing and
  whitespace/control URLs (`:137–145`), adds `noopener noreferrer`, and treats
  thread IDs as text, never navigation authority. Any source-specific run link
  construction must validate exact repository/run/attempt identity as the current
  monitor inventory does. Preserve sanitization if Markdown is used.

### Focused verification seams (identified, not run)

In DW's Nix environment, existing normalizer/consumer checks are:

```sh
go -C portal test -mod=readonly ./internal/web -run '^Test(CommunicationTranscriptProjection|CommunicationPresenterPreservesExistingMetadata|PiTranscriptUsesSharedSanitizedMarkdownForFullPageAndLive)$'
node portal/internal/web/browser_contract_test.cjs
```

`pi_workflows_test.go:1249–1306` already consumes actual projected Pi entries
through the shipped CW filter functions, asserting canonical text/receipt
preservation, ordinary-user fallback and sanitization. CW's existing typed-body
and filter checks are `test/conversation_browser_contract_test.cjs`,
`TestTypedActivityPreservesFallbackAndRejectsUnsafeLinks` and
`TestTranscriptPresentationOrder`. If the settled brief changes CW, use its own
Nix environment and declared commands rather than DW's environment. A bounded
rendered fixture should cover genuine native/Pi projections, All versus Messages
versus Activity, older page/live refresh parity, ordinary/malformed JSON fallback,
escaped detail/evidence, copy/disclosure preservation and safe links. No live
monitor launch, CI run, delivery or deployment is needed to prove presentation.
