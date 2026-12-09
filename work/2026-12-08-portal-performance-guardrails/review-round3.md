# Independent final review, third pass

No Blocking, Important or Advisory findings in the four requested lanes.

The retained independent reviewer `/root/guardrail_review` performed this review
directly. Native thread `01a25704-488f-7f80-a11b-ea2729f4c63a` remains the same
reviewer; current turn `01a25790-8baf-7d71-94ab-d26a724425ad` records
`gpt-6.1-sol`, `xhigh`, danger-full-access and approval never. I verified those
settings from the native turn record and checked the installed `8fny1rpf`
catalog: default development team `delegated`, review-purpose role
`gpt-6.1-sol`/`xhigh`, execution access `full_access`. Catalog file SHA256 remains
`21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`.
Only review records have been authored by this reviewer; independence is intact.
No source edits, nested agents or long checks. Overall risk remains high because
roster reads feed identity/admission and the complete series includes maintenance
fence changes.

## Whole series and consumer history

- Runtime: `afc4183f6528482ec51a87506ac492473e08cdbe` to
  `eb8c9cdd4f253acbe87547d75d13f336b76c18cf`. Complete series:
  `f7d8ff46` maintenance wire reuse/tests; `e7587826` contributor guide;
  `1df0bc8a` busy current-lead preflight/tests; `eb8c9cdd` roster reuse/tests.
- Workspace: `21e31fb356176ce9980485fab555458e49b52363` to
  `7deea4875690ea412ba6849ddf58f30764696de8`, one final nested-runtime pin.
- Configuration: `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa` to
  `d9955b7412a952a35285cae1927df07b7b1d3e25`, one final runtime pin and complete
  generated base-to-final changelog.

Inspected the complete commit lists/final diffs, latest implementation and
adjacent reader/update consumers. Earlier runtime behavior is preserved and the
deployed `1df0bc8a` is an ancestor. There are no obsolete approaches, fixups,
transitional compatibility paths or unrelated bundled behavior. No migrations,
schemas, persisted-format or protocol changes in the entire series.

Workspace `37de0ecbe` is superseded by `7deea487`; configuration `f951cf2f` and
`82eb1c1b` are consolidated into `d9955b74`. Each consumer has exactly one final
update in its logical runtime stream. Both locks change only the runtime node,
selecting `eb8c9cdd` with
`sha256-kkkj73oiGsxIeujeLfkZDxv/9ddzPy4V6FMoHpVOCyM=`. Extension, native,
codex-web, sibling inputs and follows paths are preserved. No redundant pin
stream remains; prior exact deployed revisions stay in rollout records rather
than requiring intermediate pin commits.

## Lane conclusions

General: the change fits the continued CPU optimization request. The regression
gate uses real warm file reads at one and 64 members against cold decoding and
validation. Supplied negative-control evidence fails both budgets when cache
lookup is bypassed. Tests cover cold/warm mutation isolation, changed caller
workspace/root, discover mode, same-size/mtime replacement, malformed syntax,
invalid semantics and native fork metadata, deletion/recreation, retention bounds
and concurrent updates. Source worktrees are clean and all intended edits are
committed.

Architecture and repetition: `Store.load` owns roster decoding for route reads,
retained observation, presentation and `Update`. The local cache sits at that
owner without changing consumer interfaces or duplicating route/authority policy.
The existing wire-certificate helper does not own decoded multi-entry rosters;
the small cache needs its own value-copy and retention semantics. No speculative
framework or backend branch was added. Current mutable fields are fully detached:
`Members`, each `RemovedAt`, `ForkSource`, and its `Members`. The remaining roster
fields are value types or immutable strings. Both cold publication and warm
return isolate mutable caller/Update inputs from retained state.

Scope and proportionality: the measured recurring roster decoder justifies a
bounded local optimization. FIFO eviction, eight entries, 1 MiB of exact input
bytes and 128 total decoded members per retained object constrain lifetime and
shape without tracking every session or changing polling. Inputs exceeding
retention bounds retain ordinary acceptance and decoding. The 82-line helper and
focused correctness/performance tests are proportionate to these concrete
invariants. No optional hardening, new scheduler or parser implementation appears.

Risk and compatibility: each load still opens/reads the current file under the
existing size limit, derives discover-mode root from that read and calls the
existing `Roster.Validate` with the current workspace/slug/root. Exact complete
bytes select a prior successful decode; existence, errors, route resolution,
binding authority and admission are not cached. A malformed native fork extension
cannot enter the cache because its existing decoder must first succeed. Cache
map/order/copies are mutex-protected, without file or native work inside that
mutex. Concurrent cold decoding may repeat but cannot substitute a different
record or publish caller mutations. Existing Update locking, validation and
atomic persistence remain unchanged. The cache writes no state, so predecessor
packages read identical files and ordinary compatible forward package selection
retains its recovery behavior. Earlier maintenance and preflight invariants are
unchanged.

## Documentation and verification

Placement/preservation conclusion: README and AGENTS still route contributors to
`docs/how-to/portal-performance.md`, which already explains exact-byte keys,
bounded memory, detached results, fresh context and deterministic checks. The new
source comment and tests appropriately own this cache's limits and implementation
invariant. No additional broad product page is necessary. Existing feature,
upgrade, recovery and opt-in benchmark guidance was neither moved nor removed;
individual measurements and rollout status remain in this initiative. No
documentation exception or preservation gap found.

Independently ran on committed `eb8c9cdd`:

```sh
nix develop --command go -C portal test -mod=readonly ./internal/teamruntime -run 'TestRoster(Unchanged|Warm|Cache)' -count=1
```

Passed, test execution 0.449 s. Inspected focused/negative-control evidence and
`round3-checks.log`: full teamruntime race suite passed (29.587 s), and three
diagnostic samples show warm 0.701–0.726 ms / 225–226 allocations versus cold
3.138–3.337 ms / 873 allocations. `git diff --check` passes for all exact ranges.

Residual performance/delivery limits: the benchmark's warm arm includes file
I/O while its cold arm measures parser plus validation. Its 235.3 KB warm versus
207.8 KB cold allocation totals are not equivalent complete-load workloads and
do not establish the old/new whole-service allocation or GC difference. Cache
misses add lookup/publication/copy work; eight entries may churn across the 207
retained files. The cache therefore remains a measured local hypothesis until
the deployed CPU/GC comparison. The fresh baseline is 179.70% process CPU; the
user's sustained-below-100% target is not yet demonstrated. Final-head CI,
composed build, authorized activation, continuity checks and comparable process
CPU/no-inherit profiles remain necessary. This review grants no merge approval
or machine-claim release.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
