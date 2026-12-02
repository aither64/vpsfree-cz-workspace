# Activity and timing unavailable diagnosis

2026-11-30; implementer2. Lead accepted the diagnostic package and subsequently
released A1 implementation. The original read-only diagnosis below is preserved;
implementation evidence follows at the end.

## Original diagnostic phase

No application edits, test/build/service launches, runtime input, reloads,
restarts or commits were performed. Future repair remains with implementer2
after the architect brief and lead file release.

## Conclusion and evidence limits

The two messages share one browser decision: `projectActivityDisplay` rejects
an incoherent or unavailable transcript/activity pair; `updateCodexWork` then
renders **Activity unavailable** and **Timing update unavailable**. A source-
established synchronization gap can produce that pair during ordinary turn
transitions even when both HTTP reads succeed. It has two layers:

1. A newest transcript changing thread, latest turn or status does not request
   fresh activity. The previous idle activity timer can remain scheduled for
   30 seconds. A force request also joins an older in-flight read without
   retaining an obligation to read again after the transition.
2. The server also caches idle activity for 30 seconds. Its observer grants
   only one forced event wake per idle interval. If an earlier event consumes
   that wake and the read still reports idle, later transition events cannot
   invalidate that cached idle state until the timed read. Browser force only
   bypasses its own timer and does not bypass this cache.

These are reproducible source traces and a narrow fix target, not proof that
every reported occurrence has this cause. The live own-session read pair was
healthy. No connected browser inspection tool was available; the affected
user's actual DOM/network timeline was not captured. No authentication bypass
or credential access was attempted. Browser regression execution is deferred
to the released implementation package.

## Exact inspected and deployed sources

- Canonical DW bare repository: `repos/dev-workspace.git`,
  `857b16b75e7958f7595a661a0c8779120cdf2e7e`.
- Canonical CW bare repository: `repos/codex-web.git`,
  `f7b22deccea4dad0bb222dc982e84f905ca3b88a`; DW `portal/go.mod`
  selects that revision. Architect0 verified today's SSH remote master equality.
- Lead-created DW worktree:
  `worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`, based at the
  above DW head. This diagnosis inspected source without modifying it.
- `workspace-host status` still maps `vpsfree-cz` to this workspace and selects
  `/nix/store/zzb605qj57njx5bdhmjpawk8fi8qvwyr-dev-workspace-0.2.0`.
- Running `workspace-portal@vpsfree-cz.service` PID 1905561 resolves through
  `/proc/1905561/exe` to that package's `bin/workspace-portal`.
- Its deriver is
  `/nix/store/2gbkjvarq3qmgqz6pl54zy89qds3bq3n-dev-workspace-0.2.0.drv`;
  `nix derivation show` identifies build source
  `/nix/store/64nw0ir61qdrissxm1pn5ic3bic2j9kw-source`.
  A read-only comparison of all 1,162 tracked DW files at the inspected head
  against that source found zero missing or different files. This proves source
  content equivalence, not embedded Git provenance. `go version -m` confirms
  CW dependency `v0.0.0-20261125123740-f7b22deccea4` in the running binary.

## Bounded live evidence

Session identity was verified with `dev-session current` from this bound
session directory; it printed `2026-11-29-worker-monitor-visibility`. Both
`DEV_SESSION_SLUG` and `DEV_SESSION_WORKSPACE` were absent; the trusted thread
binding matched. Live roster revision 37 retained implementer2/architect0 with
workspace-write access. No prior implementer2 package existed in this thread.

Read-only local HTTP requests used the running portal's Unix socket and its
registered Host, scoped to this session. Response bodies were reduced in memory
to identity/status/timing fields; no transcript entries were printed or saved.

| Read at UTC | Response | Relevant fields |
| --- | --- | --- |
| 10:40:53.681 | `GET /api/sessions/2026-11-29-worker-monitor-visibility/thread`, 200 | `threadId=01a2286b-b25a-7d52-aa91-26766fdca7f9`, `latestTurnId=01a22c05-7e67-7590-98cb-0fcad1b41468`, `status=active` |
| 10:40:53.566 | Same session `/activity`, 200 | Same thread and `currentTurnId`; `currentState=working`, `latestTurnStatus=inProgress`, `observedAtMs=1796035253532`, no stale flag |

An earlier activity read also returned 200 with the same current thread/turn and
`waiting/sleep/inProgress`, showing the activity path delivered both active work
and automatic wait states during the bounded read window. No provider/thread
mismatch or backend outage was observed. The session manifest is a legacy root
binding, so this live sample does not exercise schema3 fork composition.

## Source trace and minimal reproduction

Paths/line references below refer to DW `857b16b` unless marked CW.

- `portal/internal/web/static/app.js:869`: `projectActivityDisplay` requires
  current matching thread, compatible turn IDs and transcript/activity states,
  successful reads and valid freshness. Rejecting contradictory evidence is
  correct and must remain.
- `app.js:5180`: unavailable display directly selects the timing error string.
- `app.js:5242`, `:5250`, `:5272`: idle reads use the 30-second client timer;
  force bypasses the timer, but an existing current activity read is returned.
- `app.js:8102`: newest transcript apply updates transcript, pending and queue;
  it does not invalidate/request activity on a turn/status transition.
- `app.js:5170`: completed activity already requests transcript refresh for
  same-turn completion. The inverse transition path has no counterpart.
