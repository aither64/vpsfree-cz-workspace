# Private family progress bars

This brief selects the finite progress-bar owner used by the six original cluster live-view callers and generation GC. It supplies synchronous bar/Multi state and output through the accepted lexical console scope. It does not wire a public command, replace the viewport, implement native width/terminal adapters or move a family parser, worker or process owner.

Lead accepted three choices before this release: (1) literal dynamic labels and only consumed semantic formats, omitting unused elapsed/rate/meter work but retaining the reached wall-clock gate; (2) validUTF8 only at reached render/width work; (3) injected exact column/measurement bindings with later production gates. These are bounded choices, not full tty-progressbar or native equivalence. Lead must read the complete release and separately assign implementation.

## Smallest source unit and dependency handoff

Use original immutable ac2afe17ebc9722e3d6a02540465b5eb367ed6a1 in canonical repos/confctl.git for the source contract. Compose only the separately released/reviewed seven-file LiveView owner when lead supplies its exact committed handoff. Its current implementation is other-owner WIP and was not read. The accepted [live-view design](go-private-live-view-design.md) fixes the required LiveConsole/LiveConsoleScope API; this brief changes none of it.

Add exactly seven files:

| New file | Responsibility |
| --- | --- |
| internal/ui/family_progress.go | Finite types, bar state, total/format/resume/advance/finish and reached clock/encoding errors. |
| internal/ui/family_progress_multi.go | Ordered registration, top progress propagation, nullable total aggregation, first-write rows and Linux insets. |
| internal/ui/family_progress_render.go | Fixed formats, finite ratio/width/padding calculations, exact synchronous output/flush order. |
| internal/ui/family_progress_test.go | State, numeric, clock and family call traces. |
| internal/ui/family_progress_multi_test.go | Registration/top/child/row traces, lexical-scope and finite concurrency checks. |
| internal/ui/family_progress_render_test.go | Source-derived literal bytes, width callback order, reached encoding/errors/partial writes. |
| internal/ui/family_progress_source.NOTICE | Exact adapted source identities and complete applicable notices. |

No existing file changes, helper extraction, package/dependency/compiler/CGO change, test-only production shim or new module. The existing Go standard library is enough. This owner lives beside the accepted viewport and disjoint C-P files. It consumes the real released console API once available; do not copy a placeholder LiveConsole into the source branch, inspect imp5 WIP or silently expand its seven files. The source unit can be planned and its finite expectations prepared now; compiling its composition requires that exact handoff.

Imp3 retains main/core/CLI/registry/Process/public composition. GC's six-file owner, B1/build.NewProgress, reviewed health and private deploy sequencing retain their semantics and source. No changes to the trust checker, hooks, C-A, pager, SSH display, production size/signal delivery, native fd0, logger or package recipe. C-before-public-B1 remains. Current inherited SSH counters do not establish this bar contract.

This is an internal family owner, not a gem compatibility API. Do not add arbitrary formats/token plugins, event registration, bar iteration, current/ratio assignment, start/pause/stop/reset/log/resize, custom glyph/color schemes, frequency options, background scheduling or an execution pool. None is explicitly consumed at the selected call sites. Multi's internal progress forwarding is required, not a public event framework.

## Complete consumer map and exact selection

Original owners are lib/confctl/cli/cluster.rb and cli/generation.rb at ac2, with cli/log_view.rb, cli/command.rb and ui.rb. Accepted [B1](go-build-core-adapter-design.md), [HC and completion units](go-completion-next-units-design.md), [private deployment](go-private-deployment-design.md) and [GC source](go-generation-gc-source-design.md) briefs were read in full. Their later dispositions remain in force, including B1-L's libc/USER correction; the historical logname candidate is not revived by this UI work.

Family UI selection is CONFCTL_TTY != "0" and BOTH stdout/stderr TTY; no interactive-flag condition. The view independently tests its normally-stdout output. Every selected bar uses width80, classic glyphs, default stderr, frequency0, interval1, hide_cursor=false, clear=false and clear_head=false. Bar write itself tests its output's TTY property at each reached write. Selection, color and borrowed standard streams belong to later core; this private owner does not read environment or descriptors.

| Actual call site | Bar operations, in order | Other owner / normal view Flush |
| --- | --- | --- |
| cluster.rb copy_to_host, about545 | After view opens, create Copying counts+percent with nil total. Each copy event feeds "[i/n] path" to view; in one console scope, update total if unequal (including nil), then Advance once. No explicit Finish or resume, even on zero paths. | NixCopy/parser/copy action and failure stay core/deploy. Never Flush. |
| cluster.rb concurrent_copy, about592 | Open view; create Copying Multi; register each host in sorted copy-queue order, all nil totals. Each event feeds "host> [i/n] path"; in one scope, changed child total -> if top done Resume -> set top total to Multi.Total -> child Advance. After a false copy, set literal "host: error occurred" then Advance in one scope. After success with child total still nil, set literal "host: nothing to do" then Advance. Otherwise no terminal bar call. | Carrier grouping/worker correction/completion-ordered failures stay deploy/core. Never Flush. |
| cluster.rb deploy_to_host, about680 | NO bar. Use the same console scope for existing colored dry/activation messages. Do not invent activation percentage or finish a copy bar here. | Activation/profile/rollback and logger-view lifetime stay deploy/core. Normal Flush after body, including reached skip/no-op. |
| cluster.rb run_health_checks, about910 | After view opens, create Checks counts+percent with total=number of checks in this round. Description/attempt/final lines feed view; Advance once after that check completes, success OR ordinary predicate failure, never once per attempt. | Health owns checks, retries, workers, result order/log retention; deploy owns retry rounds. Normal Flush after joined normal round. |
| cluster.rb concurrent_ssh, about1072 | After logger view opens, create Command counts+percent with total=machines.length. Store each returned command result, then scoped Advance once. No advance for an unreturned raising child. | Existing SSH/process/aggregation owner; migration needs explicit handoff. Normal Flush after joined normal workers. |
| cluster.rb do_build_group, about1322 | Create "nix build" Multi, then Building and Fetching children. For a build/fetch event, in one scope set that child's total ONLY if event total>0 and existing total=nil, then Advance. AFTER that scope, if both child totals are known and top total=nil, in another scope set top total=Multi.Total. No top Resume here and no explicit Finish at group exit. | B1 per-actual-attempt parser, group/event lifetime, retries/eval/save remain owners. Never Flush. |
| generation.rb run_gc, about307 | Create "Collecting garbage" counts-only Multi; register each selected host counts-only before workers. Raw line first goes to view; only a matching deleting-path event causes scoped Advance. At normal task end, set literal success/error summary then Finish in ONE scope. No child-total assignment and no top Finish, including after all children finish. | GC keeps exactly its two accepted progress fixes, signed worker policy/teardown and summary/aggregation order. Normal Flush even R<=0/no workers; exceptional path skips it. |

