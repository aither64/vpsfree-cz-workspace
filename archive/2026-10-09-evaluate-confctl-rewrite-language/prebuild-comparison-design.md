# Local prebuild comparison: finite plan and producer gate

**DESIGN_READY for lead disposition; execution blocked on the intended producer.**
The user wants a small local WITH/WITHOUT `--prebuild` comparison on aitherdev,
including slowdown and disk use in final results, not whole CI. This is a
read-only investigation/design record: no runner, evaluation, build, test or
network command was executed. Architect0 verified current session, both absent
identity environment variables, retained Astra/xhigh/workspace_write and native
workspace-write/approval-never. Application, refs, index and lifecycle untouched.

## Actual producer finding

Core `009ca80cfca39634fc72e38b4002108a94194796` locks vpsadminos
`67fcc17372d175b036706a1459a8b471bfc225e0`. Its `test-runner/lib/test-runner/cli/app.rb`
defines no `--prebuild` or `--pre-build` switch. The installed run actually used:

- wrapper `/nix/store/abnq418h6wnmxr0d9a3cdmab8cx74y6l-test-runner/bin/test-runner`;
- implementation `/nix/store/bv1jjciycka379c3q3w7i93grgkjp942-test-runner`;
- wrapper derivation `/nix/store/12v211wy68nrx1d92x409f3yxda08daa-test-runner.drv`.

Existing `evidence/invocation-timing-v1/installed-acceptance-v1/vm.stderr` names
that derivation; its on-disk text identifies the wrapper and RUBYLIB. Byte
comparison against the canonical bare repository's exact67fcc objects confirms
cli/app.rb, cli/command.rb, nix_cli.rb, test_config.rb and test_evaluator.rb all
match. app.rb SHA256 is
`7b5ebf997932e67fff5273fd26bfc1471fc48050ced75ba889196908e9128a7e`.
The selected runner resolves/roots the repository source, evaluates metadata,
then builds each test JSON inside TestEvaluator initialization before running
its scripts. There is no alternate prebuild mode to benchmark in this source.

Canonical local `origin/master` is
`4658d40f8ca459194b578aa30b0f9bb344cd7ee2` (2023-06-06);
local staging/origin-staging is `0081fc01f13236a098380094ddbd00539a9c8dae`.
Static searches of their runner, wrapper, docs and actions found no prebuild
feature either. These are local ref facts, not a fresh upstream check. No other
session's worktree/records/branch was inspected. Lead has asked the user for the
intended revision/path; that answer remains a required dependency. An unsupported
flag error, separate pre-warming, or a different runner per arm is not a valid
WITH/WITHOUT comparison. Do not change consumer pins to manufacture the feature.

## Small candidate workload

Use exactly one existing test script, `delivery_installed`, if the identified
producer supports this current consumer without changes. It includes26 examples;
the runner selects scripts, not arbitrary individual examples. Do not cut apart
its ordered fixture or launch deploy/carrier/netboot/auto-rollback suites merely
to obtain more samples. One script measures local prebuild overhead; it cannot
establish a benefit or penalty from scheduling many tests in parallel.

The immutable existing selection is
`/nix/store/dmd6jk26yq5gd53zgwnpma142v7q4kxf-source`, also reached by the existing
`/nix/store/v2spdaija7r7sciigcfck4f29nrbak5f-test-runner-repository-source/source`.
Its flake SHA256 is
`e03b655f67e32c8fe7491d7095f47d226a2503f790dca44f64068195765cdc8a`.
It binds exact core009 and configuration
`0d20866cb59da7761d69cfe076e55f8e779bc843`. This avoids depending on the disposable
installed-run directory, which may be cleaned by its owner.

Already-realized test JSON:
`/nix/store/j78643fywlnfwa5kg2zzgy6c9rdxd7sz-os-test-delivery-installed.json`.
Image: `/nix/store/jn7vvag556n5by44rh017vqf1khlqmp7-nixos-test-disk-image/nixos-test.img`.
The JSON declares one NixOS VM,2 CPUs,2048MiB RAM, no extra disks/host shares,
user networking; source declares8192MiB image. Existing image/guest-closure
receipts bind the realized Linux6.18.43 kernel and751 closure paths. Existing
acceptance reports26pass/0fail/0skip,185.65s runner suite and257.33s outer run.
Those observations size this candidate; they are not prebuild measurements.
Keep its existing user-mode networking and guest-only effects unchanged.

## Finite qualification before any sample

Root owns qualification after the current installed VM parent46388 and its owned
children have completed and resources are quiet. Do not signal, reuse state from,
or remove anything belonging to that operation. A completed receipt alone does
not prove quiet resources. Confirm no competing test/build activity, record load,
available memory/shm, disk/inodes and exact executable/source/Nix identities.

For the supplied producer, first statically identify its switch declaration,
default, build/scheduling boundary and cache/resource behavior, then bind its
immutable executable and libraries to that source. Confirm no hidden full-suite
prebuild occurs before filtering. Both arms must use that same binary. Run its
ordinary help and exact `ls` selection only after release; require exactly
`delivery_installed`, existing script bytes and unchanged machine/image bindings.
If compatibility or semantics differ, report the concrete difference to lead
before adapting this plan; no application edit is authorized here.

