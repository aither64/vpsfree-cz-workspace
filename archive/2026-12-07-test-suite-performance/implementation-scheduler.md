# Shared scheduler implementation evidence

Owner: implementer2. Package ready for lead acceptance; no push, integration,
deployment, CI dispatch or VM integration test was performed.

## Revision and scope

- Repository/worktree: `vpsfreecz/vpsadminos`,
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos`.
- Branch: `2026-12-07-test-suite-performance`.
- Base: `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`.
- Scheduler head: `078164c443cb7014b76c84b6ac663f86c2a7aef0`.
- Commit: `test-runner: queue parents by cost with random ties`.
- One coherent commit, 17 files, 297 insertions / 9 deletions. No migrations,
  persistent formats, transitional implementations or obsolete dependency pins.
  An initial local commit-message width warning was corrected immediately by
  amend; only the final logical commit remains in the feature history.

The implementation follows current `design.md`: positive integer parent
`schedulingCost`, absent/default rank 10, descending exact-cost groups with one
uniform shuffle per group, unchanged script shuffle, and
`--test-order cost-random|random` with grouped ordering as the default. Explicit
invalid costs and unknown modes are rejected. No jitter, seed interface,
per-script cost or aggregation, selector, workflow input or runtime database.

The first-fit resource scan, reservation/release/wakeup behavior, oversized-alone
fallback, preparation batching/roots and native result callbacks were untouched.
Focused subsets keep their whole-parent rank. Old metadata defaults to 10;
old providers accept unknown test attrs but ignore them until provider adoption.

## Owned changed files

| Area | Paths |
| --- | --- |
| Nix metadata | `tests/make-test.nix`, `test-runner/nix/lib.nix` |
| Ruby model and ordering | `test-runner/lib/test-runner/test.rb`, `test-runner/lib/test-runner/test_list.rb`, `test-runner/lib/test-runner/executor.rb` |
| CLI | `test-runner/lib/test-runner/cli/app.rb`, `test-runner/lib/test-runner/cli/command.rb` |
| Specs | `test-runner/spec/support/fake_test_helpers.rb`, `test-runner/spec/test_runner/test_spec.rb`, `test-runner/spec/test_runner/test_list_spec.rb`, `test-runner/spec/test_runner/test_metadata_nix_spec.rb`, `test-runner/spec/test_runner/executor_spec.rb`, `test-runner/spec/test_runner/cli/app_spec.rb`, `test-runner/spec/test_runner/cli/command_spec.rb` |
| Documentation | `AGENTS.md`, `docs/os/testing.md`, `test-runner/man/man1/test-runner.1.md` |

Documentation explains the ordinal field, common 1/5/10/20/50 bands, evidence
and maintenance rules, focused subsets, random opt-out and resource backfill.
The testing guide also incorporates implementer1's canonical umbrella-script
diagnostic selectors. Per-run calibration remains in session records.

## Checks and results

Focused command from the OS worktree:

```sh
nix develop .#test-runner --command bundle exec rspec -I test-runner/spec \
  test-runner/spec/test_runner/test_spec.rb \
  test-runner/spec/test_runner/test_list_spec.rb \
  test-runner/spec/test_runner/test_metadata_nix_spec.rb \
  test-runner/spec/test_runner/executor_spec.rb \
  test-runner/spec/test_runner/executor_regression_spec.rb \
  test-runner/spec/test_runner/cli/app_spec.rb \
  test-runner/spec/test_runner/cli/command_spec.rb --format progress
