# Later verification proposal; nothing here has run

## Separate release steps

1. Architect/lead assess this exact source proposal, its interfaces and the
   accepted future pending-state contract. Its implementation is unreleased.
   The present artifact is source construction only.
2. Agree UI-02 lifecycle/routes and UI-APP-PTY ownership. Bind a newly selected
   complete baseline, exact candidate application and applicable environment.
   Current source724/O and fixed32 Gate3 stay unchanged. No old runtime receipt can
   certify this new baseline.
3. After separate application/check authority, run scoped compiler/testcompile,
   pinned fmt and actual-crate Clippy plus the meaningful model/presentation
   cases below. Follow repository environment and current verification rules;
   no guessed tool version or environment rescue. Treat a new compiler finding
   as diagnosis, without widening source scope automatically.
4. Complete intended product changes/technical docs, commit under authorized Git
   scope, then obtain mandatory independent final review after quick checks and
   before long integration work. This preparation packet does not satisfy that
   review. Lead owns release and sequencing.
5. Only after independent release, run the finite real-app controlled-child PTY
   package. Use existing session/PTY/child facilities and a fresh policy watcher
   for long/uncertain work; no new monitor topology. Keep operator walkthrough,
   packaged site environment and broader operation/VM effects separately gated.

## Focused source-level checks to propose

The three new test sources have useful behavior assertions, rather than merely
matching private field construction:

- `interleaved_partial_lines_keep_task_and_stream_without_changing_output`:
  two tasks and both streams, partial lines, stripped control-only chunk, CR
  replacement, bounded rows and unchanged returned sanitized strings;
- `tail_source_id_matches_task_description_without_color`: a task-associated
  error line can be linked to its failed host/stage row without color;
- `live_log_locators_keep_task_ids_for_shared_and_clipped_paths`: two IDs sharing
  a path retain both associations; long header paths get full final locators.

Retain the existing sanitizer/Unicode/long-line and tiny failure-first tests with
only the affected sanitizer-tail display expectations adapted. The existing narrow failure test remains byte-identical. Later focused regression selection
also covers known/zero/unknown totals, failed/incomplete membership, output-only
anchor/reanchor, color/redirected policy, exact plain streams, parked spool/replay,
foreground deferral, partial append/replay/flush failure, sticky checked finish,
prompt lease/default/EOF and monotonic timing unions. Reuse exact historical
results only for their named historical claims; run current-source checks where
current behavior is being claimed. No new tests or selectors enter fixed32 Gate3.

## Required real-app chronology

Use the real app execute/Context/operation-dispatch path through a later agreed
controlled Operations test adapter. A direct model or direct Ui/Presentation
assembly is supporting coverage only. A controlled fixture child uses the
existing ProcessRunner facilities and stays alive behind explicit fixture
coordination. No real deployment, remote activation or remote host effects.
The future owner must freeze the concrete adapters and controls before release.

For each progress-bearing case retain an ordered monotonic record:

1. controlling session/foreground ownership established, app and child ready;
2. real adapter delivers progress state 1, parent observes a frame containing that state
   while child completion remains blocked;
3. real adapter delivers a distinct progress state 2, parent observes its frame while
   that same child is still blocked;
4. no new child output/events for a quiet 3-second interval; parent observes at
   least two distinct elapsed values at least 1 second apart before completion;
5. only after those observations release the child, retain actual completion,
   checked cleanup and final report order/native disposition.

A producer acknowledgement alone is not an observed frame. Store raw terminal
bytes alongside timestamped read extents and decoded frame observations; do not
strip raw evidence or count an overwritten/final screenshot as a prior frame.
Bind test control/event timestamps to the actual read extents and completion.
The observer must read during work, not only wait for a wrapper's terminal result.
Record monitoring conformance independently from attributed test outcomes.

Proposed budgets: initial ready <=3 s; each progress-frame observation <=2 s after
its delivery; quiet interval 3 s with elapsed observations within 4 s; each resize/
prompt/handoff acknowledgement <=2 s; each scenario <=20 s, except the explicitly
multi-step prompt/cancel scenarios <=30 s. The selected finite set is bounded by
900 s including the scenario startup windows; no automatic retries. These are test
budgets, not a universal latency guarantee. A miss fails or leaves the scenario
unqualified. It does not authorize unbounded polling, a new signal/escalation
policy, cleanup, abandoning custody or an automatic next run. A later concrete
operation must specify existing child/wait ownership, cancellation and failure
retention before launch, including unresolved-custody disposition.

