# OS replay on c421 staging

## Verified staging integration

After the user approved integration and the lead accepted both runtime gates,
`staging` fast-forwarded from `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4` to
`606b161262f37582f61c52b2ba318cd79f4a90d4`. The clean detached target used
`git merge --ff-only` and the non-force canonical SSH push. Git Trace2 records
exit 0 from both the post-merge and pre-push hooks. Canonical SSH verified the
default and preserved feature refs at the exact reviewed head. The OS-only
claim `df00700b-84b5-458a-b7c8-bc237b95b5c7` was verified released at 22:02:28
UTC. The temporary target checkout was removed after release. Owner5 received
the verified remote staging SHA for CONFIG integration. The OS was not deployed.

The lead accepted the rolling result at 21:20 UTC. The single VM booted the
exact c421 staging 6.12.113 kernel, retained releases 1–6 across the switch to
`606b1612`, then loaded and reversed release 7 through the production manager.
It passed in 342.58 seconds and issued the final clean poweroff. The saved
`runtime.stdout` SHA256 is
`681e6ce75a44f2037abb58d72dd139bfa00ff764ade147eb334a4efe11cc6e19`.
Owner1 verified QEMU and virtiofs exit and socket removal. The archived state
retains a regular virtiofs PID file. The approved provider integration had
already completed before the OS fast-forward. [Rolling receipt](H-runtime.md).

Integrated history contains 13 commits and 152 changed paths with no migrations.
Ignored `606-staging-integration-1/integration.json` has SHA256
`3481e6547dc4d1f2935e00489111ef02b1f3f8a2999d0782e851d406eb46d6e6`.
It binds exact remote queries, merge, hooks, push and claim release. The
post-push `after-remote.stdout` SHA256 is
`23f6ad8eb896a442a9593d85cb1e71182857dd9808a561247ea50747a2367a95`.

## Published RSpec successor

The lead accepted the independent review with zero findings for
`c421d5ec..606b1612`. The complete series has 13 commits, 152 paths and no
migrations. A normal SSH push with the exact `b74d22eb` feature lease
succeeded. At 18:38:55 UTC the authoritative feature was
`606b161262f37582f61c52b2ba318cd79f4a90d4`, with staging still at
`c421d5ec44b6ca3192d3fa436fbfbe075bf485e4`. The checked-out tree is
`5a5e6595beff42e39fa8273cb2d18baff9311613` and the worktree is clean.
Owner5 received the verified pin for the CONFIG graft. Owner1 received the
exact new source and qualification run for the rolling fixture.

| Automatic push workflow | Workflow ID | Run ID | Attempt | Initial status |
| --- | ---: | ---: | ---: | --- |
| RSpec | 256961877 | 49011235063 | 1 | In progress |
| Main CI | 162100852 | 49011235132 | 1 | Queued |
| Livepatch qualification | 418457006 | 49011235102 | 1 | Pending |

Hosted RSpec passed at 18:42:17 UTC. Job `150750782687` ran the actual
`nix develop .#rspec` command from 18:39:09 to 18:42:14 UTC. The final summary
has all 13 suites and 3,792 examples with zero failures, including 514 examples
in the nested test-runner route and 1,628 in osctld. The 410,771-byte job log has
SHA256 `f6fa8312bc4a95fe6fec99a35d4669b01242fea9a8ab3e2e28c50e35c8db75e2`.
`rspec-terminal.json` SHA256
`9e1503fbfd6faca81f822de840edb164f71e2f0e8e097d5c4f1e3f91b14be8a2`
binds the attempt, job, raw log and each suite summary with its example count.
[Terminal job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49011235063/job/150750782687).