In the selected declared environment, independently record the existing consumer
plan with:

```sh
nix build --offline --no-write-lock-file --dry-run --json --no-link \
  path:/nix/store/dmd6jk26yq5gd53zgwnpma142v7q4kxf-source#tests.x86_64-linux.delivery_installed
```

Also inspect the qualified runner's actual selected prebuild targets using its
existing planning facility if available; the consumer dry-run alone cannot prove
what a different producer prebuilds. Require exact JSON/image/kernel/product
closure identities and local validity before samples. Default budget is no
missing image/product/kernel builds or downloads. At most an explicitly inventoried
small repository-source/test-JSON wrapper may be realized outside measurements;
record its drv/output and disk cost first. Missing substantial inputs, unavailable
offline evaluation or a kernel build means stop and report, not fetch/build more.
The new runner's acquisition/closure cost also needs a plan before realization.

## Paired command and cache contract

The known wrapper above is the baseline identity, **not a runnable prebuild
candidate**. Once qualified, bind `PREBUILD_RUNNER` to the exact supporting
executable and use it for both commands. Working directory/TEST_RUNNER_REPO_ROOT
is the immutable selection above. Each sample has a distinct owned state path.
The following is the command shape, pending proof the selected producer supports
these exact arguments and preserves this consumer:

```sh
"$PREBUILD_RUNNER" test --system x86_64-linux --jobs 1 \
  --max-memory-mib 4096 --max-shm-mib 4096 --max-cpus 2 \
  --status-interval 30 --verbose --stop-on-failure --no-destructive \
  --state-dir "$PREBUILD_SAMPLE_STATE" delivery_installed
```

Arm A is that command; arm B adds only `--prebuild` in the test-option position.
Retain the existing command timeout900s. Fix Nix max-jobs1/cores2 and no remote
builders equally in both arms, preserving other declared settings; record the
effective configuration. Isolate TMPDIR and XDG_RUNTIME_DIR beneath the owned
benchmark root so native repository-source root cleanup cannot visit shared
registries. Preserve the selected runtime's declared Ruby/Nix environment.

Run two pairs in opposite order: A1,B1 then B2,A2. No concurrent samples, no
global GC, cache deletion, dropped page caches or copied store. Use fresh guest
state each time and remove only completed owned guest state between samples.
Qualification already warms metadata and the selected image is realized: call
this an existing-store comparison, never cold-cache. Record first-run effects
and changing store paths. A single optional further pair requires lead diagnosis
of noise, not automatic repetition. Budget four samples,10min each and40min
measured campaign; exceeding a budget is incomplete evidence, not test failure.

## Measurement, disk envelope and cancellation

Measure monotonic process-start-to-joined-exit wall time, status and selected
script/example outcomes for every sample. Retain raw stdout/stderr and native
test JSON/logs. Report native prebuild/evaluation/build/run stages only where the
qualified producer actually exposes them. The present runner's outer overhead
includes source rooting/metadata before Executor.run; its test duration also
includes config building and cleanup. Subtracting these numbers does not yield
pure evaluation or build time. Qualification timings stay outside paired totals;
missing stage instrumentation is recorded as unavailable, not guessed.

Root reported `/`, `/nix` and `/tmp` share a984G filesystem with818G used,
116GiB available and50.8M free inodes. These are a starting observation, not a
reservation. Before release, record fresh byte-level df/statvfs and allocated
sizes. Proposed envelope: one8GiB guest copy plus at most4GiB owned scratch/logs;
no accumulating four guest disks. Require at least100GiB free before a sample;
hard available-space floor80GiB and free-inode floor2M. Stop the owned sample
also if benchmark allocated scratch reaches12GiB or filesystem free-space loss
since campaign start reaches20GiB, even if the absolute floor is not reached.
This leaves room for Nix/shared activity without promising exact attribution.

Watcher samples filesystem availability every5s, owned allocated size at least
every30s and before/after each sample; capture peak growth and inode use. Guard
all native logs for unexpected kernel/image/product builds. On threshold or
time-budget breach, stop scheduling, preserve evidence, cancel only the recorded
benchmark process group/owned descendants and allow native guest cleanup/join.
Escalate any survivor to root; never kill by name or touch the installed parent.
Do not launch a next sample until child/VM references are absent. Root records
owned paths/PIDs before execution, retains compact logs/results, then removes
only its completed sample state and its own temporary roots after zero live
references. No global store GC or deletion of other/rooted acceptance artifacts.

Root assigns one fresh verification watcher under the monitor skill (or records
the required visible fallback). This design does not launch/delegate anything.
Final comparison gives all four raw totals, each B-A and percentage difference,
per-mode median/range, outcomes, disk peaks, producer/source/cache/resource facts
and the one-script/realized-store limitation. If the producer remains unknown,
say comparison not run and why. No CI/platform conclusion follows from this run.
No source/pin/default integration/migration/deployment/session lifecycle change.