Counts+percent means literal label followed by " [:bar] :current/:total (:percent)"; counts-only means label followed by " [:bar] :current". Thus the top bulk-copy format is the same Copying counts+percent form, not an ellipsis shortcut. Titles, headers, Full-log lines and body feed strings remain the viewport/caller's responsibility.

The private tests must reproduce these operations rather than merely move counters to expected final values. A changed total does not render, clamp current, finish or resume by itself. A completed child stays done after a later total change unless explicitly resumed; single/bulk copy never resume that child. A completed top may be resumed by bulk copy before the next child Advance. Building/Fetching take their first positive totals across the entire group, including compatibility retries; do not reset these bars when the per-attempt parser resets.

Build's top update happens after the triggering child event, so that event can still render an unknown top. GC can finish every host while its indeterminate top remains unfinished. Nonpositive GC requests register bars and reach the normal view Flush/Stop with NO bar advances/finishes; nil runner error is not a collection certificate. No family scope teardown automatically Finish-es any unfinished bar.

## Concrete internal API

Use one root object per family view, with its borrowed output bindings, and one common LiveConsole shared with viewport/messages. A sufficient exact interface is:

~~~go
type FamilyProgressMode uint8
const (
    FamilyCountsPercent FamilyProgressMode = iota
    FamilyCount
    FamilyLiteral
)

type FamilyProgressSpec struct {
    Mode  FamilyProgressMode
    Label string       // literal label, or whole literal status for FamilyLiteral
    Total *big.Int     // nil is unknown; zero is known
}
type FamilyProgressOps struct {
    Output  io.Writer
    Flush   func() error
    IsTTY   func() (bool, error)
    Columns func() (*big.Int, error)
    Measure func(string) (int, error)
    Now     func() time.Time
}
type FamilyProgressState struct {
    Current *big.Int
    Total   *big.Int
    Done    bool
}

func NewFamilyProgress(FamilyProgressOps) *FamilyProgress
func (*FamilyProgress) NewBar(*LiveConsoleScope, FamilyProgressSpec) (*FamilyBar, error)
func (*FamilyProgress) NewMulti(*LiveConsoleScope, FamilyProgressSpec) (*FamilyMulti, error)
func (*FamilyMulti) Register(*LiveConsoleScope, string) (*FamilyBar, error)
func (*FamilyMulti) Top() *FamilyBar
func (*FamilyMulti) Total(*LiveConsoleScope) (*big.Int, error)
func (*FamilyBar) State(*LiveConsoleScope) (FamilyProgressState, error)
func (*FamilyBar) SetTotal(*LiveConsoleScope, *big.Int) error
func (*FamilyBar) SetLiteral(*LiveConsoleScope, string) error
func (*FamilyBar) Resume(*LiveConsoleScope) error
func (*FamilyBar) Advance(*LiveConsoleScope) error
func (*FamilyBar) Finish(*LiveConsoleScope) error
~~~

NewFamilyProgress only stores bindings; no clock, output, environment, size or native access. NewBar copies spec/total, initializes current=0, unknown-step=0, done=false, first-render=true, row=nil, last-render-width=0, and samples one wall-clock last-render time. All selected constructors have width80 fixed; no caller-selected width/frequency/scheme is exposed. Unknown mode is a private binding error at construction, not a public CLI rule. There is no eager Label UTF8 check or unused callback validation.

NewMulti creates the top bar with its supplied spec, attaches it as the first registered member and preserves width80. All actual top specs have nil total. Register takes a literal child label, uses the top's initial counts mode and nil total, creates the child, attaches/appends it, then updates top total to the sum of nonnil child totals, and resumes a done top. A Register error before append does not alter membership; no output or native size occurs during registration. NewMulti admits only the two counts modes used above; FamilyLiteral is a private binding error there. NewBar and SetLiteral retain the finite literal-status state.

Multi.Total excludes the top. All children unknown or no children -> nil; any known totals -> exact sum, even if zero or negative, ignoring unknown children. This is not "unknown if any child is unknown." Return copied big.Int storage; never mutate the caller's totals. State returns copies too. Top returns its stable immutable pointer; it does not read mutable bar state or acquire the console.