Qualification initially had zero jobs or uploads. The rolling fixture will
use the actual paired `606b1612` plan and capture with the c421 boot. GitHub
marked b74 qualification `49008687785/1` cancelled at 18:38:56 UTC with zero
jobs and zero artifacts. The earlier `b74d22eb` RSpec failure and existing
test results retain their original scope.
The successor discovery job `150751432162` passed on runner3. Its hosted
plan artifact `16632504975` contains 44 rows across 3 sets and 9 members, all
build revision 1. Its source is exact `606b1612`, and every effective plan
field matches the approved b74 plan. The exact push changes only the RSpec
workflow and dev-shell file. Shared-input discovery selects all qualification
rows, with zero per-kernel ordinary affected workloads. Owner1 received the
verified hosted plan. Capture job `150754107284` then passed on runner2 and
uploaded artifact `16634805979`. Hosted strict inspection, source and lock
verification, public-cache signatures, requisite paths and producer NAR checks
passed. The local read confirmed every captured member's producer, target,
module, manifest, actual inspection and closure evidence. All nine producer
NAR records match locally and publicly.

Each of the 122 requisites for the seven 6.12.113 members and the 116
requisites for 6.12.120 matches across both cache metadata records. Two
6.12.48.1 kernel prerequisites have different local and public NAR hashes.
One also has a different NAR size, 104,421,440 versus 104,422,616 bytes. These
are neither producer outputs nor prerequisites of the 6.12.113 chain.
The initial full-closure reader stopped on this discrepancy and the raw
failure is preserved. The hosted workflow's producer and signature checks
passed. The 48 full-closure byte-equivalence claim remains invalid.

Owner1 received the actual verified 113 plan and capture for the rolling
fixture's independent admission and resource gates. The exact deployed-staging
boot to final-userspace rolling test subsequently passed.

Plan ZIP SHA256 `a3341800271f138ebc4a4a0666ffe1746f274cb50cbd5a0a62ef10f4468bf8fa`
matches the 13,375-byte API entry. `hosted-plan.json` SHA256
`da84e7f78b490c6f24bb5cc4e1804570be29edeef8ded37c00b2f5f6a5fccd71`.
`hosted-plan-intake.json` SHA256
`81e7157c544f5d925fbeefed2ce1e252b0b287a090db6ec27c18c9cff820b184`.
Capture ZIP `capture-16634805979.zip` (49,212,050 bytes), SHA256
`8d195660d0da375208a7eb16b75150fe4bfa191538c0f83a27a84624c4521d7c`.
`hosted-capture.json` SHA256
`40863255757227a1216f8e5535ed826e4109a83f67799d3267a503c2c980b553`.
`hosted-pair-intake.json` SHA256
`f3948a80706b16e8ba3700da5adeca101a3807cf4f1e659444818cdf12ba7a89`.
The exact two-path contradiction receipt has SHA256
`f99cd6e00778202ce3d6b4c6f12d66a1aa8f301c6aaa0277dbf3c7469c1a7b5c`.

Qualification `49011235102/1` passed with 47 successful jobs, one skipped
placeholder and no failures. Count-closure job `150789628843` retained 44
accepted receipts, with no missing, extra or rejected rows. Each row binds
to the exact hosted plan and capture, artifact, job and configured kernel.
6.12.113.7 passed 22 AMD and 4 Intel rows. 6.12.120.1 and 6.12.48.1 each passed
5 AMD and 4 Intel rows. The skip reflects zero ordinary affected-stack
workloads. The hosted aging scope is the selected development dwell.
The 48 VM results preserve the separate full-closure NAR limitation.

