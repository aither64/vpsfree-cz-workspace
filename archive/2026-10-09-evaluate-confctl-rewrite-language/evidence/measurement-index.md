# Measurement evidence

Replay measurements have completed at 1/10/100/1000 machines. Real-tool
measurements remain pending.

The replay tier uses the checked immutable packages at source
`47ce8c93cc5f1bc53704af461034af41a274808d`, with source inventory
`fc82ad4929c526e72c9cf8297d12d1c29031093450f46911e756b311fd26b2d0`.
The Ruby contract is `cc40679d267165aecfa569128438bb55fe910268`; the site scripts
are from `ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5`.

Raw samples, manifests, diagnostic gates and summaries remain under
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-measurements-final-priority`.
The driver runs 30 randomized pairs per cell in two runs, with three warmups
and a separate diagnostic parity gate. Fresh application state does not mean
a cold OS page cache. Recorded wall time includes descendant observation and
cleanup; child CPU excludes the controller, and RSS is not an aggregate peak.
Fixture subprocess overhead remains in both replay implementations.
The compiled experimental toolchain is Go1.26.5. The raw manifest's separate
`go_version` field describes the ambient Go1.26.8 command, rather than the
compiler used for the measured binaries.

The replay driver uses nearest-rank quantiles, including the lower middle value
for the median of 30 samples. Its empirical bootstrap uses 2000 resamples and
the 3rd/98th percentile bounds for the reported approximate 95% interval.
Intervals describe these samples on this host; they do not account for every
source of shared-host variation. Two repeated runs help assess repeatability.

Real local Nix and SSH measurements are pending the isolated-image runtime
gates. Replay improvements cannot establish real fleet or deployment speedups.
The prototype covers help, ls and query-only status plus two site handlers.
Passing selected cases does not establish replacement readiness for all commands.

Curated replay results and the provisional decision are linked below. Real-tool
results require the remaining runtime gates and complete sample review. Bulk
reproducible captures stay outside Git; this index records their location and scope.

## One-machine replay results

All 44 cells completed with 30 accepted pairs each, across two runs and two
application-cache modes. The 2640 timed invocations and 352 diagnostic/warmup
invocations contain no recorded errors or mismatches.
[Curated distributions](replay-priority-summary.json) retain median/p95,
paired bootstrap intervals, child CPU and scoped RSS for every cell.

The following ranges are the warm median values from run 1 and run 2, in
milliseconds. They are fixture timings, including the capture observer.

| Workflow | Ruby | Go | Ruby p95 | Go p95 |
| --- | ---: | ---: | ---: | ---: |
| Help | 1194 to 1234 | 18.0 to 18.2 | 1310 to 1362 | 21.0 |
| ls, full | 1276 to 1313 | 49.9 to 52.0 | 1398 to 1408 | 54.5 to 56.7 |
| status --generation none | 1419 to 1431 | 110.9 to 112.8 | 1531 to 1585 | 120.1 to 121.0 |
| runtime-kernels update | 1303 to 1329 | 74.8 to 78.2 | 1390 to 1511 | 81.1 to 84.9 |
| Netboot hook adapter | 1264 to 1360 | 64.9 to 66.7 | 1395 to 1647 | 69.5 to 72.8 |

Every paired median difference interval excludes zero in favor of Go.
Diagnostic external request counts agree: help0, ls3, query-only status9,
runtime-kernels4 and netboot hook3. Help has no external requests, so it provides
direct evidence of substantial installed-process startup/help overhead.
The hook adapter measures the hook itself, not complete rediscover or deployment.

The observed absolute reductions support continuing the Go experiment. They
do not establish fleet SSH, build or deploy speedups, compare a Rust port, or
quantify full-rewrite development cost. Preserve the same external calls and
concurrency while extending measurements and parity coverage.

## Real-tool gates

The corrected v5 image built successfully. Its first OCI launch stopped at the
mount guard before SSH/cache/timing because Podman generated a hosts-file bind
onto a store symlink. The committed `--no-hosts` correction keeps the guard and
uses the image's hosts file. That failed root remains retained at
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real.AVa9kJ`.

A single new private VFS import passed in 267 seconds: 25001062400 allocated
bytes and 1610228 inodes. The launcher retains the immutable image ID
`sha256:02620ee43d15211b0a072b28a50a8dadb4512962709f14395cd0942472386cda`
and archive hash, and refuses incomplete/foreign storage. The first N1 run
passed OCI, network/mount checks and root-key SSH readiness, then failed at the
first Git/Nix cache gate in 51 seconds. Store-backed configuration symlinks
prevented Nix from resolving the tracked flake. Timing and process traces had
not begun. These are fixture prerequisite failures, not measured Ruby/Go
mismatches. Implementer0 owns the bounded fixture preparation correction.