SetTotal accepts nil/zero/arbitrary signed integers, copying the value; it changes no other state and samples no clock. Current and totals are arbitrary precision, not int, uint64 or time.Duration. Negative totals are unusual but admitted by the original assignment: do not introduce positive-only UI validation. Resume clears done (there are no selected pause/stop states) and retains current, total, unknown phase, first-render/row, last render time and previous width. SetLiteral replaces only format mode/label, preserving every counter/state field, with no output, clock or UTF8 validation.

Scopes are lexically borrowed for this same call stack only. Every state/render operation runs inside the supplied scope.Sync; nested Multi -> top -> child helpers borrow that scope rather than reacquire the root mutex. Never store a scope in a bar, callback, queued event or unrelated goroutine. Top pointers/bar handles may be retained, scopes may not. Caller guarantees all operations on this set use the same invocation console. Nil scope is a reached private binding error. No goroutine IDs, global bar registry, recursive mutex or second general lock.

There is no background bar worker, ticker, interval timer, channel feeder, resize subscription, descriptor or pool to stop/join. One console scope serializes the whole synchronous logical operation and its output/callbacks. Other goroutines use root Console.Sync; nested same-call-stack helpers use the borrowed scope. The actual new view bytes are a later exact dependency handoff, not evidence already inspected. Test the composed API without extracting/modifying its helpers.

## State transition and clock ordering

Advance is exactly +1; no arbitrary increment/token map is needed by these families. It returns without effect when done. For an attached child, synchronously Advance the top FIRST, using the same scope. If that fails, child current/unknown/time/render remain unchanged. Top may already have changed state or emitted bytes. Top receives no recursive child forwarding. Its returned success/no-op is followed by:

1. Add1 to this bar's arbitrary current.
2. If total=nil, add2 to unknown phase; after199 reset to0 (0,2,...198,0). If total is known, retain the phase without changing it.
3. If total is known and current>=total, call Finish immediately, bypassing the clock render gate.
4. Otherwise sample Now; render unless sampled wall time is BEFORE last_render_time. Frequency0 means a zero period, not "disable rendering": equality renders. Do not use a ticker, sleep, rate cap, batching or monotonic elapsed duration.
5. Render synchronously as below. A successful render samples Now for last_render_time AFTER write/flush/row operations, then measures the unpadded formatted text for last_render_width. The second measurement and its error occur after that time update.

Now is injected, returns a wall-clock time and is required only when reached. Compare time.Time values after removing any monotonic component; no monotonic drift correction. The omission of Meter/Timer's otherwise unused samples means there are fewer clock reads/work between these observed points, a named accepted timing/resource difference. Do not fabricate those reads to pretend native timing equality. A constructor needs Now even if later output would be non-TTY; no unused clock bind is demanded merely by NewFamilyProgress. Missing binding errors are explicit at the actual read point.

Finish, when not done, first sets current=total if known (including0/negative), then renders WITHOUT the frequency/backward-time gate. After successful render, call the ordinary bar write with literal LF and clear_first=false. In an ensure/defer, mark done=true even if render or final write/flush fails. Preserve the first reached operation error unchanged. Default hide_cursor=false/clear=false yields no extra ensure output. A repeated Finish is output-free and remains done; source's ensure still marks it done. Resume is the only exposed way to permit later Advance/Finish output.

Do not send another top Advance from child Finish: the source progress event happens only at the beginning of Advance. Multi's completion event has no installed consumer callback at these sites and does not finish its top or other children. Do not export a callback API for it. Finish on a nil-total child preserves its current count.

An Advance rendering error leaves already incremented current/unknown and any emitted top bytes. It does not mark done unless its path entered Finish. A later explicitly requested operation uses that partial state; the library does not retry, replay or repair output. The caller decides whether its operation continues after the synchronous error, through existing family policy.

## Formats, numeric output and width

For counts+percent render label + " [" + bar + "] " + decimalCurrent + "/" + (decimalTotal or "-") + " (" + percent + ")".
For counts-only render label + " [" + bar + "] " + decimalCurrent.
For literal status render the whole stored label unchanged, with ordinary padding/cursor behavior. There is no token evaluation in dynamic labels/status, even strings containing ":bar", ":current", ":elapsed", "$", braces or percent signs.

That literal-label behavior is the accepted intentional correction: original interpolation occurs before the gem's entire token pipeline. A host node:current could become node1; node:elapsed could demand a clock/time formatter. The new output retains the host/status spelling. Fixed authored strings are unchanged. Do not replace this with blanket rejection of such names, escaped output bytes, a second token engine or accidental unknown-token substitution.

The selected glyphs are complete/head "=", incomplete " ", unknown "<=>". They carry no automatic SGR color. Ratios use the original numeric shape: known total>0 -> current.to_f / total, clamped into0..1; known total<=0 ->0; unknown -> (phase>100 ? 200-phase : phase)/100. Percent is "-" plus "%" for unknown, otherwise truncate(ratio*100) as decimal followed by "%". All selected configured widths are80, so the gem's configured-width==0 special100% branch is not selected; effective width zero does NOT imply100%.

Preserve full integer state and decimal output. Only the ratio follows binary64 conversion/arithmetic at its reached use; no integer quotient, rational smoothing, unchecked native narrowing or cap. Nonfinite conversion which produces NaN cannot be clamped by Ruby's comparison; return a specific reached ratio error instead of panicking, fabricating100% or resetting counters. Infinity which clamps to0/1 is distinct. Future pinned original numeric comparison must cover the finite/overflow boundary before a broad numerical parity claim; source tests include >64-bit totals without allocating that many events. Access ratio for percent before columns/bar calculations in counts+percent, as the source pipeline does.

For bar formats:

1. If attached, measure the current line inset and retain its width for this render.
2. Form the text with current/total/percent substitutions, but with the bar slot empty. Ask Columns once at this reached bar-format stage, then Measure on that without-bar text.
3. available=max(Columns-measuredText-inset,0), computed without narrowing the arbitrary Columns value. effectiveWidth=min(80,available). Only that bounded result converts to native int. Source indeterminate width==0 uses available; with fixed80 this changes nothing when available0.
4. Determinate: round(effectiveWidth*ratio) with Ruby's nearest/half-away-from-zero rule; that many "=" and remaining spaces. The selected head is also "="; its substitution leaves these bytes unchanged. Do not truncate the label/numbers if they already exceed columns.
5. Indeterminate: query the selected unknown, complete, incomplete and head glyph widths in source order, subtract the width3 marker from effectiveWidth, apply the source max-glyph-width division/multiplication, then round(possibleWidth*ratio). Emit that many leading spaces, "<=>", and remaining spaces. With exact selected widths these are3,1,1,1. Preserve the reached too-small-width error when a string repetition count is negative; do not clamp the marker into a narrower bar or silently suppress it. The determinate path queries complete/incomplete/head widths too, at their source calculation points.

For a literal status there is no Columns access or bar/ratio/glyph work. Attached inset measurement still precedes text padding as source render does. Measure the formatted unpadded text for padout; append max(lastRenderWidth-newWidth,0) spaces. This preserves erasure of a previously longer line without clear-line bytes. After the output sequence completes, set last render time, then measure the ORIGINAL unpadded text again and store that width. Do not cache away these callback reads; a post-output measurement error retains the output and new time but the old width.

UTF8 validation occurs at reached render/measurement work, after source state transitions/top progress. Do not validate during NewBar, Register, SetLiteral or SetTotal. A done Advance never reaches it. After attached-inset measurement, validate the full label/status before its reached format expansion/padding; no replacement, transcode, ASCII stripping, escaping or control filtering. An invalid child label may fail only after the top already advanced/rendered. Source Ruby encodings are broader; this separate owner's admitted valid-UTF8 surface is a named accepted difference, not the view's Feed rule or BasicPager's Wrap rule. Keep bytes unchanged in actual writes.

Measure models EXACTLY Unicode::DisplayWidth.of(Strings::ANSI.sanitize(text)), pinned unicode-display_width2.6.0/Unicode16.0.0, default ambiguous=1, empty overwrite map, emoji=false. Strings::ANSI uses its own broad pattern "(\\[)?\\033(\\[)?[;?\\d]*[\\dA-Za-z]([\\];])?" for measurement only. It is not Rainbow.uncolor, viewport codepoint length, grapheme count, wcwidth, Go unicode tables or a rune-count substitute. The callback must not modify output text. Examples to preserve in later source/table tests: TAB counts1 here, unlike view TAB->two spaces; ASCII backspace subtracts; combining/CJK/emoji use the pinned table, with no emoji-sequence compression.

Columns models TTY::Screen.width at EACH reached bar render. It is neither the viewport's IO.console size/default24x80 nor a cached resize width. tty-screen0.8.2's Linux source attempts its ioctl route, then output.winsize, readline, tput, stty, environment/ANSICON and default[27,80]. Its three ioctl request constants are tried in order; within each, stdout -> stdin -> stderr uses short-circuit OR, and SystemCallError rescues that whole request attempt, not just one descriptor. output defaults to stderr for the later guarded routes; positive columns select a result. No all-descriptor probing or default80 is implied merely by the bar's width option. This owner selects none of those native operations. Existing Basic size choices cannot silently stand in for this callback. The later production owner must decide/verify the exact declared native branch and any differences in a separate handoff.

Columns/Measure errors return unchanged at their reached positions. Missing callbacks return an explicit internal unavailable-binding error there; never default to80, codepoint length or zero. Columns returns a borrowed big.Int which is copied before arithmetic; nil is a binding error. Measure returns a nonnegative exact count supported by its actual string; negative results or glyph widths incompatible with the fixed glyphs are binding defects at their reached use. Pure supplied widths prove the finite renderer/call order only, not production tables, native sizing or terminal display equality.

## Literal output, TTY, rows and partial effects

Output is a borrowed writer bound later to stderr; Flush is that writer's flush operation (a successful no-op is valid for an unbuffered Go file). Neither is closed. IsTTY is checked separately at every ordinary write, after format/width/padding work. If false, that write skips all cursor/data/flush/row work; rendering still updates last time/width afterward. Thus redirecting output does not make a malformed reached format/width callback disappear. A missing/error IsTTY is a reached error, not non-TTY success. No writer/flush binding is demanded on a skipped write.

Linux byte strings:

| Operation | Bytes |
| --- | --- |
| column1 | "\x1b[1G" |
| save | "\x1b7" |
| up(n) | "\x1b[" + decimal n + "A" |
| restore | "\x1b8" |
| line break | "\n" |
| top inset | "┌ " |
| middle inset | "├── " |
| bottom inset | "└── " |

Plain text is printed exactly, including embedded LF/CR/TAB/NUL/ANSI. This is not Puts; final LF writes must not be doubled or normalized. Bars do not hide/show the cursor, clear the screen/line, use an alternate buffer or reset SGR. Rainbow belongs to outer source headers/messages: bright uses SGR1, yellow uses SGR33, followed by reset SGR0 unless already reset by its wrapper. Source Rainbow starts disabled unless stdout+stderr are TTY, disables for TERM=dumb, and CLICOLOR_FORCE=1 can reenable it. Command color=always/never overrides; auto with nonblank Ruby-stripped NO_COLOR disables, otherwise auto retains Rainbow's state. These reached selection/wrapping rules stay core; no new color predicate lives in bars. Raw SGR in a dynamic label/status remains raw output and is excluded only by the selected Measure rule; the literal-label correction is not terminal sanitization.