- `portal/internal/web/activity.go:194`: `readSnapshotValidated` uses 30-second
  idle and 5-second active caches. A display GET calls it with `force=false`,
  including `boundActivityProvider.ReadActivity` at `:523`.
- `activity.go:583`, `:648`: `idleWakeUsed` permits only the first event wake
  while idle and resets only after a non-idle snapshot. The event branch does
  not independently invalidate the cached value. Failure/backoff and identity
  validation are separate and must remain.
- CW `conversation/assets/refresh.js:12`: active/idle polling is 5s/30s, with
  freshness budgets 15s/35s. CW `codex/activity.go:175` explicitly reads without
  subscribe/resume/answer/settings changes.

Deterministic browser trace: establish a successful idle snapshot for old turn A
and schedule its next read at +30s; accept a newest active transcript for turn B
at +1s; the current code rejects the pair and renders both messages, with no
new activity read scheduled before the old timer. Variant: start an old idle
read first, then accept B; requesting force joins the old read, which can still
resolve with A. A repair must retain one latest-transition follow-up debt.

Deterministic observer trace: cache idle A; deliver an event while native still
reports A, consuming `idleWakeUsed`; then transition native to B and deliver
another event before idle expiry. Current code has no eligible forced read for
that event. Existing `TestActivityReadSharesSnapshotWithinStateBudget` confirms
idle cache reuse until 30 seconds; it does not cover this event ordering.

## Architect-settled repair recommendation

Architect0 settled the following current-package boundary in direct messages:

- Browser: key invalidation by accepted newest transcript thread/latestTurn/status.
  Trigger one immediate activity refresh or retain one latest follow-up when
  an older read is in flight. Unchanged tool/text deltas do not force reads.
  While transcript is active and returned activity remains old idle, use active
  cadence rather than repeatedly scheduling idle30s. No immediate retry loop.
- Observer: use minimal transient per-thread cache invalidation bookkeeping.
  Relevant subscription events coalesce and mark retained display data stale;
  preserve its actual values/time and failure/backoff. Event-dirty native reads
  remain behind the current per-thread gate, four-reader authority budget and
  existing one-second minimum observer cycle. A successful read clears only
  the invalidation token it observed, so an event arriving during that read
  survives for the next cycle. No sole idle wake can be consumed prematurely.
- Preserve existing thread/incarnation/generation validation, late-response and
  page lifecycle guards, true failed/stale/unsupported states, historical totals
  and timing coverage. Add no endpoint, backend schema, persisted state,
  lifecycle action or input/delivery-policy change.

Proposed affected files: `portal/internal/web/activity.go`, its focused
`activity_test.go`, `static/app.js` activity state/refresh helpers and newest
transcript `apply`, and `read_cycle_browser_test.cjs` shared activity fixtures.
Only a short explanation in the existing portal activity documentation is useful.
No CW change is currently indicated. Implementer1 reserves monitor imports/mount
after `pageReads`, pause/resume callbacks and monitor selection after
`currentThreadId = payload.threadId`; this repair should leave those anchors
intact. Lead sequences any actual shared hunk and all index/commit operations.

## Suggested regression batch and expected cost

Use the repository Nix environment after release. No check was launched for
this diagnosis.

- Existing `read_cycle_browser_test.cjs` activityPage harness, both supported
  adapters: idle A → active B requests activity immediately; old in-flight A
  response leaves one follow-up; coherent B clears debt; unchanged transcript
  deltas cause no extra reads. Cover working → next turn, completion,
  pause/resume, selection/binding change, read failure and late response. Assert
  old-idle mismatch follows active cadence and keeps honest unavailable display
  until coherent. Node fixture execution should take seconds, under one minute.
- Focused Go activity tests: pre-transition event returning idle followed by
  a real transition event; repeated events coalesce; dirty read concurrency and
  1s minimum; event during read survives successful completion; failure backoff,
  strict binding and stale retained totals remain intact. Use fake clock/event
  channels; focused package subset should be under one minute warm, excluding
  Nix setup/compilation. An overrun needs monitor procedure, not an unbounded wait.
- Keep existing browser coherence/error/identity cases and Go state-budget cases.
  These verify the real shared consumers without a new service, live model
  turn or CI run. Lead owns final committed quick-check evidence, independent
  review invocation and any broader verification decision.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-worker-monitor-visibility/).

## A1 implementation follow-up

Lead released the architect's A1 brief after accepting this diagnosis. The
architect and lead then narrowed subscription invalidation to cached **idle**
activity: untyped output events during known active work keep the ordinary
5-second cache cadence. This avoids turning continuous output into permanently
stale activity. The approved portal documentation records that boundary.

Owned implementation files are `portal/internal/web/activity.go`,
`activity_test.go`, `read_cycle_browser_test.cjs`, the activity state/refresh and
newest-transcript apply hunks of `static/app.js`, and the opening activity
explanation in `docs/workspace-portal.md`. Monitor UI mount/selection/lifecycle
hooks and the monitor documentation subsection remain other owners' changes.

- Browser red: the two new transition tests failed on the original browser
  implementation with the intended assertions: no immediate read after the
  accepted transition and no follow-up after an older idle read settled.
