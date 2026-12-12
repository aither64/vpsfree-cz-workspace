# Finite helper observation preparation v3

This immutable source proposal carries v2 O1–O5/WAIT-PROVENANCE-01 and makes
only the two lead-released C1/C2 corrections before inert release. It is based on compiler-v2's 714-file source manifest
`e0a68b2aa357ee3ad508bffe7b94e25934e24dbc9f8113e15acd26f8a3b393c1`.
The candidate and inert sources have not been imported, parsed as Python,
linted, tested or executed. No wires, compression inputs or observations were
generated. The executed preparation work consists of text authoring, copying,
JSON metadata, static hashing and ELF metadata inspection. V1/v2, live714, original
captures, probe, adapter, inputs and expectations remain unchanged.

`driver.diff` and `v1-v2.diff` retain the historical compiler-base/v2 and v1/v2
source lineage unchanged. The semantic driver is byte-identical in v2 and v3.
`v2-v3.diff` contains only the two inert source corrections.
`untouched-body-proofs.json` records exact full-file translation and retained
raw-wait/cache/finalizer/conditional-completion bodies. `C1-C2-mapping.json`
describes the two source windows. No whole source audit or runtime suite was
rerun. `correction-mapping.json` maps O1–O5 and WAIT to their source boundaries.
`wait-consumer-audit.json` inventories every consuming wait, terminal cache,
strong-handle lifetime, constructor and exception/finalizer path. These are
source readbacks, not Python syntax or native containment results.
`driver-tail.py.txt`, `raw-wait-region.txt` and `O1-O5-mapping-draft.json` retain
historical authoring stages; none is an execution dependency or current policy.
The copied `author-metadata.py` is also historical v2 authoring support;
`author-v3-metadata.py` authors only the new static metadata.

## Two bounded corrections and unqualified windows

C1 installs the driver's flag-only INT/TERM handlers immediately after the inert
worker imports it. Any prior launcher CANCEL is carried only into an unset
driver flag; an existing non-null destination is never cleared. Later setup,
binding reads and unchanged driver pre-spawn checks retain cancellation.

C2 factors the inert grandchild parent's minimal HOLD publication from its
permanent pause. It attempts the owned HOLD file and independently stderr
before the same blocking error-final raw wait. Failed file output or error
annotation cannot suppress the stderr attempt. The same wait owner, terminal
cache, lost-proof guards, finalizer and permanent custody remain.

Both precise windows are **UNQUALIFIED by the existing eleven runtime cases**:
worker import/setup cancellation handoff, and grandchild pre-blocking HOLD-file/
annotation failure with fallback publication. No additional fault, signal or
coverage is proposed or inferred. Total sink failure and uninterruptible host
I/O remain limits. This is a source correction, not containment acceptance.

## Inputs and artifacts

The unchanged `cases()` function and `case-inventory.json` retain the exact
ordered seven JSON pairs and 21 codec variants for index followed by the same
21 for body. The separately frozen proposals request 14 and 84 subprocesses.
Request counts are observations because libraries may retry. No parser/codec
expectation or diagnostic policy is promoted by a raw observation.

At a later released operation, every wire, complete HTTP response frame, input
record, case receipt and both unstarted raw streams/attempts is persisted before
the first child. Each response buffer must match its recorded SHA/size before
each paired side; wire/response/input identities must also match. All generated
identities are retained and checked after the operation without regeneration.

`bindings.json` selects the actual compiler-v2 library-test compiler event,
`target.kind=["lib"]`, `profile.test=true`, for
`confctl-36b63c12529d6f49`. The executable hash/mode/size, actual rustc command,
15 explicit linked artifacts and 215 declared ELF dependencies are retained.
No glob, product/watchdog binary or rebuild substitutes for missing artifacts.
Body mode remains a response-body adapter at `/machines.json`, not an image
or tempfile/kexec path. The existing exact ignored selector is unchanged.