Every Print is through the borrowed scope, stops on its first error and treats short nil-error writes as io.ErrShortWrite. No automatic replay. IsTTY/Output/Flush remain distinct callbacks so finite tests can observe exact access and partial-write order.

Standalone bar write:
- If clear_first, Print(column1).
- Print(data), then Flush.
- No save/restore or first-render row newline.

Attached first write:
- Allocate next row (increment Multi.rows, assign bar.row) BEFORE writing any bytes.
- If clear_first, Print(column1).
- Recompute inset using the now assigned row; Print(inset+data) as one logical print, then Flush.
- Print(LF) OUTSIDE that flush, then set first_render=false.
- No save/up/restore on this first write. If any step fails, retain allocated row/count and earlier bytes; first_render stays true until its final successful LF.

Attached subsequent write:
- Print(save), Print(up((rows+1)-bar.row)).
- If clear_first, Print(column1).
- Recompute inset; Print(inset+data); Flush.
- Print(restore).
- Restore is a reached final operation, not ensure on error. Do not add a final flush after restore.

Use exact integer row counters (for example big.Int) and decimal cursor arguments, not wrapping ints. First-render failure can leave rows allocated while first_render remains true; no repair decrements them. A later explicitly invoked write can allocate another row. No rendering retry is invented.

Inset rule in priority order: if bar.row equals top.row (INCLUDING both nil), use top; else if bar.row equals current rows, use bottom; otherwise middle. Calculate inset once before formatting and again inside write. Do not allocate rows on registration or replace this with registration-position tree drawing. An unrendered child can reserve the top's2 columns because both rows are nil, then print bottom's4 after allocation. Conversely a later top's first output can appear below a child which Finished without a progress event. These are source quirks, not cleanup targets.

Finish performs render's ordinary write, then a SECOND ordinary write(data=LF,clear_first=false), including a new IsTTY check and its own inset/flush/save/up/restore if attached. Therefore finishing an attached bar can print inset+"\n" under a saved cursor; do not collapse this into appending LF to the previous formatted text. Preserve exact logical operations, while making no promise of syscall write coalescing.

## Errors, ownership and cancellation

Everything here is synchronous. There is no background-error observation path, cancellation watcher, child-context cancel, Stop result, render queue or resource teardown to add. A caller returning from an operation has no pending bar work. This is separate from the live view's joined-loop error timing and its one-second Flush.

At a failure, retain exact callback/writer error identity and all reached state/output. Operation order is the priority rule: a top error prevents child increment; a later child error preserves top effects; format/measure failure before write emits no bar bytes; writer/flush failure preserves its prefix/row allocation; post-write clock/measure state is not rolled back. Finish always marks done, even on a failed render/final write. SetLiteral+Finish must be scoped together by GC, as must bulk-copy SetLiteral+Advance.

Scope release uses the existing console's defer/unlock, with no terminal restoration. This owner never closes borrowed stdout/stderr, log readers, child streams or width-provider resources. Bindings are invocation-local and fixed while in use. Strings/integers obtained from semantic event inputs are copied before retention; callbacks may borrow arguments only for the duration of the call and may not save a scope.

Cancellation stays with the family scheduler/runner: stop further admitted work according to that family's accepted policy, join its own callbacks/children, then stop the view. A blocked borrowed writer cannot be detached or timed out here. Scripted callback completion/cancellation is controlled by its owner; no new deadline/kill/remote-stop guarantee. GC still observes worker errors in creation/join order and preserves its primary over view cleanup; HC and deploy keep their distinct accepted policies. B1 retains source ensure/close precedence. Do not translate a synchronous bar error into background Stop-only failure, or translate an unobserved viewport-renderer failure into bar fail-fast.

Exactly three accepted choices are recorded for this separate owner:
1. Literal semantic formats/labels replace accidental token interpretation, with unused rate/elapsed/meter arrays and clock work omitted. This removes their allocation/timing/resource-failure opportunities; no pool exists to preserve or cap. Default frequency0/backward-clock gating and reached last-render/Finish behavior stay.
2. ValidUTF8 at reached render/width work narrows Ruby encodings, preserving earlier output and errors without replacement/repair.
3. Size and exact pinned measurement remain injected, lazily required private dependencies, with production adapters explicitly unproved. No extra native selection follows from a passing pure test.

No other progress correction is selected. GC retains exactly raw line access and matched deleting-path advancement. No all-complete synthesis, total reconciliation, extra Finish, time smoothing, source worker change or error swallowing.

## Finite quick source acceptance

Tests are in package ui with memory writers, scripted callbacks and bounded channel gates. No sleeps, children, native descriptors, ioctls, terminal/signal operations, real clocks, Ruby/Nix/provider execution, huge pools or generated Expected learned from new code. Supply source-derived measurement values for finite strings and assert every query's input/order. Test internal state directly where needed instead of exporting setters/hooks for unreachable huge counters.