```

Result: **110 examples, 0 failures**, 2.65 seconds, RSpec seed 1003. Log:
`/tmp/2026-12-07-test-suite-performance-scheduler-quick-final.log`.
The final subsequent edit removes only an unnecessary RSpec describe subtitle
to satisfy lint; assertions and production source are unchanged.

Coverage includes real Nix configuration and ordinary/template metadata export,
legacy default, explicit invalid values, no script-cost inheritance, seeded
within-group permutations and descending ranks, uniform opt-out, focused subset,
the existing backfill/wait/oversized cases, CLI parsing/pass-through and unchanged
prebuild options. The Nix metadata fixture has no machines and performs no builds.

`nix develop --command nixfmt --check tests/make-test.nix test-runner/nix/lib.nix`
passed. Focused `bundle exec rubocop` on the 12 owned Ruby files passed with no
offenses; full command/output is retained in
`/tmp/2026-12-07-test-suite-performance-scheduler-rubocop-final.log`.
Owned `git diff --check` and staged `git diff --cached --check` passed.

The normal hooked commit and message-only amend both ran Nixfmt, RuboCop and
required KernelEntryCorrectness successfully. The final amend also passed all
commit-message hooks without warnings. Log:
`/tmp/2026-12-07-test-suite-performance-scheduler-commit-final.log`.
Hooks were installed/signed and registration recovered by implementer1 before
project mutations; the active pre-commit entry was verified in the canonical
bare repository's hooks directory.

Initial failures and resolution:

- A fresh operation-scoped watcher ran the exact focused command once and ended
  after 28 seconds with 0 examples / 7 load errors: `libosctl/native` was absent.
  Utility `/root/scheduler_quick_checks`, `gpt-6-luna` / low, fresh context,
  installed full-access policy. Package:
  `/nix/store/2y1nzc2f48vivby90fxc7j7kjlsl3qbs-dev-workspace-0.2.0`, validated
  `utilities.verification_watcher` and matching utility TOML. Log:
  `/tmp/2026-12-07-test-suite-performance-scheduler-quick-1.log`.
  Watcher process/session completed; no operation remained running.
- Applied the existing CI prerequisite from
  `.github/workflows/scripts/run-rspec-all.sh`: in the test-runner Nix shell,
  run `ruby extconf.rb` and `make` in `libosctl/ext/libosctl`, then copy
  `native.so` to `libosctl/lib/libosctl/native.so`. These are ignored native
  outputs; no tracked dependency files or kernels changed.
- Cached quick runs exposed new-spec fixture mistakes: one valid shuffle kept
  its input order, and the CLI action stub needed a real Proc/default call-through.
  Corrected those assertions/stubs, then the focused batch passed. RuboCop-only
  regexp/describe naming corrections were made before the hooked commit.

## Coordination, remaining checks and handoff

Only the 17 owned paths were staged. The index was empty before and after the
scheduler commit; implementer1's 97 annotation/retag files remained unstaged.
No foreign source or tracking paths entered this commit.

The first Git index/commit window is released to implementer1, together with a
narrow `docs/os/testing.md` window to remove obsolete exact 2abbe host-upgrade
test claims after the user's retirement direction. General upgrade lifecycle
policy and shared impermanence/recovery contracts must remain. Those retirement
changes belong to implementer1's following commit, not this scheduler commit.

Managed full-metadata operation 71 failed on an annotation expectation
(`osctl/ct-image-fetch` default 10 versus expected 5); that result is not passing
evidence. Implementer1 owns propagation/systemd placement diagnosis, retirement
and the relevant metadata rerun. The shared schema was unchanged during that
operation. The lead reported operation 71 terminal with all sessions joined;
vpsAdmin prepin operation 79 subsequently owned the single managed utility slot.
This package launched no further watcher.

The first same-session CLI handoff exited with a superseded-package-generation
refusal (session 6889). A fresh handoff completed successfully (session 6033,
message `1dc39996-117f-479a-a6ea-cc9dbeb6b57e`, delivery turn
`01a2526f-fcf6-79e1-8ff8-d3840b7dc1ee`). Both sessions are terminal; all Git and
check effects are accounted for. The lead also relayed the window release.

The combined OS branch still needs implementer1's committed deliverable,
lead acceptance, independent final review and the authorized longer/CI checks.
The lead owns branch publication after review; vpsAdmin adoption waits for that
reviewed published provider. No migration or production node rollout is required
for this scheduler feature. Capacity is available after this delivery.

Lead accepted the scheduler package at `078164c443cb7014b76c84b6ac663f86c2a7aef0`
after reading this evidence and targeted implementation diffs. No next package
is assigned; session and team remain unchanged.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/>

## December 8 bounded offline resource-fit diagnostic

Completed package: **reject the released FIFO/drain counterpolicy**. It moved
large parents earlier but increased modeled makespan and idle capacity in all
12 prescribed comparisons. This is a fixed-duration model result, not measured
CI speedup or a claim that current admission is optimal. No production/source,
Git/index, CI, Nix, VM, SSH or active-run inspection/action was performed.

Inputs: completed [47932611520/attempt1, job147042440285](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520/job/147042440285),
source `d1ef52fbace36e9f31b418ed0767f57fed6a5c95`, retained
`ci-performance-raw/vpsadminos-47932611520-attempt1-job147042440285.log` and
`native-inventory.json`; log SHA256
`6b9ed6ad2d9c6048a62278170a395ecce7c7775f13af937b42bf27418b6f83bc`.
Parent costs/resources corroborated against retained
`/tmp/2026-12-07-test-suite-performance-metadata/after.json`; every one of
108 request vectors agrees. All 311 unique selected script IDs match the
parent start lists, including all 12 guest-transition scripts.

Command: `python3 /tmp/2026-12-07-test-suite-performance-replay/replay.py`.
One small replay (0.18 seconds) compares exactly first-fit against FIFO/drain.
Disposable artifacts: `replay.py`, `parents.json`, `results.json`,
`parent-admissions.csv` in that directory. The CSV retains every parent
admission wait (all parents ready at zero after prebuild), fixed occupancy,
resources and finish for every policy/trace/seed. `results.json` also retains
all large-parent lists/timings and coverage/cap assertions. No permanent
simulator, tests, CLI or duration registry was added.

### Reconstruction and limits

Observed reservation→last-final-completion interval: 10952.976427 s.
First-fit reconstruction: 10952.964546 s
(error -0.011881 s); maximum absolute per-parent admission
error 0.016271 s. All 108 admissions occur in
exactly the observed order. At every reservation, active parent sums and count
match the logged post-reservation pool exactly (zero accounting mismatches).
No delay fitting, tuning or inferred release adjustment was used.

The console does not timestamp actual resource release. The model uses each
reservation→final parent completion interval as an observable lower-bound
occupancy proxy; it does not claim exact release precision. The 16.3 ms maximum
admission discrepancy supports this reconstruction at second/minute scale.
`driver/rspec` occupies one reservation for **6.164378 s**, including its first
failed attempt, five-second retry delay and final success; its displayed
0.05-second final-attempt duration is not its occupancy. No per-script release
is modeled. Real concurrency-dependent durations and external load remain
unmodeled; these observations cannot establish CPU/I/O contention.

Logged capacity is 39.4 GiB RAM, 115.8 GiB shm and 45 CPUs, with **no limit
updates**. Decimal GiB limits are rounded console values: ±0.05 GiB uncertainty
cannot change admission here because every request/sum is a multiple of 2 GiB;
RAM always admits at most 38 GiB and cannot admit 40 GiB. Maximum modeled RAM
and shm occupancy in all cases is 38 GiB; max declared CPU occupancy is at
most 36/45. No oversized-alone case occurred; both policies preserve that
fallback if no work runs and the head exceeds capacity. All pending work
finishes, without modeled oversubscription or deadlock.

### Two-policy comparison

The released reservation formula degenerates to **FIFO/drain**: if usage+head
already fails a cap, usage+head+any nonnegative candidate cannot fit. Thus the
model admits no later parent, including zero-resource work, until the head
fits; it has no adaptive backfill, time prediction, parameter or exception.
Current policy retains the first-fitting-parent scan. Both use identical
requests, durations, retries and queue order for each pair.

Each trace uses its observed queue and exactly five documented equal-cost
shuffles: **11, 23, 37, 53, 71**, using Python `random.Random(seed)` to shuffle
each descending exact-cost group. Seeds are diagnostic inputs, not a runner
seed API. Synthetic107 removes only `dist-config/nixos-persistence-upgrade`
and its twelve scripts; all remaining fixed occupancies/requests are unchanged.
Its times are synthetic, not current 9783 results or retirement savings.

RAM/shm idle values are GiB-hours; CPU idle is declared CPU-hours. Positive
Δ means FIFO/drain is slower. Admission wait is measured from the prepared
queue at zero; all per-parent waits are in the CSV.

| Trace | Equal-cost order | First-fit s | FIFO/drain s | Δ s | Idle RAM first→FIFO | Idle shm first→FIFO | Idle CPU first→FIFO | Max wait s first→FIFO |
| --- | --- | ---: | ---: | ---: | --- | --- | --- | --- |
| 108 observed | observed | 10953.0 | 11250.0 | +297.1 | 20.95→24.20 | 253.40→262.95 | 76.86→80.57 | 10876.9→11141.4 |
| 108 observed | 11 | 10932.8 | 11249.7 | +317.0 | 20.73→24.20 | 252.75→262.94 | 76.61→80.57 | 10856.7→11131.9 |
| 108 observed | 23 | 10931.6 | 11223.7 | +292.1 | 20.72→23.91 | 252.71→262.10 | 76.59→80.24 | 10855.6→11172.7 |
| 108 observed | 37 | 10947.2 | 11171.5 | +224.3 | 20.89→23.34 | 253.21→260.42 | 76.79→79.59 | 10871.1→11091.7 |
| 108 observed | 53 | 10925.2 | 11144.2 | +218.9 | 20.65→23.04 | 252.50→259.55 | 76.51→79.25 | 10849.2→11090.9 |
| 108 observed | 71 | 10933.9 | 11203.9 | +270.1 | 20.74→23.70 | 252.78→261.47 | 76.62→80.00 | 10857.9→11097.9 |
| 107 synthetic | observed | 9739.1 | 10027.8 | +288.6 | 18.45→21.61 | 225.14→234.42 | 67.08→70.68 | 9663.1→9919.1 |
| 107 synthetic | 11 | 9734.6 | 10066.7 | +332.2 | 18.40→22.03 | 224.99→235.67 | 67.02→71.17 | 9658.5→9987.5 |
| 107 synthetic | 23 | 9729.5 | 9947.0 | +217.5 | 18.34→20.72 | 224.82→231.82 | 66.96→69.67 | 9653.4→9896.0 |
| 107 synthetic | 37 | 9738.7 | 10033.0 | +294.2 | 18.44→21.66 | 225.12→234.59 | 67.07→70.75 | 9662.7→9904.5 |
| 107 synthetic | 53 | 9710.2 | 9979.7 | +269.5 | 18.13→21.08 | 224.20→232.87 | 66.72→70.08 | 9634.2→9926.4 |
| 107 synthetic | 71 | 9716.1 | 9990.7 | +274.6 | 18.20→21.20 | 224.39→233.23 | 66.79→70.22 | 9640.1→9903.3 |

### Large-parent tail and the tradeoff

Observed-queue projections below show first admission / final completion for
each request size, in minutes after runtime starts. Exact per-seed large-parent
metrics and identities remain in `results.json`.

| Trace | Policy | 16 GiB first/last min | 24 GiB first/last min | 32 GiB first/last min |
| --- | --- | --- | --- | --- |
| 108 observed | first-fit | 149.81/176.03 | 179.06/182.55 | 176.03/179.06 |
| 108 observed | fifo-drain | 90.67/184.78 | 167.55/176.80 | 156.26/159.29 |
| 107 synthetic | first-fit | 129.58/155.80 | 158.83/162.32 | 155.80/158.83 |
| 107 synthetic | fifo-drain | 72.79/164.41 | 147.18/156.43 | 135.89/138.92 |

FIFO/drain advances `osctl/ct-send-recv` by **59.14 minutes** on the observed
108 queue (56.79 minutes on synthetic107), but delays **85 parents** and moves
only 10 earlier in each observed-order projection. Zero-resource
`ebpf-livepatch` is delayed 181.06 / 160.69 minutes. The original final
32/24/24-GiB serial tail moves earlier, yet new low-rank work becomes the end:
`prometheus/exporters`, `osctl/pool/export-cleanup`, `kernel/namespaces`.
The observed queue takes **4.95 modeled minutes longer** (synthetic107 **4.81**);
all five shuffles regress too, by 3.65–5.28 / 3.63–5.54 minutes respectively.
Preventing bypass alone does not establish a net speedup.

Recommendation to lead/architect: reject this strict FIFO/drain candidate; do
not implement it or an arbitrary long/short slot cap on these results. This
concludes the bounded two-policy package; no parameter search or new policy is
implied. Let current 9783 attempt2 finish unchanged. Its terminal trace and
accepted same-worker comparison remain the separate production-decision input.
Capacity available after delivery; no pending local operation.

## December 8 NFS cycle mount observation implementation

Ready for lead acceptance and affected independent review; runtime remains
**unverified**. No VM, build, SSH, API, CI, push or consumer update was launched.
The current successor branch is `2026-12-08-test-suite-performance-memory-nfs`.

- Original delivery base: `9783ab9dafae103d6df34a2f3b02709f2df6c366`.
- Immediate base (accepted CPU-view local RAM commit):
  `fae5143d9f842e938c10dd92f0d3d88afc6a4d3e`.
- Final NFS head: `406b75524817c6205faa66a72aeddd448cb8e3d3`.
- Final tree: `678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`.
- Two files, 290 insertions / 5 deletions: common fixture
  `tests/suite/osctl/nfs-cancellation-common.nix` (46+/5-) and one 244-line,
  28-example spec `test-runner/spec/test_runner/nfs_cancellation_cycle_mount_spec.rb`.
  The spec covers the brief's required failure paths and actual 100-cycle calls;
  it adds no shared helper framework, runner interface or product instrumentation.

The original mount command and its timeout remain unchanged. The cycle-only
`mount_nfs(..., cycle:)` path obtains the already-required fresh init PID after
mount succeeds, reads `/proc/PID/mounts`, selects exactly one six-field record at
`/mnt/nfs`, and requires source `10.0.0.10:/srv/nfs-cancellation` and type `nfs`
(v3) or `nfs4` (v4.x). Existing soft/not-hard/not-softerr assertions still apply.
That same PID returns to the unchanged terminal-control checks. Invalid PIDs,
missing/duplicate/malformed records, unexpected source/type and failed commands
fail closed; there is no stale cache or fallback reader.

On cycle zero of each of the four original protocols, the original attached
`osctl ct exec ... cat /proc/mounts` reader also runs. Its selected record must
match all six fields, including exact path, source, type, option string and
trailing fields. No field or option normalization hides a mismatch. Success logs
`NFS cycle mount reader guard matched protocol=X init_pid=N`. All non-cycle
callers retain the original attached reader. There are four old cycle reads
instead of 100: **96 attaches removed**, without batching or timeout changes.

Source inspection cannot prove equivalence of the attached process and init
mount namespace/root rendering. Those four runtime guards are required before
accepting the optimization. Fresh lookup retains the pre-existing PID-race
boundary; indistinguishable PID reuse is not claimed solved. A dead/unreadable
proc entry fails via the existing machine-command failure.

### Quick checks and proof boundaries

Final command from the OS worktree:

```sh
nix develop .#test-runner --command bundle exec rspec -I test-runner/spec \
  test-runner/spec/test_runner/nfs_cancellation_cycle_mount_spec.rb \
  test-runner/spec/test_runner/nfs_cancellation_kernel_release_spec.rb \
  test-runner/spec/test_runner/nfs_cancellation_tenant_probe_spec.rb \
  --format progress