- Browser green: `nix develop --command node --test
  portal/internal/web/read_cycle_browser_test.cjs` passed all **38** tests;
  Node execution took 0.7s, excluding Nix environment setup. It covers both
  representative adapters, transition debt/coalescing and the existing
  identity, failure, stale, pause/resume and late-response contracts.
- An intermediate full fixture run found four `monitorView`-undefined history
  harness failures after the parallel monitor hook was added. The owning A1
  fixture now supplies `monitorView: null`; the subsequent 38/38 run includes
  those cases. This was fixture composition, not a product runtime failure.
- Go source is formatted. Added deterministic cache token/backoff and active
  output budget tests plus the real observer's early-idle-event → actual
  transition → active-output sequence. Go verification ran in lead-owned native
  monitor `27fb724d-970b-4896-9024-74171b5bfe9c`, against input manifest SHA256
  `291e4277cd01b5a872b527a22b61e7d056101aa9175e1fd833b35662062c9cdf`.
  The original-source overlay reproduced the intended observer timeout in 3.02s.
  In the modified-source green phase, all 13 matching `TestActivity*` cases ran
  without failure or skip gates. The shared web package still failed on two
  monitor-owner tests; the nonverbose green log contains their failures and no
  individual activity PASS events. This is retained passing A1 evidence, not a
  passing whole-web claim. No A1 source change or rerun was needed.
- The disposable shared batch under `verification/activity-go-batch.sh` uses
  one Nix environment and an immutable original-activity Go overlay for the
  expected-red assertion, followed by the focused shared Go and real browser
  checks. The lead owns its launch and monitor; no duplicate Go run was started
  by implementer2. The initial script SHA256 is
  `31da4430f08c89e4a52c90a0fbe2ee137ffadfeed44c364fc40e59c4257a257f`;
  its command is `nix develop --command bash` with that absolute script path.
  Initial inputs are retained in `activity-go-inputs-first.sha256`; completed
  logs are `activity-red.jsonl`, `activity-red.stderr` and `activity-green.log`.
  Input hashes/logs remain untracked disposable evidence. The next recipe runs
  affected monitor web checks only, preserving completed red and A1 results.

No push, deployment, integration, lifecycle action or live runtime mutation was
performed. The live UI symptom remains unconfirmed in an actual user browser;
the regression proof addresses the diagnosed refresh races, not every possible
unavailable state.

A1 was committed after the UI owner's explicit second-window release, from
`5a59d514418f1cd64aeef93d8dfefcdb824c71de` to
`e806ace3880c2b2dfc8e7673b010365555e0689f`. The five owned files contain
265 additions and 22 deletions; the four code/test files still matched the
passing A1 input bytes before staging. `nix develop --command git commit -F
/tmp/worker-monitor-a1-commit-message.txt` exited 0. Worktree and index were
verified clean, and the third index/commit window was explicitly released to
the lead and E1 packet owner. No dependency, protocol, persisted format or
migration changed; A1 has one focused commit and no superseded history.
Independent final review and broader package verification remain lead-owned.

## CI fixture follow-up

CI run `46413802273`, attempt 1, failed Essential application contracts at
published head `cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b`. Session creation
smoke passed. The two failing web cases were
`TestComposerHandoffRetainsOriginalIntent` and
`TestShippedBrowserClientMatchesSessionAPI`, both with
`ReferenceError: refreshActivityForTranscript is not defined`.

The production helper is defined in `app.js` before the sync callback executes.
Two composer fixtures extract that callback into isolated VM contexts with
manual display collaborators; neither supplied the newly called helper. The
read-cycle fixtures already include the real helper. The correction adds a
no-op collaborator in those two existing composer contexts, preserving all
admission, retry, readiness and intent assertions. No production source changed.

The lead authorized amending the A1 tip after the focused checks. The unchanged
parent is `3612c75e8dc953c61229daf315dc448ddaef10c2`; amended head is
`8fe8db89ad4d4ee98258b57b6efe5cb1238040a6`. The failing published head remains
at local ref
`refs/heads/2026-11-29-worker-monitor-visibility-ci-46413802273-attempt1`.
Old-to-new diff and range-diff contain only the two fixture-line additions and
the explanatory commit-message paragraph. No migrations, dependency changes or
other commit rewrites occurred.

Focused checks ran once through the repository Nix environment, with an absent
fixture provider catalog: `go -C portal test -mod=readonly -count=1 -run
'^(TestComposerHandoffRetainsOriginalIntent|TestShippedBrowserClientMatchesSessionAPI)$'
-v ./internal/web`. Both passed (0.87s and 1.42s; package 2.348s).
`verification/ci-fixture-followup-focused.log` retains the output; the completed
failure log is `verification/ci-46413802273-attempt1-failed.log`. The check tool
session 12789 and amendment session 11950 both exited 0. `git diff --check`
passed; the amended worktree and index were clean and the exclusive window was
released. No package build, CI rerun, push, merge, deployment or lifecycle action
was performed. The lead owns acceptance, fresh publication and CI evidence.

The lead accepted this follow-up as direct narrow verification support after
checking the exact amended head, unchanged production/assertions, focused green
results and clean worktree. The original independent review is preserved; no
full review rerun or further owner checks were requested. Fresh final-head
publication and CI observation remain with the lead.

## Deployed M3 usability verification (2026-11-30)