Results ZIP `16637716363` is 2,960,832 bytes with SHA256
`93fd338f15dd77bbaa8d21bafbf4a47986b243023a89bea274cc683cec139c54`.
`qualification-terminal.json` SHA256
`fc7f8bb26d1dd12e657f2ee793e7f7a12d9731543752469f255336b535343f61`.
The first local result reader stopped because both upload inputs use download
steps with the same label. The corrected reader checks each named acceptance
step for uniqueness with the same retained inputs. Raw stop SHA256
`5d95515e8cf573f1b18beca73b93552aab879ef05a281a4364b82d3c1a6059c5`.
[Qualification attempt](https://github.com/vpsfreecz/vpsadminos/actions/runs/49011235102/attempts/1).

Raw receipts are in ignored `606-publication-1`. `publication.json` SHA256
`74b0b05ee0fe55b5934aa4fff153b37e70bfa16b294fc67eed16a9c502d09639`.
`overview-1.json` SHA256
`2d754c8480d272adffb1584f4f5ef8eecfd5976bbe08266ca4be94b770d93d0a`.

Main build/cache job `150750783158` on runner2 passed at 19:17:04 UTC.
It passed the image-repository module, guest compatibility and generated
flakes, squashfs wiring, NixOS persistent activation, both disk-image reuse
checks, and built-in versus external ZFS package parity. It built the exact
`606b1612` toplevel, copied it to the cache and added the feature generation.
Toplevel `/nix/store/72l78rwq77cn6zr96z9fdb5gf0yj5g7l-vpsadminos-system-vpsadminos-26.11.git.606b161`.
Raw `build-150750783158.raw.log` SHA256
`9d4743d7ee18335dac29cadec0a13076dcea49dd4ff4be7e99e38f73bd28347a`.
Native job `150763393283` passed on runner2, and the exact `49011235132/1`
workflow concluded success at 21:59:34 UTC. The log binds the whole `ci` suite
to the final source and tree. Its 299 unique scripts match the held selection
and all 107 parents were successful. Tracing passed all 9 examples, including
the formerly failing BCC example 6 in 92.49 seconds. The 5 exportfs mount and
66 NFS cancellation examples also passed. `incus/arch#latest` failed as
declared by the suite's expected-failure contract. Result evaluation and summary
succeeded. The successful unfiltered suite skipped full log upload. At
21:59:27 UTC the normal cleanup recorded removal of the exact attempt directory
`/ci/os-test-runner-109335108-49011235132-1`.

Native raw log SHA256
`63c3770baa5336581850a5d7025ef4ad73b3012a5542d60a7871882f652000d8`.
`main-terminal.json` SHA256
`711eb0f724c45fe33031b574a2b736241e5b675075c3cb0c3d7b82d68cbdd9c9`.
[Native job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49011235132/job/150763393283).
[Build job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49011235132/job/150750783158).

## Published feature and hosted gates

The independent reviewer found zero issues, and the lead accepted the complete
range. The canonical SSH guard verified staging at `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4`
and the feature at `0fef04baa6a2c52bfcb07f8e4860fb808f3c188d`. An exact leased
push updated only the feature. At 18:14:33 UTC the authoritative remote returned
`b74d22eb9c504630946f4e78e23c84c2b2635643` for the feature and the same staging
SHA. Owner5 received the published OS pin.

| Automatic push workflow | Workflow ID | Run ID | Attempt | Initial status |
| --- | ---: | ---: | ---: | --- |
| Main CI | 162100852 | 49008687960 | 1 | Queued |
| Livepatch qualification | 418457006 | 49008687785 | 1 | Pending |
| All kernel versions | 166670010 | 49008687934 | 1 | In progress |
| RSpec | 256961877 | 49008688030 | 1 | In progress |
| RuboCop | 163773839 | 49008687916 | 1 | In progress |
| Changed container images | 163131325 | 49008687927 | 1 | Queued |
| Livepatch docs | 418457005 | 49008687801 | 1 | In progress |

The initial qualification cutoff had no jobs or artifacts. Qualification is
expected to select all 44 rows because the push changes `flake.nix` and
`flake.lock`. The push has no per-kernel catalog or payload delta, which the
workflow uses to select ordinary affected-stack workloads. Owner1 has the local
source-bound plan and needs the paired hosted plan and verified capture before the
rolling runtime. The lead owns the CI monitors and subsequent decisions.

The ignored `b74-publication-1` evidence contains the canonical SSH receipts and
exact-head workflow snapshot. `publication.json` SHA256
`2630ddd19bf6fc0ca5f39d571f885329109e37cb8c14b4f52ee3fa77186a6615`.
`overview-1.json` SHA256
`4fb8d3e49d5ad5bc26e2a9522379558e5ee5799bfc6cb7f00baa41dd5ee135dd`.

### First hosted failure

RuboCop job `150742320875` passed. Livepatch documentation job `150742320570`
passed its strict build and skill-route check. Main build/cache job `150742321668`
was queued at this cutoff. On RSpec `49008688030/1`, job
`150742321718` failed in “Run all RSpec suites” at 18:22 UTC. The command
`nix develop .#vpsadminos -c bash .github/workflows/scripts/run-rspec-all.sh`
stopped before the suite script could run, because
`/nix/store/4q2612x4r4spfp7r8qrkk3nhyzzj14b7-nix-functional-tests-2.35.6.drv`
failed `main:build` after 9.38 seconds (182 passed, 1 failed, 32 skipped).
The dependent Nix, bundix and `vpsadminos-env` builds then failed. The job log
contains the upstream test name but omits its failed assertion. The exact
hosted RSpec job remains failed and project example coverage is missing.
[Hosted job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49008688030/job/150742321718).

The workflow and suite script are unchanged from staging. The development shell
includes bundix and resolves through the refreshed `66c57d83` host input. The
prior published `0fef04ba` used `3fdd4fc1`, so its results cover a different
host dependency graph. Architect0 is assessing the narrow dependency route.
The failed step is independent of main CI and livepatch qualification. Raw log
`rspec-150742321718.raw.log` lines 1082–1083 and 1450–1497, SHA256
`f830d161a9b3018ff45677662606831b0af2025fd862a0154019155fc4f0f651`.

### RSpec successor ready for affected review

Under the released shell correction, the two-file draft routes the hosted job
through the existing development shell definition with bundix omitted. Static
checks passed for the exact workflow and Nix changes. The projection preserves
the complete original and nested shell derivations, package order and hooks.
It also preserves the candidate Ruby 3.4.13 and LXC 6.0.6 package identities.

The saved joint dry plan projected two shell derivations and four retained
prerequisites. The new shell directly selects LXC and nixfmt-tree. LXC selects
libcap and a fixed-output source. The architect verified these exact derivation
edges and admitted the saved plan for hosted RSpec only. It lists 204 possible
substitutions (251.9 MiB compressed and 1.0 GiB unpacked) and no bundix, Nix or
Nix functional-test build. The original two-shell-only wrapper refusal is
retained. The watcher exited and its session was joined. No local build or
substitution ran. [Plan disposition](design.md#hosted-rspec-shell-correction-on-b74d22eb).

The clean local successor is `606b161262f37582f61c52b2ba318cd79f4a90d4`, tree
`5a5e6595beff42e39fa8273cb2d18baff9311613`. It adds one two-file correction
to the immutable, reviewed `b74d22eb` prefix. The full `c421d5ec..606b1612`
range has 13 commits, 152 paths and no migrations. The workflow path is the
only addition to the prior path inventory. The exact two-file diff passes
`git diff --check`. The full-range Git diagnostics for whitespace within the
retained Perf and Ruby patch files are byte-identical to the reviewed prefix.
Normal Nixfmt and kernel-entry hooks passed. The commit-message width hook
reported two lines above its 72-column preference, within the repository's
80-column limit. The hook accepted the commit.

For affected review, inspect the shared shell's package and hook identity,
workflow path selection, complete suite script and unchanged nested route,
the new commit's ownership and the complete migration inventory. The loaded
Ruby and LXC source paths, lock and non-RSpec source files are identical to the
published prefix. Hosted RSpec still needs to run all 13 suites. The existing
main and qualification workflow filters both match `nix/flake/dev-shells.nix`.
The livepatch concurrency rule can supersede an earlier pending or running
attempt. The lead chose to bind the rolling fixture to the successor's actual
plan and capture because there was no b74 artifact or fixture launch.

Ignored `b74-rspec-shell-1/review-handoff.json` SHA256
`5e273a8bc40ca9150e024994887794aaec0c44f58d676e3b8c000306672a4626`
binds both full-range inventories, two blob/mode transitions, hooks and quick
checks. `identity.json` SHA256 `9440f46ba500f84f4fe7483369902102e881c7a0c60e8077c5715662ef902b98`.
`dry-plan.stderr` SHA256 `ebb5e3eb224a3707b2e4e70e9a8a9c046dffa5a364fde0853c798348979439f2`.

### Qualification cutoff

At 18:35 UTC, exact b74 qualification was pending with zero jobs or uploads.
The previous same-branch `0fef04ba` run `49000079326/1` had one queued job,
`150740480358` (“Close livepatch result counts”), without an assigned runner.
Its capture and 44 runtime jobs passed, and both ordinary matrix jobs were
cancelled at 18:14:35 UTC before runner assignment. The new run's pending state
is consistent with the older attempt still holding the workflow's concurrency
group. The API does not explicitly identify the queue blocker. The predecessor
results remain scoped to `0fef04ba`. Owner1 still needs the actual b74 pair.

## Review evidence

The clean registered OS feature is `b74d22eb9c504630946f4e78e23c84c2b2635643` on `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4`. The final tree `04801e2bdc8bbf7cdf9b6bf673f5d0093f6d167f` equals the reviewed `90287f25` tree byte for byte. All 12 replayed owners passed normal commit hooks. The range contains 151 paths and no migrations.

Staging advanced its 26.05 host to `d80303f8` and its stable guest to the already reviewed `66c57d83` tuple. H applies the reviewed host update on top of that staging lock. An independent index constructed and verified H's exact expected tree. G inherits the stable tuple, and retains its reviewed guest selectors, tests, documentation and routes. Its tree and the following ten trees equal their reviewed counterparts. The following ten patches and messages also match exactly. The evidence includes every owner pair, a range-diff, path status and modes and blobs. The reviewed `90287f25` is protected by `backup/2026-12-12-before-c421-replay-90287` and the published `0fef04ba` recovery ref also remains held.

The c421 evaluator emitted all eight configured kernel/ZFS graphs and nine public release records. Its wrapper stopped on an unpack message for the exact locked `d80303f8` input. Lead accepted that source-cache import with transport origin unknown. The saved output passed the strict comparison against the reviewed effective products, including ordered materialized ZFS patch inputs. The existing 90287 matrix retains its original source fields. The wrapper refusal and a subsequent watcher filename collision, which invoked no evaluator, are retained separately.

The actual successor plan is bound to `b74d22eb` and the same full lock and source NAR as `90287f25`. Its complete 44 rows across 3 sets and 9 members agree with the reviewed plan after advancing the source revision. All six source-sensitive guest checks passed. Each rendered lock equals its reviewed counterpart with the embedded vpsAdminOS revision advanced to `b74d22eb`. The comparison records the prior and current tarball derivations and the corresponding embedded source edge. Owner1 received the exact c421 baseline evidence and successor preparation plan. The portal recorded `c421d5ec..b74d22eb`.

Evidence is under `.gems/a-refresh-20261210/c421-replay-1/` in `vpsadminos-final`. History receipt SHA256 `e87959c2f2b9b3c2ea3fd2ef4666c804ba80e6dcdda19014492d0bf43ffac33f`. Replay brief SHA256 `87773ca772b5e6e90b0ff35dc07501131b5fb3e7bed43d614cbdc28acd4e7a3d`.

The continuation exited 0 in 145540 ms. Both remaining evaluations passed and the tool session was joined. Handoff SHA256 `5b1f48bdb626854e362f580725cd3ec2daf1e2e6794974336038af63a869c0af`.