```

**59 examples, zero failures, 9.69 seconds**, seed 17863; log
`/tmp/2026-12-08-test-suite-performance-nfs-cycle-final.log`.
The 28 new checks execute the actual Nix-rendered helper with controlled machine
responses: valid v3/v4 records, invalid/zero PIDs, unreadable/dead proc read,
failed old-reader read, missing/duplicate/malformed path, wrong export/type,
root/path mismatch, option/trailing-field guard mismatches and hard/softerr
policy failures. Actual four cycle blocks execute against the fake commands,
proving 100 fresh PID lookups/unique proc reads, four original-reader guards,
100 five-second sleeps and reuse of each PID by its following control command.
Existing protocol cleanup is exercised after reader failure.

The real `TestEvaluator#test_script` dry registration retains the original
protocol order and all **66 examples**, grouped 18/16/16/16, including the two
v3-special examples, four 25-cycle examples, suite setup and four context
cleanups. Existing NFS specs retain the full exact example-name list, stable
kernel/source/ZFS tuple, ABI gates, failure precedence and cleanup. No guest,
hook or example body is executed by registration. Initial quick failures were
new-spec/lint issues only: the dry-registration harness incorrectly expected a
suite after-hook where the original fixture has context cleanup. It was corrected
to inspect the actual four context hooks. All original NFS checks passed.

`nix develop --command nixfmt --check tests/suite/osctl/nfs-cancellation-common.nix`
and focused `bundle exec rubocop` on the new spec pass; log
`/tmp/2026-12-08-test-suite-performance-nfs-cycle-lint-final.log`.
Staged diff whitespace checks pass. Normal commit hooks Nixfmt, RuboCop and
required KernelEntryCorrectness pass, as do all final commit-message hooks:
`/tmp/2026-12-08-test-suite-performance-nfs-cycle/commit-final.log`.
The initial local message width warning was corrected immediately by amend;
there is one final logical NFS commit, with unchanged tree.

The source proof in
`/tmp/2026-12-08-test-suite-performance-nfs-cycle/source-proof.json` reverses
only the helper change and single cycle callsite to reproduce the exact CPU
head fixture bytes. All payload generation/16 MiB size, writer readiness,
5-second wait, unfinished-writer check, stop/cancel/state/network/restart,
terminal assertions, marker writes, cleanup, deadlines and retry paths remain
byte-identical outside that bounded replacement. No selector/profile or other
fixture/topology edit is included.

Reuse accepted CPU metadata operation `6cc80b197c664d59b603a1dc1d41e06c`:
`/tmp/2026-12-08-test-suite-performance-cpu-memory/after.json`, SHA256
`22f535d7f0de48adee3811365561da564146c9f263da7f891ba307f5e2d4b71e`.
The only production edit is inside the NFS Ruby script string; outer attributes,
registration, machine config, kernel/ABI inputs and all other source are
unchanged. Discovery metadata does not export script bodies, so **173 total /
107 CI parents / 299 scripts** and every metadata record retain that receipt's
scope. NFS remains one CI parent/default script, one VM, RAM/shm 8192 MiB,
4 CPUs, rank 50 and one script worker. CPU-view's accepted two local 4096 MiB
values are preserved. No full-metadata re-evaluation or identical-image claim.

