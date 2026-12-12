#### Diagnostic driver v1: full source-conformance findings

**Lead accepted DD-SOURCE-01–04 and inert row1 as required corrections;
v1 source construction remains unaccepted.** This assessment reads the full current eight functional files
(cases, four Python files and three literal stubs), README/interfaces,
source map, wait/HOLD audit, receipt schema, runtime/source bindings,
comparison authorities, inert26 plan, six-case proposal and registration needs.
It reuses lead's49/dependent/189/prose audit and the completed fixture-v2 audit;
actual fixture receipt/site/bridge code and retained original scenario/capture
fields were consulted where needed. No candidate parsing/import, schema check,
input/wire generation, tool/closure investigation, format/build/test, runtime
inspection, hash audit repetition or source mutation was performed. This is
source proposal conformance, not mandatory final committed-deliverable review.

Current functional identities include driver `c783cd20...`, HTTP
`b8119a6a...`, comparator `f3b5089e...`, input builder `e2bb7acf...` and cases
`d1a2176b...`. Anchors below are in the frozen
`helper-diagnostic-driver-preparation-v1/` package. These are concrete
source paths, not claims that any fault or ordinary invocation has run.

| Finding | Actual source path and consequence | Smallest correction boundary |
| --- | --- | --- |
| **DD-SOURCE-01: cancellation is missed after the last active check** | `driver.py:407` is the final `inspect_active` call in a case. Receipt parsing, HTTP closure/join, input identities, inventory and capture at408–440 do not observe CANCEL. Main checks it only at the next case's entry516; after the sixth case,524–530 writes operation-complete and returns0 without another check. A flag already set during that final capture can therefore bypass the promised cancellation HOLD. | In driver only, observe the retained cancellation flag at explicit post-capture/final-completion boundaries inside the existing caught/HOLD paths, including before completion publication and before normal return. Never clear it or add handlers/signals. Preserve any already-written capture/completion bytes and make HOLD authoritative. Describe the final asynchronous check-to-return window honestly; no new atomic-cancellation guarantee or fault execution. |
| **DD-SOURCE-02: closing the server can downgrade incomplete serving to an ordinary comparison failure** | `http_fixture.py:109–115` suppresses a receive/send/settimeout error when stop/driver_closing match. `close_after_proof:135–147` can create that condition by shutting down an active connection. `driver.py:415–419` checks aggregate errors and socket/thread closure, but does not require each accepted event's complete header/send/socket proof or reject its recorded error. It may mark capture_complete/custody_complete even when an event remains incomplete; `compare.py:89–90` only later appends a mismatch. That contradicts source-plan row23's mandatory server-uncertainty HOLD. | Keep normal listener shutdown distinct from accepted-connection evidence. Every accepted event must retain any error/driver-induced closure and prove complete request recording, actual full response send and checked socket close before normal capture. Incomplete/error events must reach the existing parent HOLD, even if join and close succeed; do not let the expected-close classification erase this distinction. Fully recorded wrong-Host or extra-request cases may remain finite comparison failures. Correct HTTP/driver gates and comparator completeness classification together, without a new thread, signal, request, retry or fixture seam. |
| **DD-SOURCE-03: comparator does not bind each native result to its actual saved owner/spawn/wait records** | `compare.py:41–53` checks requestedPID=returnedPID and status decoding only. At198–202, the outer wait's spawn object is compared with operation-start, but its requested/returned PID is not tied to spawn.pid. At234 it accepts capture.fixture_native without reading that case's raw-wait.json or spawn.json. Swapping another case's native1 tuple, or using unrelated requested/returned PIDs alongside the expected spawn object, can pass these checks. All six intended fixture statuses are1, so status equality cannot supply case identity. | Read and crossbind existing records only: outer requested/returned PID to its spawn PID and operation-start parent; each capture native object to its exact raw-wait.json, requested/returned PID to spawn.json identity.pid, spawn/parent/starttime/pidfd/owner to those saved identities and the operation parent. Require the declared method/flags/terminal form at the correct layer. Refuse missing/mismatched proof before a complete comparison verdict. No new native wait, live metadata read, invented nested PID or stronger-than-recorded provenance. |
| **DD-SOURCE-04: HOLD text claims resources that constructor/pidfd failure paths may not possess** | `driver.py:124–137` always emits `Strong handle/pidfd/raw/server/context retained`, including constructor-unknown and missing-pidfd/pre-spawn paths. Constructor error is retained only at387 as context.constructor_error, while the durable context does not include it; the fixed custody text conflicts with null/unknown fields and the accepted no-handle-invention boundary. | Make the existing HOLD receipt describe only available resources and explicit unavailable/unknown ones, with a bounded textual representation of the retained constructor error when present. Keep the minimal marker/publication-before-detail order, strong references actually available, partial sinks and permanent HOLD. Update audit/schema/interface wording to match; do not recover or manufacture a child handle/pidfd. |

