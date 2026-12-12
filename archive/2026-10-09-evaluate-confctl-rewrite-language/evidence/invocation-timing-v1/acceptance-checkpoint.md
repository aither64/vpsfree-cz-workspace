# Invocation timing results and remaining comparison

Core `009ca80cfca39634fc72e38b4002108a94194796` and configuration
`0d20866cb59da7761d69cfe076e55f8e779bc843` are published feature heads. Fresh SSH
readbacks match them; both default branches remain unchanged. Both feature
worktrees are clean. All 952 core and 484 configuration disk/index/HEAD entries
match their accepted inventories, and all eight user runtime entries are preserved.
No default integration or host deployment occurred. Session remains open.

Canonical task order is Building, Fetching, optional nix build, nix eval. One
invocation clock supplies local Started/Elapsed across views and one final
original-stderr report after joined cleanup. Phase elapsed times use unions;
prompt reads are separate, overlap is explicit, and Other excludes the combined
work/prompt interval. Per-path timers were dropped. Nix argv, parsers, raw
log/capture bytes, public SDK and dependency graph retain their existing behavior.
Lasting behavior is documented in core docs/live-operations.md.

Independent reviewer0 assessed all four lanes at High risk, complete history,
repeated update streams and migration provenance. Both Important findings were
corrected narrowly: executable signal status resolves before report freeze, and
the retention subprocess helper preserves raw stderr plus a validated footer/body.
Direct remediation checks passed under mandatory-review steps 9/10. Original
findings remain in review-report-v1.json; review-disposition.json records their
accepted corrections rather than a new no-findings review. NO MIGRATIONS.

| Verification | Result |
| --- | --- |
| Corrected focused / broader affected quicks | 68 / 387 named passes, no failure or skip |
| UI / Ruby specs / Ruby lint | 175 passes / 66 examples pass / 97 files, no offenses |
| Fresh production PTYs | 58 pass, no failure or skip; 36.107 s |
| Full native | 3,490 pass, 15 environment-gated skips, no failure; 152.699 s |
| Full race | 3,490 pass, 15 environment-gated skips, no failure; 1,138.8 s |
| Hosted Go run 39065859609 | All actual amd64 and ARM64 steps pass |
| Ordinary bootstrap and final products | Package checks, helpers, licenses/notices/docs/help/closures and SDK content pass |
| Final configuration | All ten package/registry/shell/offline trust stages pass; 462.310 s |
| Installed acceptance | 26/26 pass, no failure or skip; native VM 257.328 s; strict raw frame/footer verifier passes |
| Supplemental actual executable signals | Normal INT/TERM exit 1; prototype INT/TERM exit 130/143; all four pass |

The supplemental signal probe reached the actual initial confirmation with an
open zero-byte stdin pipe, bound the reached ELF/PID/start/session, delivered one
direct OS signal, and validated exactly one canceled footer matching native exit.
Streams stayed separate, no connection effect occurred, logs remained retained,
and all owned process sessions joined without emergency cleanup. Initial fixture
failures remain failed evidence. The exact inventory derivation, Bash sandbox
input context and runtime closure were qualified before the successful v4 run.
These four rows cover initial pipe confirmation; production PTY and installed
coverage remain separate. See actual-signal-v4/result.json.

## Requested WITH/WITHOUT --prebuild comparison

**Not run; intended supporting runner revision/path required.** The selected
vpsadminos67fcc runner, actual installed executable/library and available
canonical local master/staging refs lack `--prebuild`. The user clarification
remains pending. No speedup or slowdown can be concluded from current evidence.
The installed acceptance's 257.328 s is a baseline observation, not a paired
benchmark result.

The [bounded plan](../../prebuild-comparison-design.md) selects exactly one
existing delivery_installed script, the same qualified executable for both arms,
A1/B1/B2/A2 order, fresh guest state and existing store contents. It records
monotonic totals, pair deltas/percent, medians/ranges, outcomes and disk peaks.
It requires at least 100 GiB free to start, an 80 GiB hard floor, at most 12 GiB
owned scratch, frequent disk/inode samples, no acquisition surprises or kernel
builds, and cancellation only of the owned run. No benchmark source or pins changed.

## Disk and operator follow-up

The completed owned installed guest's 8 GiB disposable disk was removed after
native completion and process-reference checks. Raw host logs were copied and
hash-verified; all captures, state metadata, selections and immutable store images
remain retained. Protected non-guest process inspection limits and two early
no-mutation cleanup guard failures are recorded honestly. No global GC, foreign
state, session, worktree or ref cleanup occurred. Available space is now about
117 GiB with 50.6 million free inodes; this is a snapshot, not a reservation.
See installed-disk-retirement-v3.json and final-readback-v3.json.

Next: obtain and qualify the intended `--prebuild` producer, execute the bounded
comparison through a fresh Luna/low watcher, then append the measured results.
The operator visual walkthrough also remains: leave the old configuration shell
and enter `nix develop --no-write-lock-file` in the same configuration worktree
before testing the final presentation. No verification operation remains running.
Benchmark and manual acceptance remain pending; no merge-readiness claim is made.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
