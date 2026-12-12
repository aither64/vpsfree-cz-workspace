### Diagnostic native collector assessment: proposed tool boundary

**Lead accepted the fixed inputs/tool architecture and released source preparation
only; no runnable or execution acceptance.**
Architect read owner0's frozen `helper-diagnostic-preparation-v1` packet
`73b394d03fc6cee38ec8e18c69453de426fbacdfe26bbe74508ad5a22cef8bef`,
collector proposal `d12eb099...`, cases `210856bc...`, comparison specification
`c7d847fc...`, six-row ledger `7a75212b...`, and the relevant bound product and
original-driver source. Those five exact hashes were independently read back.
Lead separately verified the complete 133-artifact/714-source bindings; this
assessment does not repeat or replace that audit. Candidate native frames remain
**zero**. The six-row ledger accurately separates captured Ruby helper outcomes,
mock-source behavior and current unit assertions. In particular, publication's
original `ln` returns false without a child; candidate stub3 remains an input
and candidate observation, never newly attributed original evidence.

The fixed-input namespace is viable in principle and avoids a product seam.
The original proposal is not yet a viable executable specification: it leaves the
launcher/tracer implementation, closure, native wait owners and cancellation
behavior unnamed. Accepting its paths must not implicitly accept those pieces.
Recommend the following finite construction for source qualification, with no
bespoke tracer or native logger build:

- One pinned rootless, non-setuid **bubblewrap** launcher creates the private
  user/mount/PID/network/IPC/UTS namespaces and sparse root. Its existing PID1
  bookkeeping is test infrastructure, not an added product guardian. Lead
  expressly accepted this proposed tool-owned reaping role for source
  preparation; actual pinned normal/abnormal-exit and reaping contracts remain
  required before runnable acceptance. It is not supplied by the earlier
  observation driver's direct-child contract.
- Inside it, one pinned **strace** follows a purpose-specific Python case
  runner and its descendants. The runner is the actual direct parent/wait owner
  of the unchanged product. For kexec only, the same runner owns one loopback
  server thread. There is no detached server, pump, custom ptrace implementation
  or new subreaper. The outer collector owns the launcher; launcher, tracer,
  runner, product and stub outcomes remain distinct.
- Replace the proposed ELF argv logger with fixed, exit-only script stubs using
  one exact qualified shell interpreter. The complete successful `execve`
  argument vector is observed *before* kernel shebang rewriting; `$0` or shell
  argument logging is not the authority. Thus `nix-env` remains the observed
  argv0 even when PATH resolves an absolute stub path. Scripts contain only the
  source-selected `exit 0`, `exit 3` or `exit 9`, have empty streams, and launch
  no child. Unexpected callback/ln/kexec executions fail the gate regardless of
  their stub result. This is a concrete smaller alternative to a new compiled
  logger, not acceptance of an unqualified trace parser.

This chooses a tool architecture, not tool versions or executable options by
guesswork. The next source packet must pin actual launcher/tracer/interpreter
sources and closures from the declared tool environment and show their relevant
contracts. Capability availability, non-setuid operation, tracing through this
namespace arrangement, port80 binding and loopback setup are still unobserved.
If the chosen tools require an exposed procfs, elevated host privilege or an
additional supervisor to satisfy this construction, stop with that concrete
source finding; do not silently add it or fall back to host execution. An
unavailable collector leaves the six native gaps open, not a partial verdict.

**Fixed inputs and runtime closure.** Recommend accepting the following inputs
for these six cases only. Retain the original fixture source, candidate package
fields and argument vectors in `proposed-cases.json`; no new override exists.

