# Ownership, waits, publication and limits

This is a source proposal. P is this preparation directory, R is the existing
absolute compiler-runner.py in registration/compiler preparation-v3, O is the
fixed future helper-diagnostic-compiler-operation-v2, and S is the canonical
tracking directory. P creates no O files. Actual724 is applied and uncompiled.

```text
owner0 -- tool-owned opaque wait/outer tool handle --> L
L -- one Popen, sole exact-PID WNOHANG raw wait --> U (fresh Luna/low)
U -- existing tool service T, opaque wait/workload tool handle --> B
B -- one Popen, sole exact-PID WNOHANG raw wait --> unchanged R
R -- sole exact-PID WNOHANG wait for each invoked serial stage --> C[1..32]
C -- compiler/libtest-owned internal descendants (not independently reaped here)
```

The source-owned maximum is34 terminal tuples: C1..C32 plus R and U.
More precisely it is the number of invoked C stages plus R plus U; dependency
skips have no tuple. The tool waits for L, B and finite evidence I/O have only
tool-exposed statuses. T denotes an unavailable boundary, not an invented PID.
No full native chain, process-tree wait, survival or descendant closure follows.
A tool handle is observation state; it is neither a transferable Popen nor OS
child ownership. A pidfd identity receipt does not prove that fd stays open.

## L and B: every native path

The exact env leaf branch validates the retained symlink/path/mode/readlink and
separately resolved regular target/hash/mode/size. It neither substitutes an argv
entry nor follows undeclared aliases; target symlinks/changed spellings refuse.
There is no atomic continuity-through-exec or runtime closure claim.

The two files share byte-equal identity, publication, named-binding, preflight,
constructor/wait functions. Their main functions and role-specific HOLD paths
are different. The source reuse map identifies actual anchors and deltas.

1. `preflight` runs with no child constructed. It reads the actual four current
   controls, checks release booleans/hashes, every P manifest/dependency entry,
   the unchanged plan/environment, the exact explicit application projection,
   and full equality of both reference-built launch-binding maps. It reads every
   named regular file/symlink/absence. It does not repair, resolve dependencies,
   enter Nix or update an expected hash. A failure enters role HOLD. An O missing
   before shell redirection can instead fail before L/B exists; no role marker
   or constructor is then inferred. Parent evidence I/O also never creates O.
2. Each role checks its fixed one-shot markers. Existing parent attribution/read
   files and outer raw redirections are permitted. L creates only utility/ and
   watcher-reads/, then writes current auth+LF+brief and opens its request input
   and CLI JSONL output. B opens only runner stdout/stderr. Every opened stream
   is immediately held in OPEN_STREAMS. Partial openings remain retained if a
   later opening fails. No retry/overwrite/unlink/recovery directory is made.
3. `own_one` observes SIGCHLD before construction. Nondefault refuses without
   changing it; later disposition changes remain unqualified. It sets the
   possible-constructor flag immediately before Popen. A returned object goes
   into STRONG_HANDLES before identity, pidfd or receipt operations. No Popen
   context manager, wait/poll/communicate, destructor call, monkeypatch or private
   method is used. Actual constructor exceptions have no returned handle and
   stay UNKNOWN/HOLD, including startup paths that may internally reap. The flag
   alone is not kernel dispatch proof or a known-unstarted assertion.
4. Exact child and owner proc stat/starttime are read only for that returned
   direct child and self; pidfd_open/fstat follows. Any failure retains the
   returned Popen and available resources in HOLD. There is no process search,
   fallback identity, guessed pidfd or alternate waiter. These fields are only
   produced in the future actual start record, with role source/release hashes,
   argv/cwd and explicit compiler or nondumped agent-transport environment.
5. The only native wait is os.waitpid(child.pid, os.WNOHANG). `(0,0)` is pending,
   recorded in owned memory with the last actual tuple, then a250ms source
   sleep; it is never native0. A wait exception, ECHILD or unexpected tuple enters
   permanent HOLD, no next wait. No cached tuple is invented from returncode,
   /proc absence, time, status files or a tool result.
