# Scheduling recommendation

Planning package owned by implementer2. Proposal only: no source edits, builds,
Nix evaluation, tests, dispatches or commits were performed. The final interface
below incorporates lead/architect clarification: one cost per parent test, no
script-cost inheritance or aggregation and no new seed interface.

## Recommendation

Add an optional positive integer `schedulingCost` to each parent test definition,
defaulting to `1`. It is a coarse relative runtime hint for the complete parent
test, independent of RAM, CPU, shared memory, timeout and retry count. For example,
`schedulingCost = 60;` makes an hour-scale parent strongly preferred over an
unannotated ordinary parent. Values are relative weights, not a duration promise;
using roughly minute-sized values is a convenient initial authoring convention.
Only annotate known expensive parents initially. No historical-duration database,
automatic updates, cost/resource conversion or additional scheduling framework.

For every selected parent, calculate `priority = schedulingCost * (0.75 +
0.5 * random)` once when filling the queue, then sort descending. Preserve a
uniformly shuffled initial order for ties. Keep the existing uniform shuffle of
scripts within each parent. Do not recalculate priorities on resource waits,
capacity refreshes or retries.

This gives bounded random variation, rather than a strict global longest-first
guarantee. Equal costs have a uniformly random queue order; nearby costs can swap.
If A's cost is more than `5/3` of B's, A's priority always exceeds B's. Costs
`60`, `50`, `1` therefore put the two long parents ahead of the ordinary one, but
the two long parents can exchange order. Resource availability can still cause
the ordinary parent to start first. The user did not require every permutation
to remain possible.

Add `--test-order cost-random|random`, default `cost-random`. `random` retains
the existing uniform parent shuffle and ignores cost for ordering. Omitted
metadata means cost `1`, so an entirely unannotated suite remains uniformly
random under either mode. Explicit zero, negative, fractional or nonnumeric
values should be rejected with the test identity, before executing any VM.

For focused script selection, retain the parent's cost unchanged. This may
over-prioritize a cheap subset of an otherwise expensive parent, but cannot
change selected coverage, resource reservations or assertions. This is a ranking
hint, not a selected-subset runtime estimate. Do not multiply the parent hint by
script count, example count, protocols, attempts or `testScriptJobs`.

## Why this option

| Approach | Preference and randomness | Assessment |
| --- | --- | --- |
| Boolean long marker / tiers | Strict queue order between tiers; uniform random within each tier | Small, but loses useful differences within a large long tier and invents a threshold. Existing long labels cover only a few cases. |
| Cost-weighted random permutation, e.g. ascending `-log(U)/cost` | Larger cost statistically earlier; every order remains possible | Still allows the largest test to land at the tail. For two costs 60 and 1, the small one precedes the large one with probability 1/61. Avoid as the default for this goal. |
| Duration descending, random ties | Strict queue preference by estimate; only exact ties random | Good tail reduction if estimates are accurate, but gives little random variation across differently annotated tests. |
| Coarse parent cost with bounded multiplicative jitter | Clearly separated costs ordered; comparable costs random | Recommended balance: explicit, small interface, predictable long preference and meaningful randomness. |

Actual estimated seconds would communicate a physical unit, but need more
maintenance and imply accuracy across different runner loads and focused script
subsets. Coarse cost is sufficient for the present scheduling decision. A typed
attribute is clearer than a reserved numeric-string label: labels are documented
as `Hash<String, String>`, filters stringify values, and numeric semantics are not
an existing typed label contract. Arbitrary Nix values happen to serialize, but
that is not a reason to turn selection labels into scheduler controls.

## Exact source and dependency observations

Fresh read-only `git ls-remote --symref` queries during this package found:

| Repository | Remote default / inspected source | Other relevant revision |
| --- | --- | --- |
| `vpsfreecz/vpsadminos` | `staging`, `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` | `master` was `4658d40f8ca459194b578aa30b0f9bb344cd7ee2` |
| `vpsfreecz/vpsadmin` | `master`, `c45b205fc75ce7705d78454f7af90209bb8b7cf3` | No remote `staging` branch returned |
| vpsAdmin's locked OS provider | `e9d55bada43c888ae91139d549d156a0831817de` | Its declared input follows OS `staging`, but the lock is older |

All inspected commits were already present in canonical bare repositories. No
fetch, peer worktree mutation or branch change was needed.

