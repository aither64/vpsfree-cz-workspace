### Behavioral acceptance, required live TUI and minimal staging freeze amendment

**Current user policy, 2026-10-19; design amendment for lead disposition.** The
user explicitly requires commands with the same meaning and actions, without
functional degradation, and a live TUI with progress bars. Improvements and
different presentation are permitted. This policy is effective without another
permission question. It supersedes this document's blanket Ruby stdout/stderr
byte-parity requirements and exact human table/diagnostic/timing grammar as
acceptance conditions. Earlier observations and accepted source packets remain
historical, immutable evidence. Their exact identities still identify what was
reviewed; output flexibility does not relax source/control binding.

Session/environment identity and retained roster revision22 were checked for
this assignment. Documentation/session/lifecycle/verification guidance was read.
Inputs here are the current plan/state, inventory-confctl.md, the existing M2-C
design and terminal-and-output.md, the short staging/freeze releases and owner0's
retained-fact relay c40ba080-333a-4a32-a438-12cc5db26368. No runtime/log audit,
candidate execution, source correction or new hash diagnosis was performed.
Only design.md changes; lead retains state, portal, acceptance and releases.

#### A. Command meaning and consumer-specific compatibility

For each supported action/option/default, acceptance must establish selection,
arguments, consent, actions, effects, meaningful results and success/failure
semantics. A different sentence, padding, table layout, human result ordering,
color escape boundary or diagnostic source coordinate is not a failure merely
because Ruby produced different bytes. Preserve the information needed to act:
selected hosts, revisions, paths, failure reasons, incomplete/unknown outcomes,
log locators and next choices. Better wrapping, accessibility and grouping are
allowed. Output ordering remains significant where it expresses causal stage
order, associates a result with its host, frames a machine interface or protects
consent; display order alone is not an effect-order requirement.

| Surface / actual consumer | Acceptance rule |
| --- | --- |
| CLI parser and caller | Preserve supported commands, arguments/options, defaults, selection, refusals and stdin meaning. Preserve established exit dispositions, including commands whose individual failed-host results do not imply an invocation failure. Help need not reproduce Ruby prose; it must describe the real interface. |
| Operator tables, logs displayed in UI, prompts and diagnostics | Check complete useful content, severity/outcome and stream role, not literal Ruby prose/padding/line coordinates. Confirm before effects, keep safe defaults and explicit choices. Preserve stdout result versus stderr diagnostic separation and usable existing list/header/column options. No assumption that CLI tables have a JSON mode: the inventory explicitly says they do not. |
| Scripts using supported selection/list modes | Keep requested fields, values and header suppression usable. A known external script depending on delimiters/order needs a named consumer and focused compatibility case before that behavior changes; no unidentified hypothetical scraper can impose byte parity on every table. Do not add a new output protocol merely to amend acceptance. |
| Nix evaluator and old/new confctl readers | Preserve flake outputs/options, generated Nix evaluation meaning, flake-lock links/refs, generation schema/modes, kernel JSON and netboot data. Compare parsed values with numeric/type/null/absence distinctions, reader acceptance and actual filesystem effects. Whitespace/key order is not intrinsically an interface; preserve it only for an identified lexical/signature consumer. No lossy float conversion or normalization that hides malformed input. |
| Helper peers, boot consumers and remote activation | Preserve check-file state tokens such as switching/switched/confirmed, helper argv, URL/Host and routing meaning, profile/symlink targets, rollback/confirmation behavior, boot paths and downloaded payloads. Kernel/initrd and opaque transferred content require exact bytes because their consumers load or hash that content. Protocol framing/tokens require the bytes specified by the peer. Human helper diagnostics do not inherit that requirement. |
| OS/process/file consumers | Preserve actual argv and stdin payload, environment semantics, native result/error distinctions, mutation order, modes and path identities. Equivalent shell quoting may differ textually while yielding the same argv; a displayed escaped path must not change the actual path. Child captures remain faithful bytes for their consumers and diagnosis; only display normalization may differ. |
| Timing report reader | Preserve timing meaning, admission, monotonic accounting and final outcome. The human appendix is not a newly promised machine API. The old strict footer splitter is an existing test adapter, so a future successor adapter must distinguish actual diagnostics from the appendix explicitly; the frozen splitter is not silently changed or assumed to parse a new grammar. |
| Source, release/control and evidence readers | Exact file identities, declared wire markers and receipt schemas remain binding within their accepted packages. A raw observation stays raw. This policy does not make an altered source, wrong artifact, missing native proof or failed monitoring contract acceptable. |

Future differential records should separate: invocation/selection, effect trace
with required partial order, final state and supported-reader result, native
outcome, structured/opaque payload checks, human information checks, and TUI
behavior. Each byte-sensitive assertion names its consumer and reason. Compare
human diagnostics for the actionable condition and context; do not normalize
away an extra effect, wrong host, missing failure, bad status or output loss.
Store raw observations where useful without making every raw field a parity
predicate. Keep original Ruby oracles unchanged; successor expectations carry
this policy and their provenance, never regenerate them from candidate output.