Ruby 3.4.9, locked JSON 2.21.2, Net::HTTP 0.6.0, Python 3.13.15 and Python/zlib
source/metadata identities remain bound. The unchanged Ruby probe checks the
three Ruby versions during a later operation. Children receive a new explicit
nonsecret C/UTC environment, exact gem/library paths and owned HOME/tmp/work.
No inherited proxy, startup injection or loader overrides are copied. Isolated
Python argv explicitly includes both `-I` and `-B`; the inert executable shebang
uses the equivalent single Linux shebang argument `-IB`. Isolated mode ignores
PYTHON environment variables, so the packet does not rely on
`PYTHONDONTWRITEBYTECODE` to prevent writes into frozen source.

## Ownership and wait provenance

One directly owned probe/libtest child and one loopback listener/thread run at a
time. The scheduled listener and actual URL attribute each side. A fresh bind0
listener may reuse a numeric port; there is no retry or port normalization.
This attribution does not establish peer process identity. Five-second socket
and 64 KiB request bounds remain. Request storage/bounds/receipt errors remain
infrastructure failures even when the driver is stopping. Only recognized
socket-stage errors on its actually closing socket are expected driver closure.
All sockets are checked closed and each thread receives a checked six-second
join. Unresolved socket/thread ownership enters permanent HOLD.

Each direct parent retains a strong Popen handle solely for spawning and
housekeeping. The driver, launcher and inert grandchild parent each own their
one exact positive-PID `os.waitpid` consumer. WNOHANG `(0,0)` is pending only.
Any exception after a possible kernel reap but before tuple/proof retention,
including allocation, handler or cache failure, stays unknown in HOLD without
another consuming wait. A matching exited/signalled tuple is cached once in memory, including requested
and returned PID, flags/status, owner/spawn/starttime/pidfd, phase and times,
before receipt I/O. Public returncode is set only from that tuple for destructor
bookkeeping; it is never evidence. There are no Popen wait/poll/communicate,
context, signalling, private helpers, wildcard waits or competing consumers.
Receipt failure retains the in-memory proof and infrastructure error; it never
causes another consuming wait.

After a 30-second deadline/cancellation/infrastructure failure the driver can
send at most one direct-child pidfd TERM and wait up to three seconds, then one
pidfd KILL and wait up to three seconds. Missing pin while unreaped or missing
final result enters HOLD before a single final blocking raw wait. Real terminal
proof after a failed pin permits terminal infrastructure failure; pidfd readiness,
/proc disappearance and Popen returncode cannot supply that proof. A direct
wait resolves only direct custody. An unexpected descendant keeps HOLD after
the direct raw wait; no descendant/group/numeric signal or guardian is added.

ECHILD/ChildProcessError without cached proof, other wait errors, mismatched PID
or nonterminal status cause immediate permanent lost-proof HOLD/native unknown.
There is no retry, subsequent signal, blocking-wait fallback, cleanup fallthrough
or next case. EINTR resumes only the same owned wait and retains cancellation
flags. Every spawning layer records/rejects unexpected initial SIGCHLD
handlers; getsignal is not proof of all native signal flags. Pinned CPython C
wait/spawn/signal source qualification is accepted separately; runtime remains
open.

Known pre-call injected EAGAIN is proven no-spawn. An actual Popen constructor
exception is different: spawn/outcome are unknown, no returned handle/raw wait
proof exists, and enclosing raw/server/runner custody remains in permanent
HOLD. No partial Popen internals or wildcard reaper is used. The eleven faults
do not qualify real constructor failure behavior.

## Independently readable HOLD and emergency paths

The semantic operation writes `<operation>/OWNER-HOLD.json`, then its attempt
receipt and emergency JSONL/stderr, before optional stream fingerprints. Those
fingerprints read only a captured prefix of at most 1 MiB; they never read a live
stream to EOF or claim a completed hash. HOLD records operation/case/side,
known driver/direct/nested identities, pidfd, unknown native status, custody,
last wait/signal and escalation reason. A direct wait resolution is distinct
from unresolved nested or server custody.

The inert launcher writes `<fault-root>/LAUNCHER-OWNER-HOLD.json`, with fallback
`launcher-emergency.jsonl` and stderr. The grandchild parent writes
`INERT-PARENT-OWNER-HOLD.json` and stderr. Their Popen handles, raw files,
pidfds and in-memory proofs remain in scope. Launcher flag-only INT/TERM
handlers are installed before spawn; a worker exit alone cannot end launcher
custody when inner wait/closure proof is absent or unexpected.

