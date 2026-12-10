# OS final-review packet

Prepared by implementer3 from owner reports and read-only committed inventory,
2026-12-07. **READY for the lead's independent final-review invocation:** final
source is committed and clean, and the final metadata comparison passed at
that exact head. Operation71's failed intermediate comparison remains recorded
as resolved failure evidence; only its unchanged exact-base input was reused.
This packet is evidence assembly, not an independent review or a passing review
conclusion.

## Requested outcome and exact scope

The user authorized implementing the CI performance improvements and then
measuring CI results/savings. The accepted [current design](design.md) is the
authority for scheduling; older jitter/selector notes are superseded.

- Add typed positive-integer whole-parent `schedulingCost`, default **10**.
  Queue exact-cost groups in descending rank, uniformly shuffle each group
  once, and retain script/example randomization. `--test-order random` restores
  the old uniform parent ordering; default is `cost-random`.
- Use common ordinal bands 1/5/10/20/50 and measured short/long annotations.
  Focused subsets keep the whole-parent rank. Costs do not change resource
  requests, timeouts, retries or assertions and are not proportional weights.
- Preserve existing first-fit/backfill, condition-variable wakeups,
  oversized-alone admission, fixed heterogeneous runners, OOM-safe prebuild
  slices/roots/admission and native result callbacks.
- Remove ordinary `ci` selection from four split kernel wrappers whose eight
  script assertions remain in the current two-VM `kernel/vpsadminos` umbrella.
  Keep direct diagnostic selectors and unique affinity/syslogns/release tests.
- Separately retire exactly the two host
  `upgrade/impermanence-from-2abbe3cc1c10@v1/@v2` cases. The lead relayed the
  user's explicit correction: “i said I want to remove
  upgrade/impermanence-from-2abbe…@v1/@v2”; “the upgrade is done and we no longer
  need to test it”. This is the maintainer's support-boundary decision, not an
  inference from test age or fixed userspace deployment.
- Keep full NFS (four protocols ×25 cycles), all twelve independent guest
  persistence variants and standalone checks. Host retirement is distinct from
  guest persistence and from kernel duplicate removal.

Non-goals: affected-path selection/`--tests-from`, NFS quick/full profile,
automatic cost updater/duration registry, seeds/jitter/weighted lottery,
resource or prebuild redesign, production deployment, node upgrade and merge.
Nightly-full preference does not create a release gate or require full on each
merge. No workflow scheduling/profile policy change is bundled here.

## Repository, complete history and final diff

Session `2026-12-07-test-suite-performance`; [plan](plan.md), [state](state.md),
[design](design.md). Only **vpsfreecz/vpsadminos** is submitted in this packet.

