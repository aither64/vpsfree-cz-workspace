### UI-01 frozen proposal conformance: attribution corrections required

**Source assessment, 2026-10-19.** Recommend withholding bounded UI-01 source
acceptance for the three local findings below. The basic task/stream fragment
construction and separation from required output conform; useful narrow-view
association and final log-locator retention still have concrete source gaps.
These are textual counterexamples, not executed failures or a compiler verdict.

Assessed live-tui-preparation-v1 packet
2d1a109641e0cfcf70350ff3ac335ad1d2e861d885c985277b9454abe8989e57,
manifest81f363dc38ac901bd81586c94e76f3cdddbb977cbc26cb643370a5dc933a24bd,
and actual proposed.diff
12d1a252bafaf1d0cedaabc4f70d2b57859336507caa29b37f8572d31638f8f6.
Session/current and both environment markers matched; live roster22 retains the
saved roles/access. Applicable guidance was reused. Read all five proposed
source/doc changes, the necessary complete model/render/painter/consumer context,
new tests, capability/interface/check contracts and declared body/change records.
Root's52-support/exact54 inventory, selected22 source identities, five inverse
recoveries and declared23 unchanged ranges are reused as root attribution, not
re-audited. The11 body records were assessed for the semantic properties below,
not accepted merely because they declare equal hashes. No full724/environment/
cache audit, candidate parsing/compilation/test/PTY or runtime read occurred.

All source anchors below refer to this packet's candidate/ tree unless stated
otherwise. The diff confines changes to src/presentation/{model,live,mod,tests}.rs
and docs/terminal-and-output.md. It adds no TaskPending, event/process/app/public
API, native ownership, dependency or root change. Pending provenance remains
the accepted future UI-DEP-PENDING contract, unimplemented in UI-01.

#### Conforming construction and preserved semantics

- Model::output at model.rs:129–139 still selects the same per(TaskId,stream)
  Sanitizer, feeds the original bytes and returns that String without modifying
  it. The new Tail receives attribution and borrows the sanitized text; its
  labels and synthetic display-fragment boundaries do not enter the returned
  String. presentation/mod.rs:565–576 sends that returned text to the original
  required-output stream in live mode and original input bytes in plain mode.
  Process captures/raw logs are outside this delta. This is source preservation,
  not a new runtime byte proof or Ruby-frame parity requirement.
- Tail at model.rs:243–306 keeps one current source/content fragment. Same-source
  chunks append; a different source closes a nonempty current fragment before
  appending the new source. Returning to an earlier source starts a separately
  labelled fragment, rather than incorrectly joining two sources. Empty
  sanitizer output returns before changing source or flushing current content.
  Split UTF-8/escape state remains per source in the unchanged sanitizer.
- LF closes the current displayed fragment; CR clears only the current fragment
  and content. A CR from another source cannot erase the prior source's already
  closed fragment. CR followed by LF can produce a labelled empty line, and
  blank LF is an actual source event; this is not evidence of work or success.
  No native newline is invented in returned output. The existing CR behavior is
  retained rather than upgraded to a full terminal emulator.
- trim_front still removes content on grapheme boundaries to line_bytes; each
  stored labelled fragment adds at most35 ASCII bytes for the full u64 TaskId
  and stream. At most tail_rows completed fragments plus one current fragment
  remain, with an additional bounded current content copy. rows=0 drops closed
  fragments; line_bytes=0 can leave a label with no content. Empty input does
  not create a fragment. This is a post-append retained-text-length bound,
  not an allocation/capacity or oversized-input guarantee. The interface doc
  explicitly records that limitation.
- At a sufficiently wide frame, row IDs and source labels can associate a
  supplied host/stage description with its output; no hostname is inferred
  from TaskId. The new no-color test uses a failed row and actual matching ID.
  Shared-path log records retain their distinct TaskIds in model storage and
  the proposed header/final strings. The findings below concern whether that
  association remains useful and complete, not whether IDs were invented.

Semantic disposition of the11 declared body records:

| Records | Source property retained / limit |
| --- | --- |
| TaskRow fraction/outcome priority; Model apply event/state storage; visible selection/invalid | model.rs:23–37,69–127,141–153 keep positive-total-only clamped bars, explicit final states, conflict handling and failure/incomplete/canceled membership priority with registered display order. There is still no pending lifecycle inference or new outcome policy. |
| Model output sanitizer/return; full incremental Sanitizer; grapheme trim/clip | model.rs:129–139,155–241,309–344 retain stream-isolated sanitization and the returned String, UTF-8/control behavior and grapheme/display-width operations. Tail prefix insertion has separate layout consequences; unchanged clip does not prove the new prefixed strings remain useful at all widths. |
| FrameInfo; gauge/outcome styles/render completion | live.rs:14–22,116–138 preserve signatures, known-total bars and explicit outcome styling. New row content consumes width before the unchanged clip and therefore needs the width correction below. |
| Sanitize/state labels/RelativePainter; existing narrow failure regression | live.rs:141–360,425–444 retain output-only anchor/reanchor, no input/raw-mode/cursor query, paint/park/finish/show-cursor behavior and a12-column explicit-failure assertion. That old test has no attributed tail and cannot establish the new narrow association. |
| Whole presentation consumer except locator translations | mod.rs retains OutputPolicy, per-stream spool/partial-write evidence, replay offsets, prompt/child parking, event acknowledgement,100ms active/unparked repaint, checked drain/finalize/flush, sticky finish failure and Drop retention. The locator expressions at775/869–872 change content and coverage decisions inside that unchanged ownership flow; whole-body identity after substituting those expressions does not prove locator correctness. |