[Prerequisite evidence](real-prerequisite-v10.json) records exact image,
actual container identity, failure, capacity, raw locations and hashes. The
launcher saved its actual full ID before automatic removal and correctly
recorded the known failed workload as completed. Their owner/setup records and failure diagnostics remain. The user later
authorized removal of the obsolete bulk storage to recover host disk space.
No real-tool distributions were accepted from that run.

[Correction prerequisite evidence](fixture-correction-v13.json) records the
canonical source assertions, refused oversized text plan, test-stub failures,
Nix identity-record serialization finding and exact signed builder restoration.
Those checks produced no new image, container or timing samples. The coherent
producer/consumer correction and five-text replan subsequently passed in v16.

[Coherent v16 prerequisite results](fixture-correction-v16.json) record passed
actual pinned-Nix serialization, all 15 focused setup tests, the accepted
five-text plan and its successful realization. The next original-module
evaluation rejected store-reference context in the fixture lock reader; actual
manifest/context checks stopped there. No image, runtime or timings followed.
The accepted normalized configuration-source boundary is implemented in v17.

[V17 focused checks](fixture-correction-v17.json) record all 17 verifier tests
passing, static checks and exact lock-text restoration. The prepared inspection
checker stopped on an unavailable Nix builtin before actual-record acceptance.
Its correction uses the pinned Nix NAR-hashing command; application files remain
frozen. At that checkpoint, actual source/identity checks, committed review, private-Git
agreement and construction were still pending. Their subsequent results are
recorded below.

## 10/100-machine replay results

All 28 warm cells passed in two runs, with 30 accepted pairs per cell and
no recorded error or mismatch among 1680 timed and 224 diagnostic/warmup
invocations. All paired median intervals favor Go.
[Curated distributions](replay-scale10-100-summary.json) retain full uncertainty,
CPU and scoped RSS. Warm median ranges from the two runs, in milliseconds:

| Machines / workflow | Ruby | Go | Ruby p95 | Go p95 |
| --- | ---: | ---: | ---: | ---: |
| 10 / ls, full | 1272 to 1309 | 53.0 to 53.7 | 1398 to 1500 | 57.7 to 60.6 |
| 10 / status --generation none | 1785 to 1981 | 218.6 to 224.5 | 1986 to 2591 | 244.0 to 268.4 |
| 100 / ls, full | 1307 to 1368 | 60.9 to 64.0 | 1454 to 1469 | 67.5 to 70.2 |
| 100 / status --generation none | 6168 to 6288 | 1280 to 1317 | 6456 to 6491 | 1364 to 1370 |
| 100 / runtime-kernels | 2257 to 2303 | 200.6 to 202.8 | 2416 to 2425 | 221.2 to 226.3 |

The larger status reduction exceeds the one-machine startup difference, but
these cells still use fixed-cost processes and the capture observer. They do
not measure remote SSH latency or real Nix evaluation. External calls and
original status concurrency remain unchanged.
Raw root: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-measurements-final-scale10-100`.

## 1000-machine replay results

All 14 warm cells passed across two runs, with 30 accepted pairs per cell.
The 840 timed and 112 diagnostic/warmup invocations contain no failed exits,
signals, recorded errors or mismatches. All paired median intervals favor Go.
[Curated distributions](replay-scale1000-summary.json) retain median/p95,
paired intervals, child CPU and scoped RSS. Warm values from both runs, in
milliseconds:

| Workflow | Ruby median | Go median | Ruby p95 | Go p95 |
| --- | ---: | ---: | ---: | ---: |
| ls, full | 1413 to 1421 | 156.3 to 158.6 | 1533 to 1604 | 164.2 to 166.5 |
| status --generation none | 62677 to 63656 | 11835 to 11843 | 70272 to 70317 | 11958 to 12042 |
| runtime-kernels | 13938 | 810.6 to 828.4 | 14258 to 14571 | 840.4 to 866.9 |
| Netboot hook adapter | 1353 to 1363 | 282.2 to 284.9 | 1458 to 1491 | 295.8 to 298.7 |

These are fixed-cost subprocess fixtures with the same external requests and
original concurrency, including the capture observer. They establish repeated
local scaling gains; they do not establish production fleet, WAN or deployment
performance. Complete replay totals are 5160 timed and 688 diagnostic/warmup
invocations across 86 paired cells. The 41 reference cases are separate parity
evidence and are not included in those counts.

Raw root: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-measurements-final-scale1000`.
The one-shot operation exited 0 after 7060s. The controller performed a brief
source-file search near its start, and the watcher took occasional artifact-size
readings before switching to lightweight progress reads. Shared-host/controller
activity limits causal attribution of small differences; it is not erased from
the retained samples.