### History, handoff and bounded runtime proposal

The full feature series on `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` is:
`078164c44` scheduler, `b6e54a564` cost/kernel dedup, `d1ef52fba` host-transition
retirement, `9783ab9da` guest-transition retirement, `fae5143d9` local CPU RAM,
then `406b75524` NFS observation. No migrations, dependency/pin streams,
transitional fallback or superseded logical commits in this delivery series.
Rejected NFS split `e91` and routing `95` remain preserved outside this branch.
Consumer `72d2eb7` / provider `d1ef52` stays unchanged.

Implementer1 explicitly released its index window at CPU head before this
commit. Only the two assigned NFS paths were staged; the final worktree and
index are clean. This package's Git window is released. Lead owns acceptance,
affected independent review and any subsequent runtime launch; implementer1
prepares the one combined existing-runner invocation, without duplicate setup.

Proposed combined selector remains the already verified native brace pattern:
`{kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2,osctl/nfs-cancellation}` with
ordinary `ci` configuration, prebuild, fixed limits and existing failure
collection. Lead launches only after affected review. Require all original 66
NFS examples/100 cycles, exactly one guard for each `3`, `4.0`, `4.1`, `4.2`,
all 165 CPU-view examples, cleanup and no guest kernel/OOM failure. Full NFS
cycle marker commands still cover indices 0..24 for each protocol. Use existing
shell elapsed records for the four paired readers and total parent durations;
no profiler or timing service was added. Any guard/coverage failure rejects
this refactor; a pass would validate this invocation's equivalence, not promise
whole-CI savings. Capacity available after this delivery.

## December 9 frozen successor publication and CI selection

Publication package complete; one necessary changed-head full run is now the
lead's observation dependency. Publication is not full-suite success, merge
readiness, integration approval or a claimed full-CI speedup.

Verified before publishing:

- Exact clean source `406b75524817c6205faa66a72aeddd448cb8e3d3`, tree
  `678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`, successor branch
  `2026-12-08-test-suite-performance-memory-nfs`.
- Accepted independent CPU/NFS affected reviews in
  `review-os-cpu-memory-result.md` and `review-os-nfs-cycle-result.md`, with
  unchanged prior reviewed first four commits. All six logical commits remain;
  no source/index/commit/ref rewrite was performed for publication.
- Lead/architect accepted completed focused operation `6cc80b197c664d59b603a1dc1d41e06e`:
  CPU165/NFS66, 100 original cycles and four matching runtime reader guards,
  cleanup and normal guest exits. Matched reader observations sum 0.21 s versus
  10.93 s (98.08% reduction for those four reads). This justifies testing the
  changed head's full concurrency, not extrapolating a whole-suite saving.
  The dirty guest-build-info provenance limit remains in the owning focused
  result; clean checkout identity does not prove all evaluated inputs clean.

Fresh SSH `git --git-dir=repos/vpsadminos.git fetch origin` completed. Remote
`HEAD` remains `staging`, now `28f31fdb8af68ae522c246f1a333f37f33e94b58`:
exactly one commit after feature base
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`. Its only delta is `flake.lock`
(3 insertions / 3 deletions), advancing `nixpkgsContainerStable` from
`dd3cfcafd3168dacca0c76edcb40f60247041ade` to
`c8885d2a398f53541d10ffc942829889bb43c941`, with corresponding timestamp/hash.
The lead accepted retaining reviewed inputs frozen for this comparison. No
automatic rebase, lock refresh or additional review/check campaign occurred.
Fresh-target integration assessment remains a separate later obligation.

The named successor did not exist remotely. Publication command, executed once
from the owning OS worktree in the repository's Nix environment:

```sh
nix develop --command git push origin \
  refs/heads/2026-12-08-test-suite-performance-memory-nfs:refs/heads/2026-12-08-test-suite-performance-memory-nfs
```

Exit0, new branch created over `git@github.com:vpsfreecz/vpsadminos.git`.
Immediate fresh `git ls-remote` verified exact successor head406b75524, while
old published feature `2026-12-07-test-suite-performance` remains
`e91de4b5b9255ff2919aae2342a482e26164073b` and staging remains28f31fdb8.
Local delivery9783, explicit split experimente91 and rejected routing95 refs
remain intact. No force push, default push, PR, merge or ref deletion. The
normal push path was used without hook bypass; the declared repository hooks
have no extra push check that required another verification batch.

One bounded run-discovery query, with no active console reads or follow-up poll:

```sh
gh run list --repo vpsfreecz/vpsadminos \
  --commit 406b75524817c6205faa66a72aeddd448cb8e3d3 \
  --branch 2026-12-08-test-suite-performance-memory-nfs --limit 20 \
  --json databaseId,attempt,workflowDatabaseId,workflowName,event,headSha,headBranch,createdAt,status,url