6. On exact returned PID the first action is terminal-cache assignment. The
   syscall-to-assignment asynchronous window remains explicit. The tuple is
   then checked exited/signaled; an unexpected cached nonterminal goes to HOLD
   without another wait. Decode and public returncode housekeeping follow genuine
   cached proof. The raw terminal receipt is published before interpretation or
   closing local output streams. Decode/publication/finalizer failure retains the
   cache and resources; it is not grounds for another wait.
7. Output flush/fsync/close after that direct wait is a local file-extent action,
   not producer EOF or descendant/sink closure. A finalizer error goes through
   the outer exception-to-HOLD path with original error/cache retained. Stdin
   and pidfd references are retained through the owner's lifetime; no explicit
   disposal/cleanup is added. Ordinary Python/default death/final-return windows
   cannot be made safe by this source construction.
8. B checks the existing R result only after publishing its actual R tuple.
   R0+PASSED or R1+FAILED with32 stage entries is a finite report; native1 can be
   an ordinary compiler/predicate failure, with unchanged dependency skips.
   Missing/malformed/inconsistent results or signals cause HOLD. B never assembles
   compiler commands, imports the reader or recomputes acceptance predicates.
9. L first publishes the actual U tuple, including native nonzero separately.
   It then takes exactly one4096byte/path snapshot of the fixed8 independent
   completion/HOLD/attribution locators. Complete small JSON may be parsed;
   truncated or raw JSONL bytes remain labelled raw, with chunk hashes distinct
   from whole-file identity. Snapshot read/close failures are retained. Missing
   required records, signals, read uncertainty, actual HOLD or watcher gaps enter
   L HOLD. Otherwise its finite report binds bounded B/watcher reports and the
   snapshot; it never certifies compiler predicates from CLI0. Later lead full
   evidence readback remains necessary. There is no live forwarder or recurring
   L fallback poll.
10. Both main entrypoints catch BaseException into nonreturning role HOLD. Only
    an ordinary completed main returns its actual decoded status to sys.exit.
    No automatic rerun, signal, cleanup or finalizer recovery follows. Final
    asynchronous/default-signal death still may prevent a receipt or retention.

## Role HOLD and sink accounting

For L the order is create-new launch-OWNER-HOLD.json, independent fd2 marker,
then append launch-emergency.jsonl. For B it is create-new outer-OWNER-HOLD.json,
independent fd2 marker, then append batch-emergency.jsonl. Neither writes R's
marker. Existing-marker conflict and partial files remain intact.

Owned HOLD_STATES retains the original exception object, context, handles/cache,
preceding publications, snapshot failures and each sink attempt. Each file sink
retains path/fd/phase/expected and returned counts, write/flush/fsync/close errors,
partial/failed/unknown/completed outcome and observed closed flag. A failing sink
continues to the next sink if control returns. os.write(fd2) is checked against
the bounded marker length; short is partial/failed, never success. Markers precede
full details. Emergency serializes available prior outcomes and original error;
its own final outcome remains only in memory, with no recursive rewrite/retry.
Normal publication retains both original body and close errors before raising
the original. It cannot guarantee successful error serialization or receipt I/O.

After these attempts the owner retains context indefinitely, with no new wait,
signal, stage advance or HOLD release. Sleep interruptions in that retained loop
do not discard context. Allocation/repr/encoding failures, blocked I/O, all-sink
failure, default/inherited death, lost owner and asynchronous windows remain
limits. No publication, prompt delivery, acknowledgement or survival guarantee
is claimed. Source-owned fd/Popen retention is only actual when those resources
were successfully obtained.

## Tool choreography, finite I/O and attribution

`watcher-calls.js.txt` is one closed program with two role entries; exactly one
is used per caller. Startup is a fixed finite list of actual native identity,
guidance and current-authority reads. Large application/launch-binding objects
are fully checked by L/B, rather than called checked from a truncated tool cat.
The canonical tracking cwd is used for every tool call. Hidden workdir proof
remains unavailable; native pwd proves only observed shell cwd.

The same functions.exec cell constructs and submits one immutable workload
request250, awaits its actual first result/error, stores the actual objects and
any exposed workload handle, then passes those exact objects via shellquoted
JSON to finite first I/O. No intervening workload wait or sleep. All32 utility
batches or both parent batches follow before the first workload wait. Finite
I/O handles are separately retained, including unknown handles on failed calls.
Every returned available output chunk is retained before summary parsing. A
finite command failure never becomes workload native failure or retry authority.
Subsequent workload wait requests are1000ms then all owned paths are visited.
The full request/yield/workdir/first handle independent native proof is unavailable.
Every such receipt is WATCHER-ATTRIBUTED, crossbound to native-exposed commands,
output/status and call/read/wait chronology. It is not authenticated by itself.

