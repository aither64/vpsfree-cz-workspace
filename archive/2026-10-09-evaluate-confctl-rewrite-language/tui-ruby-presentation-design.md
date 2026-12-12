# Ruby presentation baseline for live operations

DESIGN_READY at core1882525f/config90b5fce. User-approved scope is all live
families plus reboot, full machine/input prelude once before the view, and
confctl styling only. Ruby is the minimum presentation baseline. This replaces
the earlier interpretation that retaining concepts alone met visual acceptance.
The earlier [lifecycle contract](tui-restoration-design.md) remains authoritative
for execution, input ownership, cancellation, raw logs and joins.

## Source basis and boundaries

`lib/confctl/cli/cluster.rb` has sequential/bulk copy, activation, health,
parallel SSH and `do_build_group`; `generation.rb` supplies direct/remove/rotate
GC, and `cluster.rb` has the reboot spinner. `log_view.rb` prints a title border,
log lines and bottom border above the progress bars. Build prints machines and
inputs before the compact Command/Build group/Full log header. Its initialization
scrolls a viewport before home/repaint. The current Go model instead puts rows
above logs and carries long build lists in the repaint/final header. Those are
the owning changes, not new operation algorithms.

Use existing x/ansi, x/term and x/sys. No new dependency, renderer framework,
stdin/raw-mode owner, public SDK/service, CLI option or state format. Invariants
include original both-stream TTY admission plus CONFCTL_TTY, prompt barriers,
raw tail file order, checked writer/capture bytes, failure priority, owned child/
observer joins, GC worker ordering and unchanged counter/event sequencing.

## Exact private contract

```go
// internal/ui: fixed semantic fields, never pre-styled source strings.
type LiveHeader struct {
    Command, Operation, Detail, Target, Action, Generation, LogPath string
}
// Existing fields retain their meaning; only Target is added.
type LiveRow struct {
    ID, Label, Detail string
    Current, Total *big.Int
    State LiveState
    Target bool
}
func NewLiveModel(header LiveHeader, rows []LiveRow, color bool) (*LiveModel, error)
func (m *LiveModel) Header() []string
// Frame(rows, cols, tick), Summary(cols), Rows, Feed, Line, Finish,
// SetRows and Advance keep their signatures.

// internal/core
type liveViewSpec struct {
    Header ui.LiveHeader
    Rows []ui.LiveRow
    RawLog bool
}
// Engine gains unexported liveCommand string: copied display metadata only.
func (e *Engine) liveHeader(operation, detail string) ui.LiveHeader
func (e *Engine) liveText(out io.Writer, text, style string) string
func (e *Engine) writeBuildSummary(out io.Writer, outcome build.Outcome) error
```

`openLiveView(ctx, stdout, stderr, spec, onError)` and the complete `liveView`
interface retain their signatures. The model constructor's boolean is the
already resolved color policy, not an environment lookup. `Header()` returns
the full compact header as rendered under that policy, without viewport clipping
and without any machine/input prelude. Final summary uses it plus full task rows,
as before; it must never recover or reprint the prelude. `Summary(0)` retains
complete task labels/counts and terminal state styles. Header fields and row
snapshots remain copied/bounded; display data is sanitized before styling.

The fixed header renderer emits at most three lines in this order:

1. `Command: <command>` when Command is present; label bold.
2. `<Operation>: <Detail> <Target> (<Action>; <Generation>)`, omitting absent
   fields and their separators. Operation is bold, Target/Action yellow,
   Generation cyan; Detail remains ordinary. No empty parentheses/separators.
3. `Full log: <LogPath>` when available; label bold, path ordinary.

Build uses Operation `Build group`, Detail `1/1 (2 machines)`; thus installed
assertions must expect `Build group: 1/1 (2 machines)`, not `Building group 1/1`.
Its Command is the actual confctl invocation, not the child Nix command.
Main binds `liveCommand` once after successful CLI parsing/Engine creation using
`confctl` plus the existing shell-join spelling of supplied argv, sanitized for
display. Do not reread process-global argv in adapters or reconstruct defaults.
Existing `*e` clones carry the immutable string. A direct Engine fixture with
no invocation may omit Command; it must not invent an invocation.
`liveHeader` fills Command, Operation, Detail and current LogPath; adapters fill
Target/Action/Generation where applicable. No log means omit Full log, not an
empty locator. A raw-tail acquisition failure keeps its existing error policy.