| Test family | Required finite observations |
| --- | --- |
| Construction/laziness | No output/TTY/size/measure at creation; one retained Now per bar; nil/zero/negative/huge total distinct; invalid UTF8 retained until reached render; NewFamilyProgress alone reaches no bindings. Missing Now fails only at NewBar/reached clock. |
| Total and resume | SetTotal does not render/clamp/finish/resume; done child ignores Advance after increased total; Resume preserves all previous state and enables it. All-unknown Multi.Total=nil; mixed known+unknown sum; known0 distinct. Borrowed big.Int unmodified. |
| Numeric | Unknown phase0/2/100/102/198/0; known negative/0 immediate Finish; over-total clamp by Finish; binary64 ratio below/equal/above half rounding and percent truncation. Totals above64-bit stay exact; finite versus NaN-producing huge conversion is a reached error, never panic/int overflow. |
| Default refresh | Equal/forward wall time renders each Advance; backward step changes count/unknown but emits nothing until wall time catches last render; no ticker/sleep. Finish renders despite backward gate. Exact Now access after successful write before second Measure. |
| Fixed formats | All actual Copying/Checks/Command/nix build/Building/Fetching/GC templates, known/unknown total, plain final status. node:current/node:elapsed/:bar/percent labels stay literal; contrast named original accidental expansion separately. |
| Dimensions | Columns query per reached bar render, none for literal status; compare huge Columns before conversion; widths0/1/2/3/80/>80. Determinate width0 remains valid and percent independent. Indeterminate too-small marker returns reached error without a clamped substitute. |
| Measurement | Assert inset -> percent(if any) -> Columns -> without-bar measure -> glyph measures -> pad measure -> writes -> Now -> final measure order. Plain/SGR/TAB/BS/combining/CJK/emoji/control strings use finite pinned-source expectations, without claiming a production adapter. |
| UTF8 | Invalid new label not rejected until render; SetLiteral invalid accepted until next reached render; done Advance does not reach it. Invalid child after successful top rendering preserves top prefix/state. Raw valid controls/LF/ANSI not stripped; no replacement bytes. |
| Standalone bytes | Exact column1,data,Flush; completion adds separate LF/Flush. Status shorter than previous output pads spaces, then subsequent state stores unpadded width. No automatic finish for zero events. |
| Multi callback order | Registration emits no bytes; top total/resume only as source; child Advance forwards top before any child increment. Parent failure prevents child change. Child failure retains successful parent change. |
| Multi rows | First write allocates rows in output order; zero-path child Finish before top output; both-nil top inset versus printed bottom inset; later rows switch middle/bottom; top appears wherever first rendered. Exact save/up/column/inset/data/flush/restore transcripts. |
| Finish quirks | Known total set before render; nil total count retained; repeat Finish no output; error still marks done; child Finish never advances/finishes top; final LF uses independent TTY check and attached-row operations. |
| Dynamic TTY | false write suppresses bytes/rows/Flush but not prior format/measure and later time/measure; true->false between finish writes; IsTTY error unchanged. Outer family-disabled fixture constructs no bars. |
| Partial errors | Sentinel at Columns, Measure before pad/after output, IsTTY, each Print, Flush and first-row final LF; exact previous bytes/state/row/first-render/time/width. No restore after earlier failure, no replay/final repair. Short write -> io.ErrShortWrite. |
| Console ownership | Nested top/child operations under one lexical scope complete; one other goroutine waits at root while a finite writer gate is held; viewport frame/message cannot interleave. No goroutine-ID recursion or retained scope. |
| Interrupted callback | A gated writer/callback returns a cancellation sentinel supplied by its owner; caller receives it unchanged after the callback ends, scope unlocks, no remaining bar worker/event. Bar owner issues no context cancel itself. |
| Family composition | Script all seven rows of the consumer table: event counts/totals order, separate build top-update scope, GC Register/Advance/SetLiteral+Finish, no-worker no finishes, copy no final flush, activation no bar. Family scheduler/parser work remains represented by existing semantic callbacks. |

At least one exact finite output example must be hand-derived. With standalone CountsPercent label "Checks", total2, Columns30, plain source widths, first Advance produces column1 followed by "Checks [======     ] 1/2 (50%)" and Flush: without-bar width19 leaves11, ratio1/2 rounds5.5 to6 "=" and leaves5 spaces. Second Advance enters Finish, renders "Checks [==========] 2/2 (100%)" (without-bar width20 leaves10), then the separate LF write/Flush. Both lines have width30; use a separate shorter status to prove padding. Assert measured lengths rather than copying a candidate-generated golden.

For Multi, use a short literal GC final status and unknown top to keep the whole byte trace readable; include a host with no paths before a second host advances. Counts tests alone are insufficient. Cases with tiny columns intentionally exercise the indeterminate error while determinate rendering continues.

Focused prospective quick commands: owning ui tests, go vet ./internal/ui, gofmt on only seven files and relevant accepted view regressions under declared tools. No source checks ran for this design. A bounded race check is useful after the exact composition exists; if duration is uncertain, use a fresh policy watcher when separately selected. Commit the coherent seven-file unit and obtain affected independent review before longer composition/native/package gates. No automatic review assignment is made for this planning record.

## Later provider, core, original and native gates

The next source assignment needs the exact released/reviewed LiveConsole handoff and unchanged base/source identities. It does not require running a provider. Its private width/columns callbacks remain explicit dependencies; supplying test values is not production binding.

Later width production must reuse the accepted existing source/table owner through an explicit reviewed handoff. No speculative generic exported width API, duplicated Unicode tables, ambient wcwidth, dependency version bump or C-P Wrap reuse belongs here. Establish exact Strings::ANSI measurement behavior plus pinned Unicode16/default options from those source bytes, including ASCII control fast path and signed-width sum clamped at end. Bar input is measured as a whole string, not grapheme-wrapped. The necessary integration API is a small concrete adapter to FamilyProgressOps.Measure, chosen only when its real owner's released bytes are available.

Columns likewise needs its own explicit actual Linux source-supported binding, per-render access and error policy. View dimensions/signal-error delivery remain separately pending. No use of viewport dimensions or Basic's accepted sizing alternatives silently closes this gate. Record unbound production callbacks as lazy unavailable errors rather than enabling bars with guessed defaults.