Implementer1 completed the bounded read-only feature check after lead reported
activation and machine release. Session identity and retained workspace-write
settings were verified. Selected profile resolved to
`/nix/store/xh9kkcmnbnw4j2gb00gns174igvbwwh7-dev-workspace-0.2.0`, containing
reviewed DW `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` and CW
`3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`.

Feature HTTP reads used the existing private socket
`/run/user/1000/dev-workspaces/vpsfree-cz/portal.sock` for this session only:

- `GET /api/sessions/2026-11-29-worker-monitor-visibility/thread/page`: 200,
  newest 50 entries; this window contained no monitor outcome.
- `GET /api/sessions/2026-11-29-worker-monitor-visibility/thread`: 200,
  268 entries, including six retained exact runtime outcome envelopes. The three
  latest sampled outcomes had readable Local command monitor presentation,
  typed failed/failed/passed status and Details equal to canonical text.
- `GET /static/app.js?v=89`: 200, SHA256
  `3216d11655c354fb5cbfaba5c48b6e3e395f2bdfa9950b61d611d2785c0dca8d`;
  `GET /codex/assets/conversation.js?v=33`: 200, SHA256
  `0a455bd24e64858afdccb40c4e848c7848fe9f33cfc27092605904f5671d28f1`.
  Both response bodies matched the corresponding reviewed source bytes.
- `GET /api/sessions/2026-11-29-worker-monitor-visibility/monitors`, with the
  current page's `X-Session-Observation` supplied in memory: 200, availability
  `available`, ten items. Every recipient was current member `lead`, exact
  thread `01a2286b-b25a-7d52-aa91-26766fdca7f9`; every phase was terminal and
  notification state accepted. Runtime-CI health was stale and native health
  unknown. These retained facts establish neither an active healthy wait nor
  recipient resumption. No new CI observation was started.

A single headless Chromium client then used the actual existing HTTPS session
page and mounted UI. It consumed the established authentication only in memory;
the configured development CA validated the server certificate before Chromium
pinned its leaf SPKI. No credential content was printed or retained. This was
an existing-portal browser client, without a new server or test-suite launch.

Fresh installed Luna/low utility `m3_deployed_browser` ran the prepared Node/
Playwright command once, tool session `90387`, exit 0 in about nine seconds.
The disposable command script `/tmp/m3-deployed-browser.cjs` had SHA256
`b13d6389872b8835ebb632ad9cdb7d2685fd33ed3a0712598fc216dfcf109bdb`.
It used the existing Playwright 1.59.1 package/browser paths from the earlier
rendered fixtures and the repository's Nix environment. No page errors occurred.
All mutation, off-origin and health requests were blocked; three automatic POST
attempts were aborted, without sending model input or reconciling delivery.

One upward history action reached real retained item
`01a22da7-ca73-7020-8516-0882a4f7b638`, canonical input ID
`2031240e48efb084db5194fbdcb85c5e`. The mounted entry was an event with
Local command monitor / Passed and visible body
`bash`, `Exit status: 0`, `Reported duration: 12m 30s`, rather than the raw
envelope. Details started collapsed and opened visibly. Its complete 1,485-byte
original and the actual Copy message clipboard result matched byte for byte,
SHA256 `e9d0dc2125984c76b004b9f975c50024d12767b249293c679ff3a85ae9d8345d`.
Switching the real tabs kept this item in Activity and All and excluded it from
Messages. Five thread-page reads occurred during the sole browser run.

This verifies the deployed HTTP projection, installed asset identity and those
rendered desktop Chromium interactions for retained real native outcomes.
It does not establish human visual acceptance, mobile/keyboard behavior, live Pi
notification dispatch, or rendered monitor-inventory-table behavior. Earlier
review/check evidence remains authoritative for those source contracts. No
source change, build, new monitor, redelivery, session, model prompt, service
restart, claim or activation was performed; rollout/state were untouched.
All owned commands and browser processes are terminal. Evidence is sufficient;
capacity returned to lead with M3 findings ownership retained.

## S1 monitor separator spacing (2026-11-30)

Owner: implementer1, direct bounded lead brief; DW base
`6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c`, unchanged CW `3360e1bc`.
The supplied screenshot remained input only, outside Git. No other session's
records, worktrees, identity or runtime inputs were modified.

The owning DOM is the conversation status composition in `session.html:198`.
`monitors.mjs` inserts the existing `" · "` text node before each monitor link.
Its indicator span is a flex item under `.monitor-activity`, so normal
whitespace handling collapses the first space. Comparable portal text already
uses `white-space: pre-wrap` to preserve significant whitespace. The correction
adds that property only to `.monitor-activity .monitor-indicator` in
`static/style.css:644`; inline Team row presentation and all application logic
remain unchanged. The only required cache-delivery change is the session
stylesheet URL `31` → `32`, pending lead's short cache/commit window.

Actual owning-consumer Chromium geometry was measured read-only against the
existing portal, with the candidate rule inserted only in browser CSSOM.
Authentication stayed in memory; the configured CA validated the certificate
and the browser pinned its SPKI. Mutation/off-origin/health requests were blocked.
No server, model prompt, monitor or suite was launched.

| View / rule | Space before dot | Space after dot |
| --- | ---: | ---: |
| Desktop 1365 × 900, deployed baseline | 0 px | 4.0625 px |
| Desktop 1365 × 900, candidate | 4.078125 px | 4.0625 px |
| Mobile 390 × 844, candidate | 4.078125 px | 4.0625 px |

