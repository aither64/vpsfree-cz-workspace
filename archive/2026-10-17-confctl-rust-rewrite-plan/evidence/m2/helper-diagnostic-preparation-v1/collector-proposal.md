# Six-case native collector proposal

This is a design decision packet. No collector, stub, namespace launcher or new
test seam has been implemented. No tool/capability probe or process has run.
All six candidate native frames are still missing. The two carrier routes have
existing public inputs; their readiness cannot close a partial six-row gate.

## Entry and artifact choice

Use the three retained compiler-v2 **product** binaries named in
retained-artifact-bindings.json. Each thin main exits with its real module
entry result. Do not select libtest, call private functions, rewrite exit0 to1,
strip a test envelope or invoke the watchdog artifact. The library-test artifact
is bound only for later coordination with the independent observation package.
Any absent or changed artifact requires a separate disposition, not a rebuild.

The proposed collector runs unchanged product entries in a new, closed fixture
filesystem. It needs explicit architect/lead disposition and a qualified tool
and containment packet before implementation or execution. It adds no product
argv, path environment override, public function, cfg scope or dependency.
Existing package fields remain ordinary package inputs, with their documented
nonempty absolute-path requirements; they are not new testing switches.

## Why the candidate root is `/nix/var/nix`

Inside a fresh user/mount/PID/network namespace, set the single fixture root
`V=/nix/var/nix`. This path is an empty-namespace name bound to an owned retained
case directory. It must never name or bind the host's actual profiles directory.
All fixture config, tools, store, systems, HTTP/TFTP roots and profile inputs
live below V. This keeps the installed builder's literal profile path
`/nix/var/nix/profiles` equal to `V/profiles`, so its *attempted lexical metadata
and current-profile diagnostics* match the existing root-only comparison.
Using an arbitrary `/case` mount would leave those diagnostics uncomparable;
prefix rewriting is not an alternative.

The installed lock path `/run/confctl/build-netboot-server.lock` is bound inside
the empty namespace to the same owned `V/run/confctl` fixture directory. Keep
the actual open/flock path in raw trace evidence; the old logical `lock.open`
event has no path field. There is no host `/run` bind or installed lock access.

Only a qualified minimal runtime-store closure, exact backend artifact and
owned inputs may be mounted read-only/read-write as declared. Do not bind host
root, home, configuration, profiles, sockets, network or procfs. Use an owned
minimal /proc directory containing the exact cmdline fixture below, not a procfs
mount that also exposes global kernel files. Any additional process-file need
from the tools requires explicit disposition, with no host-proc fallback.
Namespace/tracer/store-closure
identities and capability availability are unqualified and remain blockers.
There is no fallback to host execution, privileges or a product path override.

## Exact six inputs and effects

The order and data are in proposed-cases.json. Each case gets a separate owned
filesystem; only one helper is active at a time. Original fixture source/spec
copies supply config/profile contents; the plan does not execute or import them.
All child streams are empty in these six named command-failure fixtures.

| Case | Native entry and input | Event/status source | Required output and effects |
| --- | --- | --- | --- |
| carrier-nix-failure | carrier-env `--profile V/profile --set /nix/store/fixture`; existing on-change package field `V/on-change`; owned PATH logger named nix-env returns3 | Actual helper pipes/wait; real logger argv and trace/wait; no callback exec | Empty stdout; exact named stderr/LF; helper1/null; one system event, empty old observation files/check/temps |
| carrier-callback-failure | carrier-env `-p V/profile --set /nix/store/fixture`; nix-env logger returns0 then `V/on-change` returns9 | Actual ordered two execs/argv/waits, no rollback exec | Same empty stdout/effects; callback-specific exact stderr; helper1/null |
| netboot-invalid-0 | build-netboot-server, no args; existing JSON package field `V/config.json`; node gen1 current link present, metadata bytes `{bad`, old roots | Actual fixed lock open/flock and attempted lexical `V/profiles/confctl-node-1-link/machine.json` read; no child | Empty stdout; metadata exact stderr/LF; helper1/null; all6 old/alias entries, no staging/HTTP/temp effect |
| netboot-invalid-1 | Same entry; node gen1 with no current link, otherwise valid metadata, old roots | Actual lock open/flock then ENOENT at `V/profiles/confctl-node`; no child | Empty stdout; exact ENOENT row only; helper1/null; all6 entries unchanged |
| netboot-publish-failure | Same entry; exact three original profiles, old roots, no memtest/ISO; actual entropy read gets bytes ab cd ef; owned coreutils/bin/ln logger returns3 | Lock open/flock, full listing, only first TFTP exec with `-sfn tftp.abcdef V/tftp`; native logger3 is a candidate input/result, not an original child-status claim | Exact160-byte listing, named install stderr/LF, helper1/null; all52 entries including JSON/menu text and aliases; no second install/cleanup |
| kexec-json-failure | kexec-netboot, no args/empty stdin; existing FQDN=node.invalid and kexec=V/tools/bin/kexec; owned cmdline below; one real loopback index response `{bad` | Real full entry/config/runtime/client/cmdline/index/parser/finish; raw HTTP request order and actual helper wait, not direct parser/ignored-test result | Empty stdout; exact KEXEC-03 stderr/LF; helper1/null; exactly1 index request; no image/kexec/file/check/temp effects |