| Input | Required construction and evidence |
| --- | --- |
| `V=/nix/var/nix` | A new owned case directory mounted at this virtual name in an otherwise empty root. Never bind host `/nix/var/nix`, its profiles or the host root. Product `entry`'s literal profiles path then equals `V/profiles` without any diagnostic-prefix rewrite. |
| Lock | Bind only the owned `V/run/confctl` directory at virtual `/run/confctl`. Retain the successful open result, its descriptor and successful exclusive flock. The old logical event remains exactly `lock.open`; physical path/flags/inode/wait data are supplemental. |
| Entropy | Read-only regular file at virtual `/dev/urandom`, exact bytes `ab cd ef`. Product `run` reads three bytes and hex-encodes them. Record the real open/read/close, not only the resulting suffix. Early builder failures precede this product read. Do not override `getrandom`, repeat/pad bytes, intercept syscalls or normalize output suffixes. Tool/runtime reliance on other random input is a qualification finding, not permission to expand the fixture. |
| Profiles/time | Exact source-authored metadata, links and boot contents; no expected output trees supplied as inputs. Set generation-link mtime1700000000 without following links, with explicit UTC/C environment. Keep old `ruby` config key, missing-current condition, dangling kernel-link text and both published aliases. |
| Cmdline | Owned regular `/proc/cmdline` containing exactly the proposed httproot bytes, no LF. No real procfs or host kernel cmdline visible to the helper. Tool-side access to its own host process metadata, if necessary, must stay outside the sandbox and be separately bounded. |
| HTTP | Owned hosts/NSS data resolves only `boot.fixture.invalid` to private loopback; no external DNS, proxy, interface, route or inherited socket. Bind private port80 before spawning the product. Serve the proposed identity response with body `{bad`, exact framing and every raw request retained. Empty product argv is preserved; do not substitute `--server-url`, another hostname or an ephemeral public port. |

Mount only the three retained product artifacts (`11770874...`, `136ed9139...`,
`a3a38f84...`) read-only and explicit immutable runtime/tool store paths, plus
owned fixture/receipt paths. Do not bind all `/nix/store`, a development shell,
home, daemon socket, general `/run`, `/dev` or `/etc`. Resolve ELF interpreter,
DT_NEEDED/RPATH dependencies and required dynamic NSS/time data by passive
file/metadata inspection, not `ldd` or trial execution. The closure must include
the chosen Python standard library, shell, tracer and launcher dependencies;
their exact versions/hashes remain an owner0 source-packet obligation. No tool
download, build or version/capability command is released by this assessment.

Use an allowlisted nonsecret environment, explicit cwd/stdin and preopened raw
stream files. Remove loader, shell/Python/Ruby startup injection and all ambient
proxy/config variables; only named package fields and fixture/tool settings are
provided. Do not use product `.no_proxy()` changes. Any platform-proxy or trust
lookup encountered during ordinary client construction must be attributable to
the isolated input/closure; it does not qualify production proxies or TLS.
The collector's own bookkeeping goes outside the original observation projection
and cannot replace product streams or generated files.

**Trace/parser contract and perturbation limit.** Qualify the pinned strace
format with complete byte-encoded strings/argv, unabridged arrays and followed
fork/clone/exec/thread/exit events. Pin exact flags from that version's source;
do not assume defaults, parse pretty display text as shell, or enable syscall
injection, fault substitution, stack unwinding or delays. Keep the entire raw
trace. A finite parser decodes the selected format, joins unfinished/resumed
records by task identity, handles successful/failed exec separately, distinguishes
process children from threads and retains terminal exit/signal/wait records.
Malformed/truncated/ambiguous relevant records fail evidence completeness; no
substring matcher or expected-argv lookup may supply missing bytes.

The product root is identified by its actual exact artifact exec beneath the
owned runner. Project `system` only from successful descendant command execs,
using traced argv0/args. Failed PATH attempts remain raw supplemental records;
an unexpected successful exec is a failure. Project `lock.open` from its actual
product open, with descriptor-to-flock correspondence. Derive the HTTP event
from the one server-observed request/Host/transport, linked to the private case
listener, not an expected URL copied into a result. Record HTTP retries rather
than suppressing them. Product-native wait, tracer terminal evidence and outer
launcher wait must agree at their respective layers; wrapper exit1 is never
helper1. Normal control-tool/library activity is classified separately from
product events, with exact provenance, not deleted from raw records.

Do not build a general Linux syscall-effect engine. This parser establishes the
six specified event chains and separately retains relevant file/network/entropy
operations. All unexpected product execs, writes/mutations and connections,
including transient ones, remain visible and fail the finite fixture gate.
Final snapshots alone do not prove their absence. Ordinary qualified loader/
runtime reads are supplemental, not bogus logical events. Unknown relevant
operations or loss of lineage are incomplete evidence. Order the logical events
using their process/wait dependencies; trace timestamps are not a claim of exact
wall-clock or cross-thread scheduling equivalence.

Ptrace changes scheduling, and the fixed entropy, mock commands and real local
HTTP replace original fake boundaries. Any accepted result is **six instrumented
product-entry frames**. It establishes neither timing/performance, lock
contention, signal survival, production command behavior nor HTTP codec/TLS/
proxy equivalence. Record instrumentation failures separately; do not change an
expectation to accommodate one. No extra untraced product run is implicitly
released to strengthen this claim.