```

All discovered runs are **push**, attempt **1**, created
**2026-12-08T23:39:23Z**, at exact406b75524 on the successor branch:

| Workflow | Workflow ID | Run ID / source |
| --- | ---: | --- |
| CI | 162100852 | [48188755744](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755744) |
| RSpec | 256961877 | [48188755724](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755724) |
| RuboCop | 163773839 | [48188755670](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755670) |
| Livepatch qualification | 418457006 | [48188755809](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755809) |

The feature's changed test/test-runner paths match ordinary push triggers.
Retain this one ordinary CI run and its required supporting workflows; no
manual dispatch, duplicate suite/build, rerun or second observer was started.
The workflow keeps empty test pattern/default `ci`, ordinary CI configuration,
`--jobs auto`, prebuild enabled for push, stop-on-failure false, full original
NFS100 cycles and the accepted CPU-view8GiB aggregate reservation. Expected
full selection remains107parents/299scripts from the accepted metadata receipt;
the actual CI execution must establish that count and final outcomes.
Upstream build, capacity queue and approximately2–3hour native workload remain
unknown until observed. No runner controls or resource changes were introduced.
Any failure or lack of useful improvement requires bounded diagnosis of retained
evidence; it supplies no automatic retry/tuning/partition authorization.

Lead received exact run identities for managed observation. Local worktree/index
and head/tree remain clean and unchanged after push. Portal repository tracking
still names the old feature ref; lead owns its supported reconciliation to the
published successor while preserving initial base and historical refs. This
package did not modify the manifest, registration, lifecycle or private state.
No consumer pin/default integration/admin action occurred. All local command
sessions completed; capacity available after delivery.

## December 9 full-CI failure: bounded causal packet

Diagnosis complete to the available evidence limit. Full CI
[48188755744/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755744/attempts/1)
at published `406b75524817c6205faa66a72aeddd448cb8e3d3` failed. The saved
provider annotation identifies **self-hosted runner communication loss**; it
does not identify why communication failed. No source fix or rerun is justified
by the collected evidence.

Implementer3 performed the sole shared terminal collection. This package read
those saved files and exact406 source via canonical-bare `git show`, preserving
owner1's two frozen local Livepatch diagnostic edits. No API/download/watch,
history collection, check/evaluation/build/VM/SSH/admin/profiling, source/index/
branch/ref, publication or CI action occurred here.

Evidence prefix:
`ci-performance-raw/vpsadminos-48188755744-attempt1-`.
The deciding saved files are `run.json`, `jobs.json`, `artifacts.json`,
`annotations.json`, direct-job metadata, job-log error, and extracted `logs/`.
Owner3 retains exact collection/timing/coverage arithmetic in its result packet.

### Established failure boundary

- Exact run/head/event: attempt1, head406b75524, ordinary successor-branch push;
  run and native job both report completed/failure.
- Build job147910717432 succeeded. Native
  [job147924037434](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755744/job/147924037434)
  was assigned `gh-runner1.int.vpsadminos.org`, runner ID10650.
- Native setup, checkout and `Prepare test state` report success. `Run tests`
  remains `in_progress`, with no conclusion/completion; upload, result
  evaluation, summary, cleanup and post-checkout steps remain pending.
- The saved annotation says: “The self-hosted runner lost communication with
  the server.” Its subsequent possible CPU/memory/process/network causes are
  generic guidance, not host measurements. Runner loss is the reported failure
  mechanism; OOM, CPU starvation, network fault, process termination and guest
  test behavior are **not distinguished** by this evidence.
- Native job-log retrieval returns HTTP404; the artifact list contains zero
  artifacts. The successful run-attempt archive is only10659bytes, SHA256
  `3a31a188895a3fb7b38aff7ab8c982003ff31fab0bbc8819dc905abc49aae076`.
  Its two extracted members are build-job `system.txt` and
  `1_Build OS and populate binary cache.txt`; no native console is present.
  An empty native-log destination is not a trace or negative assertion result.

Exact406 workflow source would upload logs, evaluate outcomes and attempt cleanup
on failure after successful preparation. The saved step states do not establish
that those actions ran. Provider job completion does not prove remote guests,
runner processes or state cleanup completed. No remote process action was taken.

### What cannot be concluded

No failed parent, script, example, assertion, command error, preparation/runtime
boundary, resource-pool snapshot or guest OOM/kernel event is available. Actual
full selection/admission/completion of107parents/299scripts is unverified.
Neither CPU-view's two4GiB guest outcomes nor NFS's66examples/100cycles/four
reader guards can be classified as passing, failing or reached in this run.
The prior focused CPU165/NFS66/100/four-guard pass remains evidence for that
separate invocation; it does not fill the missing full-run observations.

There is no established causal link to the CPU-memory or NFS-reader changes,
and unchanged source elsewhere does not establish an unrelated flake. The
separate supporting Livepatch startup/cleanup failure has its own diagnostic
owner and is not substituted for this native runner-loss mechanism. The native
job interval includes unobserved preparation/execution and cannot be treated
as successful runtime or a speedup.

### Smallest supported next step

No behavioral correction, timeout/resource/retry relaxation, new test or full
rerun is supported. A separately authorized evidence-recovery step should
recover **this exact job's** retained runner diagnostic journal/process exit and
native state before any destructive cleanup or repeat overwrites it. Target
repository109335108/run48188755744/attempt1 on runner10650, state basename
`os-test-runner-109335108-48188755744-1` under its configured `TEST_STATE_ROOT`
(default `/tmp`; the actual runner may override it). The native `test.log`,
prebuild log and per-parent config/console/shell/result files would locate the
last reached phase and any assertion. The runner service/host journal, exit
status and OOM/network evidence would distinguish the reported communication
loss causes. Exact absolute state root and post-loss process state are missing;
do not assume either from earlier runners.

Stop here if those retained records cannot be recovered: report the cause and
coverage as unresolved rather than inventing a source fix or re-running green.
This package launches no recovery action. Lead/architect decide any next bounded
release after this evidence limit. All local commands are terminal; capacity
available, no next package executing.

## December 9 exact native-state recovery (one SSH capture)

Recovery package complete. The single permitted authenticated SSH connection
succeeded; one bounded snapshot recovered native state. This does **not** make
the failed run complete or establish the communication-loss cause. No follow-on
assembly/diagnosis, source fix, rerun or administrative action is implied.

Exact argv (one attempt, strict existing known-host verification):

```text
ssh -T -o BatchMode=yes -o StrictHostKeyChecking=yes -o ConnectTimeout=10 root@gh-runner1.int.vpsadminos.org 'bash --noprofile --norc -s'
```

Remote hostname was exactly `gh-runner1.int.vpsadminos.org`, UID0. Saved
job147924037434/runner10650/run48188755744/attempt1 metadata supplies the target;
no association with the user's separate runner5 shutdown was assumed.
Known service `github-runner-runner.service` reports WorkingDirectory
`/run/github-runner/runner`, State/RuntimeDirectory `github-runner/runner`,
CacheDirectory `github-runner-test-state`, and bind
`/var/cache/github-runner-test-state:/ci:rbind`. Its exact retained worker
`/var/lib/github-runner/runner/_diag/Worker_20261209-001722-utc.log` contains
source406b75524, run48188755744 and repository109335108 identifiers (only the
matching identifier text/line numbers were printed, no job payload/secrets).
Together with the exact state basename, this binds the capture to this job and
its provider source. It is not independent proof of byte-clean evaluated inputs.

The bound state is
`/var/cache/github-runner-test-state/os-test-runner-109335108-48188755744-1`,
visible as `/ci/os-test-runner-109335108-48188755744-1` inside the runner service.
No `/proc/PID/root` traversal was used. Minimal read-only hostname/UID,
known-service properties, narrow pid/ppid/comm checks and known-context path
listings preceded capture. `rg` was absent remotely; matching identifiers used
ordinary `grep -o` without installing anything. No credential/key/agent/env
inspection, host-key bypass, alternate user/address/port or second connection.

### Bounded captured files

Owned destination is Git-ignored and untracked, verified before writing:
`ci-performance-raw/ssh-native-48188755744-attempt1/`.
Capture time **2026-12-09T01:30:23Z**. `receipt.json` records exact command,
identity/bind observations, paths, byte limits, mtimes and hashes;
`transport.txt` retains the compressed/base64 transfer and end marker.

| Relative captured file | Bytes captured / remote bytes | SHA256 of captured bytes |
| --- | ---: | --- |
| `test.log` | 125569 /125569 | `fb1f7cfa1c534298aca48e9dd41ec0eb9c2f253cfe5d4aff481b754bb8ac70cd` |
| `os-test-osctl__nfs-cancellation-e35cd711/test-runner.log` | 4730 /4730 | `647f1b479ffa7a48b8570a00c90244202f129e965a45f4a0371849ab9ec53344` |
| `prebuild-20261209-4024900-detsu1/build.log` | **262144-byte prefix** /5094422 | `fc68e9c0b31b8c9158c919991e7dcd57865fa4ecb618284989a24bf850f8a599` |

Six17-byte `test-result.txt` files were also captured for
`dist-config/systemd-rundir`, `driver/nixos`, `driver/parallel-test-scripts`,
`ebpf-livepatch`, `kernel/memory-view/cgroups-v1` and `rtnl-watchdog`.
Each says expected success and has captured-byte SHA256
`c4082f695341e9f5b5067470d12140c72c93b67460c2efe4ea1ddf0da874045e`.
The per-log hard limit was262144bytes and per-result limit1024bytes; no disks,
store closures, VM config, credentials or arbitrary files were copied. The
prebuild file is explicitly truncated. Full-at-capture files are still only an
**incomplete-run snapshot**, not final execution/coverage evidence.

### Limited recovered facts and stopping boundary

The recovered `test.log` reaches runtime:299scripts/107parents, cost-random,
RAM90.8GiB/shm367.1GiB/72declaredCPUs. It ends during overlapping examples at
02:08:41+0100 (01:08:41Z), without final aggregate or cleanup proof. The six
success results are partial coverage only. No CPU-view-cgroups-v2 parent state
was present in the narrow exact-job directory listing; selection includes its
script, but admission/execution cannot be claimed.

NFS's retained parent log shows15 successful NFS4.0 examples, then enters its
25-cycle example. One matching reader guard is present:
`NFS cycle mount reader guard matched protocol=4.0 init_pid=17310`.
That is evidence for one successful selected-record guard, not all four guards,
100cycles or66examples. The25-cycle example has no completion in this snapshot.
No source correction or outcome for unrecorded work follows from this prefix.

At inspection the runner service was activating/auto-restart, MainPID0,
ExecMainCode2/ExecMainStatus6. The narrow process-name check showed no
Runner.Worker/Runner.Listener, and the known prebuild PID4024900 was absent.
These are current observations, not proof of the earlier communication-loss
cause. No child/QEMU inventory, host-wide journal/metrics campaign or process
intervention was performed. Provider failure and absent runner process do not
prove guest teardown; remote child/guest cleanup remains **unknown**.

All remote commands were read-only. No files/roots/services/network state were
changed remotely; no kill/restart/build/test/cleanup or new profiler was run.
The SSH shell exited after the one snapshot and all local command sessions
joined. Owner3 and lead received the captured paths immediately. Owner3's prior
packet remains accepted; further assembly needs a separate explicit release.
No additional capture, investigation or CI is assigned here. Capacity available.


## December 9 diagnostic-branch publication and selected CI cancellation

Publication/selection package complete. Published exact reviewed diagnostic
head **408729edc5dffae3aefd0752d110920bc9a0e57b**, tree
**7f79293dd276645df323523dc487dc52d80825f3**, on previously absent remote branch
`2026-12-09-test-suite-performance-livepatch-diagnostics`. One ordinary SSH push
succeeded; fresh `git ls-remote --heads origin` confirmed exact head equality.
Local HEAD/tree remained identical and `git status --porcelain=v1` was empty.

Identity was rechecked with `dev-session current`; it matches this bound session,
both environment markers absent. Live same-session roster retains implementer2
as workspace_write implementation/Sol/xhigh. Applicable workspace Git,
verification, documentation/team procedures and repository AGENTS/hooks were
read. Accepted reviewer0 four-lane HIGH/no-findings report is
[review-os-livepatch-diagnostics-result.md](review-os-livepatch-diagnostics-result.md).
Existing quick helper matrix, repaired outstanding profile tail and normal
commit hooks retain their exact prior attribution; no checks were repeated here.

### Fresh target and frozen source

`git fetch origin` in canonical `repos/vpsadminos.git` exited0. Fresh staging is
**28f31fdb8af68ae522c246f1a333f37f33e94b58**. Its only commit above original base
**f2b3b9820d7b4d59a28d2b11a506b3ab098bba70** changes only `flake.lock`
(3 insertions/3 deletions), advancing nixpkgsContainerStable
`dd3cfcafd3168dacca0c76edcb40f60247041ade` to
`c8885d2a398f53541d10ffc942829889bb43c941`. This is the known target-only
lock refresh; reviewed inputs were intentionally frozen, with integration
freshness a separate later requirement. No rebase, input refresh or checkout.

Full seven-commit reviewed series fromf2b3 remains intact;408 adds only the
2-file231+/5- diagnostic change to406. No migrations, obsolete implementation or
repeated dependency/pin stream. Published406, e91/experiment,9783/delivery and95
refs were preserved. Fresh remote406 successor remained
`406b75524817c6205faa66a72aeddd448cb8e3d3`. No source/index/default/PR changes.

The sole publication command (normal environment/hooks, no skip markers):

```sh
nix develop --offline --command git push origin \
  refs/heads/2026-12-09-test-suite-performance-livepatch-diagnostics:refs/heads/2026-12-09-test-suite-performance-livepatch-diagnostics
