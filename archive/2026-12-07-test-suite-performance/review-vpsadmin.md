# vpsAdmin final-review packet

Prepared by implementer3 from owner evidence and read-only committed inventory,
2026-12-07. **READY: final post-pin quick checks passed and owner inspection is
complete at exact clean72d2eb7 below.** Operation116 exited0 in370s; command71932
and all owned work joined. The lead has assigned reviewer0 using this actual
proof. No duplicate checks, polling, review or CI dispatch by this packet
assembler; this packet does not claim an independent review result.

## Outcome, scope and exact range

User-authorized outcome: implement shared long-test preference with randomness,
measured short/long costs and maintenance instructions in both repositories,
then measure CI results. [Current design](design.md) controls scope; old jitter
and affected-path proposals are superseded. The provider implements descending
static exact-cost groups, uniform shuffle within each group, positive integer
whole-parent `schedulingCost`, default10, common bands1/5/10/20/50 and uniform
`--test-order random` opt-out. This consumer adopts that existing shared runner;
it adds no scheduler implementation.

- Repository: `vpsfreecz/vpsadmin`; canonical remote
  `git@github.com:vpsfreecz/vpsadmin.git`; target `master`.
- Worktree:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadmin`.
- Branch/session: `2026-12-07-test-suite-performance`; [plan](plan.md),
  [state](state.md), [design](design.md).
- Exact base: **`c45b205fc75ce7705d78454f7af90209bb8b7cf3`**.
- Exact head: **`72d2eb754abfcde250739dd9fa2a2d03d187edb7`**.
- Tree: **`e93203626092ca2b43e5961eec863bcca96d80ab`**.
- Final diffstat: **17 files,105 insertions,9 deletions**. Read-only tracked
  status was empty at assembly; owner reports clean index/worktree.

Complete ordered base-to-head series:

| Commit | Purpose and final inventory |
| --- | --- |
| `e144f2537b67eefd95f6ce36b8e4990c1bf87b59` | `tests: prioritize measured parent costs`;14 Nix test definitions plus `AGENTS.md`/`tests/README.md`,16 files,+79; coherent annotation/maintenance change |
| `72d2eb754abfcde250739dd9fa2a2d03d187edb7` | `flake: vpsadminos e9d55bada -> d1ef52fba`; helper-generated isolated `flake.lock`,+26/−9 |

The first commit contains eleven rank5, two rank20 and one rank50 annotations
from the firm [vpsAdmin calibration](vpsadmin-costs.md). Other111 parents retain
default10, including current mock WebUI and thirteen provisional longer cases.
Exact parent names/file inventory are in
[implementation-vpsadmin.md](implementation-vpsadmin.md) and the two-commit diff.
Two cluster wrappers annotate the returned parent attrset without expanding the
shared helper interface. Assertions, script coverage, topology/resources and
existing selector/accounting/recovery source are unchanged in this series.

Non-goals: affected-path selection, exact-list CLI transport, NFS profile
reduction, automatic rank updater/timing database, distinct rank per test,
scheduler seeds/lottery/jitter, resource/prebuild redesign, API/WebUI behavior,
production deployment or merge. No nightly/release gate is introduced here.
Full consumer CI is needed for measured full results; push auto selection is
not a substitute for145-script full coverage.

## Provider input and complete adoption boundary

This is **not a scheduler-only pin**. Owner0's existing delta assessment covers
494 changed provider files from the old pin to OS feature base, followed by the
reviewed feature and its accepted narrow corrections. Do not add those path
counts as if disjoint or call the whole pin independently reviewed by the OS
feature review. This consumer review must assess the relevant complete provider
range at the actual consumed interfaces.

| Lock node | Old → final revision |
| --- | --- |
| vpsadminos | `e9d55bada43c888ae91139d549d156a0831817de` → **`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`** |
| provider stable nixpkgs_2 | `94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd` → `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` |
| provider nixpkgsUnstable | `2786a2a72088ecf32aea5b3ec52099e6a7cff78f` → `c555305170f8bdcc9d420912c04cdf3d6d61d08c` |
| provider nixpkgsContainerStable | added at `dd3cfcafd3168dacca0c76edcb40f60247041ade` |

Provider narHash: `sha256-VckosaaAJNQmTVxXmmyN2255TbUBvymX1RVkYkbtEp0=`.
Owner semantic comparison and packet lock diff agree: only these four nodes
change. Root inputs/follows and `flake.nix` remain unchanged; existing
impermanence/netlinkrb/ruby-lxc nodes are untouched. Provider original stays
`staging`, with an exact locked revision. Consumer nixpkgs follows provider,
making its transitive environment change material.

Existing owner assessment names: moved OS flake exports under `nix/flake/*`,
stable/unstable/container Nixpkgs graph changes, memory-bounded NixCli prebuild
slices, source/package isolation and runtime fixes, plus framework livepatch
admission/readiness metadata. No `osvm` source change occurs in the old-pin to
feature-base range. Owner retains diagnosis/fixes; this packet does not recreate
that assessment or infer compatibility from disjoint file paths.

Actual consumption: `flake.nix` calls OS `mkTests`/`mkTestsMeta` and consumes the
provider's packaged runner. `tests/make-test.nix` preserves parent attrs while
adding existing inventory-derived tags. `tools/ci_capture_results.rb` relies on
`TestScriptResult.from_h`, `Executor.run_test_attempt`, `mark_test_finished` and
`test_state_dir`, with strict evaluated-input/result accounting. Those consumer
sources are unchanged; actual new packaged metadata/help/capture interface
compatibility passed in operation116. Capture used the actual runner's help
invocation; it does not establish VM-emitted native result events.

The old provider accepts/ignores additive annotations; it exports no cost field.
The new runner defaults absent legacy metadata to10; new CLI options require
the new provider. Current vpsAdmin workflow does **not** pass `--prebuild`, whose
default is false. Do not transfer OS CI's enabled-prebuild phase timings to this
consumer or label its admitted runtime pure guest execution.

## OS review and narrow successor provenance

[review-os-result.md](review-os-result.md) is reviewer0's independent report at
OS base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` → original reviewed head
**`6b7afb60b90af6857daffbeb8822d2a9d5e7959e`**, tree
`7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`, all four lanes. It found one Blocking
obsolete exact-target split exclusion and one Advisory invalid multi-script
diagnostic example. It did not certify the old-provider adoption range.

The lead accepted literal corrections at final published provider **d1ef52…**,
tree `6b5d9d97262c4dc3ffd2d6b23d0cf774553b14ff`, after targeted inspection and
range-diff. Scheduler078164… is unchanged; cost/dedup owner became
`b6e54a564aab2817d5d796e6947dd6cd56764cce`; retirement was replayed
patch-equivalently. Four correction files remove only the obsolete split
exclusion, reconcile strict fixture/refusal/round-trip/target documentation and
quote `kernel/misc#*`. Exact commands/provenance are in
[implementation-os-tests.md](implementation-os-tests.md), remediation section;
raw range-diff is
`/tmp/2026-12-07-test-suite-performance-review-range-diff.txt`.

The successor is **reviewed old range plus lead-accepted narrow remediation**,
not a new independently reviewed literal final SHA. Test/scheduler/resource
definitions are byte-identical to the fully metadata-checked old final;
command76635 remains attributed to its original head and reused within that
unchanged scope. Retained OS coverage includes full NFS and twelve guest
persistence variants; explicit two-host-case retirement and eight duplicate
kernel script copies are distinct approved inventory changes.

## Quick evidence and completed readiness gate

Authoritative source: [implementation-vpsadmin.md](implementation-vpsadmin.md),
owner0. These are owner/lead-reported results, not assembler reruns.

| Check/operation | Result and boundary |
| --- | --- |
| Hook setup62 | Passed exit0,47.5s; normal overcommit install/sign, no hook bypass |
| Pre-pin79 | Exit65 after610s; formatting, selection49runs/608assertions, qualification32/190, inventory125parents/145scripts and metadata passed; API-i18n hook failed for missing fresh-worktree API-local activerecord bundle |
| Environment repair100 | Passed exit0,154s; `nix develop .#api --command bash -c 'bundle exec rake vpsadmin:i18n:health'`;122 local gems installed, normal DB/i18n setup, no tracked dependency files changed |
| Annotation commit | Normal Nix-shell commit hooks passed, including repaired API hook; only >72-column TextWidth advisories within80-column policy |
| Isolated provider helper113 | Passed exit0,112s; all normal helper hooks; only lock changed; clean final72d2eb7 |
| Post-pin116 | **Passed**, authoritative exit0/370s, command71932/allworkjoined; owner inspected artifacts and confirmed exact clean72d2eb7/treee932036… and providerd1ef52… |
| Prepared source-positive evaluation/dry131 | **Passed**,482s, command49310/allworkjoined; owner inspected14 comparisons (10 real positive variants +4 existing), six manifest owners and unchanged source/lock/three packet-manifest hashes at clean72d2eb7. Realization remains pending |

Exact helper invocation:

```sh
nix develop --command bash tools/update_vpsadminos_flake.sh github:vpsfreecz/vpsadminos/d1ef52fbace36e9f31b418ed0767f57fed6a5c95
```

Post-pin batch:
`/tmp/2026-12-07-test-suite-performance-vpsadmin-postpin.sh`; comparison:
`/tmp/2026-12-07-test-suite-performance-vpsadmin-meta-check.py`; raw output prefix:
`/tmp/2026-12-07-test-suite-performance-vpsadmin-pinned-*`.
Owner-inspected final receipt:

- Exact clean consumer head/tree match this packet; provider narHash matches
  above. Lock SHA256:
  `c869d13d58e7919955f885916facd409ac26f541c56e05e38942564090a614be`.
- Metadata125parents/145scripts; eleven cost5, two cost20, one cost50 and
  111default10. Batch verified identical noncost metadata/resources/tags and
  retained selected IDs. Saved inventory145 IDs and unchanged policy digest
  `4707f0e2843ecebb721d4c17079469d0b1bddb292b0397a34a4750e8b46ce45c`.
- Actual runner package built:
  `/nix/store/cdn99ifi5gq6j9agj8wiw9rly67dsqai-test-runner`.
  Dry graph contained three expected derivations, which were realized. Help
  exposes `--test-order`; unchanged native capture preload/signature checks
  accepted the actual runner help invocation. Capture directory
  `/tmp/2026-12-07-test-suite-performance-capture.kIdGpO` is interface-only
  evidence, not a VM/native-event result receipt.
- Node source-isolation passthru JSON inspected: baseline, comparisons,
  overrides and sourceManifests, four fixture comparisons/six gem source owners.
  Dry graph contains34 userspace derivations and no kernel/livepatch producer.
  This116 default-input evaluation is **not** proof of real source-positive
  controls. The prepared follow-up below supplies their evaluation/dry proof.
  **The source-isolation check has not been realized.**
- New-provider Ruby selector49runs/608assertions and qualification32/190 passed,
  with zero failures/errors/skips; inventory passed.

Exact retained paths use prefix
`/tmp/2026-12-07-test-suite-performance-vpsadmin-pinned-` followed by
`meta.json`, `inventory.json`, `source-isolation.json`, `runner-dry.log`,
`source-isolation-dry.log`, `runner-path.txt`, `runner-help.txt`,
`capture-help.txt` and `capture-path.txt`. Owner updated the implementation
report with these actual results and limits. No quick-evidence gap or rerun is
assigned by packet assembly.

Owner0's prepared source-positive follow-up used the existing procedure/driver,
not a new framework: ten single-delta variants, exact consumer72d2eb7 and
providerd1ef52, variant hash
`0f0c0d380682193116c8a6adf18fa3b93da6e2d9f6f6f7833bc1b915a89cf075`.
Operation131 passed evaluation/dry after482s with all command49310 work joined.
Owner inspection confirmed14 comparisons (ten real positive +four existing),
six manifest owners, unchanged lock and all three prepared manifest hashes.
The actual graph contains41 build derivations and122 substitutions,0.0KiB
download/541.7MiB unpacked. Scope is node Ruby/exportfs/generated YAML plus run
fixture/manifests/userspace dependencies; no kernel, livepatch or unrelated
service build. Root derivation:
`/nix/store/60x9pl3br6xxhwmz8x54him8sh8rzhzy-nodectld-ruby-source-isolation.drv`.
Dry-log SHA256:
`a7c8033232efdeb805e5429f3115e695391579d717b961d8be1556e3644a54f4`.
Full commands/preparation identities are in the owner report's
`Required prepared source-positive isolation follow-up` receipt. The same
expression's realization was accepted for lead registration after passed review;
it is **not yet realized**, and no runtime isolation result is claimed here.

Remaining compatibility limits after quick success:
metadata and userspace package/capture checks do not prove complete VM behavior
under changed Nixpkgs/runtime packages. Candidate full integration CI and
performance comparison follow completed quick checks and independent final
review. Candidate full run47937241020 is pending under the lead's observer;
packet assembly has neither launched nor observed it. Unchanged-base full
run47931546693 and OS after run47932611520 also have separate runtime observers
owned by the lead; this packet claims none of their outcomes.

## History, documentation and review assignment

**Migrations: none** in the submitted consumer series: no database/data/API
schema or persisted-format migration. Two coherent commits retain no WIP,
fixup, superseded design, compatibility shim or transitional migration.
**One consolidated provider-input stream**: the single isolated72d2eb7 lock
update includes its required transitive graph changes. No repeated pin/channel/
generated update or intermediate provider pin is retained. The reviewer must
independently assess the complete series and that consolidation conclusion.

| Topic → intended reader/class | Authoritative path | Evidence/preservation |
| --- | --- | --- |
| Parent scheduling, common bands, evidence maintenance → integration-test authors, reference/how-to | `tests/README.md#scheduling-costs` | New57-line owning section; default/group/ordinal/subset/backfill/random and maintenance contract; calibration stays in session evidence |
| Required authoring pointer → repository agents, instructions | `AGENTS.md` | Links existing test-authoring home; no duplicate consumer scheduler |
| CLI/common implementation → runner users, provider reference | OS `test-runner/man/man1/test-runner.1.md`, `docs/os/testing.md` | Provider-owned semantics; prior OS report plus accepted narrow correction, not copied into a second CLI manual |
| Exact pins, hooks/failures/checks and timing → reviewers, individual execution evidence | Linked implementation/calibration/measurement records | Prepared versus passed/observed claims separated; no unmeasured savings or rollout claim |

No existing supported upgrade/recovery instructions are moved or removed in
consumer source. No user-facing API/WebUI, translation or KB/capture content is
edited by the annotations; broader provider runtime compatibility remains in
review scope. Production deployment is not requested; reverting the provider
pin or using uniform parent order is recovery for this test feature. No
coordinated production-node update is implied or approved.

Overall risk **HIGH**: cross-project Nix/CLI contract plus transitive provider
and Nixpkgs changes. Proposed lanes: **general, architecture/repetition,
scope/proportionality, risk/compatibility** under mandatory-change-review.
Retained reviewer0 saves `gpt-6.1-sol`/**xhigh**, read-only review behavior; lead
must verify independence/availability and assign with saved settings. No model
override or extra review stage is proposed.

Next dependency: lead-owned independent final review already assigned to
reviewer0, followed by authorized candidate full CI and measurement. Final
packet preparation is complete; no further owner inspection or user approval
gate is added by this artifact.
No merge/deployment approval follows quick checks, review or CI success.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