The five unchanged terminal/foreground candidates and unchanged plain formatter
are outside the proposed operational delta. No painter/input/wait/signal owner
moves, and existing failure propagation remains. UI-01 neither establishes live
native child status nor closes the app/route/PTY qualification gaps.

#### Required bounded findings

| Finding | Actual source and textual counterexample | Smallest correction / acceptance |
| --- | --- | --- |
| **UI01-SOURCE-01: narrow attribution disappears and labels can hide the entire message** | live.rs:66–77 clips the already prefixed tail; :102–106 removes row IDs below40 columns. At width32, rows can show two different host descriptions but a tail contains only TaskId/stream, with no matching IDs in those rows. With TaskId=u64::MAX, the35-character prefix exceeds the30-column bordered-tail interior, so a line such as failed to switch loses every message character. This is useful-information loss introduced by the fixed prefix, not a demand for Ruby geometry. mod.rs:834–845 also omits IDs from final omitted-task descriptions, leaving new ID-bearing log locators without that association when the row was never visible. | Use a consistent, width-aware source association in tail, row and final omitted-task output. Reserve useful outcome/message space; do not drop the only join key at an arbitrary40-column threshold. A compact shared label or explicit small-layout fallback may be chosen, without ambiguous truncated IDs or a product registry. Truly tiny geometry cannot show everything: retain outcome priority, make clipping/omission honest and provide a usable final association. Add source regressions with two tasks at32/39/40 columns, large IDs, no color and omitted rows; distinguish physically impossible tiny layouts from avoidable hiding at usable widths. |
| **UI01-SOURCE-02: arbitrary frame text is used as log-retention proof** | mod.rs:813–815 reconstructs and flattens the whole frame; :869–872 suppresses a final locator when that String contains task ID: path anywhere. For task1 with /logs/a and another task's description or tail containing task 1: /logs/a.more, the prefix matches and task1's final Log locator is omitted even though the only actual log header belongs to task2. TaskId inclusion fixes one shared-path collision but not this false coverage. Flattened cells/another freshly measured frame also are not a record of the exact successful last paint. | Prefer the smallest reliable rule: emit each retained (TaskId,PathBuf) log record once at the existing group-finalization output site, independently of arbitrary frame contents. This may repeat a visible header locator; that bounded useful summary is permitted by the user's semantic presentation policy and replays neither logs nor the whole header. If lead instead requires missing-only suppression, it needs structural exact-identity/full-visibility bookkeeping for the actual retained paint, not substring scanning. Add a prefix-collision/unrelated-tail regression and a clipped/shared-path case. Preserve existing required(stdout)/checked error handling. |
| **UI01-SOURCE-03: control-bearing path labels do not retain a usable identity** | mod.rs:775 uses PathBuf::to_string_lossy for the header; live.rs:141–142 sanitizes and replaces LF/CR with spaces. Final output at mod.rs:870–872 sanitizes but preserves LF/CR. Thus a path containing a LF displays differently in the header and final line, while a CR can overwrite the task prefix on a terminal. ESC sequences are erased, and lossy conversion can collapse distinct native path bytes. Adding TaskId does not make these strings faithful locators. This inherited representation weakness is exposed in the changed locator boundary and is not covered by the new ASCII-only path test. | Use one display-only, single-line escaped path representation for header/final locators, preserving actual stored PathBuf and raw captures. Control characters/backslashes and any non-UTF8 bytes must remain visibly distinguishable, not execute controls or silently disappear; printable Unicode remains useful. No shell execution or new protocol is needed. Add control/LF/CR/tab/backslash, Unicode wide/combining and supported non-UTF8 path source cases, together with shared/clipped associations. Do not change the general child-output Sanitizer or its returned bytes to fix path labels. |

These findings do not claim allocation failure, incorrect native outcome,
corrupted raw capture or a newly observed runtime regression. SOURCE-01 is a
direct new display tradeoff that fails the attribution/no-degradation goal.
SOURCE-02/03 are existing predicate/encoding weaknesses still present in the
specific log-retention boundary this proposal claims to correct. They can be
resolved within the same five-file presentation/doc scope, without reopening
process, terminal ownership or the pending-state interface.

#### Regression quality and remaining qualification

The three added test sources are meaningful: model.rs:445–474 checks interleaved
task/stream partials, a control-only empty result, CR replacement, row cap and
unchanged sanitized returns; live.rs:447–468 checks an80-column no-color
source-to-row failure association; tests.rs:576–615 checks two task IDs sharing
a path and a long clipped locator. The adapted sanitizer test retains its split
UTF-8/OSC/CSI and long-content purpose. None has been parsed or run here.
The present tests omit the specific narrow/large-ID, misleading substring and
path-encoding cases above; their positive assertions do not refute the findings.
Extend those focused source cases in the correction rather than adding a new
test framework or repeating unrelated historical suites.