Historical byte mismatches may be reclassified only by explicit case-level
readback showing that the difference is presentation and that semantic evidence
is sufficient. No blanket retroactive pass follows. In particular, codec's
infrastructure failure, partial data and UNKNOWN wrapper terminal/UNMET
monitoring remain exactly as recorded; this amendment supplies no codec verdict,
closure, replay or source/runtime authority.

#### B. Required live behavior and current qualification

Live presentation is a product requirement, not an optional cosmetic follow-up.
Reuse the existing single event consumer, typed task model, timing ledger and
terminal/input leases. No second painter/key reader, dependency change or new
terminal framework is needed by this amendment. The output-only inline
Ratatui/Crossterm design remains the accepted construction; screen geometry and
human formatting may improve without reproducing Ruby's exact frame.

| Capability | Required observable behavior |
| --- | --- |
| Live updates | With usable stdout/stderr TTYs and live mode enabled, show useful activity while the operation is still running. Newly delivered progress/log events appear before completion; an active quiet operation still advances elapsed/activity display. A final frame or buffered dump after exit cannot satisfy this. |
| Bars and task states | Positive known totals show a progress bar and counts; unknown/zero totals show honest activity/counts without invented percentages. Pending/running/succeeded/failed/skipped/canceled/incomplete remain distinguishable. Native outcome, not 100 percent or a parsed progress line, decides success. |
| Operation coverage | Build shows build/fetch work and log location; copy shows aggregate/per-host progress; activation shows live status/logs; reboot shows waiting/countdown or elapsed state; health shows checks/retries; parallel SSH shows activity and attributed results; GC shows host/aggregate progress. Emit observations only when available; lack of a genuine total is not grounds to fake one. |
| Useful information | Keep a bounded live tail, readable stage/host/result association, visible errors and full-log locator. Prioritize failed/incomplete work when space is limited and report omitted tasks. Preserve required output through prompt parking and final drain; an animation must not replace durable results or hide failure. |
| Color and layout | Retain useful color/format capabilities and always/never/auto plus NO_COLOR behavior. Color is independent of live mode and is never the sole indication of status. Unicode clipping, narrow layouts and bars must remain readable; exact RGB/ANSI sequences, padding and row geometry need not mimic Ruby. |
| Elapsed time | One invocation clock advances monotonically across groups and quiet work, catches up after a prompt, and is independent of wall-clock corrections. Preserve interval-union work/phase accounting and prompt overlap; never sum parallel durations as total. One final original-stderr report follows cleanup with the actual final outcome, including plain mode, subject to actual write failure. Literal Go wording/decimal layout is not required. |
| Prompts and input | Prompt flush/park occurs before reading; no simultaneous repaint or second reader, no swallowed typeahead, no reading ahead into another prompt/child. Preserve yes/default/EOF/cancel meaning and scoped secret echo restoration. Paging and interactive SSH retain exclusive handoff. |
| Resize and restoration | Support ordinary 80x24, narrow/tiny and resize during activity/prompt/handoff without underflow, unusable wrapping or stale output that hides results. Restore cursor/style/termios/foreground ownership on supported success/error/cancel paths; unsupported job-control conditions fail explicitly. Keep scrollback useful. |
| Non-TTY | Either stream redirected, CONFCTL_TTY=0 or an unusable terminal selects usable plain output. No repaint/cursor controls or hidden input reader; explicit forced color is the existing exception for styling. Results retain their stream and meaning, errors remain visible and blocked/broken output follows checked error policy. No requirement to emit periodic animation frames into a pipe. |

The existing inventories establish the Ruby operation presentation requirements.
The current terminal guide describes implemented inline rendering, styles,
bounded task/tail state, reliable deferred output, prompt/child leases and checked
restoration. M2-C was locally accepted by lead with attributed table/renderer and
app evidence, not left wholly unimplemented. Recorded checks include the
presentation-runtime-v1 24 presentation/3 app/1 foreground/1 prompt tests
(aggregate failed on lint at that earlier stage), native-primitives-v2's five
focused tests and native-owned-zombie-v1's 15 worker/app/regression cases.
Later local M2-C acceptance includes corrected integration. The earlier
presentation-v2 Finished-only Clippy claim remains withdrawn; this amendment
does not revive it.

Those facts qualify their named historical snapshots only. Current724 is
applied and reported copied but has not been parsed, compiled or tested. Existing
records do not establish the above live-before-exit behavior on every current
operation route or packaged site shell. M2-A/M2-B completion, remaining M3
operations/helpers/API, product routing and whole-rewrite PTY acceptance remain
open. Do not infer a renderer defect merely from missing route-level evidence,
or claim that model/unit success proves an actual live terminal.

#### C. Small owner-separated follow-up packages for lead disposition