## Finite scenario inventory for later exact package

Each listed variant is a separate planned observation, with fresh app state.
All remain unrun. Route rows are blocked on their actual adapter/M2/M3 source;
they cannot be replaced by fabricated command effects.

| ID / finite variants | Controlled observation and evidence | Boundary |
| --- | --- | --- |
| L01 build/fetch, one case | Known positive total, two states/bar/counts, fetch/build stage+host description, stderr tail and full log locator, quiet elapsed; controlled child stays alive through observations. | UI-02 build adapter + UI-APP-PTY. |
| L02 copy, one case | Aggregate and two host tasks, one known/one unknown total; counts remain honest and results independent of 100 percent. | UI-02 copy. |
| L03 multi-host failure, one case | Interleaved stdout/stderr partial chunks, failed/incomplete priority, matching TaskIds/host/stage/error, omitted-task report and full shared/long log locators. | Representative real-app operation adapter. |
| L04 activation, one case | Switching stage/log events before completion and preserved actual error outcome. | Existing activation implementation gate. |
| L05 reboot, one case | Genuine waiting/countdown data when available, otherwise elapsed/activity without fabricated total; quiet display. | Reboot adapter. |
| L06 health, one case | Actual check/retry observations and attributed final results without changing retry policy. | Health adapter. |
| L07 parallel SSH, one case | Attributed activity/results and exclusive interactive handoff when the controlled fixture requests it. | SSH adapter, controlling TTY. |
| L08 GC, one case | Host/aggregate progress with unknown totals where no real total exists. | GC adapter. |
| L09 resize/layout, one case | Activity at 80x24 -> 32x10 -> 8x4 -> 1x1 -> 80x24, Unicode combining/wide text, split control bytes; no underflow/wrapping hides failure; final scrollback/parent usable. | Controlling TTY + L03 adapter, no host effects. |
| L10 prompt/input, six cases | Explicit yes; default/empty; EOF refusal; typeahead for two prompts then child; secret entry/echo; cancel during a protected answer while background output is parked. Each verifies flush-before-read, no second reader/read-ahead, retained output and elapsed catch-up. | Ui/app existing test facilities; separate secret-cancel restore evidence. |
| L11 foreground, four cases | Controlled pager success; interactive child error; supported self-stop/resume with stopped-child modes; supported cancellation. Verify prompt/resize during appropriate lease, cursor/style/termios/foreground restored, ordered cleanup errors and actual outcome. | Real controlling session, stable supported parent, current existing job-control policy only. |
| L12 color, four cases | Never; Auto+NO_COLOR; Auto without NO_COLOR; Always. Error/result words visible without color, styles consistent with original stream policy. | Two usable TTY streams; no exact ANSI-byte comparison. |
| L13 plain fallback, five cases | stdout redirected; stderr redirected; both redirected; CONFCTL_TTY=0; unusable TERM. Correct streams/results, no repaint/hidden reader; explicit forced-color exception assessed with existing policy unit matrix. | Real app path with controlled child. |
| L14 output faults, two cases | Broken stdout; broken stderr. Verify retained available bytes/captures/replay offsets, checked failure and final report attempt after cleanup with actual outcome; no false success. | Existing fault writer/app fixtures; no new recovery policy. |

This inventory has 30 planned scenario variants, not 30 current runnable tests or a
new execution release. UI-DEP-PENDING is accepted future design and remains
unimplemented and unqualified here.
Its implementation and genuine lifecycle cases need separately released UI-02
interface/producer work and the UI-PENDING-CONSUMER successor. Plan stable-ID
pending-to-executing promotion, direct start, truthful unstarted skip/cancel/
pre-entry failure, invalid transitions, dynamic totals and incomplete final
outcomes under that future package. No TaskPending code or test is added here.
The eventual exact operation selects source-ready variants and freezes exact paths/selectors,
controls, environment, custody/monitoring and total budget before execution.
Unimplemented routes remain dependencies, with no partial whole-UI verdict.

## Acceptance and readback

For each released scenario report construction, observed chronology, source/
artifact identity, native disposition, cleanup/terminal outcome and independent
monitoring separately. Failure/unknown data stays visible. A successful component
unit test cannot establish a live app view; a successful app adapter does not
establish all routes, installed entry, site shell or whole-product readiness.
Check meaningful content and consumer/effect/outcome contracts; exact Ruby
frame/prose/ANSI bytes are not pass predicates. Preserve all raw child captures.