For DD-SOURCE-02, a successful thread join proves thread completion, not a
complete HTTP exchange. The existing snapshot correctly records join-attempted,
join-returned and actual not-alive separately; retain those fields. A wrong
Host or a second fully served request differs from a socket/request/send with
missing proof: the former can produce a complete failed comparison, while the
latter must not take a complete-capture path. No request outcome may be inferred
from planned `{bad` bytes or fixture exit alone. Acceptance of corrected source
will still leave actual URL/Host/nonzero resolved-port/wire behavior unrun.

For DD-SOURCE-03, these are crossbindings between already proposed files, not
authentication of arbitrary JSON or a new process framework. The actual owner
still supplies the raw wait; the comparator does not perform or synthesize it.
The raw tuple, spawn identity, Popen housekeeping and internal Rust ExitStatus
remain distinct. Add the exact existing-file relationships to the schema/
interfaces and comparison source map so a receipt-shaped native1 from another
case cannot silently become this case's frame.

**Conforming portions and retained limits.** There is one explicit consuming
wait at `driver.py:96`, exact retained PID/WNOHANG only. `(0,0)` stays pending;
the actual terminal tuple is cached at108 before status decoding, returncode
housekeeping or receipt I/O. Ordinary and permanent-HOLD callers share that
owner/cache. ECHILD/mismatch/other exception without cached terminal proof
sets lost and forbids retry; post-kernel-reap/pre-cache loss remains unknown.
The caught constructor path retains uncertainty without inventing a handle;
returned handles are stored before identity/pidfd/receipt work. Popen wait,
poll, communicate/private wait helpers, wildcard waits, reapers, tracers and
termination signals are absent. Preexisting-child/SIGCHLD checks are present,
with inherited native flags/startup behavior still unqualified.

Missing/partial common receipt, pending/mismatched command pairs, missing pidfd,
unexpected direct child, fixture marker, deadline and detected cancellation
enter permanent parent HOLD. Minimal operation/case markers and independent
stderr precede full context serialization; ordinary write/sync errors retain
partial handles and do not intentionally skip later sinks. Same-owner progress
in HOLD cannot clear it; lost proof prevents further waits. Direct fixture reap
does not resolve missing nested proof. Allocation/uncaught asynchronous loss,
blocked I/O, total sinks, actual constructor internals and arbitrary late
descendants remain limits, not qualifications. DD-SOURCE-01/02/04 narrow the
specific source inconsistencies without changing these ownership rules.

Cases and input builder reproduce the six retained scenarios: correct carrier
flags and literal exit selection; node1 corrupt/current versus missing-current;
node9/node7/nixos3 publication inputs; no-follow profile-link timestamp
1700000000; original metadata/config field values and order; old relative
links/sentinels; entropy absent for early failures and exactly ab/cd/ef for
publication; exact no-LF cmdline for KEXEC-03. Inputs are prepared from source
descriptors, never original result maps/diagnostics. The three stub sources
contain only pinned absolute Bash shebang plus literal exit0/3/9. No logger,
self-PID, nested PID or per-child kernel raw-wait claim is introduced.

The fixture input interface remains unchanged: four private bridges use the
accepted common bodies; kexec's borrowed stdin locks at run argument4 after
runtime and before client argument7. Builder prepare/entropy/publish/install
and status calls remain at their accepted sites. The source map accounts for
all16 physical sites/12 variants. Comparator preserves the exact emitted
sequences: carrier2/4, early builder2/2, publish9 and kexec2 events; system
projection waits for matched status, while all actual events/statuses remain
available separately. Original ln false-return and carrier mock status source
facts are not promoted into original native fields.