The exclusive later family adapter composes live view+bars+messages with one console and separately borrowed stdout/stderr. It preserves raw logger writes/flush before view feeds, family resource lifetimes, progress parser boundaries and normal view Flush selection. GC's gcView methods map directly: Register creates its child; Line feeds the raw prefixed line; Advance enters console and advances that child; Finish enters console and SetLiteral+Finish; Flush/Stop delegate to the accepted view. Error/primary policy remains GC-owned. The private bar unit need not import core or expose gcView.

B1 maps group events without using event absolute counters as bar assignments; it advances exactly as source, retaining bars over actual retries and later eval/save. HC maps completed checks, not attempts. Deploy uses copy and activation presentation, never a new stage-percentage model. SSH migration needs its own unchanged Process/stream/aggregation regression gate. An inherited presentation with similar words/counters is not accepted byte output.

Separately selected finite original-method/gem comparisons may use actual pinned Ruby/tty-progressbar with an explicitly fake TTY writer, scripted wall time and supplied width callbacks. Preserve original full-format label behavior as a DIFFERENT trace for the accepted correction. Compare status/error access order, exact separate output/flush/row events, nil/zero totals, backward clock, first-write/Finish errors and selected floating ratio edges. This is a method adapter comparison, not untouched packaged CLI or native terminal proof. No acquisition/execution is selected now and no historical fixtures/Expected/normalizers are changed.

Later fake-child/core tests prove actual parser->event->bar wiring and log/resource sequencing, not host effects. Native/PTTY tests, only when separately selected, cover source stderr bar/stdout viewport composition, declared color policy, actual width/screen callback path, ordinary resize, output close/error, one mixed family failure/cancellation and termination resource ownership. Keep full separate byte streams/status and meaningful raw transcript; no ANSI stripping to conceal mismatches or screenshot-only acceptance. Use disposable terminals/fake children only; never actual build/GC/deploy/SSH/helper/host work for a UI gate.

Declared-package composition, clean environment and mixed owner integration follow committed review and watcher policy for long/uncertain checks. Private tests cannot certify tty-screen fallback commands, installed tables, native encoding, signal delivery, current I2/full47, held79393 or all29 completion. The pending native work does not block meaningful private source acceptance.

## Compatibility, recovery, notices and release

No persistent records, GC roots, database, API/helper protocol, Nix option, package default or command availability change. No coordinated fleet upgrade or migration is needed. The new progress owner affects local display only; original/new records and helper generations retain their own contracts.

Operator-visible differences are the literal labels, admitted UTF8 surface and omitted unused meter work, with timing/resource limits stated above. Other source quirks remain: source event counts can differ from the last child total, an unfinished indeterminate top can remain after GC, and no-work does not imply completed tasks. Errors preserve prior terminal/log bytes and actual build/copy/activation/removal effects. Software rollback changes future rendering; it cannot erase bytes, reverse host actions or recreate removed content. No automatic repair, redraw, retry, new cleanup command or remote-stop claim is supplied.

When public family adapters are implemented, record useful display/encoding/partial-error constraints in existing docs/compatibility/interfaces.md and owning health/deployment/generation prose, with a concise README/logging pointer as appropriate. Generated command docs stay with their registry/docgen owner. Explain CONFCTL_TTY=0 through the actual predicate and distinguish progress display from completion/rollback. Main lead retains the user-facing writing pass. This task changes none of that prose.

Adapted logic is confctl GPL-3.0-only plus tty-progressbar0.18.3 and tty-cursor0.7.1 under their complete MIT notices. family_progress_source.NOTICE must name the exact source files/revisions and include the unabridged progressbar copyright2014 Piotr Murach and cursor copyright2015 Piotr Murach permission/warranty text. Keep the repository LICENSE.txt. No Rainbow implementation is copied by this unit; its actual source/license is attribution context for inherited header/color behavior. If future integration adapts Rainbow/Strings::ANSI/Unicode logic, carry their actual complete notices with that owner (Rainbow Marcin Kulik; Strings::ANSI2018 Piotr Murach; Unicode2011,2015-2024 Jan Lelis). The current bar unit copies no pager/Unicode table or native screen source.

Nominated ordinary dependency source root:
 /nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/

Exact static read identities are listed below; source descriptions are not runtime or provider results.