- Canonical remote: `git@github.com:vpsfreecz/vpsadminos.git`; target `staging`.
- Worktree:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos`.
- Branch: `2026-12-07-test-suite-performance`.
- Exact base: **`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`**.
- Exact final head: **`6b7afb60b90af6857daffbeb8822d2a9d5e7959e`**.
- Final tree: **`7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`**.
- Final base-to-head diffstat: **119 files, 408 insertions, 410 deletions**.
  Read-only `git status --porcelain --untracked-files=no` was empty at assembly;
  owner also reports clean worktree/index. Ignored native build outputs used for
  quick-check prerequisites are not branch content.

Complete ordered series (no omitted feature commits):

| Commit | Logical purpose / split |
| --- | --- |
| `078164c443cb7014b76c84b6ac663f86c2a7aef0` | `test-runner: queue parents by cost with random ties`; shared contract/CLI/specs/owning maintenance docs; 17 files, +297/−9 |
| `70822d3e3bf0bbcdaa61b4c4a6f4cc2f5c613f41` | `tests: prioritize calibrated costs and deduplicate kernel CI`; 97 Nix test definitions/helpers, +108/−5; owner1's measured test-inventory package |
| `6b7afb60b90af6857daffbeb8822d2a9d5e7959e` | `tests/upgrade: retire completed impermanence transition`; six files, +3/−396; separate explicit support-test retirement with registration, exclusive definition, docs and exact trigger cleanup |

The per-commit stats overlap shared documentation paths; their sum is not the
unique final path count. Exact file inventory/final diff is obtained from the
range above, not from stale uncommitted package counts.

Owner history disposition: one final scheduler implementation remains; local
spec fixes and commit-message correction were folded before scheduler delivery.
The two annotation-placement fixes were made before annotation commit. No
fixup/WIP, superseded jitter/lottery implementation, unused compatibility path
or transient migration remains. The legacy-default decision for two host tests
was superseded by explicit retirement, represented by the deliberately separate
retirement commit; no provider override or old implementation was introduced.
The reviewer must independently conclude whether this whole history is coherent.

**Migrations: none**—no database/schema/on-disk production format migration.
No merge/release/deployment/external-use migration provenance is required for
an empty inventory. **Dependency/channel/pin/generated update streams: none in
this OS range**; no lockfile/gemset/package-pin update or redundant pin commit.
Consumer adoption is a separate vpsAdmin series. There is no rollout or merge
approval in this packet; feature publication and CI follow lead coordination.

## Owner evidence and coverage inventory

Authoritative package reports:

- [implementation-scheduler.md](implementation-scheduler.md): implementer2,
  accepted scheduler head `078164c4…`, exact commands/logs and resolved failures.
- [implementation-os-tests.md](implementation-os-tests.md): implementer1,
  final `6b7afb60…`, cost/dedup/retirement inventory and final metadata gate.
- [vpsadminos-costs.md](vpsadminos-costs.md): calibration from successful full
  December runs 47744728293, 47781030976 and 47829589381, with exact sources,
  parent durations, runner differences and boundary caveats.
- [ci-performance-results.md](ci-performance-results.md): frozen successful
  exact-base OS full run 47858054301 attempt1 and later-measurement limits.

Annotation report: **92** nondefault parent assignments—41 rank1, 41 rank5,
eight rank20 and two rank50; ordinary/unknown rows inherit10. Docker/incus/
podman/snap and ct-exec helpers forward the optional parent attr; no per-script
rank is introduced. Shared release-owned suites preserve their exact kernel
pins. The private livepatch manager rank belongs only to its fixture.

Kernel deduplication retains all eight umbrella scripts: misc-attrs, misc-mknod,
misc-nice, misc-oom-kill, misc-proc, tmpfs-cgroups-v1, tmpfs-cgroups-v2 and uptime.
The split `kernel/misc`, `kernel/tmpfs/cgroups-v1`, `kernel/tmpfs/cgroups-v2` and
`kernel/uptime` remain registered for direct diagnostics without `ci`.

Retirement removes the seven-line registration and exclusive 349-line host
transition definition, obsolete case claims in the testing guide and its exact
path from livepatch qualification workflow/classifier/fixture lists. No shared
fixture or product recovery code is removed. Each retired parent had one VM,
8192MiB RAM/shared memory and four CPUs, with one default script. Removed
coverage and the support decision are documented in the owner report; existing
writer/import/refusal/race/GC units and general upgrade lifecycle remain.

Verified final discovery change: **176→174 all parents; 114→108 CI parents;
321→311 CI scripts**. Eight copies come
from duplicate wrappers; two scripts from retired host parents. This does not
claim ten equivalent-script removals or measured elapsed savings.

## Quick verification, failures and remaining gate

These are **owner-reported results**, not packet-assembler reruns.

| Check | Result and retained evidence |
| --- | --- |
| Scheduler RSpec in `nix develop .#test-runner` | 110 examples, 0 failures, 2.65s, seed1003; `/tmp/2026-12-07-test-suite-performance-scheduler-quick-final.log` |
| Scheduler Nix formatting | `nix develop --command nixfmt --check tests/make-test.nix test-runner/nix/lib.nix` passed |
| Scheduler Ruby formatting | `bundle exec rubocop` on twelve owned Ruby files passed; exact file arguments/output in `/tmp/2026-12-07-test-suite-performance-scheduler-rubocop-final.log` |
| Scheduler ordinary hooks/message amend | Nixfmt, RuboCop, required KernelEntryCorrectness and commit-msg hooks passed; `/tmp/2026-12-07-test-suite-performance-scheduler-commit-final.log` |
| Cost/dedup syntax/static scope | Pinned Nix-shell nixfmt on97 owned files; `nix-instantiate --parse` on every changed owned Nix file; owned `git diff --check`; restricted-diff inspection passed |
| Cost/dedup and retirement ordinary commits | Both passed Nixfmt, required KernelEntryCorrectness and commit-message hooks; TextWidth advisories over72 only, within80 policy; no bypass |
| Retirement path cleanup | `bash -n` on both changed shell files; workflow `push.paths` equals tool-closure expected list; no remaining tracked2abbe test/source references; passed |
| Final metadata comparison | **Passed**, parent command76635 exit0 at22:03:13, no outstanding sessions; exact clean head `6b7afb60b90af6857daffbeb8822d2a9d5e7959e`, tree `7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`. Summary `/tmp/2026-12-07-test-suite-performance-metadata/summary.json` |