The only helper modes are first, batch and hold, with role parent or utility.
It has no subprocess, native wait, signal, process inspection, recursion or
arbitrary user-selected path. It writes only fixed attribution/coverage/final/
HOLD files or monotone numbered records. First mode writes actual submitted and
returned available objects create-new, then visits its first fixed batch. Batch
mode requires its immediate predecessor and fair literal batch ordinal. HOLD
mode attempts only the role marker and checked fd2; finite helper exit is not
permanent workload custody. Caller remains responsible for available actual
objects/handles. File writes retain error/count/flush/fsync/close accounting;
ordinary failure attempts checked stderr and returns nonzero, without overwrite.
Memory disappears on finite helper death/exit; receipts do not invent its retention.

Reads use fixed O-relative dirfds and no-follow regular nonblocking opens, never
FIFO/device/fixture-link traversal. Each visit records identity/type/sample size,
4096 cap/start/end/bytes/hash/base64, overlap, times, missing/read error and
suffix. Replacement/regression/disappearance after observation blocks further
reads of that path; its unread portion remains a gap. Terminal draining freezes
one finite size sample. Completed extents, including sampled absence, are not
resampled. The first terminal metadata visit binds identity/type/S/time. Earlier
chunks retain their actual source identity/offset/time/numbered-record provenance;
they are not promoted to atomic terminal bytes. Predecessor hashes come from the
actual prior helper summary; needed chunk receipts and exact recorded bytes are
checked through the closed owned numbered sequence, not recursive discovery.
Observed same-file T>S records[S,T) outside-sample/unread with time; unknown later
tail has no invented end. Growth/mtime alone does not mean prefix mutation,
recorder attribution or a HOLD, including for self-generated coverage/CLI logs.
Positive short reads leave a remainder; zero before S escalates without a loop.
Replacement/regression/disappearance/changed evidence overlap/missing chunks or
unavailable sampled ranges remain HOLD. Timed optional absence is not an empty
file or required native/structured/custody proof. JSONL boundary cuts retain bytes
without invented complete records or producer-corruption claims. All actually
observed HOLD/errors, even outside the sample, still escalate.
Blocked paths are retained as gaps in final available-remainder records, never
silently cured or endlessly retried. No producer EOF/no-later-write/stable-prefix/final source hash/total-sink
closure is inferred. Same-identity unobserved mutations remain a limit.
Actual post-sample coverage/CLI publications retain count/offset/outcome evidence
without a self-inclusive hash/resample. Live nonterminal sweeps continue. Numbered read records are not recursively monitored.

At most8 paths per command,4096bytes/path visit and16384bytes/summary. Exact full
chunks are in numbered records; the256-character summary previews and overlap
hash do not prove complete inspection. Missing/split/uninspected prefixes and
read truncation stay explicit. Retain live/terminal/uncertain separately; a
workload tool handle does not prove semantic/compiler liveness. A first terminal
result has zero evidenced live opportunity. Sampled monitoring proves neither
every transition, all stderr inspection, latency nor absence of transient HOLD.

## Early exit and parent responsibility

U alerts through its existing output and independent watcher-OWNERSHIP-HOLD.json;
only the parent observes that marker via its disjoint12 paths. Parent reads no
R/B paths while U is active. L's own HOLD is visible on the same parent boundary.
The parent retains the outer tool response/handle, not U/B/R Popen custody.

If L's tool terminates without finite L completion, the parent makes only its
one bounded owned12-path terminal sweep and independent parent marker+checked
stderr. It retains UNKNOWN/UNMET and available observations. It does not take
61535 or any other historical/thread-local handle, acquire a native wait, search
PIDs, create another utility, signal, replay or perform recurring fallback reads.
If L is parked in HOLD its outer handle stays with the parent; no terminal or
inner stop is inferred. If tools/sinks disappear, missing publication and custody
remain unknown, including the possibility no surviving actor can publish.

