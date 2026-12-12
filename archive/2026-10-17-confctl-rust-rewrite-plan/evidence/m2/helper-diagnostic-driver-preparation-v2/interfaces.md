# External common-route preparation interfaces

This is source preparation. No source has been imported, parsed, compiled,
formatted or run. Input bytes and wire bytes have not been materialized. The
accepted fixture source is packet `729224b9...`; original authority remains
packet `73b394d0...`. Their full files and the live project remain unchanged.

`driver.py` accepts one separately frozen operation JSON path. Its proposal
requires an exact preparation manifest, explicit driver environment, runtime
file identities, a fresh absolute output directory and a later compiler
artifact receipt. An absent artifact receipt refuses before opening a server
or spawning a fixture. No executable is selected by glob, public argument,
host path, PATH search or rebuild. The artifact receipt must bind the actual
compiler event/output, cfg(test) without libtest proof, source packet and actual
executable hash/mode. Source booleans in a proposed receipt are not compiler
proof; owner0's independently accepted compiler operation must supply it.

The six descriptors in `cases.json` contain input values only. `input_builder`
and `http_fixture` are loaded from exactly the two package-local absolute paths
derived from the bound driver file. Each file is checked before the explicit
importlib file loader runs; there is no module-name search, sys.path insertion
or fallback. The comparator is outside execution imports. Isolated Python
`-I -B` is required: `-I` alone neither imports local modules by promise nor
disables global sitecustomize, and does not honor PYTHONDONTWRITEBYTECODE.

The input builder creates a new absolute case root under an unambiguous owned
operation parent. It rejects reuse, symlink parents and path traversal. It
creates only the source inputs, private home/downloads/audit directories and
an empty stdin file. It does not create output/staging trees, check, common
receipt or HOLD. Compact UTF-8 JSON has preserved field insertion order and
no LF; the finite ASCII values use the same JSON syntax as the original source.
This encoding is an authored input method, not observed output equivalence.
Corrupt machine metadata is exactly `{bad`; publication entropy alone is the
three bytes ab cd ef. Links preserve original lexical text, including the inert
absolute kernel link; profile symlink timestamps use no-follow utime at the
fixed source value. No suffix is supplied to the fixture.

Every fixture environment is built from an empty map. Common variables are
PATH=ROOT/tools/bin, HOME=ROOT/home, TMPDIR=ROOT/downloads, LANG=C, LC_ALL=C,
TZ=UTC. Carrier adds only CONFCTL_INTERNAL_CARRIER_ON_CHANGE=ROOT/on-change;
builder adds only CONFCTL_INTERNAL_NETBOOT_CONFIG=ROOT/config.json; kexec adds
CONFCTL_INTERNAL_KEXEC_MACHINE_FQDN=node.invalid and
CONFCTL_INTERNAL_KEXEC_EXECUTABLE=ROOT/tools/bin/kexec. The latter is absent as
a file. Proxy variants, REQUEST_METHOD, BASH_ENV/ENV/exported functions/options,
LD_*/loader injections, PYTHON* and NIX_PYTHON* overrides are not inherited.
SHELL is deliberately absent; retained Bash source leaves getpwuid/NSS startup
as an explicit qualification. No host mount or hidden convention closes it.

Stubs are three files containing the pinned absolute non-login Bash shebang
and only literal exit 0, 3 or 9. Copies are byte-identical, with executable
mode755 at the selected owned paths. There is no logger, printf, exec,
substitution, trap, external command or child-identity receipt. The carrier's
unused exit0 callback exists in its first case; other unselected commands are
absent. This is a finite input arrangement, not a general execution fence.

The sixth case keeps one IPv4 loopback socket bound at port0, records its actual
nonzero port and passes the still-owned address to the private fixture seam.
The input response is exactly `HTTP/1.1 200 fixture`, Content-Length4,
Connection:close, CRLF headers and `{bad`. There are no Date/server/codec
headers. Every accepted connection must have error-free complete request recording,
actual full response send and checked socket close before normal capture.
Driver-induced accepted-connection truncation remains an error and reaches
parent HOLD even after a successful join; ordinary accept-loop shutdown stays
separate. Fully served wrong-Host or extra-request data may produce a complete
failed comparison. A planned response file is bound before send; actual send progress,
raw request files, header boundary, endpoints and errors are separate records.
The comparator requires one GET /machines.json HTTP/1.1 request with raw Host
`boot.fixture.invalid` without a port. Additional/wrong/incomplete requests are
retained failures. Request cap64KiB, socket timeout5s and join timeout6s bound
specific operations, not ownership lifetime. Overflow remains incomplete.

The parent creates all six unstarted records and raw stdout/stderr files before
the first spawn. Each case has a separate new root, cwd=ROOT and bound empty
stdin. Exactly one fixture is directly owned at a time. Popen only spawns and
retains the strong handle; one purpose-specific os.waitpid(exactPID,WNOHANG)
owner retains the raw tuple before decoding/receipt I/O and caches terminal
proof. Popen.returncode is housekeeping after genuine proof. There is no poll,
wait, communicate, context manager, private subprocess helper or competing wait.
WNOHANG(0,0) remains pending. A post-reap exception before tuple retention is
unknown and never permits a second wait. ECHILD, mismatch and other lost proof
permanently disable the wait boundary. EINTR retries only the same owner's
same wait; cancellation handlers only set a flag. SIGCHLD must be SIG_DFL,
without competing consumers; getsignal does not prove every sigaction flag.