The capability matrix correctly separates existing renderer construction,
historical local M2-C tests and current unqualified app/route behavior. The
check plan's30 future variants, finite budgets, two progress observations while
a controlled child remains blocked, quiet elapsed observations and subsequent
actual completion/restoration are proposals, not runnable or accepted evidence.
Its app adapter and exact route/source/monitoring ownership remain dependencies.
No new tests enter fixed32. UI-DEP-PENDING and the later owner-separated consumer
successor remain outside this proposal; this audit does not release either.

The preserved technical guide states the implementation's current table
formatting, not a newly reintroduced Ruby-byte acceptance gate. Its added
attribution paragraph must follow the corrected width/path/final-summary behavior.
Source/proof identities stay exact; human wording and frame bytes may differ.

#### Smallest immutable correction boundary for lead disposition

Recommend owner1 prepare only a new sibling live-tui-preparation-v2 if lead
releases it. Keep v1 and all live/staged sources immutable. Correct only the
three findings in the existing five candidate paths, their focused tests and
necessary capability/interface/check/README/change/source-map/proof records.
Retain the six unchanged candidates and inspected context. Freeze an exact
v1-to-v2 diff, current source bindings, inverse/unchanged spans and packet/manifest
so this full audit can be reused with narrow delta readback. Body-proof claims
must explicitly exclude newly corrected width/locator/final-summary expressions.

No events/TaskPending/process/app/timing/plain-format/terminal/dependency/root
change is included. Preserve sanitization return, raw captures, stream roles,
finite tail content bounds, outcomes, single consumer/painter/input ownership,
spool/replay/checked-finish behavior and current source724/O/P1/P2/E. A new
private presentation helper is acceptable only within those files for compact
display/path encoding; no new component, external helper or public interface.
If a correction actually needs another boundary, return that exact dependency
before authoring. Current owner1 permission is not expanded by this recommendation.

Owner0's independent BA-01 preparation is unaffected. Root retains state/portal
and final source disposition. Application, parsing/compiler/checks, real-app PTY,
Gate3/current authorization/final release and all runtime results remain held;
codec UNKNOWN wrapper terminal/monitoring UNMET SAFE HOLD is unchanged. This is
source-proposal conformance, not mandatory final committed-deliverable review.

**Lead disposition and UI-01 v2-only correction release received, 2026-10-19.**
Lead read the complete7865–8013 assessment, accepted UI01-SOURCE-01–03 as
required corrections and withheld v1 source construction. The short
[v2 release](evidence/m2/live-tui-preparation-release-v2/release.md),
lead-supplied SHA256
b67af13acbe060a0709dc6099e9d2db0849bd951fb3c2fe3e4adbb41658b0bfa,
was read in full. This records the disposition by attribution, not a new
source audit or acceptance of a successor that has not been read back.

Owner1 is assigned only a new immutable live-tui-preparation-v2 sibling, within
the same five proposed paths: src/presentation/{mod,model,live,tests}.rs and
docs/terminal-and-output.md. Private display helpers may remain within those
files. SOURCE-01 requires useful width-aware tail/row/final-omission association,
full-ID handling and focused32/39/40-column/large-ID/no-color cases, with honest
tiny-screen limits. SOURCE-03 requires one single-line escaped path representation
for header/final locators, preserving native PathBuf bytes and distinguishing
controls/backslashes/nonUTF8 while keeping printable Unicode useful.

For SOURCE-02 lead selected the smallest rule: emit every retained
(TaskId,PathBuf) locator once at the existing final required(stdout) site,
independent of arbitrary frame text. Repeating a header locator is accepted;
raw-log/header replay and missing-only paint bookkeeping are not released.
Distinct task/native-path associations must not be conflated. Existing checked
output/error ownership remains unchanged.

The correction export must include original-to-v2 and v1-to-v2 diffs, finding
anchors, selected-source bindings and accurate inverse/unchanged/body boundaries,
plus necessary dependent contracts/docs/tests/maps and closed packet/manifest.
Full v1 source assessment will be reused for focused frozen-v2 readback. v1,
six unchanged candidates, context and selected22/live724/O/P1/P2/E remain
immutable. Sanitizer return/raw captures/content bounds/outcomes/timing and
single painter/input/event/spool/replay/ack/park/finish ownership are preserved.
No event/pending/process/app/plain/terminal/dependency/root change is released;
pending implementation and app/route/PTY qualification remain separate gates.

Architect's current and both environment markers matched the bound session;
applicable unchanged guidance was reused. Only this design status was edited,
without source/runtime investigation, repeated identity audit, checks or peer
release. Owner0 BA-01 proceeds independently. Root retains state/portal and final
source disposition; application/compiler/runtime/Gate3/current-authority/final-
release gates, fixed32 and codec UNKNOWN/UNMET SAFE HOLD remain unchanged.
No automatic next operation or lifecycle action follows.

