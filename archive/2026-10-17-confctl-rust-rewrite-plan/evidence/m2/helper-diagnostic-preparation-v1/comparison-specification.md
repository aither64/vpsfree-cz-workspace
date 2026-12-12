# Closed six-row comparison specification

Preparation only. There is no candidate native result in this packet, and no
new comparator/collector implementation. The accepted diagnostics-v1.json is
copied verbatim under inputs/source, not regenerated. Its six rows are the
only candidate expectation authority. The selected design excerpts retain the
HELPER-DIAG-01/KEXEC-03 acceptance and the separate preparation limits.

## Original provenance

original-six-provenance.json binds the exact six original capture files and
their byte-for-byte copies. It also gives a separately labelled full decoded
JSON-value hash and per-field hashes. The canonical JSON hash method is recorded;
it never substitutes for the raw file hash. The stream sidecars reconstruct the
UTF-8 strings already present in those original capture fields; they are not
newly captured subprocess streams. Keep raw stderr, startup_stderr,
application_stderr, runtime, root and observation.exception intact. Original
warning/traceback bytes are neither deleted nor repaired.

The original process was the retained Ruby fake-boundary driver loading R
cc40679d267165aecfa569128438bb55fe910268 helper snapshots. The four R source
hashes, snapshot copies, driver, scenario spec and capture support are bound.
The capture JSON does not record native PID/wait tuple, timings, explicit
argv/cwd/environment or child-native status. Source/scenario attribution for
those inputs is useful provenance, not a missing native receipt filled in later.

Original ln publication mocking returns false without a native child. The
carrier mock does fork/wait tiny status3/9 children to set Ruby's status, without
executing the named command. Those statuses are source/scenario facts, not event
fields captured in original JSON. The original frame's helper1/null is captured.
The Rust publication unit's native ln3 assertion is a separate candidate fact.

## Exact candidate comparison, after a future collector is accepted

Each named row must have an independently observed native product frame with:

- Exact raw stdout and stderr bytes, native helper exit_status and signal.
- Complete ordered logical events with their native/raw backing receipts;
  files key/value map, check value and temporary_files inventory.
- Actual argv/stdin/cwd/environment and source/artifact/toolchain identity;
  main exec/process/wait identity, timing, raw native trace/requests/effects.
  Launcher, tracer, server, collector and helper statuses remain separate.

Missing data is missing evidence or infrastructure failure. Do not obtain any
candidate field from expected data, copy original events as candidate events,
infer helper status from a renderer/libtest result, or interpret wrapper1 as
helper1 without its own terminal identity. Raw traces and unexpected effects
remain retained even if a case cannot be projected or compared.

For comparison only, bind the one original retained root and the one actually
observed candidate fixture root to @ROOT@ independently. This is the existing
literal fixture-root binding, applied to relevant strings/paths, not a path
canonicalizer. No other temp/store/hostname/port/random-suffix normalization,
source-path rewriting, coordinate clamp or stderr filter is permitted.

Preserve original stdout/native status/signal and all four original observation
fields exactly. Their root-bound values were inspected against the accepted
row and match. Candidate stderr must equal the named accepted row in full,
including exactly one terminal LF. The accepted stderr may differ from the raw
original exception envelope or the caught KEXEC-03 parser suffix only because
that exact row has named authority. There is no family-wide exception matcher.
Original exception/startup/runtime provenance is retained separately, not
fabricated in Rust frames and not an expected Rust exception field.

## Effects and aliases

effect-entry-ledger.json contains every original file entry and its root-bound
value/hash. Publication has52 entries, including full JSON/menu strings;
the early builder rows have6 each. No list is deduplicated. Keep both old and
alias sentinel paths: http.old/sentinel, http/sentinel, tftp.old/sentinel,
tftp/sentinel, plus both top symlinks. Keep all staging trees on first-install
failure and compare the full map, not only link destinations.

The old observation projection covers matching HTTP/TFTP paths, check and
downloads; it is not a complete fixture filesystem snapshot. A later collector
must retain supplemental input/audit/lock/all-effect inventories separately,
without asserting nonexistent original counterpart fields. Alias traversal
preserves logical paths and does not resolve symlink targets or collapse inode
identity. Preserve raw bytes when text projection is unavailable; do not use
lossy decoding to force a match. No cleanup of failed evidence is authorized.

## Reused compiler/unit scope

unit22-attribution.json binds all22 accepted v2 names/logs, source manifest and
stage receipts. six-row-field-ledger.json identifies the exact relevant unit
function for each row and what its assertions cover. All source identities
match current714; no test was rerun. Unit Vec output/finish return values,
typed source checks and real owned child/file assertions remain valid at those
boundaries. They do not observe the whole installed entry, helper signal,
complete native ordered frame or full HTTP/kexec precursor path.

Complete six-row acceptance needs six complete native frames and the bounded
exact comparison. Until then native status is unobserved for every candidate
row; the three builder/kexec entry gaps stay open. Service-only evidence or two
carrier product cases cannot yield a partial six-row verdict. JSON/codec input
observations, watchdog/native survival, MSRV/advisories, TLS/proxy, wrappers,
package/distribution and complete-deliverable review remain separate gates.
