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
