# Live progress finishing, phases and alignment

**DESIGN_READY.** The user authorized implementation after accepting the
architect's read-only design and alignment addendum. Source release belongs to
the lead. This brief records those decisions; implementation, review and actual
verification remain pending. It supersedes conflicting finish, row-width and
build-state requirements in the [Ruby presentation design](tui-ruby-presentation-design.md).
The [live-operation lifecycle contract](tui-restoration-design.md) otherwise
remains in force.

The inspected core base is `cf257a53491d73b12a85be8668438f7e85636ddf`, in the
existing `confctl-dependencies-assembly` worktree. Configuration is
`5915ef02d06ffa409d4579ea69f9b2da4743a68c`, in the existing
`vpsfree-cz-configuration-dependencies` worktree. Preserve both accepted bases
and existing worktrees. Architect0 verified the exact session slug, absent
DEV_SESSION identity variables and retained roster67
Astra/xhigh/workspace_write settings before these documentation writes.

## Scope and source basis

The user selected keeping the final completed live log-and-progress frame,
followed by normal command results. The user also selected shortening store
hashes only when needed and horizontally aligning multiple progress bars.
These are fixed decisions, not open preferences.

At the inspected base, `liveSession` paints the final frame and then prints
`Header()+Summary(0)`, duplicating its header and visible tasks. Build presentation
terminalizes all rows only at group Close, after build-output and input-metadata
evaluation; a later evaluation failure can therefore recolor successful build
work. `buildNix.command` owns actual child attempts and compatibility retries.
The shared UI owns task selection, width/grapheme sanitation and detail fitting.

Change these presentation owners only. Preserve command arguments, parsing,
execution and retry algorithms, counters and event meaning, ordered generation
effects, checked captures/raw log bytes, prompt permission and input ownership,
error priority, cancellation and process/observer joins. No new module, public
SDK/protocol/CLI interface, persisted format, migration, renderer framework,
stdin reader or raw-mode owner. **NO MIGRATIONS.**

## Shared frame selection and Close

Add this method in `internal/ui`; keep the constructor, header/row records and
all existing `liveView` methods unchanged:

```go
func (m *LiveModel) FrameWithRemainder(rows, cols int, tick uint64) (frame, remainder []string)
```

`Frame(rows, cols, tick) []string` remains a wrapper returning only the frame.
Refactor the existing task selector and tiny-frame path to retain the selected
row indices. The same selection produces frame rows, overflow accounting,
alignment and remainder. Do not duplicate selection in terminal code or infer
visibility by parsing rendered strings.

The remainder contains only final task rows omitted from that exact final
viewport, once each in registration order, using the existing unbounded,
sanitized, policy-styled row formatter. An overflow line is not a selected task.
Selected rows are never appended again, even when their displayed fields were
width-clipped. Their ordinary clipping is still part of the compact panel.
Omitted failed/incomplete identities and exact underlying counts remain
available in scrolling output. This preserves the existing all-task outcome
contract without printing every row twice.

Include the full existing `Full log:` locator in the remainder only when it
was absent or clipped in the final frame. Omit it if completely shown or no log
exists. This exception recovers an unusable locator; it must not replay the
Command/operation header. `Header()` and `Summary()` retain their other uses;
the shared Close no longer concatenates them unconditionally. The remainder
uses no frame alignment, viewport hash shortening or width clipping, while
retaining the model's existing bounded snapshots and sanitation.

Close retains this lifecycle: child/callback joins by the existing operation
owner; final raw drain; current geometry lookup; `model.Finish()`; final complete
paint; omitted remainder; tail/console close; notification joins. Derive the
frame and remainder from the same model snapshot and geometry, and append only
after a successful final paint. A suspend/flush paint never appends remainder.
Preserve the first-error latch and existing cleanup on failure; do not manufacture
an alternative summary after an output failure.

Normal geometry already leaves the cursor at the reserved last line, where
normal output can start. With one physical row there is no reserve: advance to
a fresh line before remainder or subsequent command results, so they cannot
overwrite the retained final row. Preserve complete-paint markers used by PTY
readers. Remainder and normal results scroll naturally; neither clears nor
repaints the retained panel. Preserve initial/resize scrolling reservation,
prompt locking and refused/canceled-prompt finalization. No prelude enters the
model, repaint, remainder or teardown.

The seven live families and reboot inherit this one Close policy. Keep their
normal results: build/status `Built generations`, health result/choice output,
SSH per-host results, GC statistics and existing deployment output. Add no
deployment build-summary phase. Update `docs/live-operations.md` to describe the
final panel plus omitted task rows instead of a replay of every final row.

