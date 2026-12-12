# Finite helper observation preparation

This is an unrun source proposal over compiler-v2's accepted 714-file source
manifest `e0a68b2aa357ee3ad508bffe7b94e25934e24dbc9f8113e15acd26f8a3b393c1`.
No live source, dependency, registration, README, package or default changed.
The candidate and inert qualification code have not been imported, parsed,
linted, tested or executed. No compression inputs or observations were generated.
Static source copying, hashing and ELF metadata inspection are the only executed
preparation work. Earlier original sources, observations and compiler receipts
remain unchanged.

`candidate/tests/compat/helpers/qualification/http_qualification.py` changes
driver containment, receipts and environment construction. `driver.diff` is the
complete change against the compiler-v2 driver. `source-readback.json` records
exact source equality of `cases()`, the probe and the seven JSON inputs. The
Rust adapter is copied into `bound-source/` without edits and remains reachable
only through its exact ignored selector in the existing library-test artifact.
The retained `driver-tail.py.txt` is an initial authoring draft, not the selected
driver or an execution dependency.

## Input and artifact boundary

`case-inventory.json` contains seven ordered JSON pairs and 42 ordered codec
pairs: 21 variants for index, then the same 21 for body. Their separate proposals
contain 14 and 84 child invocations. Neither proposal releases the other.
Request counts are observed independently because libraries may retry.

The unchanged input function generates each wire once at a later released run.
The driver persists every wire, complete HTTP response frame, input record and
both sides' unstarted receipts/raw files before its first subprocess. It reuses
those bytes for the paired clients. Python/gzip/zlib identities fix generation
provenance; no output expectation is generated. Body mode remains a response-body
adapter at `/machines.json`, not an image download or tempfile/kexec route.

`bindings.json` selects the actual compiler-v2 `target.kind=["lib"]`,
`profile.test=true` compiler event for `confctl-36b63c12529d6f49`. Its hash, mode,
15 explicit linked dependency artifacts, declared dynamic ELF dependencies,
source manifest and toolchain receipts are bound. No glob, product executable
or watchdog artifact substitutes for it. Missing or changed artifacts stop the
operation; no build is proposed. Static binding of dependencies is not an MSRV,
advisory, license or runtime protocol qualification.

The same file binds Ruby 3.4.9, locked JSON 2.21.2, Net::HTTP 0.6.0 sources,
Python 3.13.15 and its zlib metadata/sources. The unchanged Ruby probe checks its
three runtime versions during a future run. Children receive an explicit
nonsecret environment, exact gem/library paths, C locale/UTC and owned
HOME/tmp/work paths. No inherited proxy, startup injection or loader override
is copied. This loopback setup qualifies neither production proxies nor TLS.

## Ownership and receipts

Only one direct probe/libtest child and one loopback server thread are active
at a time. Each side gets a separately attributed listener with the same frozen
response, its own ephemeral URL and every request in order. Attribution means
the scheduled side/listener; it is not proof of a peer process's identity.
The five-second socket bound and 64 KiB request limit remain. Expected client
closure is recorded separately from server/receipt failures. All owned sockets
are closed and the non-daemon server thread receives a checked six-second join.

Raw child streams go directly to files opened before spawn. A 30-second child
deadline or cancellation permits exactly one pidfd TERM and bounded three-second
wait, then one pidfd KILL and bounded three-second wait. No numeric, group or
descendant signal, guardian or product signal policy is added. The actual wait,
native exit/signal, process identity, timings and partial bytes remain in the
attempt receipt even when infrastructure fails. Pre/post source, input, mode,
executable and dependency identities are checked. The output root must be new;
its device/inode is retained. No evidence cleanup is part of completion.

Missing pidfd while unreaped, unavailable final wait, or an unaccounted child
enters nonterminal `OWNER-HOLD.json`. The driver retains Popen/raw/server custody
and stops further cases. One blocking actual native wait can resolve direct
custody; it cannot resolve an unexpected descendant. Unresolved descendants,
wait errors or a failed server-thread join stay held for lead reconciliation.
No repeating check/kill or deadline-driven abandonment is permitted. The future
watcher must promptly report HOLD while retaining the operation and runner.
An already-exited child is distinct: the existing actual direct wait must reap
it before pidfd failure can end as a terminal infrastructure failure.

`receipt-schema.json` documents raw file layout and distinct run, case, attempt,
harness, adapter and custody layers. Unique failed `.pending-*` receipts remain
as evidence. A sealed original attempt is not rewritten when candidate fails.
Unstarted/interrupted rows remain explicit and infrastructure failures stop the
family. Missing adapter receipt is infrastructure failure, never an empty result.
Ruby caught library errors retain native 1; candidate libtest native 0 can carry
`success:false`. Raw backtraces, probe helper-stderr fields, partial decoded
prefixes, parser coordinates and trailing-byte counts are preserved. Differences
are recorded without a helper-native, no-kexec, cleanup or policy verdict.

## Proposed qualification order and limits

`proposals/inert-fault-operation.json` contains ten finite, separately labelled
inert cases. Their source fixtures exercise partial timeout, cancellation
between sides, server/receipt/spawn failures, missing pidfd, the already-exited
distinction, unavailable wait results and unexpected descendants. These fixtures
emit explicit mock payloads and forced API errors; they run no Ruby, libtest or
product helper. Their qualification code is also unrun.

The unexpected-descendant proposal requires explicit lead disposition for one
test-launcher pidfd KILL of its own paused driver, only after actual direct-child
and grandchild waits prove process custody is clear. This tests HOLD retention;
it does not prove that the paused server thread joined. It is not a semantic
driver recovery policy. On any launcher custody failure, the launcher itself
holds its direct worker rather than abandoning it at a deadline.

No run is authorized by this packet. First obtain lead/architect source and
custody readback, including the inert completion above; then obtain an explicit
exact fault operation release and assess its results. JSON and codec each need
their own later frozen proposal release and a fresh retained Luna/low watcher.
There is no automatic retry, second family or rebuild. Watchdog six cases,
installed diagnostic frames, actual Rust 1.88, advisories, TLS/proxy, wrapper and
package closures, operational routes and final rewrite review remain open.

Source inspection establishes that these two probe paths spawn no descendants.
Periodic live task inspection cannot prove detection of arbitrary last-moment
descendants; the driver adds no subreaper or descendant cleanup fallback.
Total storage/reporting failure can defeat durable receipts. Native fault
qualification must assess ordinary error paths; source preparation does not
claim protection against every kernel or host failure.