The canonical fixture correction is committed at `278ec81a77230f9a255d4fe4223c23f5c553f8cb`.
Its 17 focused tests and all nine exact-producer/source verification stages passed.
The [source acceptance receipt](fixture-source-acceptance-v17c.json) records four
empty-reference normalized trees, eight actual NAR hash commands and unchanged
clients. The subsequent owner-executable correction and affected reviews are closed;
this receipt remains source evidence, with later gates recorded below.

The fetched-input correction is committed and independently reviewed at
`1d088845df8276514d5d2e37c8262dc68090e30a`, with no new findings.
[Producer acceptance](fixture-source-acceptance-v19b.json) verifies the corrected
rollback derivation against the runtime flake while preserving all other
producer fields and measured clients. [Fresh private Git checks](fixture-host-git-acceptance-v19b.json)
pass at all four scales. These are untimed fixture checks.

The initial corrected image dry plan was [refused](image-prerequisite-refusal-v19b.json):
1,175 of its 1,185 planned derivation names are present in the retained v5 graph,
but cached output availability is incomplete. That refusal led to the bounded exact signed-cache recovery recorded below;
it did not authorize compiler/bootstrap work.

Exact cached-output recovery and [prerequisite retention](image-prerequisite-retention-v19b.json)
reduced the fresh offline image plan to [26 accepted local derivations](image-build-plan-acceptance-v19b.json).
[Construction](image-construction-v19b.json) built those26 derivations offline
in155.015s; [archive checks](image-archive-acceptance-v19b.json) verified regular
working files, exact producer bytes and client wrappers. The [fresh import](image-import-acceptance-v19b.json)
passed in270.022s. The first N1 calibration then failed before timing at the
final manifest receipt after1375.108s. All four untimed runtime/source records
and traced status bytes/request argv match; the fixed manifest symlink was
rejected only when hashing the receipt. [Failure evidence](real-n1-receipt-failure-v19b.json)
retains the raw run. No sample/result is accepted. Its now-unused bulk storage
was removed under the user's disk-cleanup instruction, preserving diagnostics.
The receipt correction is committed at
`f11172130d246f47b88d2cdc013e729a8547a10d`. All 22 actual-shell setup tests,
active hooks, independent four-lane/history review and three CI workflows pass.
[Fix verification](manifest-receipt-implementation-v20.json). Its
[replacement image](image-construction-v20.json) built exactly 17 small
derivations offline in 145.014s; the [archive audit](image-archive-acceptance-v20.json)
passed in 17.062s and verified the changed entry, unchanged manifest/clients and
40 regular writable work files. The [fresh import](image-import-acceptance-v20.json)
passed in 255.022s, retaining one new private serial store. The first one-node
calibration is accepted below; the remaining serial runs continue under the
existing capacity monitor. Each result requires its own automatic fresh receipt
and complete sample checks. Three obsolete bulk stores were removed under the user's cleanup
instruction, while diagnostics and required source/Nix roots were preserved.
[Cleanup evidence](temporary-storage-cleanup-2026-10-10.json).

## First completed real N1 run (repeat pending)

The first warm run passed its automatic final receipt and lead source/isolation/
cache/diagnostic-argv checks: 297 records, including 270 timed records and 27
warmups, with zero failures or mismatches. Capture duration was 13,491.042s and
includes untimed setup/traces. [Acceptance](real-n1-runtime-acceptance-v20.json)
and [distributions](real-warm1-summary-v20.json) retain source hashes and limits.
Median Ruby/Go wall times: help 1133.17/16.00ms; ls 26621.51/25271.15ms;
status-none 61342.81/60164.62ms. All are one-run results; the remaining serial
warm2/fresh1/fresh2 batch is running before repeatability conclusions.
Shared image/page cache and the ownership observer remain in scope. The unchanged
Ruby-only generation/no-op cells are separate baselines, not Go comparisons.