## Private build command observation

Imp1 adds the following core-private observation seam and wires it in
`buildSelected`. No `internal/build` callback/execution API changes are needed.

```go
type buildCommandStage uint8

const (
    buildCommandStarted buildCommandStage = iota
    buildCommandSucceeded
    buildCommandFailed
)

type buildCommandEvent struct {
    Op           string
    Installables []string
    Stage        buildCommandStage
    Err          error
}

// Added optional fields, alongside the existing callbacks:
// buildPresentation.Command func(buildCommandEvent) error
// buildNix.commandEvent     func(buildCommandEvent) error
```

Copy installable slices for event snapshots. `buildNix.command` is the only
emission owner. Send Started immediately before each actual `n.run` attempt.
A Started callback error prevents that child launch. Recognized compatibility
retries remain nonterminal: emit neither failed nor succeeded for a retriable
attempt, and emit Started for the next attempt. Preserve the existing retry
classification, command arguments and fresh parser per attempt. A failed
attempt's partial progress tail is not flushed as successful progress.

Emit one terminal event on accepted command success or terminal failure.
Success requires the actual joined `n.run` return and `buildStatus` accepting
status zero. On the successful build attempt, flush its parser before sending
completion, so its final partial progress record precedes the transition.
Completion occurs before returning stdout to DecodeBuild or any later eval.
No percentage/count observation establishes child success.

Existing capture/process/context/progress errors keep their existing priority.
A terminal notification error may become the returned cause only when there
is no earlier command/capture/progress error; it must neither replace that
cause nor create a retry. A parser callback failure remains a failure even if
the child exited zero. Preserve existing group Close error precedence and
always drain/join the view, including presentation failure. No new cancellation
or command-execution policy is introduced by these observations.

Before group view admission, the presentation command callback is a no-op.
With no live view it is also a no-op, preserving ordinary fallback bytes.
Settings/build-plan/machine-key caching and pre-group evaluation are unchanged.

### Row policy

Keep `build`/`Building`, `fetch`/`Fetching` and the conditionally admitted
`observed`/`nix build` aggregate. Keep their exact observed counts, unknown/zero
total treatment and aggregate admission conditions. Do not reuse the aggregate
as a generic current-command row.

Lazily register one additional row with ID `eval`, label `nix eval`, no counters
and Detail equal to the actual evaluation installable, such as
`.#confctl.build` or `.#confctl.inputsInfo...`. It is running during that eval
child and succeeded, failed or incomplete at its terminal observation; context
cancellation/deadline is incomplete. Reuse it for successive eval children.
Do not accumulate per-evaluation rows. There are at most four build task rows.

On successful build completion, observed Building/Fetching and an admitted
aggregate become succeeded immediately. Pending families with no observations
become skipped with `No steps observed`. Never force Current to Total. A terminal
failed build marks active rows failed; cancellation marks them incomplete;
unstarted pending rows remain incomplete. Close terminalizes only unresolved
rows and preserves already terminal child outcomes. A later eval, decode,
metadata validation, generation Save/root/SetCurrent failure cannot recolor a
successfully completed build child.

An eval row's success means that eval child succeeded, not that its JSON decoded
or generation changes completed. Subsequent failures retain their exact existing
normal errors and completed-prefix effects. Do not add a fabricated finalizing
phase. Preserve `internal/build` sequencing: build child, DecodeBuild, output
evaluation, metadata evaluation/fallback, Create/Save/SetCurrent. Build, status
and deployBuild already share this owner; no deployment algorithm rewrite is
required.

## Frame-local horizontal alignment

Use one small internal row-layout record, computed after selecting actual task
rows for the frame. Exclude the overflow line and all omitted rows from width
measurement. It is display geometry, not a new styled-text or table framework.

Measure sanitized unstyled text. The common fields are prefix (label + state),
count/percentage, optional bar, then detail. Pad to common field widths so
counters, bar tracks and details start at the same columns. Shorten labels
before clipping a full state token; its padding belongs within the prefix
allocation. Apply fixed confctl styles only after sanitation/clipping.

Use the accepted bounded allocation:

1. Let W be actual columns. If any selected row has Detail, reserve
   `D=min(16,floor(W/4))` detail columns plus the three-column ` — ` separator
   before allocating the earlier fields. Otherwise reserve neither.