These are proposed next boundaries, not assignments or permission to edit live
source. Reuse accepted code before proposing a change; no reimplementation of
M2-C merely to obtain different wording. Freeze source proposals independently
from their later application and execution. No package below may mutate the
accepted724/O/P1/P2 baseline in place.

| Proposed package / future owner | Files and deliverable | Dependency and acceptance |
| --- | --- | --- |
| BA-01 semantic acceptance / owner0 | New excluded evidence/m2/behavioral-acceptance-preparation-v1 containing README.md, command-contracts.json, consumer-contracts.json, historical-case-disposition.json, proposed.diff and a closed packet/manifest. Proposed repository deltas limited to owned tests/compat comparator/expectation metadata and their guide; list exact existing paths before release. Retain raw expected observations. | Map all inventory actions, aliases/defaults and helper/site cases to meaning/effects/status and named consumers. Remove only presentation-only equality predicates; retain concrete negative cases for wrong target/effect/status/structured value. Do not edit the frozen diagnostic driver or change current32 checks. A historical gap without adequate semantic evidence stays unqualified. |
| UI-01 renderer/terminal completion preparation / owner1 | New excluded evidence/m2/live-tui-preparation-v1 with capability-matrix.md, interface-contract.md, proposed.diff, check-plan.md and closed packet/manifest. Scope src/presentation/{mod,model,plain,live}.rs and owning tests, src/terminal/{mod,foreground}.rs and existing terminal/foreground PTY tests, docs/terminal-and-output.md. | Map each criterion above to existing implementation, historical test and missing current evidence. Propose only demonstrated missing behavior and meaningful tests, or an explicit zero functional delta if existing construction suffices. Keep existing Ui/Presentation/EventSink/ProcessRunner ownership. Events/process changes require a named dependency, not silent expansion. |
| UI-02 command wiring / owner0, after UI-01 interface agreement | New excluded evidence/m2/live-operation-wiring-preparation-v1 with route-matrix.md, proposed.diff, check-plan.md and closed packet/manifest. Proposed owning paths: src/operations/{build,deploy,health,ssh,connection,gc,compare}.rs where present or previously planned, owning tests, src/app.rs and its focused tests; exact changed-path list required. Shared cli/domain/root changes only if separately identified. | Ensure actual existing and remaining operation routes feed task/progress/log/timing events as work happens and await checked finish. Do not change selection, effects, retries, consent or result policy to manufacture progress. Routes not yet implemented are explicit dependencies on their existing M2/M3 packages. No duplicate protocol/parser/framework. |

Owner1 owns the renderer/terminal document and local tests; owner0 owns command
integration and compatibility comparison. Existing public/private interfaces
remain unless lead accepts a concrete necessary delta. No Cargo/lib/dependency/
lock/Nix/default changes are implicit. The proposed packages may proceed as
source preparation independently of E freeze if separately released. Applying
any eventual product delta requires a new explicitly bound source baseline and
verification plan: it cannot be inserted into O/source724 or inherit that tree's
future compiler result. Lead decides sequencing; no automatic invalidation or
launch of the accepted fixed compiler package follows from this design.

**Meaningful checks to prepare, not run now.** Use existing test facilities and
fixture children; no new general harness or monitor topology. Quick checks are
focused model/event transitions, known/unknown progress, width/color/layout,
prompt/finish failure retention, timing unions and semantic comparator rejection
cases. Historical identical tests need no repetition just to rename policy;
current-source claims require current-source evidence.

Later authorized PTY checks must drive the real app path as well as the model.
A controlled fixture child stays alive while the harness observes at least two
distinct progress states and advancing elapsed time, then is allowed to finish.
Retain event/input/observed-frame/child-completion chronology to prove observation
preceded completion; final screenshot tokens are insufficient. A quiet interval
tests periodic elapsed/activity updates. Choose and record a finite observation
budget with the test plan; a missed budget is a failed/unqualified case, not a
license for an unbounded poll or new monitoring mechanism. No universal latency
promise is inferred from one run.

Cover build/fetch, copy and one representative multi-host failure stream, then
each operation-specific event adapter with controlled behavior cases. Exercise
80x24/narrow/tiny, resize, Unicode/control bytes, status without color, forced
color, either/both output streams redirected, CONFCTL_TTY=0, prompt typeahead/
EOF/secret input, background output during prompt, pager/SSH handoff and final
report ordering. Controlling-TTY cases verify termios/foreground restoration
and the already supported cancellation/stop/continue contract; an allocated PTY
alone is insufficient. Assert retained failures and usable parent terminal after
supported cleanup, not imaginary total descendant containment.

UI checks do not execute real deployment/remote effects. Broader product
integration, native mixed-version/VM and operator visual walkthrough remain
later checks on their exact released sources. Use the declared environment and
fresh watcher for long/uncertain checks only after their independent release;
this amendment neither adds tests to fixed Gate3 nor supplies launch authority.