External U/parent HOLD is not consumed by unchanged R. Already released32 may
continue after monitor loss. Claim only UNKNOWN/UNMET/no next operation or replay;
never paused/stopped/closed/survival/prompt delivery. R's own local HOLD still
prevents its next stages. A stronger requirement needs a separately designed
and released boundary and is not implemented here. Historical codec UNKNOWN
wrapper terminal/monitoring UNMET SAFE HOLD remains uncured, unpolled and immutable.


## V2 focused source corrections

G3-SOURCE-01: IO.inspect_captured consumes complete current captured data and
retained4096byte overlap, on exactly runner.stderr.raw/R, batch.stderr.raw/B and
launcher.stderr.raw/L. The full UTF8 owner marker maximum is below4096bytes.
Only actual LF-boundary OWNER-HOLD reason/stage/exact-root forms extending into
the current chunk are recorded. Absolute ranges, source identity and current/
prior chunk references feed the existing alert. No global substring scan treats
quoted brief/CLI log text as a new transition. On declared structured alert paths,
only complete JSON fields establish structured state; nonempty partial/emergency
presence remains escalation uncertainty, with cut bytes preserved. Previews are
bounded summaries; full marker inspection is performed independently of them.
No claim covers future tails, every transition or native authentication.

G3-SOURCE-02: IO.retained_value uses only complete retained sampled chunks and
existing provenance, with no producer restat. IO.terminal_evidence separates
PENDING_CAPTURE, FINITE_B_R_REPORTS_AVAILABLE / FINITE_L_REPORT_AVAILABLE and
UNKNOWN_REQUIRED_EVIDENCE from sample byte completion. Required absence or
malformed/unknown owner/raw/attribution/completion evidence feeds JS.alert even
when every optional absence satisfies its timed inventory obligation. R1/FAILED
is ordinary if actual B/R records, native/reference/source consistency and genuine
recorded stage states support it. Per-command predicates and independent native
authentication are not recomputed. Actual skips classify optional unstarted stage
paths. Parent validates complete L capture and nested actual U/B disposition;
L's single snapshot checks its compact observed U/B facts and full small B body,
retaining bounded large raw/R references for lead rather than imposing4096 on
all receipts. An incomplete required record is unknown, not producer-corruption
proof; no late-tail chase or self-final requirement is added.

G3-SOURCE-03: JS.holdInterpretation consumes actual combined raw output and tool
status. It does not parse the entire stderr+JSON body as one JSON value. Only a
complete supported outcome line with exact role marker/outcome fields permits
per-sink reporting. Truncation, missing boundary, ambiguity or noninterpretable
text stays raw-available/interpretation-unknown, not automatically a sink failure.
Independent stderr is still attempted. Status2 and parsed outcomes do not prove
permanent custody; helper/tool error paths retain their distinct uncertainty.

B's entire source is prefix-only rebased. L/B native preflight/alias/own_one/HOLD,
error and finalizer bodies are unchanged; only L's post-snapshot summary consumer
is adapted. All four native ownership boundaries and their limits remain those
of v1. G04 external HOLD cannot stop unchanged R, all ten execution facts remain
unqualified, and no codec recovery is inferred.


## P3 root, entry and baseline disposition

P2 protocol construction and its accepted full audits are reused unchanged. All four sources differ only by the three active root literals and the one JS identity command. R3 is the frozen thirteen-file preparation; actual successor724 is UI5+BA10 (15/709), applied but uncompiled and untested. Every R3 member used here is bound as an actual file dependency. Old R2 schema/artifact/gap/selector/passive files remain immutable authorities at their actual paths. Old O1 is consumed staging plus pre-dispatch HOLD history, never an O2 observation or authority. The fixed dev-session regular target is called with sole arg current, with unchanged non-login/cwd/request250/terminal0/exact-slug gates; it has not been executed as a changed startup test. Required current baseline/entry/source text reads in closed-startup precede program use and preserve full-read/truncation refusal. No native wait, constructor, finalizer, HOLD, finite sample, inspection, required-evidence or compound-output body is reopened. Future source/current/readback and ONE execution releases remain separate. Source-owned max34 and opaque tool waits/external-HOLD continuation limits remain.