`extension.go:scopedEngine` is used only by the reverse-service supervisor.
Its current services are settings/machine selection, exec capture/stream,
write/table/confirm and Nix formatting; none opens these live views. Therefore
do not edit that explicit clone merely to propagate unused display metadata.
No extension.go/private protocol-owner change is required. If a reached caller
is found later, report it before adding the exact private-field copy and qualify
any whole-file equality claim; public `extension/` is the SDK, separately bound.

`liveText` is only a finite palette for confctl-owned text: `bright`, `yellow`,
`cyan`, `green`, `red`, or empty/plain. Sanitize source text first, then emit
fixed SGR and reset. UI may share that small palette helper internally across
packages; do not introduce styled spans or allow source-provided ANSI. Unknown
styles are plain, never arbitrary SGR. The existing unrelated Colorize users
are not a reason to refactor their behavior.

Color `always` explicitly enables styling, including when NO_COLOR is present;
`never` disables it; `auto` enables only for the actual destination TTY with
empty/unset NO_COLOR, matching the existing precedence. An empty Engine color
in injected fixtures remains unstyled. TTY admission remains independent of
color: redirected/forced-text output never gains cursor/erase sequences; explicit
always may style confctl text there. Child raw tail/semantic input lines remain
plain and sanitized even with always; raw durable log/capture bytes are untouched.
Style fixed header labels, target/action fields, generation fields and row
states; success green, failed red, skipped/incomplete yellow, pending/running
ordinary. `LiveRow.Target` colors its machine label yellow, not its child detail.
Width calculations/clipping operate on sanitized unstyled components; append
only balanced fixed style sequences afterwards, preserving grapheme widths.

## Prelude and scrollback

Imp1 builds the existing group information as ordinary checked stdout writes
before calling the opener. Print `Building machines` in bold, every host once
in yellow, and `with inputs` with every applicable name/path. Legacy nonempty
group Inputs print once for the group; modern empty group Inputs retain each
host's own Inputs. Do not lose associations or shorten the list to the viewport.
No prelude is retained by liveViewSpec/LiveModel. A prelude write/short-write
failure returns before view acquisition or group execution. Non-TTY follows the
same once-only prelude followed by plain compact context/progress.

After model/tail acquisition and before first paint, the common session writes
one terminal height of normal LF scrolling reservation and then homes into that
reserved screen. Never clear scrollback, use an alternate screen or replay the
prelude. This pushes preceding visible output into scrollback instead of
overwriting it. Initialization failure uses the existing first-error callback
and acquired-resource cleanup, with no body admitted.

On actual geometry change the same painter reserves a fresh viewport before
repainting, preserving history exposed by growth. Coalesce resize notifications;
do not reserve on every tick or unchanged geometry. During WithPrompt record
the new dimensions and defer reservation/repaint until resume. Prompt errors
retain suspended behavior; final drain/Close still joins under existing rules.
Finalization may reserve before its final paint when a suspended resize needs
it, after the prompt returns, without repeating the prelude or issuing a resume.
No save/restore of termios, input reads or new process ownership is introduced.

## Bounded frame layout

Use at most `B=max(rows-1,1)` painted rows, retaining the cursor/prompt reserve
where possible. All lines fit `max(cols,1)` visible columns. Normal layout is:
compact header, `Live view ---...>` title border, recent plain log lines,
`<---...` bottom border, progress/task rows. The title text is bold under color
policy. Borders are fixed confctl text, no child styling. Empty log slots are
blank, so progress stays below the allocated log region even before output.

For B>=7, retain at most H=min(actual header lines, B-4) header rows, choosing
operation first, then locator, then command if reduction is needed; restore the
normal ordering among retained lines. Let R=B-H-2 after the two borders. For
R>=11 reserve at least10 log rows and choose
`P=min(wanted progress slots,6,R-10)`. For smaller R choose
`P=min(wanted progress slots,6,max(1,R/3))`. With no task rows P=0. Log slots
are `L=R-P`, always at least1 in this range. At80x24 H<=3, R>=18, P<=6,
therefore L>=12. Fewer task rows give more log space.

P includes the overflow slot. If tasks exceed P, reserve the last slot before
selecting visible task rows. Keep aggregate/operation first, then failed,
incomplete and running rows, then remaining stable order. Count exactly the
omitted tasks and omitted failed/incomplete states; an overflow slot is not a
shown task. At P=1 with many tasks, the slot is solely the overflow summary.
At tiny B<7, drop optional command/locator first, collapse borders to a title
where needed, keep operation plus truthful overflow and at least one log row
when space permits. At a single row combine clipped operation/omission text;
never claim impossible ten-line visibility. Do not produce negative bar widths,
extra physical lines or partial style escapes at one-column dimensions.

