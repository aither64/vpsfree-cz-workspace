# UI-01 interfaces and dependencies

## Unchanged owners

EventSink keeps acknowledged FIFO delivery to one presentation consumer. Ui
keeps the single input broker and prompt/foreground leases. Presentation keeps
the one painter, reliable per-stream spools and sticky checked-finish failure.
ProcessRunner/Supervisor keep child capture, waits, signals and final outcomes.
App keeps operation dispatch, cancellation, checked shutdown and final timing
report. Timing keeps monotonic interval-union accounting. No interface or owner
moves in this proposal.

The retained public Model/TaskRow, FrameInfo, OutputPolicy, PresentationConfig,
Presentation/PresentationControl, Ui, EventSink, ProcessRunner and event types
have unchanged signatures. No CLI/env/API/root/dependency/feature change is
proposed. Read-only context copies are bound in source-preservation.json; the six
unchanged owned candidates are also listed in unchanged-regions.json. No Cargo/lib/operations edits occur.

## Private display corrections

Model::output keeps the same per(TaskId,stream) incremental Sanitizer, original
feed bytes and returned String. Tail alone receives the existing source
metadata. Empty sanitized text causes no source change; interleaved partials
close separate display fragments. LF/CR behavior and content trimming remain.
The source key is @ plus the full u64 TaskId encoded in base 36, with /o or /e in
tail fragments. There is no alias registry, host inference or truncated key.

The prefix occupies at most 17 ASCII bytes. Tail retains at most tail_rows
closed fragments plus one current fragment, with the same bounded content
copy. A parallel private source deque follows closed-fragment insertion and
eviction; current-source metadata already exists. The new private tail_sources
iterator exposes only those retained sources to its owning presentation parent.
No public Model/FrameInfo/event signature changes. This is a retained-text/
metadata bound, not an allocation/capacity or oversized-event guarantee.

The width-aware helpers preserve the whole key and reserve up to six available
message columns. Row counts are retained when they fit; dropping counts or
clipping descriptions is marked by an ellipsis and selects that row for a full
final summary. If a whole key cannot fit beside message space, it is omitted
entirely, rather than clipped into another plausible key. Explicit result text
has priority; truly tiny frames can show only an omission marker. This is an
honest geometry limit. Normal 32/39/40-column source cases retain the large keys
and useful failed-host/message text.

Final task summaries cover the existing final-selection omissions plus rows
whose current layout is shortened. They retain the compact key, full decimal
TaskId, description/detail, existing outcome-or-incomplete label and counts.
This is not proof of a prior successful paint or a new terminal outcome.
Unregistered retained tail sources receive a separate source-only association
with their ID/stream and explicitly unavailable description. It adds no row,
admission/execution/result event or task counter. Its temporary set removes only
duplicate native source pairs from this bounded metadata summary, never logs.

Each retained (TaskId,PathBuf) log record is emitted once in the existing
group-finalization traversal through required(stdout), regardless of frame
contents. Model log storage/replacement/order remains unchanged; there is no
paint coverage predicate, string deduplication or raw-log/header replay.
Repeating a visible header locator is permitted useful summary.

Header and final locators call the same private display_path encoder. The
native Unix bytes are read through OsStrExt; PathBuf values/captures are
untouched. The representation is quoted. Quotes/backslashes use visible
escapes; LF/CR/tab use backslash n/r/t; other ASCII controls and invalid UTF8
bytes use exactly two lower-case hex digits after backslash x. Valid Unicode
controls use braced Unicode escapes. Line/paragraph and directional controls
(U+061C,200E,200F,2028–202E,2066–2069) are escaped too. Other valid Unicode,
including printable wide/combining text, remains byte-for-byte and is not
normalized. This is a display representation, not a new shell/argv protocol.
There is no replacement-character conversion or dropped native byte.

A header locator appears completely when it fits; otherwise Log: … records its
omission, with the complete same escaped path in the final summary. No partial
renderer-owned ID or escape is presented as a full locator. Final summaries
remain subject to existing checked write/failure/evidence semantics; this source
proposal does not promise delivery through blocked/broken output.

## Named dependencies held outside UI-01

| Dependency / owner | Exact source fact | Required disposition |
| --- | --- | --- |
| UI-DEP-PENDING / lead-accepted architect contract, implementation unreleased | events.rs TaskState has terminal states only. TaskStarted creates Model state=None; live::render calls it running. The current API has no pending transition. | Later UI-02 adds private TaskPending from actual admitted work; TaskStarted means logical execution, never native child liveness. UI-PENDING-CONSUMER is a separate owner1 presentation successor after this freeze. No implementation is released here. |
| UI-02 route wiring / owner0 after interface agreement | CoreOperations admits inputs/list/channel-list. Expected build/deploy/health/SSH/GC route implementations remain existing M2/M3 work. | Wire genuine progress/log/task/timing events during work; preserve selection/actions/retries/consent/outcome policy. No UI-01 route coverage claim. |
| UI-APP-PTY / owner0 with architect/lead | app.rs exposes existing Operations trait and private execute path with Context; current PTY test constructs Ui/Presentation directly and emits only one progress state. | Define a test-only adapter using existing app facilities and controlled child, not a new product flag or public seam, and agree exact owning app/test paths. Prove actual before-exit frames and shutdown chronology. No implicit app edit here. |

The lead accepted the UI-DEP-PENDING design at design.md:7616-7788; the exact
excerpt is `pending-authority-excerpt.md`. The interface has not been implemented; code
requires a separate release. This closes the design question, not the B-criteria
qualification gap. The future UI-PENDING-CONSUMER successor owns proposed
src/presentation/model.rs, live.rs, mod.rs, owning tests and the terminal guide only
under a later exact release, after this packet freezes. Lead must serialize those
overlapping presentation changes and preserve this packet unchanged.

The future contract keeps TaskState terminal-only and distinguishes actual
admission, logical execution and final disposition explicitly. Pending is
not-started admitted work, not selected preview work, Poll::Pending or a native
process claim. Direct Started registration remains supported; promotion must
retain identity/order/description and validate transitions. No progress/output
inference, invented queue, fake delay, total or success is allowed. Missing final
proof stays incomplete/outcome unknown with its observed phase. Settled counts
are distinct from successful counts; unknown/zero totals remain honest.

Owner0 must map actual producer admission/execution/result sites and TaskId
ownership before UI-02 code. The accepted contract supplies no runtime_kernels
per-host mapping or process/events/app edit release to UI-01. A new live native
spawn observation would need a separate design. Full B-criteria acceptance,
product application and verification remain open.

## Compatibility, rollout and recovery

Only live-view attribution/layout and associated final task/source/log summaries change. Plain child
output, raw captures, persisted schemas, Nix/helper protocols, selected fields,
selection/effects, error classes and exit dispositions remain unchanged. The
accepted human-output policy permits this presentation improvement; no named
machine consumer of these live labels was identified in inspected sources. A
new concrete consumer would need disposition before application. The guide is a
technical draft for later main writing review.

Apply only to a newly bound product baseline after lead release, never mutate
O/source724 or frozen exports in place. Reverting the five proposed files would
not require state migration; terminal ownership is unchanged. Failures remain
subject to existing checked finish/retained evidence, not new recovery logic.
Root owns state, portal, integration and any future sequencing.