**Native custody and OWNER HOLD.** The frozen source packet must name every
native parent/wait owner, distinguish host and namespace PIDs, and acquire
pidfds for each directly spawned process before relying on cancellability.
Record namespace/launch identity and actual waits, not a numeric PID snapshot
alone. The inner runner retains product Popen ownership; the tracer remains
attached through all traced descendants. Normal completion requires product
wait, server stop/join, complete trace lineage, tracer/runner/launcher completion
and checked receipt finalization. A helper exit does not close the namespace
or certify descendants gone.

Apply the accepted OWNER HOLD rule at **every** ownership layer: missing pidfd
while unreaped, absent final wait after bounded termination, unmatched live
descendant, tracer loss or incomplete launcher custody stops later cases and
keeps the operation nonterminal. Retain Popen/pidfds, namespace and trace/raw
files; publish an independently readable hold record for immediate watcher/lead
escalation. A source-qualified, bounded TERM/KILL sequence may target only the
runner's directly owned product via pidfd; it never authorizes signalling
numeric PIDs, groups or unknown descendants. Actual final waits still govern.
If children remain, keep their tracer/namespace custodian alive and enter hold.
Do not kill the tracer, PID1 or launcher as a convenient cleanup path, infer
emptiness from one process snapshot, detach tracees, add a guardian/subreaper,
or silently rely on a death-signal/namespace-kill cascade. The chosen tools'
own abnormal-exit behavior must be read and qualified before any such fault is
run. Missing proof means hold/infrastructure failure, not fabricated helper
status. An already-reaped child with actual wait proof and no remaining custody
may terminate infrastructure-failed, preserving the existing distinction.

Inventory effects only after owned writers and waits are accounted for. Compare
all52 publication and both6 early entries byte-for-byte, preserving top alias
sentinels, full text and symlink text. A host-side inventory must never follow a
fixture's absolute `/nix/...` symlink into the host: inspect links without
following them and traverse only the explicitly owned top relative aliases.
Keep complete raw file bytes, check/downloads and supplemental fixture/lock/
audit inventories; no cleanup, inode deduplication or lossy text decoding.

**Precise next package, released by lead for source preparation only.** Owner0 owns
`evidence/m2/helper-diagnostic-collector-preparation-v1/`: the pinned tool-source/
closure annex, exact namespace/process topology and commands, excluded finite
collector/trace parser/input writer/exit-stub source, receipt schemas and inert
qualification proposal. Inputs are the immutable owner0 preparation packet and
the same three v2 binaries. Live714/root4/dependencies/README, accepted rows,
raw originals and owner1's observation driver stay untouched. No product API,
environment field, test visibility or helper artifact build is needed.

Before a runnable packet is accepted, source readback must establish the named
tool roles, byte argv parsing, reaping/hold behavior, no proc/host fallback and
exact effects traversal. Then propose one separately released **inert tool and
containment qualification** operation: namespace/path/network isolation and
fixed inputs; shebang argv0/byte arguments/failed exec/native exit+signal and
wait attribution; partial-output timeout/cancel; startup/tracer/server/receipt
failure; missing-pin/wait/descendant HOLD retention and external escalation.
Freeze the exact finite fault matrix and an owned recovery plan before executing
faults that intentionally retain custody. Merely killing a held owner cannot
prove successful joins/reaping. No product binary or original helper runs in
that qualification, and no tool/source availability check runs now.

Lead read this assessment and released only that source package: passive files,
ELF metadata and source inspection plus the excluded candidate source/annex.
No `ldd`, tool version/capability command, Nix, import/parser execution, probe,
test, download, build or Git action is released. Missing exact tool source or
unsupported proc/custody behavior returns as a concrete gap.

Only after accepted inert qualification results may lead release one full six-case diagnostic
operation with immutable sources/inputs/tools/artifacts and a fresh watcher.
No rerun of the22 unchanged units, original suite or observation adapter belongs
in that operation. The source/tool package and its execution are separate
decisions. Owner1 continues its disjoint JSON7/codec42 preparation; neither
package substitutes for the other. There is no persisted-format, deployment,
site migration or rollback change. Runtime gaps, package/native watchdog/MSRV/
advisory/final-review gates and the open session remain unchanged.