| Ordinary source (relative to that root) | Bytes | SHA256 |
| --- | ---: | --- |
| tty-progressbar-0.18.3/lib/tty/progressbar.rb | 15493 | ffeef5f488cf8afe8de70c7becc00a78fcb1376402386877fdcfeb62f13f49ab |
| tty-progressbar-0.18.3/lib/tty/progressbar/multi.rb | 6403 | 84a0cc1f3e68197c27f64f3b0fbdf5989e4c63cbe4cc9a51d4962f35b4a4c758 |
| tty-progressbar-0.18.3/lib/tty/progressbar/configuration.rb | 4402 | b188db8cba261de8db4db6240c60d6b2c507d5f9934c5f015addc06f931d4795 |
| tty-progressbar-0.18.3/lib/tty/progressbar/formatter/bar.rb | 4020 | bea3664bb325b0b8c5bcf150d5ff52baed594084651c86884f037ecc70bf57f0 |
| tty-progressbar-0.18.3/lib/tty/progressbar/formatters.rb | 1922 | afd39bcdcd15f2442319600ad2d0f98a33335063807bfa9966946ebbaf1677da |
| tty-progressbar-0.18.3/lib/tty/progressbar/meter.rb | 2621 | ea912812fb6b855122a58a903e6912cc3dfcc2090a126d8284869c2877d5594f |
| tty-progressbar-0.18.3/lib/tty/progressbar/timer.rb | 1827 | bc935caad6dde12057ba306e8a3f20d73392b031212df41acf39c754fb2782de |
| tty-progressbar-0.18.3/LICENSE.txt | 1087 | 3f829af1b5c42987de01866448c83e8fc891eb79c15b5722c364aecc5ad954d7 |
| tty-cursor-0.7.1/lib/tty/cursor.rb | 4429 | e46502161f8e58ca11b634b260fd8ba1a27ff18e655e70f4d5a89d8ccc028b19 |
| tty-cursor-0.7.1/LICENSE.txt | 1069 | 24c5f47e1ea3b05f0e71912fd54d6fe0658f4d7ab094f548d77d8f8e42ea7212 |
| strings-ansi-0.2.0/lib/strings/ansi.rb | 1500 | 43ee01b295bd6ca2649635cd21112853f2c2b420ea8993a3cc5855e50eb075ad |
| unicode-display_width-2.6.0/lib/unicode/display_width.rb | 3520 | 085f29d27411e35053d4ece5991fd6e5cbfedb283666e66699a0f7ff6dc1bcd3 |
| unicode-display_width-2.6.0/data/display_width.marshal.gz | 1743 | 7a49a487a92ae5fd07e236efd3c970c49edca7f87cf168f705f1a6aa31e354a5 |
| tty-screen-0.8.2/lib/tty/screen.rb | 12338 | d02841f63c0ab2653b726e1ee607ea7b497c3e3405f2ba4fdba0ad840c083fbb |
| rainbow-3.1.1/lib/rainbow.rb | 298 | a82e1c84f8c927b8e66a478d8de7e52fea3ea06782a99634002f304a1f835a68 |
| rainbow-3.1.1/lib/rainbow/string_utils.rb | 525 | de887cbddfc8f1c7dffacd1da7db77dd864414f63588c0b64df88931ca70f512 |
| rainbow-3.1.1/LICENSE | 1051 | a02553249a5fd0a57263ebc80bdd2cd366f5db751cac99587bee775c3c968a5b |

Full progressbar main/Multi/configuration/formats/formatter pipeline, four consumed formatter owners, unused rate/time/converter owners needed to settle literal-label scope, Meter/Timer and notices were read. Direct cursor/Rainbow/Strings::ANSI/display_width source and tty-screen source were read statically. The existing width data resource was hash-bound only; no Ruby Marshal loader, generator or provider was run. An initially guessed MIT-LICENSE filename did not exist; rg identified the actual MIT-LICENSE.txt, which was read. This ordinary read-path correction was no acquisition or provider fallback.

| Immutable ac2 owner | Bytes | SHA256 |
| --- | ---: | --- |
| lib/confctl/cli/cluster.rb | 44137 | acf225bdc994db2c8eea77cf06a1f97824a27183f2b689a4745a24038ffb7a92 |
| lib/confctl/cli/generation.rb | 10842 | 1b9afb71d123b90ae06178a022510aa3be65b316c108203a80496e72d7aed2de |
| lib/confctl/cli/log_view.rb | 6019 | a1111180c4e4925131287d8cf0fa46da6887738940bd55df63d5ea2b240773d8 |
| lib/confctl/cli/command.rb | 5264 | 3dea0727a68ee472cf170a00c4ba368121eb99351d6c5e76366b7d341f02f5d0 |
| lib/confctl/ui.rb | 393 | e46d98fbf2bcb230928c598d1e8f3d1bf43092cfd05ada224d42f0c94cfc5225 |
| LICENSE.txt | 35149 | 3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986 |

Accepted live-view input is35948B, SHA256709abd38b19a74dcbef0bd24c978d3351bdad2ceb56b77f35fe55b0cfecbfea7, with evidence/go-private-live-view-design-acceptance-v1.json. The source history of its implementer remains excluded. Other accepted UI boundaries are linked above; their actual base/handoff/review gates are not superseded by this source-only read.

Current/native/live identity was reverified: dev-session current native0 returned the bound slug; DEV_SESSION_SLUG and DEV_SESSION_WORKSPACE were both absent; native CODEX_THREAD_ID matched architect0 01a12199-9e12-7fb2-9ffa-9bfff18c2b53. Live roster revision67 retains this workspace, parent root01a12199-96b2-7773-8d2a-4f54a78c7f6e and architect0 ready at gpt-6-astra/xhigh/design/workspace_write. No override, fallback or delegation. Full applicable workspace routes and documentation/handoff skills were read/reused only after whole-byte equality confirmation, together with immutable confctl AGENTS/README and the accepted source briefs.

This authoring unit creates only the previously absent go-private-family-progress-source-design.md, using exclusive nofollow creation, regular0644 and complete byte readback. Before-write finite controls cover137 existing tracking Markdown/portal/selected acceptance files, excluding concurrent lead state.md; release reports the actual matched/different controls and exact new bytes/LFs/hash/mode separately. Do not claim all state unchanged, overwrite a concurrent owner change or repair a guard discrepancy.

This release is planning only: no source/check/runtime/provider/package/native/host action or change to existing source, designs, evidence, fixtures, state, plan or portal. No artifact retry, registration, commit, lifecycle, default switch, merge, deploy or publication. handle79393 and other-owner roots stay excluded; session remains open.

Startable next unit after lead inspection/acceptance and separate assignment: the seven NEW ui files above, composed against the exact released console owner, with pure/scripted state/output tests. No material private policy remains open among the three accepted choices. Real measurement/columns, native view signal-error delivery, exact production family adapters, original/PTTY/package/mixed verification and public availability remain concrete later gates.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