Logical files projection explicitly follows top HTTP/TFTP aliases within the
owned root, retains nested symlink text, keeps both top links and does not
deduplicate inode/path aliases. Whole four-field equality retains all52+6+6
original map entries and catches extra/missing projected entries; full JSON/
menu strings stay text, not semantic JSON comparisons. Physical input/effect
inventories are separate from that original scope. Strict byte/text conversion
and root-only binding are retained. Complete stderr uses only the five named
HELPER-DIAG-01 rows and the single KEXEC-03 bad-object row. Whole stdout/native
exit/signal use the original fields, with raw exception/startup provenance
retained outside the candidate projection. No expectation promotion, cleanup,
traceback filter or partial-six verdict was added.

The sixth-case server keeps the original bind-at0 socket and passes its actual
nonzero loopback address. It emits only the fixed status200/Content-Length4/
Connection:close/CRLF/`{bad` input, retaining actual per-send counts and raw
requests. Comparator checks literal logical URL, raw Host without port and
listener/local/peer endpoints. Complete wrong/extra data remains visible.
The DD-SOURCE-02 completeness gap must be closed before this can be accepted
as the full source construction.

The two local Python support modules load by exact package-local bound file
paths, with no sys.path fallback; comparator is not imported by the driver.
The symmetric resolved Python executable comparison and `-I -B` requirements
are present. Runtime bindings cite the already accepted C/Python/Bash source,
build settings and patches without claiming a selected complete closure.
Global sitecustomize/.pth/Nix inputs, extensions, Bash NSS startup and actual
Rust client behavior remain qualification gaps. Artifact receipt refusal and
the owner0-only Cargo/remote declaration boundary are maintained. No compiler,
visibility/path, fmt/Clippy or artifact readiness is inferred from source.

**Finite plan counts checked by reading the numbered rows.** The26 rows sum
to26 proposed parent invocations and19 Popen attempts:16 inert fixtures plus
three direct literal stubs. HTTP threads appear only in20–23, totaling4.
Rows6,9–16,23–25 are exactly12 NOT RUNNABLE permanent-HOLD/lost-proof cases;
the other14 are finite proposals with no exact inert worker/source/startup/
release. Constructor row9 retains actual spawn count UNKNOWN. Nominal six-case
operation is one driver + six fixtures + four source-route stubs + one separate
comparator =12 process invocations, plus one HTTP thread; no watcher/outer
process is silently counted as a semantic child. None of these counts grants
execution or expands the earlier INERT11 result.

One small plan correction belongs in the same export: inert row1 describes an
entire unstarted tail after a changed descriptor preflight refusal, but actual
driver481–483 validation (or earlier manifest rejection) precedes output/case
creation489–510. Label the six unstarted cases there as planned inventory with
no created per-case records, or specify an already authorized outer record;
do not claim driver-written tail evidence that cannot exist. This does not add
an invocation or permit moving preflight behind side effects. DD-SOURCE-01/02
can be mapped to the existing cancellation/HTTP source obligations without
claiming these exact timing windows were tested; any newly proposed fault
would need its own count/source disposition. Keep all26/19/4 counts unchanged
for this correction boundary.

**Lead-released source-only correction export:** owner1's new immutable
`helper-diagnostic-driver-preparation-v2/`, preserving v1. Limit operational
deltas to `driver.py`, `http_fixture.py` and `compare.py` for DD-SOURCE-01–04;
update only dependent schema/interfaces/wait audit/projection/source map,
inert row1/qualification-limit wording, source diff/identity/equality ledgers,
README if its technical claims need adjustment, and packet/manifest bindings.
Cases/input builder/stubs, fixture729224b9, original73b394d0, live source,
runtime selections, all counts and owner0 integration boundary stay unchanged.
Lead released only this excluded v2 authoring boundary. Retain the explicit
final asynchronous cancellation window; no new handler, signal, wait, thread,
identity logger or stronger proof is authorized. The 26 parent invocations,
19 Popen attempts, four HTTP threads and 12 NOT RUNNABLE rows remain unchanged.
Require an exact v1-v2 operational delta and preservation proof for a narrow
frozen readback against this full audit; no automatic repeat of broad hash/closure
audits, parsing/checks or fault runs. Owner1 keeps v1 immutable; owner0 remains
held pending narrow v2 conformance. Source application, shared registration,
compiler checks, inert qualification and operation remain separately gated.
Codec monitoring UNMET/wrapper terminal UNKNOWN SAFE HOLD is unaffected; no
recovery or new operation is proposed. This status reconciliation performs no
additional source or runtime investigation.