```

Exit0, `[new branch]` receipt. The development shell performed its normal ignored
bundle setup. No manual build/test/VM/runtime command was launched.

### Exact automatic runs and cancellation requests

One bounded `gh api --method GET repos/vpsfreecz/vpsadminos/actions/runs`
discovery used exact `head_sha=408729edc5dffae3aefd0752d110920bc9a0e57b`,
`branch=2026-12-09-test-suite-performance-livepatch-diagnostics`, `event=push`,
`per_page=20`. Response total_count2; both runs were created01:40:34Z on
December9, attempt1, in_progress/null conclusion, and matched exact head/branch.

| Workflow / ID | Exact run | Selection / request receipt |
| --- | --- | --- |
| CI /162100852 | [48206835624](https://github.com/vpsfreecz/vpsadminos/actions/runs/48206835624) | `gh run cancel 48206835624 --repo vpsfreecz/vpsadminos`, exit0/request accepted01:41:17.747Z |
| Livepatch qualification /418457006 | [48206835795](https://github.com/vpsfreecz/vpsadminos/actions/runs/48206835795) | `gh run cancel 48206835795 --repo vpsfreecz/vpsadminos`, exit0/request accepted01:41:19.092Z |

Only these two exact new push-triggered costly workflows were selected for
cancellation, as
explicitly selected by lead under redundant feature-run selection.408 preserves
startup diagnostic evidence; it does not fix a proven runtime/root cause or
change successful workload behavior. The quick failure-path matrix covers its
intended diagnostic change. Repeating native/full Livepatch work would blindly
retry the unresolved failed batch rather than establish its cause. Existing
failed406 runs and all recovered partial evidence remain retained.

No RSpec/RuboCop run appeared in this single bounded discovery response; neither
was canceled, modified or dispatched. No other branch/run was selected.
Cancellation requests are **not terminal cancellation proof**. Lead owns durable
runtime observation and any remaining-check reconciliation. No API polling,
watching, active-console reading or new dispatch/rerun followed these requests.

Git-ignored/untracked local receipts, verified before writing:
`ci-performance-raw/publication-408729ed-attempt1/`. `discovery-command.json`
records exact argv/time/exit, `push-runs.json` the complete response, and
`cancel-48206835624.json` / `cancel-48206835795.json` exact request argv,
UTC time, exit0/stdout and explicit terminal-confirmation=false.

Publication does not establish408 VM qualification, a current-head full green,
readiness, integration or deployment.406 focused CPU165/NFS66/100cycles/four-guard
PASS remains attributed to406; full48188755744 failed with runner communication
loss and incomplete17-parent coverage. Livepatch startup cause, communication-loss
cause and child/guest cleanup remain unknown. No source fix or benefit claim is
inferred from those gaps. No storage/session/team lifecycle action occurred.
All commands joined; capacity available and no next package executing. Lead owns
portal reconciliation and observation, preserving initialf2b3 and406 measurement
attribution. [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/).

Lead accepted this package and reconciled the portal to the published408 branch,
preserving initialf2b3 and measured406 attribution. Lead reports durable runtime-ci
observers: native48206835624 → `6cc8b6ca143b4cc7aa299c8f70be5e77`;
Livepatch48206835795 → `6cc8b6ca4e5e4d27ae809d6f2964b712` (already terminal
CANCELLED per lead). Native terminal outcome remains with that observer; no
additional read was made here. Lead confirmed absent RSpec/RuboCop matches the
two changed paths, with prior406 passing evidence retained within Ruby scope.
All commands joined, package accepted, capacity available; no next work assigned.


## December 9 runner1 communication-loss root cause

**The recorded failure mechanism is storage quota exhaustion causing the runner
agent to abort.** This is evidence for an infrastructure failure, not a VM
assertion failure or a demonstrated GitHub outage/OOM. Exact anchor remains
run48188755744/attempt1/native147924037434, runner10650
`gh-runner1.int.vpsadminos.org`, source406b75524817c6205faa66a72aeddd448cb8e3d3.
User explicitly authorized runner-access diagnosis. Bound session/env/roster
were reverified; no product source, index, refs or CI action occurred.

### Deciding chronology (UTC, December9)

| Time | Retained evidence |
| --- | --- |
|00:17:22|Listener4024673 starts this native job, spawns Worker4024701; exact retained Worker identifiers still match run/source/repository.|
|01:08:29|Last retained successful job renewal, valid through01:18:29.|
|01:08:41|Last retained successful Worker console append; also last native snapshot output. This is **not the crash time**.|
|01:19:30.120030|Service journal: unhandled `System.IO.IOException: Disk quota exceeded` writing `/var/lib/github-runner/runner/_diag/Runner_20261209-001717-utc.log`; stack runs through RandomAccess.WriteAtOffset/TraceSource/Tracing.Error/Terminal.WriteError/MainAsync.|
|01:19:30.164433|systemd: main4024673 exits `code=killed,status=6/ABRT`; failed result `signal` at01:19:34.972011.|
|01:19:41 onward|New Listener startups fail opening their own new diagnostic logs with the same quota exception.|
|01:40:30|Existing `github-runner-nix-gc.service` says `/nix/store usage is100%`, threshold75%, then fails its SQLite pragma with disk-I/O error in `/nix/var/nix/db/db.sqlite`; unit exit1. This GC did **not** establish recovery.|
|01:43:00.374978|Last quota exception in the selected01:19–08:30 service record. There are242 actual quota messages in this window; cumulative NRestarts693 is a separate counter.|
|01:43:08.295220 / .937788|First healthy connection / listening after quota failures.|
|04:04:27 /04:05:35|First later job starts / completes successfully, evidence of recovered service operation only.|

The fatal stack may mask an initiating exception while the runner reports it;
the recorded quota failure and repeat startup crashes establish the exit mechanism
without identifying every earlier exception. Worker `ERR ... SwitchingProtocols`
is immediately followed by websocket-client success and continued1/1 appends;
it is not evidence of an outage. No other concrete DNS/TLS/HTTP failure supports
a public-status investigation. Architect0 therefore avoided a redundant status
lookup. No current network probe was used as historical proof.

### Memory, service and current health boundaries

Service records identify original invocation`f9f7aee2c49745b4b437bcc8db22037b`
and boot`a47cc278e28a40b0a86013abbbf7e87e` (journal boot startsOctober18).
The failed invocation's systemd summary reports82.8G memory peak/3.1M swap peak.
No OOM, oomd or task-limit event appears in the inspected00:10–01:25 container
kernel/oomd records; these have no entries, and are **not a parent-host kernel
history guarantee**. No coredump metadata is retained in that interval. There
is no observed managed-OOM/thread-creation/watchdog error; the explicit I/O
exception and SIGABRT are the deciding records.

Current snapshots show MemoryMax/High/SwapMax=infinity, TasksMax629145,
LimitNPROC1048576, LimitAS=infinity, WatchdogUSec0, OOMPolicy=stop,
KillMode=control-group, Restart=always. Current memory/pids event counters are0
but belong to the later invocation, not the failed one. At08:52:24UTC service is
active/running, PID353889, invocation`923d25a0cc1c46fe87d09cd66c29acfa`, started
08:29:21UTC, Result=success/ExecMainCode0Status0. Its new diagnostic file is12028B,
written08:29:24UTC; bounded recent journal shows healthy jobs and listening.
Thus the earlier autorestart/ABRT snapshot is no longer the current condition.
No write probe, restart or repair was performed.

### Backing constraint and blocked exact quota property

Runner1 is an LXC container. `_diag`, the failed state and Nix DB all map to
ZFS` tank/ct/27535[/private]` mounted `/`; `/nix/store` is a bind of the same
dataset's `/private/nix/store`. Service User/Group is github-runner; observed
container UID994/GID992 owns the log/state. Current df reports264G total/183G
used/82G available and3% inode use. This does not establish historical headroom
or whether dataset, reference, per-user/group or object quota was the limiting
property. Physical pool exhaustion is not implied by EDQUOT.

No existing zfs/quota binary is available in the container. Architect supplied,
and owner2 independently checked, trusted configuration revision
`d1f0f6ebca5e0171aa6e758f16e2a772c37462aa`: runner1→container27535→
node2.stg.vpsfree.cz/node401. The single authorized parent query used ordinary
root SSH with BatchMode=yes, StrictHostKeyChecking=yes, ConnectTimeout=10. It
stopped **before authentication/remote commands**, exit255: no known ED25519
host key for node2.stg.vpsfree.cz. No alternate host/IP/key/user, retry,
host-key addition or bypass. Needed dependency: owning access procedure supplies
verified host identity, then live ct27535 binding/UID-GID maps and exact dataset
quota/refquota/user/group/object usage+limit and snapshot accounting can be read.
Host UID994 must not be assumed from container UID994. Actual quota type/value,
snapshot retention and the actor freeing capacity near01:43 remain unresolved.

### Owned guest state and conditional repair recommendation

As of08:50UTC, exact Listener4024673, Worker4024701 and prebuild4024900 are absent;
all15 sharing-process PIDs recorded under this failed state's `socks/*.pid` are
absent. There are zero QEMU processes in runner1's namespace, no Worker, and no
relevant process cwd/cmdline reference to the exact failed state. A read-only
scan of21 namespace process descriptor tables finds zero exact-state open-file
references. This supports no currently surviving failed-job guest/recorded sharing
process, **not successful historical cleanup or full suite completion**.

Exact state `/var/cache/github-runner-test-state/os-test-runner-109335108-48188755744-1`
consumes26,491,793,408 allocated bytes (~24.67GiB). Its14 sparse disk images account
for26,489,170,432 allocated bytes versus126GiB apparent size; each has link count1.
No exact-state reference appears in the existing github-runner per-user GC-root
directory. The17 config symlinks to store and `.lock` files remain; no roots were
removed. fuser/lsof are absent, so current-use evidence came from exact process
and fd references. `_diag` occupies66,949,120B and should be preserved.

No immediate restart is indicated: the service already recovered. Before another
large suite, establish enforced storage limits/headroom and why the scheduled GC
had no room for SQLite. If a separate repair release chooses reclaim, the smallest
identified candidate is **only these exact14 unused failed-job disk images**,
preserving all text logs/results/config symlinks and roots. At most24.67GiB of
file allocation is identified; physical free-space gain depends on unqueried ZFS
snapshots/accounting. Reconfirm live users immediately before an authorized
mutation. Image contents would be irreversibly lost; retained diagnostic text
would remain. No cleanup, GC, quota raise, service restart or rerun is authorized
or performed by this package. An arbitrary quota increase lacks supporting data.

### Evidence receipt and handoff

Ignored/untracked raw destination was verified before capture:
`ci-performance-raw/runner1-cause-48188755744-attempt1/`. `conclusion.json` indexes
all files/byte counts/SHA256s; per-read `*-receipt.json` records exact SSH argv,
UTC capture, script, exit and stderr. Key files: `initial-bash.txt` (complete
bounded service journal;182790B journal body below2MiB cap),
`diagnostics-storage-children.txt`, `quota-ownership-children.txt`,
`open-descriptors-interval.txt`, `latest-service.txt`, `recovery-chronology.txt`,
`maintenance-recovery-window.txt`, `nix-backing.txt`, `parent-quota-receipt.json`.
Runner/Worker content was limited to relevant lines/tails; URL queries and
credential patterns were redacted before retention. No credential/environment/
key contents, full core, guest disk or store closure was copied. One initial
remote Python invocation failed127 because python3 is absent; existing bash
was then used without installation. All SSH/CLI commands joined.

Only this owned evidence file was appended. No source fixes, builds/tests,
VM/profiler, API polling, publication, deployment or lifecycle actions. Lead and
architect received deciding facts promptly. Causal package delivered with the
exact parent-access/quota-property dependency; capacity available, no implicit
next work. [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/).

Architect0 subsequently resolved the storage-property gap through the separately
lead-authorized existing TLS Prometheus route, without another SSH attempt.
Reported source-derived labels bind node2.stg.vpsfree.cz:9101/container27535/tank.
The60-second series00:10–01:50UTC shows refquota240GiB through01:43 and264GiB at
the first01:44 sample; available space is zero in34 samples01:10–01:43.
At01:43 referenced=257956954896B; at01:44 referenced=257957699664B,
available=25510141872B and refquota=283467841536B. Aggregate quota=0,
snapshot-used=0 and children-used=0 throughout the sampled interval.
This establishes effective reference-quota exhaustion and a24GiB quota increase
around recovery. Sampling bounds the change between observed old/new values;
it does not identify the actor or exact change instant. The failed01:40GC remains
distinct from recovery. Architect's08:58:56UTC sample reports264GiB refquota,
182.669GiB referenced/81.331GiB available and zero snapshot/children use.

Architect-owned raw evidence is retained in
`ci-performance-raw/runner1-storage-metrics-20261209.json` and
`ci-performance-raw/runner1-storage-metrics-20261209-current.json`. These facts
are attributed to architect0's report; owner2 performed no duplicate metrics or
host read. Missing trusted SSH host identity remains an access fact, but no
longer blocks storage attribution. Architect owns the headroom/reclaim decision;
no additional query, mutation or verification is assigned here. Capacity remains
available.


## December 9 exact failed-run image teardown

Lead explicitly released only the14 inventoried disposable images belonging to
failed run48188755744/attempt1/native147924037434/source406 on runner1.
At09:05:24–09:05:27UTC, only those literal files were unlinked successfully.
All14 are absent; the original state directory and all non-image evidence remain.
No service restart, quota change, GC, source/index/ref or CI action occurred.

Fresh identity/roster and applicable storage guidance/design were read. Both
preflight and immediately-before-unlink checks bound hostname
`gh-runner1.int.vpsadminos.org`, ZFS` tank/ct/27535[/private]`, and state
`/var/cache/github-runner-test-state/os-test-runner-109335108-48188755744-1`
(device1048626/inode6208275/UID994/GID992). Each candidate remained a regular
nonsymlink file with canonical path inside this state, same device/UID/GID,
linkcount1, logical size and allocated blocks as the retained inventory.
Historical image inodes had not been captured; the local pre-unlink manifest
recorded current inode/mode/mtime/ctime, then the action rechecked all14 against
that frozen manifest before deleting any file. No metadata discrepancy occurred.

Each quiescence pass inspected21 namespace processes: no exact-state cwd,
command-line or open-FD reference;18 known Listener/Worker/prebuild/sharing PIDs
were absent. No contained mount or loop backing reference was found. All checks
passed before any unlink. The deletion script contains only the approved literal
array and one `unlink -- "$f"` per entry; no wildcard deletion or directory removal.

Exact approved paths below are relative to the single state root above:

| Parent directory | Image | Allocated bytes before |
| --- | --- | ---: |
| `os-test-kernel__loadavg-1df338ea` | `cgv2-sda.img` | 2966016 |
| `os-test-docker__ubuntu-0af2b4db` | `machine-sda.img` | 4270134784 |
| `os-test-osctl__ct-runscript-v1-30ddbe31` | `machine-sda.img` | 38080000 |
| `os-test-osctld__resilience-d4100678` | `machine-sdb.img` | 48486400 |
| `os-test-osctld__resilience-d4100678` | `machine-sda.img` | 225817088 |
| `os-test-docker__almalinux-5c50f369` | `machine-sda.img` | 1698292224 |
| `os-test-osctl__nfs-cancellation-e35cd711` | `machine-sda.img` | 328925696 |
| `os-test-system__install-fc386781` | `system-install-root.img` | 1448905216 |
| `os-test-system__install-fc386781` | `system-install-pool.img` | 221184 |
| `os-test-dist-config__start-stop-3c0e3c48` | `machine-sda.img` | 6891373056 |
| `os-test-dist-config__netif-routed-2d22f49c` | `machine-sda.img` | 5544563712 |
| `os-test-systemd__device-units-e983cb16` | `machine-sda.img` | 4295615488 |
| `os-test-system__install-zfs-1a83295f` | `system-install-zfs-root.img` | 1695588864 |
| `os-test-system__install-zfs-1a83295f` | `system-install-zfs-pool.img` | 200704 |

Before unlink, a compact metadata manifest was fsynced to the verified
Git-ignored/untracked owned directory
`ci-performance-raw/runner1-images-reclaim-48188755744-attempt1/`.
No disk backup was created. `pre-unlink-manifest.json` retains all14 literal paths,
inodes and ownership/size/timestamp fields. `preflight.sh`/`unlink-exact14.sh`,
exact argv/exit receipts and outputs are retained; `completion.json` indexes
each evidence file with byte count/SHA256.

All retained regular-file contents/metadata, symlink targets and directory
identity/ownership/mode fields have the same combined SHA256 before and after:
`1432803ac86988d3c0c5993841102727300a0fd1f34f18bd4f0acc466088d8fa`.
Parent-directory timestamps naturally change on unlink and were excluded from
comparison. No logs/configs/results, original directories, GC roots or other
job paths were removed. State allocated bytes fell26,491,793,408→2,622,976;
26,489,170,432 bytes of file allocation were removed.

| Filesystem view | Before09:05:24UTC | Final09:06:09UTC |
| --- | ---: | ---: |
| Effective size bytes | 283467841536 | 283467841536 |
| Used bytes | 196139548672 | 169650421760 |
| Available bytes | 87328292864 | 113817419776 |

Observed availability increased **26489126912 bytes (24.66992GiB)**;
final available is106.00073GiB. Immediate and two-second df views
were unchanged; one final bounded read after normal propagation captured the
gain. It differs from image allocation by43,520B. Concurrent unrelated usage
and ZFS accounting can affect this filesystem delta; it is an observation,
not a guaranteed reclaim ratio or a full-suite peak-capacity proof. No cleanup
was broadened to obtain a larger result.

The same Listener PID353889/invocation`923d25a0cc1c46fe87d09cd66c29acfa`
remained active/running with Result=success afterward and at the final space
read. No QEMU/test/VM launch, kill, package install, parent SSH retry, network
change, deployment or session lifecycle action. All commands joined; package
delivered and capacity available. Lead/architect own any later single full
107-parent/299-script verification release; none is launched here.
[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/).
