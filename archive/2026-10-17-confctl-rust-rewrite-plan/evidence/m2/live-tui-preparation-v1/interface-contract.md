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

## Private display change

Model::output still uses the same per(task,stream) incremental Sanitizer and
returns its exact String unchanged to existing required-output handling. Only
the private Tail::append call receives existing task/stream metadata. Tail keeps
one bounded current fragment and bounded completed fragments, with fixed source
labels. On a source change, a nonempty current display fragment closes before
the next source is appended. Empty sanitizer output does not create a source
transition. LF closes a display line; CR replaces only the current display
fragment as before. Returning to a source after interleaving starts a separately
labelled fragment, without inventing a returned newline or reconstructing the
child's original line. Per-source sanitizer continuity is unchanged.

Tail content is trimmed at existing grapheme boundaries to tail_line_bytes. A
label adds at most 35 ASCII bytes for a u64 ID and stderr; at most tail_rows closed
fragments plus the current fragment remain, as before. The current content has
its own bounded copy. This is a post-append text-length bound, not a new
allocation/oversized-event guarantee; existing sanitization may allocate the
received chunk before trimming. Screen clipping still limits width. A source
label is retained in model storage when content is trimmed, but an extremely
narrow screen can clip any label.

At widths >=40, task rows display the ID next to the existing description after
explicit result and counts. Narrow rows retain their original description space.
The producer remains responsible for a useful host/stage description;
TaskId alone is not an invented hostname. IDs follow the existing operation-group
model scope/reset. Output may have an ID without a registered description, as
the current API already allows; UI-02 must supply associations where available.

The latest header includes `task ID: path` using the existing FrameInfo.log
string. Final missing-log detection searches for that complete associated
locator rather than a bare path, then emits `Log: task ID: path` at the existing
stdout required-output site. Equal paths for two IDs no longer erase attribution.
Path storage, current sanitation, write-failure propagation and durable capture
verification remain unchanged. No claim that a displayed log path is newly
verified durable follows from adding an ID.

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

Only live-view labels and associated stdout log-locator text change. Plain child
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