2. Desired prefix width is bounded by
   `max(longest state-token width+2,floor(W/3))`; desired count width is bounded
   by `max(8,floor(W/4))`. Each is also limited by its natural maximum among
   selected rows. These are display caps; numeric values do not change.
3. After these fields, one-space gutters and detail reservation, allocate a
   common bar track up to 20 cells plus its two brackets. Require at least four
   track cells. When necessary, shrink prefix toward full state plus one label
   cell, then count toward `min(natural count width,8)`, to admit that minimum.
   Give remaining usable space to detail instead of extra padding.
4. A bar-capable row keeps the existing positive-total/nonnegative-current
   predicate. All capable rows share the exact track start and width, regardless
   of fill. Unknown/zero totals stay text-only: leave the shared bar field blank,
   without brackets or a misleading empty bar, so detail still aligns. Rows
   without counters similarly leave that field blank. Do not pad past a row's
   last actual content field.
5. If readable minimum fields, reserved detail and the four-cell track cannot
   coexist, omit bars for all selected rows and retain aligned count/detail
   fields. Reduce count allocation toward one cell with explicit ellipsis as
   necessary. If state/label, minimal count and reserved detail still cannot
   fit, use existing tiny sanitized line clipping without bars or padding.
   Do not fill an impossible tiny line with spaces or overflow its width.

Oversized counts/percentages are visibly ellipsized, never rounded, rescaled or
parsed back. Full values remain in model snapshots and the unbounded omitted-row
output. Alignment depends only on the current selection and geometry; a hidden
huge label cannot widen visible fields. Recompute on resize/state changes.
Preserve the existing vertical allocation, log-first layout, six-slot maximum
including overflow and at least twelve log slots at 80x24. Four build rows do
not consume additional header or log ownership.

## Width-aware store path detail

Apply one shared display-only helper in the row detail path, after aligned
prefix/count/bar fields and the ` — ` separator have consumed their actual
columns. Sanitize Detail before measuring. Keep the full path when its display
width fits, including exact fit, and whenever formatting is unbounded.

Only when it exceeds that remaining space, shorten a canonical
`/nix/store/<32 Nix-base32 characters>-<name>[/suffix]` hash to its first seven
characters followed by U+2026. Keep `/nix/store/`, the hyphen, readable name and
suffix. Then apply existing grapheme-aware right clipping through `liveField`.
Noncanonical paths, short/invalid hashes and ordinary text retain ordinary
clipping. Zero detail space remains safe. This changes the display string only.

The same helper serves build and copy row details. Do not shorten raw log lines,
semantic log records, captures, nonTTY output, executed/stored paths, headers or
unbounded remainder. Do not mutate `LiveRow.Detail` or add adapter-specific
path parsing. The explicit alignment decision supersedes the earlier advice
not to change bar allocation; all other path constraints remain unchanged.

## Ownership and implementation sequence

| Owner | Exclusive scope |
| --- | --- |
| imp0 | `internal/ui/live.go` and owning tests; `internal/core/live_view_linux.go` and owning tests; shared selection/remainder, alignment/path helper, Close/cursor behavior; `docs/live-operations.md`. Freeze the shared method before adapters consume it. |
| imp1 | `internal/core/build.go` private record/wiring, `build_nix.go`, `build_presentation.go`, existing build Nix/presentation tests and production PTYs. No shared UI/session writes. |
| imp4 | Existing installed helper and its two normal/prototype builder cases, only where needed to assert final packaged presentation. Preserve earlier cases and real child/effect bindings. |
| lead | Source release, coordination, final prose, ordinary commits/hooks, history consolidation and review, actual verification, products, publication and configuration pin. |

Other family production source needs no changes for the shared Close correction.
Any concrete old Close-specific assertion can receive a mechanical owning test
adaptation. No new team members or worktree scheme. Root coordinates any shared
test path before a second writer touches it. Architect0 owns this brief and the
top design pointer only. Source held during design recording is not verification
evidence or an implementation result.

## Quick checks before committed review

Run owning checks in the declared repository environment; the following are
required assertions, not results claimed by this document:

- UI selection/remainder: normal, empty/no-log and tiny frames; omitted failed
  and incomplete tasks; final resized selection; each omitted row once and no
  selected task/header/prelude replay. Recover a missing/clipped full locator
  once, never duplicate a fully shown locator. Full counts remain in remainder.
- UI alignment: unequal labels/states/count widths; mixed positive, unknown,
  zero and absent counters; distinct fill ratios with equal track start/width;
  omitted huge labels; bounded huge counts; Unicode/combining/ZWJ labels; no
  detail; widths across bar-removal and tiny thresholds. Check visible columns
  after stripping SGR. At 80 columns extreme fields still leave reserved detail.