The observed text remained `Idle` and `Monitoring 2`; the accessible label and
`#monitors` target were unchanged. The link received keyboard focus and Enter
opened the existing Monitors section. No page errors occurred. The successful
client blocked two automatic mutation attempts; no backend mutation was sent.
This verifies the candidate spacing and existing link behavior, not a deployed
correction or a new availability/health policy.

The first fresh Luna/low geometry command, session `35469`, ended exit 1 at its
mobile visibility/positive-gap assertion after desktop assertions passed. It
did not retain mobile rectangles, so its exact failed layout is unknown. The
diagnostic was corrected to record rectangles and account for the existing
responsive wrapping boundary, without changing the product candidate. The
same bounded browser client then ran inline once, session `9087`, exit 0; both
views were on one line in that recorded run. All owned commands/browser
processes are terminal. The disposable diagnostic script
`/tmp/s1-separator-browser.cjs` has SHA256
`38e5085ec8a2e66fc6922a8b94eaa13e9255483f687c9ff93eb18a244c0f9703`.
It used the existing Playwright package/browser paths and repository Nix shell.
CSSOM accepted the actual candidate rule and computed `pre-wrap`; whitespace
checks passed. No implementation-mirroring test was added.

At this checkpoint only the CSS line is edited, with an empty index. Await the
lead's short cache/commit release for the two owned product files: `style.css`
and the session template's stylesheet revision. No app/module/dependency,
refresh, count, status, wording or availability change is needed. Independent
affected review and deployed cache refresh remain later lead-owned gates.

## M4 blue monitor results and S1 commit receipt (2026-11-30)

Lead released one coherent M4/S1 styling/cache commit after accepting S1.
Implementer1 committed
`6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c..aec6b770c93644e5684e616f34135a014a99fd9d`
as `portal: distinguish monitor results with blue styling`. The previous S1
awaiting-window checkpoint is superseded by this receipt.

Both existing monitor transcript assignments now set the supported
`Activity.Action` to `monitorOutcome`; `appendMessage` adds `monitor-outcome`
from that action independently of user/event placement. The existing message
container receives background `#162b45`, border `#355f86` and `var(--text)`.
Ordinary user messages retain `#183328`; ordinary JSON, malformed monitor text
and unrelated typed activities do not receive the semantic class. No parser,
classifier, filter, canonical input, copy, Details or availability policy changed.
The accepted S1 `pre-wrap` line is preserved. Cache revisions are session CSS
31 → 32 and app 89 → 90 in session/index/automatic-archival; CW import 33 and
all Go/Nix dependency selections are unchanged.

Lead approved the exact additional documentation sentence, “Monitor results use
a blue background.” It is in the existing monitor presentation paragraph of
`docs/workspace-portal.md`; all surrounding contracts remain. No UI string was
added. Product delta: ten owned files, 70 additions / 21 deletions; exact paths
and the complete branch history are in the M4/S1 review-packet appendix.

Known-quick Go formatting, app.js syntax and whitespace checks passed in the
repository Nix environment. One focused batch ran from `/tmp/m4-s1-focused.sh`
(SHA256 `ec197ae68478fca64eeab0a779d2e548d5745c990783a1a7b9b9d9a624dd6a9c`),
tool session `44944`, exit 0, web 4.438s. Exact command/environment and all
individual results are retained in the packet and
`verification/m4-s1-focused.log`. The extended existing monitor consumer fixture
feeds genuine native/Pi projected entries through shipped CW filter/body/copy
and DW `appendMessage`, retaining canonical IDs/digest/full Details. Chromium
verified 17 actual append results at each of 1365px and 390px, including blue
treatment when the tagged container also has the ordinary user class, unchanged
ordinary colors, a distinct blue background/border and text contrast at least
4.5:1. Native full/current/older HTTP and Pi full/live presentation assertions,
metadata precedence, fallback, existing browser contracts and cache coherence
also passed. Exact unchanged S1 geometry/action evidence above was reused.

Verification ownership deviation: the owner launched this single batch in the
parent instead of the planned fresh utility. The same process was observed to
terminal completion; no duplicate watcher/run was launched, and no command or
browser process remains active. This deviation was reported to lead explicitly.
The batch compiled the shared tree with peer A2 changes, but did not select its
monitor-view tests; A2 verification remains its owner's responsibility.

The commit used a temporary message file with `git commit -F`, without bypassing
hooks; the repository declares no hook framework. Only the ten owned paths were
staged. At explicit window release the index was empty and implementer0's four
A2 monitor-view files remained unstaged. The source/index/commit window and
watcher slot were released directly to peers and lead. No push, claim,
activation, runtime input, new dependency or migration was introduced.

Remaining gates: lead acceptance and affected independent review, final-head
package/CI, then any authorized deployment and affected-session reload. The
blue result was verified in the candidate's actual append/render path, not
claimed deployed into an existing open tab. Existing tab assets need reload.
Availability/timing recurrence remains independently owned and unmodified.

## D4 deployed presentation: preparation and terminal receipt

Implementer1 confirmed capacity, exact session identity and retained access after
accepted V2 closeout. No browser, selected-profile read or live request was made
during this preparation. Execution is held until lead confirms profile cutover.
Expected deployment is
`/nix/store/2fszk27zlj16na2gmis9mch42q4z0zdl-dev-workspace-0.2.0`, reviewed DW
`09435b1301b956aa0965f4145083ce29f7ec554c` / CW `3360e1bc`, app 90, session
stylesheet 32 and shared module 33.