Build row IDs/counter conditions remain unchanged. Labels are exactly
`Building`, `Fetching`, and aggregate `nix build`; remove visible
`(observed starts)`, `Observed starts`, `(observed step)`. Paths stay plain detail.
Do not reinterpret progress as completed derivations or change aggregate
admission. Existing no-work/error states remain truthful. The existing build
and build-backed status summary becomes the Engine method above, with bold
`Built generations:`, yellow hosts and cyan generation names, preserving its
current row order/content. No new deployment summary phase.

## Owners and sequence

| Owner | Exclusive physical paths / task |
| --- | --- |
| imp0 | `internal/ui/live.go` and tests; `internal/core/live_view_linux.go` and tests; small shared style helper; exact `engine.go`/`cli.go` metadata hunks; `ssh_live_linux.go` and owning tests; `docs/live-operations.md` and necessary README pointer. Freeze shared constructor/record first. |
| imp1 | `build_presentation.go`, `build.go`, owning tests; existing `status_cli.go` summary call. Once-only complete prelude, compact group header, all visible label removals, existing summary styling. Supplies any needed deploy Build hunk to imp3. |
| imp2 | `health_presentation.go` and tests, bounded existing health summary styling. Exact deployment integration hunk goes to imp3; no concurrent deployment-file writer. |
| imp3 | `deploy_presentation.go`, owning deployment/reboot tests; sole physical writer of `deploy.go` and `deploy_process.go` if mechanical integration is needed. Compact target/action/generation headers and state colors, no phase changes. |
| imp5 | `generation_gc_adapter.go` and owning tests. Compact GC header, yellow host rows and truthful state colors, existing worker/task lifecycle untouched. |
| imp4 | Existing installed fixture/assertions only. Preserve old24 cases; update the two real-builder presentation cases to the new header/labels and color coverage. No package/dependency change by inference. |

Root owns release and integration sequencing. Constructor/header compilation
adaptations belong to each family owner; only imp0 edits shared UI/session.
Root owns final prose, ordinary hooks/commits, full history consolidation,
independent review, actual checks, products and configuration pin. Adaptations
must not preserve both old/new header frameworks. No new worktree scheme.

## Verification and acceptance

Quick owning checks before committed review must assert:

- 80x24 has three compact build header lines, bold bordered Live view ABOVE
  progress, at least10 allocated/filled log rows when enough input exists,
  bounded six progress slots and exact overflow including hidden failures.
  Include many hosts/inputs, no log/no output, one-column/tiny and larger resize.
- Sanitized child ANSI/OSC/control and split UTF-8 stay plain; only confctl
  fields get fixed styles. Test always/auto/never, NO_COLOR and each redirected
  stream. Count visible widths after stripping SGR; no style leakage into
  logs, machine data, delimiters or next prompt.
- Prelude includes all group/host-specific inputs once, before first reservation;
  no prelude tokens in model header, repaint or final summary. Initial and resize
  reservation preserve prior scrollback. Failed writes stop before acquisition/
  body and retain existing callback/error/close semantics.
- Build/status/deployBuild retain command metadata through actual Engine value
  clones and distinct group counts; summary method preserves existing call
  sites/order. No missing or extra generation/activation phase.
- Preserve current family tests: all seven sites plus reboot, health choices
  between closed rounds, raw byte order, state transitions, queued permission,
  EOF/refusal/INT/TERM, retained effects, terminal state and child/observer joins.

After committed independent review, root runs the existing monitored native/
race, actual platform jobs, products and installed acceptance. Reuse held-child
PTY helpers, not a new harness. Capture actual frames before child release for
every family, including resized/prompt frames. Inspect raw plus rendered captures
for border/log/bar ordering and styling, not only substring pass counts.
Existing installed normal/prototype builder cases keep their real children,
barriers, PID identities and effect checks. Change expected compact header and
Building label; make one explicitly color-on (local always) and one no-color
under fixture NO_COLOR=1. Both must prove same plain layout/counters/scrollback,
with SGR only in the color-on confctl fields. Preserve all old24 cases.

Root publishes and refreshes only the final core configuration pin after
acceptance. Keep SDK9a/module/vendor/proxy when extension/ public source,
protocol and module graph bind unchanged. Rebuild registry/trust for the changed
flake pin; no stale binding transplant. Existing188/90 remains rollback and
test availability; no persistent-state conversion or host coordination. Prior
automated acceptance does not constitute human approval of the new appearance.
No production activation, default merge or lifecycle action is selected.