The focused scheduler command includes test_spec, test_list_spec,
test_metadata_nix_spec, executor_spec, executor_regression_spec and CLI
app/command specs; its full invocation is in the scheduler report. It covers
typed ordinary/template metadata, legacy default, invalid values, no script
cost inheritance, descending/equal-group behavior, uniform opt-out, focused
subsets, backfill/wait/oversized cases and prebuild option pass-through. The
final subsequent edit only removed an unnecessary RSpec describe subtitle for
lint; owner reports assertions/production source unchanged.

Initial scheduler load errors (`libosctl/native` absent) were resolved with the
existing CI native-extension prerequisite; ignored native outputs only. Fixture
stub/permutation mistakes were corrected before the final passing batch and
hooked commit. No kernel build was involved.

Full metadata operation `1a50de62071240008000000000000071` evaluated base and
intermediate source but failed an expected-rank assertion. Owner inspected all
114 rows and found exactly two fields inside embedded Ruby/Python bodies:
`osctl/ct-image-fetch` and `systemd/ebpf`. Both were moved to real parent attrs
before committing and embedded bodies restored. Syntax-only passing evidence
did not substitute for the final metadata rerun, which subsequently passed.

The lead and owner1 reported the terminal result: parent command76635 passed
exit0 at22:03:13, all work joined, with no outstanding sessions. It evaluated
final committed source using identical CI config and
`--option allow-import-from-derivation false`, reusing the cached exact-base
operation71 input. Every retained parent's noncost metadata, resources and
script keys/metadata are identical; exactly two approved parent removals and
four tag removals occur. All112 retained calibration rows, complete12 guest
persistence variants and eight umbrella scripts/defaults passed. Actual174
parent ranks:41 rank1,41 rank5,82 rank10,8 rank20,2 rank50, giving92 nondefault
assignments. CI counts are114→108 parents and321→311 scripts. Utility88 refused
before launch and produced no operation record; no passing result is attributed
to it. Authoritative summary:
`/tmp/2026-12-07-test-suite-performance-metadata/summary.json`.

Long VM/full CI/performance comparison has **not** run on this branch. Full
tool-closure package test was not built before review; owner ran focused shell/
path-list checks for that exact cleanup. These remain disclosed limits, not
passing claims. Lead owns post-review authorized full CI and measurement.

## Shared contract and actual consumer

Owner: OS framework/runner. Contract paths: `tests/make-test.nix`,
`test-runner/nix/lib.nix`, Ruby `test_list.rb`/`test.rb`, executor and CLI.
An additive parent field flows through configuration JSON and ordinary/template
`testsMeta`. New runner defaults missing old metadata to10; old provider accepts
unknown definition attrs but does not implement ranking. New CLI options need
the new packaged runner. No script/result callback schema is changed.

Actual consumer inspected at **vpsAdmin master
`c45b205fc75ce7705d78454f7af90209bb8b7cf3`**, pinned provider
**`e9d55bada43c888ae91139d549d156a0831817de`**:

- `flake.nix` calls exported `mkTests` and `mkTestsMeta`, and consumes the OS
  packaged `test-runner` app/package.
- `tests/make-test.nix` preserves parent attrs while adding inventory-derived
  CI tags, then calls `testFramework.makeTest`; no second scheduler is needed.
- `tools/ci_capture_results.rb` relies on native result/executor callback
  signatures and evaluated-input evidence. Owner2 reports these untouched;
  actual packaged-adapter compatibility remains consumer verification.

[implementation-vpsadmin.md](implementation-vpsadmin.md) owns the prepared
consumer work. Its update from e9d55 to the OS base already spans494 files and
includes transitive Nix inputs, prebuild/resource/Nix handling and packaging,
not only this scheduler. This OS packet does **not** certify that broader pin
delta or the unfinished vpsAdmin branch. Consumer adoption follows reviewed
provider publication, isolated helper-generated pin update, full delta review,
packaged metadata/CLI/capture checks and its own final review. Old vpsAdmin
workflow has prebuild disabled; do not assume OS enabled-prebuild measurements
transfer to it. Recovery is uniform parent order or reverting consumer pin;
no coordinated running-node update is required for this test-runner feature.

## Documentation routing and preservation

| Topic → reader/class | Authoritative path | Evidence / preservation boundary |
| --- | --- | --- |
| Scheduling/resource behavior and cost maintenance → test maintainers, reference/how-to | `docs/os/testing.md#runtime-resource-scheduling` and `#maintaining-scheduling-costs` | Typed/default/group/band/subset/backfill rules and measurement maintenance; reachable from existing README Testing link and MkDocs Testing navigation |
| CLI ordering → runner users, CLI reference | `test-runner/man/man1/test-runner.1.md` | `--test-order cost-random|random`, default and scope; prebuild/resource/timeout behavior described as retained |
| Authoring procedure → agents/test authors, repository instructions | `AGENTS.md` | Links maintenance anchor; no duplicate policy implementation |
| Kernel diagnostics → test maintainers, how-to/reference | `docs/os/testing.md#kernel-diagnostic-selectors` | Canonical umbrella script under workflow-imposed `-t ci`; split local diagnostics remain available |
| Host upgrade support retirement → maintainers, supported-upgrade lifecycle | `docs/os/testing.md#userspace-upgrade-test-lifecycle`, retirement commit rationale | Case-specific claims removed after explicit user support decision; general lifecycle and writer/import/refusal/race/GC obligations retained; no shared recovery code removed |
| Calibration, quick failures/results, exact revisions and comparison → reviewers, individual execution evidence | Linked session owner reports, cost tables, `ci-performance-results.md` | Kept outside durable product reference; no speedup or deployment claim |

Reviewer should give an explicit documentation placement/preservation conclusion
and a complete-history/migration/pin-stream conclusion. Packet assembly checked
the owning docs diff and entry links, not a rendered MkDocs build. No KB,
member-facing UI, API text or production rollout document is changed.

## Review assignment proposed to the lead

Overall risk: **HIGH** under the mandatory-review taxonomy because the shared
Nix/CLI contract crosses projects and the consumer provider pin follows it.
The implementation remains compatible, reversible and test-infrastructure-only;
the classification does not add a check or review stage. Cross-project
contract/consumer boundaries justify **general, architecture/repetition,
scope/proportionality, and risk/compatibility** lanes. Reviewer must inspect
retained first-fit/prebuild/native callback behavior, inventory/assertion
preservation, retired support boundary and actual consumer compatibility limits.

Retained candidate: **reviewer0**, saved purpose review, `gpt-6.1-sol`,
**xhigh**, read-only review behavior. Roster was read at assembly; the lead must
verify independence/current availability and assign with saved settings after
package acceptance. The final metadata gate has passed. Do not assign early review or
call this a completed independent review. This assembler authored no OS code,
ran no checks and invokes no reviewer.

Next dependency: lead packet acceptance and independent final review on the
exact range above before costly integration CI. No metadata/check gap remains
in packet preparation. Any source/head change requires
packet reconciliation; no automatic test reruns or merge permission follow.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