The existing M3/S1/M4 actual-consumer recipes are adapted in ignored
`verification/d4-deployed-presentation.cjs`, with the thin launcher
`verification/d4-deployed-presentation.sh`. Exact future argv is
`["bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/d4-deployed-presentation.sh"]`,
cwd the registered DW worktree. Script SHA256 is
`438dc7a936f8c79ac275a506ffbc836234b9bb86208d5ef7346af9f65455789f`;
launcher SHA256 is
`7865534eade1c6e152ffdae6cbb2e18c47f8a47d8599864805a28ea012874acc`.
Node syntax and `bash -n` parsed successfully without executing either script.
The launcher uses the existing Playwright paths and Nix environment, guards clean
exact source, and will capture the sole run in `verification/d4-deployed-presentation.log`.

After confirmation, the browser first guards the selected profile, validates
the established development CA and pins the verified server SPKI. Authentication
is consumed only in memory. All mutation/off-origin/health requests are blocked.
It checks the actually loaded URLs and served app/style/CW bytes against the
reviewed hashes, finds one real retained projected result in this session,
and checks its blue background, readable body, complete Details and canonical
clipboard copy. A temporary local base-class change, restored immediately,
checks that blue styling also wins against user placement; this does not change
payloads, classification or claim that the server used that placement.

Ordinary mounted user-message color is checked when present, with absence
reported explicitly. Desktop/mobile separator geometry is sampled once from
the existing affected-page status consumer if its monitor link is visible;
otherwise the unchanged installed CSS identity and accepted S1 geometry above
remain the scoped evidence, with live absence recorded. No broad recurrence
window is added. Only metadata, hashes/lengths and geometry are emitted, without
saving original payloads or unrelated transcript content. Current filter
semantics are preserved. Fresh Chromium does not establish an old tab's loaded
code, human visual acceptance, live Pi dispatch or Activity/Timing resolution.

Dependency: explicit lead cutover confirmation, then one short fresh Chromium
utility under the selected installed monitor policy if duration is uncertain.
No server/test-suite/build/model input/new monitor/claim/activation/source/index
operation is part of this recipe. Rollout and state remain untouched. This is
preparation only; no deployed blue/spacing acceptance is claimed yet.

### D4 terminal browser receipt

After explicit lead cutover confirmation, one fresh native utility
`/root/d4_deployed_presentation` ran the exact prepared launcher once, command
session `91074`, **exit 0**, about 47 seconds including environment preparation.
It used current installed profile `2fszk27zlj16na2gmis9mch42q4z0zdl`, catalog
`4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`,
Luna/low/full_access and the matching verification-watcher configuration.
The utility reported all owned commands/cells/browser processes terminal.
No parallel run or log poll was started.

The [completed D4 log](verification/d4-deployed-presentation.log) records the
selected expected profile and actually loaded app 90, stylesheet 32 and CW 33.
All three assets returned HTTP 200 and their exact hashes matched the reviewed
bytes frozen in the prepared recipe. No candidate style override was applied.
The existing development CA validated HTTPS before the browser pinned the leaf
SPKI; authentication and original payloads remained in memory only.

Real retained item `01a22e28-f3c6-7482-b049-df4cb2c9a36d`, canonical kind
`userMessage`, rendered Local command monitor / Passed with its readable
projected body. Its actual background was `rgb(22, 43, 69)`, border
`rgb(53, 95, 134)` and text `rgb(237, 242, 247)`. The blue background remained
when a temporary local DOM base-class probe used user placement; the original
class was restored, with no server classification or payload change claimed.
Desktop and mobile retained the blue background. All/Activity included the
item and Messages excluded it, preserving the existing filter semantics.

Details opened from collapsed state; the actual Copy message clipboard result
matched the complete original 1,584-byte notification byte for byte, SHA256
`75be737f0828bdf1450aa834921b914f8bee211e65feea21ed4ceb19581dfad6`.
One upward history action reached this item. Actual installed separator
geometry at both 1365px and 390px was 4.078125px before the dot and 4.0625px
after it, with computed `pre-wrap`. No page errors occurred. The read-only
request guard blocked five requests; no application mutation was sent.

No ordinary user message was visible in the loaded sample, so this run does
not claim a fresh ordinary-message color observation. The unchanged exact
served stylesheet hash and accepted M4 17-case desktop/mobile color checks
remain the evidence that ordinary user/JSON/other-activity colors are preserved.
No additional live reads or broad recurrence window were added to fill that
limit. Fresh Chromium does not establish an old tab's loaded code, human visual
acceptance, live Pi dispatch or Activity/Timing resolution.

The D4 package is complete and capacity returned, with findings ownership
retained. Only this activity-diagnosis receipt and ignored prepared/log artifacts
changed. No source/index/policy/state/rollout edit, server/suite/build/model
input/new monitor, claim, activation or service restart was performed by D4.
Lead's independent claim release and continuity conclusions are not held behind
this presentation receipt.


## A3 initial-load activity recovery implementation receipt