Main's case finalizer retains the strong handle, pidfd, raw files, server and
context on every caught error after operation activation. Constructor errors
remain spawn/outcome unknown, including possible internal constructor reap;
there is no fabricated Popen handle/no-child inference. Missing pidfd or failed
spawn identity becomes HOLD, retaining the ordinary wait owner if available.
Three unchanged Rust Command::status()? sites remain the only nested wait
owners. A complete fixture receipt must contain the source-required matched
command/status count, no pending start and no mismatch. An attempted command
with a missing status provides no child handle or outcome. Direct fixture reap
cannot resolve missing nested proof, receipt or server custody.

Parent HOLD is nonterminal. Minimal bounded operation and case markers precede
full context serialization, hashes or growing-stream reads; independent raw
stderr is attempted despite ordinary file errors. Open partial files and sink
errors remain in memory. Context records include available parent/spawn/pidfd,
last raw attempt, retained tuple, known paths and explicit unknowns. Durable
resources describe only actual retained child/wait/server/file references and
closed flags; a saved pidfd number is not new kernel open-state proof after a
failed close. Missing handles/descriptors stay unavailable/unknown. A retained
constructor error has a bounded1024-character detail/truncation indication,
or an explicit unavailable representation. Formatting/allocation can fail;
minimal publication still precedes this detail construction. While proof
is still available, the same owner may continue WNOHANG observation and make
one post-wait HOLD record; a later reap never clears HOLD. Lost proof is never
retried. No TERM/KILL, pidfd signal, numeric/group/descendant signal, guardian,
tracer, retry, cleanup, new case or hidden release path exists. Cancellation and
30s thresholds stop scheduling and retain ownership, without a terminal promise.
The retained CANCEL flag is checked after case capture, before completion
publication and after publication before normal return, inside caught/HOLD
paths. Already written capture/completion bytes remain; HOLD is authoritative.
No flag is cleared and the final asynchronous check-to-return window is
unqualified, without an atomic-cancellation or timing-coverage promise.

Allocation, asynchronous exceptions, process death, unreturned constructor
handles, blocked sink/socket I/O, all-sink failures and unknown late descendants
remain limits. Normal finite event proof does not inventory all syscalls or
exclude arbitrary late children. Fixture thread/allocation/HOLD limitations
remain those in the accepted packet. The outer operation owner must retain
its independent custody if this parent dies or remains held; raw direct wait
alone cannot close missing nested proof. No inert forced-completion permission
transfers to this package.

Only complete native fixture proof, complete finite receipt and checked normal
server closure permit full capture. Physical inventory records every owned
path/bytes/link/mode/time separately. The original logical HTTP/TFTP traversal
preserves top aliases and old sentinels without inode deduplication; nested
symlinks remain link text. External directory/file traversal, cycles, non-text
or unreadable data and caps retain partial raw inventory and enter HOLD.
Publication staging trees are retained. No cleanup or result repair occurs.

`compare.py OPERATION` is a later read-only phase. It additionally needs the
outer owner's actual `driver-parent-wait.json`, crossbound to this driver's
identity. The outer record requires os.waitpid, recorded flags0 or WNOHANG
(the future exact outer operation must bind its chosen wait), terminal raw
status and requestedPID=returnedPID=operation-start.parent.pid. Its full spawn
identity equals that operation parent, whose ppid equals the saved outer
owner.pid; saved owner/spawn starttime and pidfd fields must be present. Each
case reads spawn.json and raw-wait.json: spawn.parent and wait.owner equal the
full operation parent, wait.spawn equals the full saved spawn.identity, both
PIDs equal spawn.identity.pid, pidfds agree and case flags are WNOHANG. The
capture native object must equal that exact saved raw wait. Missing/mismatched
proof refuses before a complete verdict. These are existing-file crossbindings,
not arbitrary JSON authentication, a new wait or invented nested identity.
It reads all six complete captures and only then the pinned originals
and named diagnostics authority. Full stdout/native1/null and the four fields
come from originals; full stderr comes only from the five HELPER-DIAG-01 and
single KEXEC-03 rows. Only each independently bound root literal becomes
@ROOT@. No traceback filtering, trimming, suffix/date/port/Host normalization,
alias collapse or semantic-only JSON/menu comparison occurs. Every actual
finite event and status remains in the comparator report. Driver status,
fixture status, internal command status and comparator status stay separate.
No partial-six verdict is accepted.

The declarations are COMMON-ROUTE only. Literal stub/interpreter identities,
actual argv/returned ExitStatus and the direct fixture PID/raw wait are distinct;
there are no stub self-PIDs or per-nested-PID raw waits. Installed native frames
remain 0/6. Stronger identity evidence needs a new precise design disposition,
not a logger, invented PID or source-only proof claim.