A later fresh Luna/low watcher must monitor all these paths and emergency
streams, promptly report root/case/side/identities/custody/last wait/signal/reason
to lead, and retain the runner and operation. No silence/monitor timeout,
repeated kill/check, automatic next command or disposal resolves HOLD. Expected
inert HOLD entry/release is evaluated only by the exact proposal assertions;
unexpected HOLD stops the remaining commands. Total storage/reporting failure
can prevent durable evidence and remains a stated limit.

## Eleven proposed inert faults and conditional completion

The original ten IDs/meanings remain, with only the accepted eleventh
`wait-echild-lost-proof`. Each asserts the reached cause, raw bytes, actual raw
wait/status, expected signals, checked joins where claimed, sealed original
where relevant and unstarted later files. Setup or unrelated infrastructure
failure cannot pass as the intended fault. Nominal totals are eleven externally
invoked launchers, eleven directly owned workers and twelve inert child
processes including the one grandchild; actual receipts govern. No Ruby,
libtest, product helper or semantic observation is executed by these faults.

The eleventh fault's designated waiter obtains one genuine child exit7 tuple,
retains it fault-only, and deliberately withholds it from semantic state while
injecting labelled ECHILD. It is injected result loss/control flow, not a real
kernel ECHILD. The semantic driver remains held with unknown native result and
no further wait/signal/attempt. Genuine fault-only proof may provide Popen
bookkeeping, never semantic recovery.

There are two separate, conditionally accepted completion constructions:
`unexpected-descendant` requires cross-bound actual direct-child and grandchild
native0 waits and release order; `wait-echild-lost-proof` requires cross-bound
fault-only actual7, no nested child and unchanged permanent post-wait HOLD.
Both require operation/case/side, worker spawn/pidfd, parent, PID/starttime and
raw wait identity agreement. Missing proof keeps launcher HOLD and forbids a
kill. Only after independently retaining that proof and the still-nonterminal
HOLD may the launcher send ONE pidfd KILL to its own held direct driver, then
obtain its own actual raw SIGKILL wait. This is forced inert-driver completion;
server join/finalization are UNPROVEN for both cases. It is never a semantic
recovery policy. Other fault rows require checked socket/thread joins.

## Remaining gates

This packet authorizes no operation. Lead/architect must read the frozen source,
schema, audit and proposals before exact inert execution is considered. Its
actual accepted results must precede independently released JSON and codec
operations, each with a fresh watcher and no automatic retry/second family.
All 49 semantic pairs remain unobserved. Partial decoded prefixes, raw
backtraces/helper stderr, request/wire/framing, parser coordinates/trailing bytes,
native status and adapter success:false remain separate evidence layers.
No helper/native parity, no-kexec, cleanup or policy conclusion follows here.

Periodic /proc inspection cannot prove arbitrary late-descendant detection;
source-inspected semantic probes spawn none. Native uninterruptible waits,
actual CPython constructor failure behavior and total reporting loss remain unqualified.
Diagnostic native frames, watchdog six cases, actual Rust 1.88, advisories,
TLS/proxy, wrapper/package closures, operational routes, default cutover and
final rewrite review remain open. Session lifecycle is unchanged.

## Static binding preservation

V3 current bindings preserve v2 metadata literally except for preparation-path
prefixes. A fresh static metadata authoring pass retained the same 4,234 file
identities but selected different existing glibc cross-references in nine ELF
rows because the metadata utility seeds its traversal from a set. The separate
`regenerated-bindings-draft.json` and `binding-regeneration-discrepancy.json`
retain that attempt; neither is selected by any operation proposal. This is no
runtime loader or environment result. The original 215 static ELF rows remain
authoritative metadata for this narrow export, with no expanded closure or
resolver change; their inherited heuristic resolution is not actual loaded-
library proof. The metadata equality assertion stopped the first v3 authoring
pass before freeze, rather than silently accepting these nine changed rows.