- Path fitting: exact fit and one column over using actual aligned remaining
  space; variable prefixes, counts and bars; canonical/invalid/short hashes;
  suffixes and Unicode names; color on/off; unbounded output unchanged. Check
  final grapheme width and balanced styles, not byte length.
- Shared Close: assertions after the last complete-paint boundary, since normal
  repaint legitimately repeats text earlier in the transcript. Cover partial
  raw drain, one-row cursor safety, refused/canceled prompt plus resize,
  idempotent Close, output failure and first cause, resource/notification joins,
  preserved prelude and absence of output-mode/input-owner changes.
- Build command seam: both existing compatibility retry orderings; Started per
  actual attempt; no terminal success for retry failures; parser tail before
  success; no child launch after Started callback failure; exact error priority.
  Assert unchanged argv, retry/cache counts and nonTTY output bytes.
- Build rows: successful and no-work cases, per-eval installable/start/end,
  preserved successful build rows on malformed build JSON, eval/metadata failure
  or later Save/SetCurrent failure; cancellation and presentation-error paths.
  Preserve counters, generation order and completed-prefix effects. Extend
  existing `build_nix_test.go` and `build_presentation_test.go`, with existing
  delivery failure tests supplying unchanged operation-contract coverage.

Owning focused tests, compile, vet and formatting must pass before the intended
substantive changes are committed and sent for mandatory final review. Use
normal hooks. Root supplies the complete final diff/history inventory and
NO MIGRATIONS conclusion; no retained obsolete implementation or fixup stream
is justified merely by a disposable acceptance run. Review precedes long
integration/runtime acceptance under the existing workspace policy.

## Actual PTY, product and installed gates

Extend the existing `TestBuildPresentationProductionPTY` and its held-child
helpers, rather than building a new harness. For build, status and deploy:

1. Hold the actual build child and capture a complete current running frame.
   Verify aligned Building/Fetching track start/width and current log output.
2. Release build, then hold the actual `.#confctl.build` eval child. Before eval
   completion, observe succeeded/skipped build/fetch and running `nix eval` with
   its installable. Prove the build child exited, the eval PID is alive and no
   final command result exists. Tokens observed only after completion do not
   satisfy this boundary.
3. Release eval and verify the retained final completed panel, no appended
   selected-task/header replay and the existing normal result/later effects.
   Keep multiple-group ordering and once-only prelude checks. A focused later
   eval failure/cancellation case proves completed build success survives;
   deterministic tests cover the remaining late failure branches.

Reuse/update current production Close regressions across sequential/bulk copy,
dry/profile/rollback activation, standalone/deployment health and choices between
closed rounds, parallel SSH, direct/remove/rotate GC and reboot. Preserve current
color/auto/always/never/NO_COLOR and redirected-stream coverage, queued input,
EOF/refusal, INT/TERM, resize, terminal-state checks, exact raw-log order and joins.
Do not create an exhaustive Cartesian matrix or duplicate operation algorithms.

After committed independent review, root selects monitored native/race checks,
actual native platform jobs, product checks and installed acceptance on the
exact final source. Keep failures and reuse evidence only for its proven scope.
Existing normal/prototype installed builder cases should assert the final panel
and absence of duplicate suffix. Keep their real children, barriers, process
identities and effects. The actual Main PTY suite can own held-eval timing unless
the installed helper already offers a safe equivalent barrier. Do not infer an
installed timing claim from final output tokens. Preserve all earlier installed
cases. Prior cf257/5915 acceptance does not verify these new presentation changes.

## Delivery, compatibility and recovery

Publish the accepted final core feature and update only configuration's final
core flake pin. Retain SDK9a, site go.mod/go.sum and vendor/proxy hashes when
binding confirms public `extension/`, protocol and root module graph/input
contents unchanged. Internal TUI code does not require a matching SDK source
commit. Rebuild affected packages, registry and trust against the actual new
core pin; never transplant stale source bindings. Preserve unrelated channels
and configuration inputs.

Root returns the existing core/configuration worktrees to their exact final
tested, published feature heads for user testing and retains cf257/5915 rollback
availability. No persisted-state conversion or coordinated host update is
needed; mixed-version and rollback operation contracts remain unchanged. No
default integration, production activation or lifecycle action is selected.
The session remains open. There is no unresolved user preference; implementation
details must satisfy these bounded contracts, with material deviations referred
to the lead before expansion.