For the publication case, the read-only regular file over virtual
`/dev/urandom` supplies exactly three bytes `ab cd ef`. The normal product reads
and hex-encodes them; do not rename generated paths or normalize random suffixes.
Early failures must occur before that read. This replaces one fixture OS input,
like the old fixed SecureRandom source, and needs explicit disposition. It is
not a claim about entropy quality or native concurrent publication.

Generation-link mtimes are fixture inputs, fixed to1700000000 with no-follow
symlink timestamp operations. UTC must be explicit. Preserve the original
profile data, lexical symlinks, ignored old ruby config key and missing-current
condition; do not manufacture expected output trees as fixture input.

For kexec the owned cmdline bytes are exactly
`httproot=http://boot.fixture.invalid/node/9/root.squashfs` with no added LF.
The product must read them through its fixed `/proc/cmdline` path. The original
argv is empty: adding --server to choose a different host/port would change the
case and its event, so that shortcut is excluded. A private loopback-only server
must answer boot.fixture.invalid:80, using only namespace-owned hosts/resolver
data and an enabled private loopback interface. Serve one fixed response:
HTTP/1.1 200 OK, Content-Length4, Connection close, body `{bad`. Preserve all wire
bytes and every request; no retry-count inference. The virtual kexec executable
is an inert unexpected-exec witness, never a host executable. Parsing must fail
before machine/generation selection, images, tempfiles or that witness runs.
Actual HTTP is a new fixture boundary; original6 used mocks. This does not
qualify HTTP framing, TLS, proxy, decoder or image/download behavior generally.

## Native evidence, not reconstructed expectations

An external bounded tracer is proposed to observe exec/open/flock/wait/exit
without changing product code. Pin its executable, version, closure and parser
contract in a later proposal. Preserve raw records including all descendant
execs/threads, byte argv, paths, returns and sequence identities. An inert ELF
command logger is proposed where the scenarios require a child status. It must
record actual native argv0/args as bytes and return its fixture-defined status;
a shebang's rewritten argv0 or a string copied from expectations cannot supply
that evidence. Neither tracer nor logger is implemented or built here.

Project logical events only after validating the exact traced main exec and
owned descendants. Derive system events from actual matching child execs, and
lock.open from the actual named lock open; retain successful flock separately.
Keep all unmatched native effects in raw evidence and fail completeness instead
of filtering them away. Derive the HTTP URL from the observed request target,
Host and HTTP transport, not from the expected event. Original mock events stay
labelled as mocks; there is no claim that a mock ln returned native3.

The tracer/namespace launcher and helper are distinct status layers. Record all
of them. A wrapper exit1 does not establish helper1. Require a valid exact main
exec identity and its native terminal wait/trace result. Missing receipt,
startup failure, server failure or lost ownership is infrastructure failure,
not an empty/successful candidate or an invented helper disposition.

Create case records and raw streams before spawn. Retain exact product argv,
stdin, cwd, qualified nonsecret environment, source/artifact identities, process
identity, timings, native exit/signal, completed/partial bytes and input/effect
inventories. Do not inherit Ruby/Python startup injection, proxy variables,
uncontrolled loaders or unrelated fixture settings. Existing package fields,
PATH to inert tools, UTC/C locale and owned temp/output paths are explicit.
Retain supplemental physical lock state and all input/output/audit inventories
outside the old projection, without claiming original counterparts exist.

Compare all logical HTTP/TFTP files exactly. Traverse the top published aliases
as the old capture did, keeping http/sentinel and http.old/sentinel as distinct
keys, likewise TFTP. Record symlink text without canonicalizing or recursively
following internal boot links. Keep every generated text byte and all52 keys;
effect-entry-ledger.json enumerates them with value and text hashes. Do not use
inode/target deduplication, link-only checks or cleanup of failed staging trees.
Capture check and downloads separately; raw file bytes remain available even if
the compatibility text projection cannot decode an unexpected file.

## Decisions and qualifications before a runnable packet

This route avoids a new product/test API and executes the real mains, at the
cost of a namespace/tracer/inert-logger toolchain and careful layered ownership.
It is a finite six-case fixture, not a generic process or SSH framework.
The following are not yet accepted, available or tested:

1. Sparse namespace permission and exact runtime/tool closure; no privilege or
   host fallback. The V root, isolated fixed paths, entropy and cmdline/HTTP
   inputs need explicit design disposition.
2. Exact external trace/event mapping, logger artifact, layered native waits,
   HTTP attribution and native signal recording. Freeze six commands and raw
   inputs only after these are concrete; this document is not an executable
   command or an authorized slot.
3. Purpose-specific containment: create records before startup; stop before
   the next case on infrastructure failure; terminate only the positively
   owned namespace/tracer/helper lineage on authorized timeout/cancel; collect
   their waits, stop/join the owned server and preserve partials. No broad
   host/group kill, guardian/subreaper addition or silence timeout is approved.
   A later frozen proposal must include inert timeout/cancel/startup/server/
   receipt-failure qualifications; none run here.
4. Explicit complete-six release through lead and a single fresh retained
   watcher. Two carrier cases alone cannot create a six-case verdict. If this
   collector is declined/unavailable, retain service-only attribution and the
   native gaps; request a different concrete design rather than add a seam.

No expected frame, stderr filter, original regeneration, source change, helper
runtime acceptance or subsequent execution approval follows from preparation.