Source-linked interface flow and proposed changes:

| Owner / file | Existing interface and proposed minimal change |
| --- | --- |
| OS [`tests/make-test.nix`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/make-test.nix#L432) | `renderedTestConfig` becomes the runtime JSON. Add parent `schedulingCost`, default 1, with positive-integer validation. No machine or script changes. |
| OS [`test-runner/nix/lib.nix`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/nix/lib.nix#L108) | `testMeta` emits `testsMeta` discovery JSON for single and template parents. Export `schedulingCost`, falling back to 1 for an older provider. Leave `testScriptsMeta` unchanged. |
| OS [`test_list.rb`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/test_list.rb#L50), [`test.rb`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/test.rb#L44) | Read discovery metadata into `Test#scheduling_cost`, default 1 for absent legacy metadata; validate at the Ruby boundary too. `TestScript` needs no new field. |
| OS [`executor.rb`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/executor.rb#L160) | `fill_queue` already groups selected scripts by parent and shuffles both levels. Change parent ordering only; calculate one priority per parent in cost mode. |
| OS [`cli/app.rb`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/cli/app.rb#L46), [`cli/command.rb`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/cli/command.rb#L35) | Declare and validate `--test-order`; pass to `Executor` through existing options. Log the chosen ordering mode. No prebuild option or builder change. |
| OS [`docs/os/testing.md`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/docs/os/testing.md#L568), [`test-runner/man/man1/test-runner.1.md`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/man/man1/test-runner.1.md) | Document the field, unitless default, bounded random preference, subset limitation and random opt-out beside runtime scheduling/CLI reference. |
| vpsAdmin [`tests/make-test.nix`](https://github.com/vpsfreecz/vpsadmin/blob/c45b205fc75ce7705d78454f7af90209bb8b7cf3/tests/make-test.nix), [`flake.nix`](https://github.com/vpsfreecz/vpsadmin/blob/c45b205fc75ce7705d78454f7af90209bb8b7cf3/flake.nix#L147) | Wrapper preserves arbitrary parent attrs while adding CI tags, then calls the OS framework. OS `tests`, `testsMeta` and packaged runner are consumed directly. No second scheduler or wrapper translation is needed. |
| vpsAdmin [`flake.lock`](https://github.com/vpsfreecz/vpsadmin/blob/c45b205fc75ce7705d78454f7af90209bb8b7cf3/flake.lock), [`tools/update_vpsadminos_flake.sh`](https://github.com/vpsfreecz/vpsadmin/blob/c45b205fc75ce7705d78454f7af90209bb8b7cf3/tools/update_vpsadminos_flake.sh) | Adopt the reviewed OS provider via the required pin-update script, then annotate measured expensive parents in vpsAdmin. This is the dependency order, not an instruction to update it now. |

No selection metadata change is needed. Implementer3's exact-path list proposal
resolves selected scripts before existing Prebuild/Executor calls. Scheduler
ordering consumes that selection once; do not invoke one runner per selected
parent because that discards shared scheduling and preparation.

## Resource, prebuild and randomization invariants

Preserve [`schedulable_test_index`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/executor.rb#L236): scan the ordered queue for the first parent that fits existing reservations.
A blocked long parent does not block fitting work behind it. If nothing fits
while another parent runs, wait on the existing condition variable; release
and capacity refresh already wake it. If nothing fits and none runs, retain the
existing warning and run the first pending parent alone, even if oversized.
Do not introduce a strict long barrier, busy retry loop or repeated re-sorting.
The queue is finite and only shrinks, so backfill introduces no new indefinite
starvation under the current finite-suite model, assuming running tests finish.

Reservations, fixed runners, VM memory/CPUs, overcommit, retry behavior,
`testScriptJobs`, expected-failure semantics and result identities stay unchanged.
Preserve the OOM-conscious prebuild stage's selection order, admission estimates,
slices, roots and local builder limits. Ordering changes only the runtime queue
after selected configurations have been prepared.

There is no current CLI seed for parent or script scheduling: both call ordinary
Ruby `shuffle!`. [`ExampleOrdering`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/test-runner/lib/test-runner/example_ordering.rb)
accepts integer/Random seeds inside scripts, but those do not reproduce parent
admission. Keep fresh randomness per invocation and do not add a seed subsystem
in this change. Use an injectable/fake RNG in focused scheduler specs to verify
priority bounds; do not call global `srand` or change example configuration.
The random opt-out restores distribution, not replay of a previous execution.

## Initial annotations and limits of current evidence

- OS `osctl/nfs-cancellation` is one parent/script with long repeated protocol
  work. Its owning package reports successful parent times of 4006.46 s
  (run 44221856155), 3794.63 s (47744728293), and 4908.39 s (47829589381);
  see [NFS analysis](nfs-plan.md) and [timing evidence](run-timings.md).
  An illustrative `schedulingCost = 60` is defensible for the full profile;
  these are different historical sources, not a measured current-head estimate.
  Do not multiply by its four protocol groups or 25 stress cycles. A reduced
  repetition profile has no measured runtime in this package.
- OS [`kernel/loadavg`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/loadavg.nix)
  is a parent with `testScriptJobs = 6`; its shared
  [script](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/vpsadminos/loadavg.nix)
  includes 1/5/15-minute load windows and repeated sleeps. `50` is an illustrative
  comparable-long hint only, pending the timing owner's evidence; no measured
  current runtime or speedup is claimed here.
- Existing explicit `labels.runtime = "long"` occurs in
  [`zfs/fallocate-deadlock`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/zfs/fallocate-deadlock.nix#L694)
  and [`zfs/full-suite`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/zfs/full-suite.nix#L31).
  These labels are usable selection hints, not calibrated duration metadata.
  Full ZFS remains an explicit selector, not newly included ordinary coverage.
- vpsAdmin has migration/backup/history parents and multi-script browser/user-data
  tests, but this bounded package did not obtain a trustworthy runtime ranking.
  Do not assign arbitrary expensive values from names or topology size. Adopt
  the common scheduler, then annotate only cases established by its existing
  completed native results. Default 1 is correct for missing knowledge; no
  vpsAdmin-specific scheduling policy is needed.

## Adoption, compatibility and proposed checks

Implement and verify in OS first, then update vpsAdmin's provider pin and add
evidence-backed parent annotations. New runner plus old metadata defaults to 1;
new metadata is additive and an older runner ignores the cost field. Selecting
the new CLI mode requires the new runner, so consumer workflow changes must
follow its pin update. There is no persisted state migration or production node
rollout required merely for this runner feature.

The current vpsAdmin pin is not a scheduler-only update: comparing its OS source
with inspected staging already changes `prebuild.rb`, `resource_pool.rb`, Nix
CLI/config paths and related tests (11 relevant files, 622 insertions / 59
deletions). Review the complete selected pin delta and check packaged consumer
behavior; do not claim new scheduling alone explains adoption results. Production
configuration input changes remain separate work and require their own approval.

Future meaningful checks, not executed in this planning package:

1. Extend existing `test_list_spec.rb`/`test_spec.rb` and the nearest Nix metadata
   fixture: parent single/template metadata exports, default 1 for old metadata,
   positive integer validation, and no new per-script cost field or inheritance.
2. Extend `executor_spec.rb`/`executor_regression_spec.rb`: controlled RNG gives
   exact boundary/order behavior, equal-cost random ordering, one fixed priority
   per parent, uniform mode ignoring costs, and focused scripts executing once.
3. Keep the existing first-fit/backfill and oversized-alone regressions; exercise
   a blocked expensive parent with a fitting cheap parent, then resource release,
   with all selected IDs completing. No actual VM needed for these scheduler units.
4. CLI app/command specs: mode validation/default/pass-through and identical
   selected script sets/prebuild options in both ordering modes. Run applicable
   Ruby/Nix lint and hooks in the repository's declared environment.
5. After commit and required independent review, verify vpsAdmin's updated pinned
   packaged runner and framework together, including listing/meta export and its
   native result-capture adapter. Exercise representative prebuild/scheduling
   integration on the fixed runner; do not build a kernel unexpectedly.
6. Compare native start/finish logs from the scheduled full coverage with the
   existing baseline: selected/completed IDs, parent start offset, final tail,
   preparation time and resource occupancy. One random run cannot establish
   guaranteed suite speedup; the unit-level ordering contract is the acceptance
   invariant. The user's nightly-full choice does not create another release gate.

The lead owns design acceptance and state/portal updates. This file is the only
artifact edited by implementer2 for this package.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/>