Implemented the sufficient top A3 design from clean DW
`09435b1301b956aa0965f4145083ce29f7ec554c`; focused commit
**`2697283aa8ff4989d8463b671d8136106a2c19ea`**, eight owned files318+/88−.
The server now keeps event-invalidated idle reads pending for only the remaining
one-second floor, releasing the cache mutex and rechecking cancellation,
admission, cache and genuine backoff afterward. It captures the event generation
after the wait and preserves read-time invalidation, one native read and existing
thread/global budgets. Wake admission is unchanged. The actual browser consumer
uses coherent available idle for30s, otherwise5s, in scheduling and throttling.
No stale/failure warning is hidden and no timeout is increased.

[Complete A3 source/history/docs/check receipt](review-packet.md#a3-committed-initial-load-activity-recovery)
records all paths, seven-commit base857b16b7 series, deployed09435b13 boundary,
unchanged style32/CW33/pins and no migrations/dependency change. Lead-approved
wording corrects only the existing portal activity paragraph; app references move
90→91. Standard Go synctest virtual-time tests cover the producer floor,
sharing/cancellation/admission/backoff/event races, and the existing actual
renderer/lane fixture covers initial transcript/connected ordering and recovery
for both adapters, retaining totals, partial timing and readiness checks.

Final sole corrected focused batch/session68354 exited0 (~44.6s): Node41/41,
Go web4.836s,15 Activity tests plus asset contract (19 pass events incl subcases),
format/syntax/whitespace and final hashes clean. Initial session66787 stopped on
five fixture issues before Go; its original evidence and causes are retained in
the linked packet. Normal Nix commit/session67612 exited0, committed bytes match
green inputs, tree/index clean and exclusive window released. No broad package,
CI, live capture, pin/push/claim/activation or lifecycle action was performed.

This corrects the demonstrated avoidable initial-load response/retry defect;
it does not prove that exact ordering caused the user's image. Affected review,
final-head broader verification and a postdeployment initial-load observation
remain lead-owned. Capacity returned, no executing package; A3 findings retained.

## D6 initial-opening/reload acceptance preparation (not executed)

Implementer1 confirmed capacity/session/access after accepted V3 preparation.
Only ignored `verification/d6-initial-load.cjs`, its thin `.sh` launcher and this
subsection were prepared. Node syntax / `bash -n` parsed only: no browser,
watcher, live request or selected-profile read occurred. The registered V3
package execution was not polled or duplicated. Source/index/policy, rollout,
state and review-packet remain untouched; all execution/claims stay with lead.

D5 owner supplied the evaluated expected profile
`/nix/store/jh49bgxfw94q6dmyav6bjpp7090wsdd5-dev-workspace-0.2.0`, derivation
`/nix/store/rxk6irla29jwxjj38jy72cmlh1cs999l-dev-workspace-0.2.0.drv`, from
DW `2697283aa8ff4989d8463b671d8136106a2c19ea` and workspace
`4db1af198373c3a8cce57e7ef41b9219e3f1cf76`. This is preparation identity only,
not build/cutover proof. Explicit lead cutover confirmation remains required.
The recipe guards that exact selected profile before any HTTPS connection.

Exact future argv (the outer timer covers environment setup and cleanup):

```json
["/run/current-system/sw/bin/timeout","--signal=TERM","--kill-after=5s","165s","bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/d6-initial-load.sh"]
```

Cwd is the registered DW worktree. CJS SHA256 is
`c40da1055267c8d33e80ca25ee34dfe1579f43d5e8d8545ddd69dd7c57d5a89d`;
launcher SHA256 is
`a98a6ed998e1dbd0216d6b9b97f6119ba98e124d42e7b93e75bc2d84f419de5d`.
The launcher guards clean exact source and uses existing Nix/Playwright inputs.
Expected app91/style32/CW33 hashes are respectively
`3992d81db105115ef1d9d451f561869a84b8872ab823b1b789427e756fb68003`,
`743f63408655df47ad50b4a5d6b0e185d89e30c0933da158df03bef92e161061`,
`0a455bd24e64858afdccb40c4e848c7848fe9f33cfc27092605904f5671d28f1`.
Normal reload cache revalidation may reuse a previously verified asset hash;
that provenance is recorded rather than claiming new bytes for HTTP 304.

One fresh Chromium opening of this session and one ordinary reload are separate
navigation generations, associated using public document time origin and request
start metadata. A pre-navigation public-DOM observer records only selected
state flags/categories, visibility/focus, selected thread, Loading/Refreshing,
`aria-busy`, elapsed-state kind, aggregate warning and partial-timing flags.
Only whitelisted thread/activity JSON scalars, request IDs/status/latency/abort,
asset hashes and warning/recovery durations are retained. No entries, bodies,
HAR, full DOM, headers, auth or unrelated content is saved. There is no private
lexical-state access or source/timer override.

Architect0 confirmed the minimum semantic criterion: each generation needs
matching successful selected thread/turn metadata, `activity.stale=false` and
compatible state/status, corroborated by visible public label/elapsed/aggregate,
no Loading/Refreshing/unavailable and `aria-busy=false`. Real working/waiting is
valid; Idle/header state and monitor count are not freshness evidence. First
Loading/pending is recorded if observed, otherwise explicitly unobserved.
Every observed warning and its duration/recovery, failed read or abort is kept;
reload/cleanup supersession is distinguished from a product request failure.
Partial coverage remains an observation, not an assertion of complete history.

Each trigger has a 25-second minimum observation once settled and a 60-second
phase ceiling. The browser observation stops at 150 seconds from launcher start,
reserving cleanup margin; the outer 165-second TERM / five-second kill allowance
bounds the owned command to 170 seconds. Only its own browser/processes are in
that deadline scope. Persistent warnings or settlement lag after corroborating
data of 20 seconds or more flag acceptance for review, not automatic attribution
to A3; there is no universal one-second network SLA. Missing settlement/assets
or errors likewise preserve an incomplete result, with no automatic repeat.

Metadata corroborates presentation but cannot prove the renderer's inaccessible
consumed pair. A healthy opening that never encounters the dirty-floor race
verifies deployed initial-load behavior only; deterministic regression owns that
edge proof. CA validation and current verified SPKI pinning precede navigation;
auth is origin-bound and memory-only, and mutation/off-origin requests are blocked
before navigation. Blocked automatic POST paths/counts are explicit fidelity
limits: this is not an unmodified interactive browser flow. No new model input,
monitor, framework, server or source/policy mutation is included. Planned sanitized
artifacts are `verification/d6-initial-load.jsonl` and `.log`, not created yet.
Preparation complete and capacity returned; lead owns acceptance of the recipe,
cutover confirmation and any single future utility launch.

## D6 terminal opening/reload interpretation (2026-12-01)

The sole lead-owned watcher `d7cb1d4f-4e16-44de-8fa4-b77cc081929f`
completed command `54428` with exit0 and joined effects. Lead supplied cutover and
continuity acceptance. This interpretation reads only its completed
`verification/d6-initial-load.log` / `.jsonl` and frozen recipe; no browser,
request, check, build or runtime observation was repeated.

The executed p84 launcher supersedes the earlier jh49 preparation expectation:
`/nix/store/p84sl6xvhbwilmz1ryf08k3d74kq9c02-dev-workspace-0.2.0` was guarded
before HTTPS. The distinct launcher SHA256 remains
`64a1a866129529ef375be760d629b3c2cfaa040c181573c10ed0247d24a72822`;
shared CJS remains `c40da1055267c8d33e80ca25ee34dfe1579f43d5e8d8545ddd69dd7c57d5a89d`.
Both navigations returned HTTP200. Each loaded app91/style32/CW33 with HTTP200
and the exact three expected hashes recorded above; no cached-byte inference
was needed. The artifact summary is `settled-in-this-observation`,
`assetMatch=true`, with `closed.deadline=false`.

All following times are milliseconds from each navigation's own start:

| Generation | First Loading flag | First relevant request pending | Visible Loading activity | Coherent settlement | Lag after corroborating data | Observation |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Fresh opening | 1905 | 2812 | 2819 | 4528 | 1 | 25303 |
| Ordinary reload | 1806 | 2287 | 2292 | 3208 | 166 | 25159 |

The two documents have separate time origins. Both settlement pairs match
selected thread `01a2286b-b25a-7d52-aa91-26766fdca7f9` and turn
`01a22e4c-7728-7011-8d36-34c75ad629b9`: activity reports `working` /
`inProgress`, transcript reports `active` with `metadataPending=false`.
Opening uses requests52/55; reload uses127/138. No activity response marks
`stale=true` (the field is omitted). The visible, focused public bar agrees:
`Working`, elapsed kind `turn`, usable aggregate timing, `aria-busy=false`,
and no Loading, Refreshing or unavailable flag at settlement and phase end.
The actual state is working. All 12 activity
responses report `coverageComplete=false` / `timingApproximate=true`, and both
settled displays retain partial timing; complete historical coverage is not
claimed.

No Activity, other-work, Timing-update or aggregate-unavailable warning was
observed. Routine Refreshing intervals all recovered: opening 8 intervals,
222–751ms; reload 11 intervals,209–350ms. Loading cleared after1906/1402ms from
its first observed frame. There were 31 successful HTTP200 metadata responses
(opening 6 activity+8 transcript; reload 6 activity+11 transcript), no captured
unblocked `requestFailed`, navigation failure or page error. One transcript
metadata read, request88, emitted `metadataUnavailable` during reload: its
request was initially tagged opening and its completion reload. The sanitized
artifact does not establish its cause. Successful reload transcript132 arrived
at2752ms, followed by the matching pair and settlement above; no warning or
persistent failure resulted. This transition ambiguity is retained, not counted
as a proven product request failure or silently discarded.

Eight automatic POSTs to this session's `/queue/reconcile` were deliberately
blocked (opening 4/reload 4); their eight failed-request events are capture
effects. Thus this is a read-only browser observation, not an unmodified
interactive flow. CA/SPKI validation, origin-bound in-memory authentication and
mutation/off-origin blocking were preserved. No entries, bodies, HAR, full DOM,
headers or credentials were retained. The watcher reported70700ms; the artifact
independently records81456ms launcher-relative through browser cleanup. These
timing receipts are kept distinct without attributing their difference.

Ordinary deployed opening/reload behavior at app91 meets the bounded criterion
in this observation. Public presentation and metadata corroborate each other;
they do not prove the renderer's private consumed pair, reproduce the dirty-floor
race, identify the user's screenshot cause, or establish a universal latency
SLA. Deterministic regression retains the edge-case proof. Only this evidence
subsection was appended; source/index/state/rollout/review-packet and reservation
remain untouched. Capacity returned; D6 findings ownership retained. Stable
session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-worker-monitor-visibility/>.
