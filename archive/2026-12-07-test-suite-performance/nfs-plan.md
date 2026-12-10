# Current NFS cancellation runtime plan

Plan only, 2026-12-07; implementer0 package for architect0. No implementation, tests, builds, Nix evaluation, dispatches or commits. Runners and prebuild memory batching remain fixed. Current remote `staging` was read at **[`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`](https://github.com/vpsfreecz/vpsadminos/commit/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70)**. Source references below use that exact head; historic durations retain their original heads.

## Recommendation

Keep the full NFS test's **25 cycles per protocol** and existing safety assertions. The smallest practical primary plan is the selection owner's shared policy: run full NFS for relevant changes and scheduled/manual full coverage; omit it only for changes that the approved selection policy establishes as unrelated. This improves feedback on unrelated changes without changing what a completed full NFS result proves. A selective green run must say NFS was not exercised; it must not claim full-suite coverage. Unknown relevance should retain full coverage. Architect0/implementer3 own the common selection interface and its exact path mapping; avoid an independent NFS-only classifier.

Within full NFS itself, keep the present single fixture initially. Use existing resource-aware scheduling to avoid late admission where practical (implementer2 owns that design). Do not promise that this shortens a run when NFS already starts immediately or another case is the last finisher. Consider protocol isolation only as a later measured alternative if full NFS remains the critical path. A reduced-cycle quick profile is an **optional explicit coverage-policy decision**, not an assumed change to ordinary CI or a necessary prerequisite for the primary plan.

## What the current test actually does

- [`nfs-cancellation.nix`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/osctl/nfs-cancellation.nix#L1) uses the selected stable kernel release/revision, one normal tank VM, NFS server/exportfs and disabled livepatching. The guest verifies its release and source revision before examples.
- [`nfs-cancellation-common.nix`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/osctl/nfs-cancellation-common.nix#L660) contains one `testScript` with four protocol contexts: **3, 4.0, 4.1, 4.2**. Examples within each context have defined order; observed context order varies. All run serially inside one VM. Retained successful logs report **66 examples**.
- [`25.times` lies inside that protocol loop](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/osctl/nfs-cancellation-common.nix#L1431): **100 forced stop/restart cycles overall**, not 25 overall. Each cycle blackholes client traffic, starts a dirty writer, waits 5 seconds, verifies noncompletion, stops the client, restores networking, starts/remounts the client, verifies fresh cancellation controls and writes a new marker.
- [`start_writer`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/osctl/nfs-cancellation-common.nix#L626) recreates a 16 MiB random payload and starts a writer on each call. Its readiness marker means the shell has started; it does not prove that the writer is blocked in the intended kernel path.
- Other per-protocol examples cover final-unmount lifetime, sibling-client isolation, blocked mounts, graceful fallback, remote locks, processless network namespaces, terminal admission, daemon restart, PID1/dirty-descriptor exit, root-only controls, shared-superblock draining, racing mounts, idempotency and working restart/data integrity. Two NFSv3-only examples exercise failed RPC-auth setup and legacy NLM teardown. They are distinct assertions, not interchangeable repetitions.
- The [ordinary test registration](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/all-tests.nix#L232) includes `osctl/nfs-cancellation`; common fixture tags are `ci`. The [documentation](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/docs/os/testing.md#L390) says “25 forced stop/restart cycles”; any implementation should clarify **per protocol** rather than silently weaken that claim.

## Observed cost, correctly attributed

Source: retained job logs already collected in [run-timings.md](run-timings.md); no new timing campaign. These heads precede current staging. They establish historical cost and structure, not a measured runtime for current head.

| Successful run / head | Full NFS case | Four serial 25-cycle examples combined | Share of NFS case | Other NFS setup/examples/cleanup |
| --- | ---: | ---: | ---: | ---: |
| [44221856155](https://github.com/vpsfreecz/vpsadminos/actions/runs/44221856155/job/134526873660), `ccd51ed38ebffa2e744f7f8847668bc2e3413378` | 4006.46 s (66:46) | 2196.78 s (36:37) | 54.8% | 1809.68 s (30:10) |
| [47744728293](https://github.com/vpsfreecz/vpsadminos/actions/runs/47744728293/job/146394764427), `5464ed3bc5265d48bf3879ec674e34c150c66f13` | 3794.63 s (63:15) | 2209.42 s (36:49) | 58.2% | 1585.21 s (26:25) |
| [47829589381](https://github.com/vpsfreecz/vpsadminos/actions/runs/47829589381/job/146680035275), `e5c0b2c82c4da0de069ba481c630f1f88f1a492b` | 4908.39 s (81:48) | 2573.42 s (42:53) | 52.4% | 2334.97 s (38:55) |

Summing these four examples is valid **inside this serial NFS test**. Their duration must not be added to other concurrently running test cases as workflow wall time. Full test runtime and preparation remain separate; these NFS times exclude the workflow's 29–32 minute prebuild phase.

The 100 explicit 5-second sleeps contribute a **500-second minimum**, only a fraction of the observed 2197–2573 seconds of cycle work. One 25-cycle example took roughly 500–780 seconds in these logs; stop/start, remount, namespace/control checks, command overhead and contention account for the remainder. Removing sleeps cannot legitimately be advertised as removing the full 37–43 minutes.

On November 18 NFS started at runtime start and ended before persistence-upgrade, so reducing it would not automatically shorten the workflow. On December 7 run 47744728293 NFS was admitted 30:06 into runtime and finished last. Scheduling and per-case cost are separate levers. The fixed smaller runner has only **38.8 GiB** of runtime pool memory; typical NFS VM reservation is **8 GiB / 4 CPUs**. Hardware changes are outside this plan.

## Bounded alternatives and tradeoffs

| Option | Useful result and limit | Recommendation |
| --- | --- | --- |
| Full NFS on relevant changes plus scheduled/manual full runs; skip only proven-unrelated changes | Preserves current full-test assertions and repetition depth when run; skipped commits lack NFS evidence | **Primary:** reuse common selection policy, conservative fallback and explicit coverage report |
| Earlier admission of full NFS within fixed resources | Avoids an avoidable late tail; no gain guaranteed when it already starts early or another test dominates | Coordinate with scheduler owner; no special unsafe oversubscription |
| Reuse payload/setup work that has no assertion value | Potentially avoids repeatedly generating 16 MiB random input and some host round trips | Small follow-up only after a focused command-time sample; preserve fresh markers, dirty-write conditions and successful-write integrity checks; expected saving currently unknown |
| Replace arbitrary wait with a positive blocked-writer readiness oracle | Could stop waiting once the intended kernel condition exists; requires a reliable witness and same race/aging contract | Do not remove the 5-second delay based only on `nfs-started`; retain existing deadlines and any required soak semantics; validate readiness first |
| Independent VM per protocol, each retaining all its examples and 25 cycles | Can overlap protocol contexts; duplicates VM/server/two-container/APK/trace setup and changes cross-protocol fixture history | Optional later measurement; not the smallest first change and no fourfold speedup claim |
| Quick profile: 3 cycles per protocol, full semantic examples/protocols, separate full profile: 25 | Quick proves 3 repeated cancellation/restarts per protocol, **not** 25-cycle stress endurance; full still proves current depth | Optional policy decision only; unnecessary to impose on every unrelated push if selection skips NFS entirely |

### Why shared-fixture parallelism is unsafe

Do not set `testScriptJobs > 1` or run protocol contexts concurrently on the same VM. They share `nfs1`/`nfs2`, fixed server/client addresses and files, host iptables, osctld restarts, namespace cancellation controls and fixed trace-instance names. Safe protocol concurrency requires **separate managed VM fixtures** with independent guest state, e.g. a `make-template.nix` protocol argument and registration instances backed by the common source. Kernel identity, cleanup and all protocol-specific assertions must remain.

Four independent 8 GiB VMs need 32 GiB of reservations. On the fixed 38.8 GiB pool they leave only 6.8 GiB, insufficient for another typical 8 GiB test. This may occupy almost the whole pool, delay persistence/other tests, and duplicate setup/prepared image definitions. Two groups require 16 GiB but retain serial protocol work inside each. The scheduler must admit only groups that fit; grouping is a benchmark choice, not a reason to raise resource limits or bypass prebuild batching. Use the existing unsplit full fixture as the comparison until equivalence and net workflow benefit are demonstrated.

### Optional repetition-profile contract, if explicitly chosen

Use one common cycle-count parameter with default **25**, bounded positive integer validation, and named profiles (`quick=3`, `full=25`) resolved through the shared selector. Keep all four protocols and all existing semantic examples; change only the repeated-cycle loop depth. Reject invalid or ambiguous inputs; do not silently interpret a malformed value as lighter coverage. Print profile, stable kernel identity, protocol set and actual cycle count in the log/summary; the example name must report its actual count rather than always say 25. Select at most one profile per NFS fixture in one workflow so full runs do not duplicate quick work. Preserve the current full semantics for ordinary full-suite/manual invocations unless the approved policy explicitly says otherwise.

A linear arithmetic illustration from historical serial-cycle costs would remove about 32–38 minutes of **case work** when changing 25→3; it is not a forecast or benchmark. Remaining semantic/setup work was another 26–39 minutes, and other tests overlap. This is why a quick profile on every unrelated push may be a worse primary policy than skipping unrelated NFS entirely.

## Future implementation acceptance and bounded checks

These are proposed checks; **none were executed for this plan**.

1. Record the approved coverage policy in the architect's design: full relevance triggers, conservative unknown handling, scheduled/manual full cadence and exact quick-profile claims if enabled. Kernel release/revision/pin/config changes, NFS/kernel cancellation implementation, osctld stop/namespace/recovery paths, exportfs, the NFS fixture/helpers and relevant shared runner/VM machinery need conservative full coverage. The selection owner owns this list rather than duplicating it here.
2. Before expensive runs, use existing selector/list checks to show the intended NFS instance/profile/protocols and cycle count for relevant, unrelated, unknown and manual-full inputs. Full selection must still include all four protocols and 25 cycles per protocol; skipping or quick selection must be visible. Check invalid profile/count inputs and avoid duplicate quick/full selection. These are selection/configuration checks, not a new verification framework.
3. For any setup/readiness edit, run the focused changed scenario on a fixed runner before full qualification. A readiness optimization must observe the blocked kernel condition and still fail when that condition is absent; shortening timeouts or dropping the waiting-state assertion is not acceptance.
4. Run one current full NFS qualification at the final implementation head with identical runner limits/prebuild settings and retain per-example durations, profile/protocol/cycle receipts, actual guest kernel identity and cleanup/kernel-health results. If protocol isolation is tried, compare complete assertion identities and per-protocol 25-cycle coverage with the unsplit fixture, then measure **whole workflow** completion, peak reservations and added preparation/setup rather than adding parallel job times.
5. Keep existing failure/cleanup behavior and successful transfer integrity checks. Update the owning testing documentation with exact selected coverage. Independent final review follows completed substantive implementation, quick checks and ordinary workspace policy; this planning note alone does not trigger review.

Existing per-example timing logs already isolate repetition cost. Add only a small profile/cycle receipt, or per-cycle phase timing if stop/start attribution remains necessary during implementation; a new telemetry or benchmark subsystem is unnecessary.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
