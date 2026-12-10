# OS cost annotations and kernel dedup implementation

Current delivery (2026-12-08): exact published guest-retirement head
9783ab9dafae103d6df34a2f3b02709f2df6c366 is restored. The optional runner-control
commit95d63c9 below was explicitly rejected and remains only on a descriptive
local recovery ref. No label gate or routing control is current delivery.
Prior heads/results and rejected preparation remain historical evidence.

Owner implementer1, 2026-12-07. Complete and ready for acceptance/final review.
Source committed, hooks/quick checks and final metadata comparison passed.

## Source and owned scope

- Repository `vpsfreecz/vpsadminos`, branch `2026-12-07-test-suite-performance`.
  Worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos`.
- Initial base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`.
- Lead assigned implementer2 scheduler/docs first, then this package's commit.
  Index/commit access was sequenced. No push or long VM test by this owner.
- Complete committed series: base → scheduler owner2
  `078164c443cb7014b76c84b6ac663f86c2a7aef0` → cost/dedup
  `70822d3e3bf0bbcdaa61b4c4a6f4cc2f5c613f41` → retirement/final
  **`6b7afb60b90af6857daffbeb8822d2a9d5e7959e`**.
  Final tree `7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`; worktree/index clean.
  Both owned commits passed Nixfmt, required KernelEntryCorrectness and all
  commit-message hooks. TextWidth gave advisory >72 warnings; all lines satisfy
  the repository/workspace 80-character limit. No hook bypass.
- Owned project changes: 97 Nix definition files beneath `tests/suite/` and
  two current short-affinity owners beneath `tests/kernel-specific/` (97 total).
  Exact inventory is the package commit diff. Shared scheduler, docs and
  `AGENTS.md` remain implementer2-owned; diagnostic prose was supplied to him.
- Retained test bodies, guests, kernel profiles, resource budgets, prebuild
  configuration, deadlines, retry behavior and NFS repetition depth are unchanged.
  The separately authorized retirement removes exactly two obsolete host
  transition parents, described below.

## Hooks and existing worktree recovery

Lead's initial supported worktree add had created the Git checkout and portal
repository/base record before post-checkout failed with `No previously recorded
signature`. Identity was reverified from the trusted session tracking directory;
both environment identity variables were absent and `dev-session current`
matched the thread-bound session. Existing worktree was clean at the exact base
and correct branch; it was preserved without reset, recreation, fetch or rebase.

Read root `AGENTS.md`, `.overcommit.yml` and installed hook entrypoint.
The trusted configuration enables Nixfmt, RuboCop and required
KernelEntryCorrectness; signature verification stays enabled. Entered documented
`nix develop`; its ordinary bundle setup populated ignored `.gems`/lock material.
Then `overcommit --install`, `overcommit --sign`, `overcommit --list-hooks` and
`git hook run post-checkout -- <zero-old> <base> 1` completed successfully.
The list confirms expected hooks active. Supported same-branch/base
`dev-session worktree add ... --no-fetch` retry succeeded and synchronized the
existing registration. implementer2 received the edit/first-commit window only
after that proof. No hooks were bypassed.

During coordination one CLI peer-message attempt reported `workspace command
belongs to a superseded package generation; rerun it`. Rechecked current session
identity and retried the same stable message ID, exact text and options through
the installed `dev-session`; delivery succeeded. No session identity, settings,
source or runtime package was changed by this owner.

## Annotation decisions and evidence

The [calibration](vpsadminos-costs.md) contains114 observed current CI parent
identities in three successful December full runs (attempt 1): 47744728293 at
`5464ed3bc5265d48bf3879ec674e34c150c66f13`, 47781030976 at
`ed4f459dc967f0f40bbab1b869bc88f831c4ab9b`, 47829589381 at
`e5c0b2c82c4da0de069ba481c630f1f88f1a492b`. Ranks use median whole-parent
execution, excluding queue/build/prebuild time, with runner/cross-band limits
retained there.

- Apply 92 nondefault parent assignments: 41 cost 1,41 cost 5,8 cost 20,2 cost 50.
  Default10 rows omit the attribute. Full NFS and guest persistence are50;
  current umbrella remains unannotated/default 10, not its obsolete November
  long classification.
- Docker/incus/podman/snap and ct-exec helpers forward the optional parent
  rank with default 10, allowing measured leaf definitions to choose their band.
- Release-owned 6.18.49 definitions wrap shared suites with the exact kernel pin;
  shared bodies carry their one parent rank. Short-affinity 6.12.113 and
 6.12.120 current owners are annotated separately. Production manager private
  stack rank 5 belongs only to its manager fixture, not generic livepatch rows.
- The two legacy host-transition instances initially remained default 10 because
  the pinned builder drops new metadata. This intermediate decision was
  superseded by the user's explicit retirement direction below. Neither case
  carries an ineffective annotation or builder override in final source.

## Kernel selection

Remove `ci` only from `kernel/misc`, `kernel/tmpfs/cgroups-v1`,
`kernel/tmpfs/cgroups-v2` and `kernel/uptime`; keep registrations/direct CLI
selectors. Keep `kernel/vpsadminos` ordinary CI with its existing two-VM
topology and all eight assertion scripts: misc-attrs/mknod/nice/oom-kill/proc,
tmpfs-cgroups-v1/v2 and uptime. Keep distinct CPU-view-v2 stable/unstable affinity,
syslogns and release-owned cases. This removes four duplicate configured VMs,
not an asserted quantity of elapsed time.

For native workflow dispatch imposing `-t ci`, use umbrella script selectors
such as `kernel/vpsadminos#misc-attrs`. A direct local
`./test-runner.sh test 'kernel/misc#*'` remains available without the CI tag.
implementer2 received this diagnostic paragraph for the owning testing docs.

## Checks and remaining delivery

Passed before commit:

- Repository Nix shell `nixfmt` on all 97 owned files.
- `nix-instantiate --parse` on every owned changed Nix file, no builds.
- `git diff --check` on the owned definitions.
- Restricted-diff audit: every owned change is a schedulingCost field/helper
  forwarding or one of four CI tag removals; no script/machine/resource body
  changes.

Metadata comparison operation `1a50de62071240008000000000000071` evaluated
base and intermediate current source successfully but **failed** its calibration
assertion: `osctl/ct-image-fetch` had10 instead of5. Inspecting all 114 calibration
rows at once found exactly two mismatches: that parent and `systemd/ebpf`.
Their cost fields had been inserted inside embedded Ruby/Python bodies, which
Nix parsing alone does not detect. Both were moved to the real Nix parent
attributes before either owned commit; the embedded bodies were restored. The
complete 97-file diff was re-inspected for parent placement. This failed
intermediate run does not establish passing final annotation evidence.

One revised after-only comparison runs from
`/tmp/2026-12-07-test-suite-performance-metadata.py` at final committed head.
Registration88 was definitively refused before submission because another
native operation retained the utility slot; no88 operation/utility was launched.
The lead then launched exactly one parent-monitored fallback command at22:01UTC,
with the source held stable. It reuses exact operation71 base metadata (unchanged
`f2b3b982…`) and evaluates committed final source with identical CI test config
and `--option allow-import-from-derivation false`. No images, guests or builds.
It permits only the two approved parent removals, four tag removals and parent
cost fields; every retained parent must keep identical noncost metadata,
resources and script keys/metadata. It checks all 112 retained calibration rows,
full twelve-variant guest persistence, eight umbrella scripts and defaults.
Raw metadata/summary stay disposable under
`/tmp/2026-12-07-test-suite-performance-metadata/`.

**Final metadata comparison passed:** lead parent command76635 exited0 at
22:03:13UTC, all work joined; no watcher88 was submitted. Exact command
`python3 /tmp/2026-12-07-test-suite-performance-metadata.py` ran at clean final
`6b7afb60b90af6857daffbeb8822d2a9d5e7959e` / tree
`7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`, reusing the exact operation71 base.
Summary `/tmp/2026-12-07-test-suite-performance-metadata/summary.json` verifies:

- **176 → 174 discovered parents; 114 → 108 CI parents; 321 → 311 CI scripts**.
- Exactly four retagged parents and two user-approved retired parents; every
  retained parent's noncost metadata/resources/script metadata is identical.
- Full persistence still has12 scripts; kernel umbrella still has all8 keys.
- Cost distribution across all174 discovered parents:41 rank1,41 rank5,
 82 default10,8 rank20 and2 rank50. All112 retained calibration rows match.

Four duplicate
kernel parents remove eight script copies; two retired host parents remove one
`#default` script each. Full NFS and guest persistence remain ordinary CI.

Additional quick retirement checks passed: `bash -n` on both changed shell
files; exact qualification workflow `push.paths` equals the existing
`ci-tool-closure.sh` expected path list; `git grep` finds no remaining tracked
2abbe test/source references. An initial local path-list extractor included the
branch wildcard; corrected extraction of `push.paths` passes. The full closure
package test was not built/run before final review; its required prebuilt tool
closure is outside these low-impact path-list changes.

## Explicit host-transition retirement

The lead relayed the user's exact correction:
“i said I want to remove upgrade/impermanence-from-2abbe…@v1/@v2” and
“the upgrade is done and we no longer need to test it”. This is the maintainer's
support-boundary decision for those two host cases, not a conclusion that age
or deployed fixed userspace alone proves all old state absent. The general
upgrade-test lifecycle policy was read and retained.

Retirement commit `6b7afb60…` changes exactly six files:

- Remove the seven-line template registration for
  `upgrade/impermanence-from-2abbe3cc1c10@v1` and `@v2` in `tests/all-tests.nix`.
- Delete exclusive 349-line
  `tests/suite/upgrade/impermanence-from-2abbe3cc1c10.nix`. Its held-proc/root,
  mount/run identity and sample/assert helpers were file-local; no shared
  fixture/helper file is deleted.
- Remove obsolete case execution/coverage claims and the case-specific
  must-retain paragraph from `docs/os/testing.md`; keep general lifecycle,
  supported writer/import/refusal/race/GC unit obligations and all scheduler
  maintenance/diagnostic documentation.
- Remove only that exact obsolete path from
  `.github/workflows/livepatch-qualification.yml`, the matching
  `tools/livepatch/discover.sh` shared-input branch, and the expected trigger
  list in `tools/livepatch/tests/ci-tool-closure.sh`. Other triggers/actions
  remain unchanged.

Exact baseline metadata: each retired parent had tags `upgrade,ci`, script
`#default`, one VM, 8192 MiB RAM, 8192 MiB shared memory and 4 CPUs. Aggregate removed
reservation demand is two VMs, 16 GiB RAM/shared memory and 8 CPUs; this is not
measured workflow speedup. Their baseline was
`2abbe3cc1c102a4b39022d3f73ef4a432ad4d616`, stable/default 6.12.113 with unchanged
host kernel/boot ID across the candidate userspace switch. Removed coverage
proved old-writer saved selection repair/live run-root-payload continuity,
reload stability, candidate new-writer persistence and ordinary root cleanup in
both cgroup modes. Current implementation and focused unit regressions remain;
no product repair/recovery path is removed.

Independent guest `dist-config/nixos-persistence-upgrade` remains cost 50 in CI,
with all twelve real guest module adoption/data/ownership variants. It is not
the retired host transition.

Package complete: committed clean source and final metadata proof supplied to
lead and review-packet owner implementer3. Capacity available after this delivery.
Independent final review and CI measurement remain lead-owned later steps;
no push/CI launch by this owner. Session/team remain open and unchanged.

History/migrations: annotations and duplicate selection form one logical package;
no database, persistent-state or schema migrations and no transitional compatibility
path. No dependency/pin stream changed. Exactly the user-retired transition
coverage was removed; retained test and product recovery behavior is unchanged.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/


## Independent review remediation, final successor

Independent report [review-os-result.md](review-os-result.md) reviewed base
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` → original final
`6b7afb60b90af6857daffbeb8822d2a9d5e7959e`, tree
`7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`. Its only Blocking finding was
an obsolete exact-target exclusion for the newly untagged split
`kernel/misc#misc-attrs`. Its only Advisory finding was the incomplete direct
multi-script diagnostic selector. The complete report was read before checks;
no additional related findings remained to batch.

Final clean successor is **`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`**, tree
**`6b5d9d97262c4dc3ffd2d6b23d0cf774553b14ff`**. Three logical commits remain:

1. Scheduler `078164c443cb7014b76c84b6ac663f86c2a7aef0`, unchanged.
2. Cost/dedup **`b6e54a564aab2817d5d796e6947dd6cd56764cce`**, replacing
   `70822d3e3bf0bbcdaa61b4c4a6f4cc2f5c613f41` with the caused correction folded in.
3. Retirement **`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`**, patch-equivalent
   replay of `6b7afb60b90af6857daffbeb8822d2a9d5e7959e`.

Exact old final is retained by local backup ref
`2026-12-07-test-suite-performance-before-review-fix-20261207`. History was
edited only above unchanged scheduler078164, with no fetch/new baseline/push.
Range-diff proves scheduler and retirement `=`; cost/dedup differs only by its
four finding files and explanatory commit-message paragraph. Raw range-diff:
`/tmp/2026-12-07-test-suite-performance-review-range-diff.txt`; exact successor
patch `/tmp/2026-12-07-test-suite-performance-review-successor.patch`.

The four final file changes are:

- `tests/test-configs/livepatch-regression-target-compatibility.json`: remove
  only the obsolete split-wrapper mapping for configured6.12.48. Preserve
  `kernel/vpsadminos#misc-attrs` and the two ZFS exclusions with exact reasons.
- `tools/livepatch/tests/ci-tool-closure.sh`: existing synthetic inventory now
  represents the post-retag shape,318 total rows/290 initially eligible,
 287 eligible and31 excluded after the three mappings. Strict missing/ineligible
  mapped-row refusal mutations now target the surviving umbrella entry.
- `docs/os/livepatches/6.12.48.md`: same three current mappings and prerequisite
  limitations; no target exclusion weakened.
- `docs/os/testing.md`: direct multi-script example now quotes
  `./test-runner.sh test 'kernel/misc#*'`; canonical CI umbrella example retained.

Focused proof, all successful on this correction (no builds/VM campaign):

- Existing exact-target compatibility section from `ci-tool-closure.sh`, from
  its registry assertion through selector round-trip and all refusal fixtures,
  extracted verbatim into
  `/tmp/2026-12-07-test-suite-performance-review-compatibility.sh` and invoked:
  `bash /tmp/2026-12-07-test-suite-performance-review-compatibility.sh <worktree>`.
  Passed before folding and again at final successor, including unknown-target
  identity, malformed/duplicate data, strict missing/ineligible mapped rows,
  preservation of inventory identities/order and287-entry selection round-trip.
- Real Ruby `TestList`/`TestScriptList`/`TestScript#path_matches?` instantiated
  from the previously evaluated final metadata: `kernel/misc#*` selects all
  five split scripts without `ci`; `kernel/vpsadminos#misc-attrs` selects exactly
  one CI script. Passed using `ruby -I test-runner/lib -r json ...` with existing
  runner classes; no mock matcher or Nix reevaluation.
- Cached ordinary CI inventory contains each of the three remaining registry
  paths exactly once and contains no split `kernel/misc#misc-attrs` row.
- `bash -n tools/livepatch/tests/ci-tool-closure.sh` and `git diff --check` pass.
- Hook-managed amend in documented `nix develop` passed Nixfmt,
  required KernelEntryCorrectness and all message hooks; only >72-column
  TextWidth advisories, all commit message lines ≤80. Normal rebase continuation
  replayed the unchanged retirement and completed successfully. No hooks bypassed.
  An ambient scoped restore first emitted a missing-signature post-checkout
  message; effects were reconciled clean and the actual history edit/amend ran
  under the normal Nix environment with hooks. No configuration was disabled.

**Prior evidence applicability:** final successor differs from fully verified
old final in exactly the four files above (9 insertions/24 deletions). Git tree
objects for `tests/suite`, `tests/kernel-specific`, `test-runner` and `osvm`
are byte-identical. `tests/all-tests.nix`, parent schema, costs, assertions and
resources are unchanged. Thus command76635's full metadata proof remains
attributed to old6b7afb but applies to unchanged Nix definitions at newd1ef52;
no full metadata rerun was needed. Focused proof supplies the previously missing
exact-target registry boundary. No migration or pin stream changed, no fixup/WIP
commit remains. Lead owns targeted acceptance, publication and later CI; this
owner made no push or CI dispatch. Package complete; capacity available.


## December 8: user-directed guest-transition retirement

The lead assigned a new complete package after acceptance of prior work. The
user specifically said “so I'd say that that test
`dist-config/nixos-persistence-upgrade` can also be removed, no? since we have
already performed the upgrade and are not going back”, then “remove also its
fixtures and whatever we no longer need”. This supersedes prior guest-retention
instructions. It records the maintainer's completed-transition/no-rollback
support decision, not an independently established inventory of production state.
The current userspace upgrade-test retirement policy was read. Architect0's
released December8 brief in `design.md` governs the bounded removal.

Verified starting source: published/reviewed
`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`, tree
`6b5d9d97262c4dc3ffd2d6b23d0cf774553b14ff`, clean session worktree/branch.
Bound session identity/environment and current roster were reverified; no peer
worktree, consumer source/pin or lifecycle mutation belongs to this package.
The existing published history is preserved, with one new logical retirement
commit to be added.

### Removed and retained dependencies

Read-only `git grep` of tracked files established exact dependencies before
source edits. The complete five-file patch is:

| File | Change and exclusivity |
| --- | --- |
| `tests/suite/dist-config/nixos-persistence-upgrade.nix` | Delete370-line parent definition with its file-local real guest setup, closure registration/copy, account/data snapshots, activation/restart and failure-injection helpers |
| `tests/fixtures/nixos-persistence-guests.nix` | Delete329-line guest generation/layout factory; imported only by that retired parent. Its old/new challenge generations, twelve layouts and ten failure-generation variants are exclusive |
| `tests/all-tests.nix` | Remove exactly its single parent registration |
| `tests/fixtures/nixos-container-persistence.nix` | Retain shared input implementation; update stale shared-with-runtime-suite comment and remove only unused output export `oldMetadata` |
| `tests/nixos-container-persistence-shell.sh` | Correct the comment claiming registered real-allocator VM coverage; shell-double/check body remains byte-identical |

**Shared historical inputs remain intentionally:** the internal `oldMetadata`
binding and source1150e37b1cc997b1728f2fda806a3433ef55b798, its NAR hash,
25.11/26.05/unstable release inputs and impermanence module are used by retained
pure checks. `nixos-container-persistence-check.nix` passes `oldSource` into the
evaluator; `nixos-container-persistence-eval.nix` uses it for promoted mount,
ordinary activation and sysusers/userborn baseline-equivalence assertions. They
are not exclusive runtime-test inputs. No flake input/pin is deleted.

No exact guest-parent or exclusive-fixture path occurred in a CI trigger or
other tracked docs. The retained CI step
`checks.x86_64-linux.nixos-container-persistence`, its flake export, pure evaluator
and shell-check bodies remain. Production compatibility modules/docs,
persistence/adoption/refusal/recovery safeguards and general impermanence
behavior are untouched. No NFS, resource, prebuild, runner or selector change.

Documentation fidelity correction: the shell allocator marker proves shell
control flow, not actual legacy account allocation or VM upgrade behavior. The
old comment would become false after deleting the only registered real
transition suite. The new comment states that limit; no replacement real-VM
coverage is claimed. Product adoption/rollback instructions remain valid and
are not rewritten as retirement incident prose.

### Exact removed coverage and expected inventory

Retired parent `dist-config/nixos-persistence-upgrade`, cost50, had one VM,
8192MiB RAM,8192MiB shared memory and4 CPUs, with12 scripts:

- `ancestor-var-26.05`, `ancestor-var-lib-26.05`;
- `declared-backing-26.05`, `dependent-mount-26.05`,
  `direct-filesystem-bind-26.05`;
- `fresh-26.05`, `fresh-ancestor-26.05`, `root-backed-26.05`;
- `storage-failures-26.05`;
- `upgrade-25.11`, `upgrade-26.05`, `upgrade-unstable`.

The removed VM assertions covered real old guest-module adoption, challenged
UID/GID allocation/map and payload/ownership/machine-ID/bind identity continuity,
repeat candidate activation and restart, fresh/ancestor/direct/backing layout
behavior, and real mount failure refusal before allocation. The retained pure
checks cover current generated activation/mount ordering and refusal controls,
not the deleted real-transition execution. This is explicit coverage retirement,
not duplicate-assertion elimination or equivalent coverage from scheduler work.
No elapsed savings are asserted from its removed VM reservation or prior cost.

Cached prior full metadata receipt (command76635, tested6b7afb, relevant test/
framework definitions proven equal to d1ef52) contains174 parents/108 CI parents/
311 CI scripts. Its SHA-256 is
`366bb6205ad6a577a694efb16bb8158105eca3920e1cc90b245d0900834294a4`.
Expected after inventory173 total/107 CI parents/299 CI scripts; verify actual,
with exactly this parent/twelve scripts removed and every retained record,
including cost/resource/script metadata, unchanged.

### Quick checks and ownership

Passed so far:

- `nix develop --command bash -euc 'nixfmt --check tests/all-tests.nix tests/fixtures/nixos-container-persistence.nix; nix-instantiate --parse tests/all-tests.nix >/dev/null; nix-instantiate --parse tests/fixtures/nixos-container-persistence.nix >/dev/null'`.
- `bash -n tests/nixos-container-persistence-shell.sh`, `git diff --check`.
- Exact five-path inventory and `git grep` prove no dangling retired parent or
  VM-fixture reference. Shared oldSource construction remains; obsolete output
  export has no remaining consumer. Production/runtime/framework/flake paths
  are unchanged. No unexpected build was started.

One after-only metadata check is registered as native operation
`a62e8f3841f34a72b88ecddf306624eb`; installed utility policyg5hhl8,
`gpt-6-luna`/low/full access, thread
`01a254ca-91ca-7012-9d5d-4185c804657c`, native turn
`01a254ca-973d-7af3-9455-ea8c1473cd3e`. Lead owns registration and forwards terminal
outcome; no duplicate command is launched by this owner.
Exact argv `python3 /tmp/2026-12-08-test-suite-performance-guest-retirement/check.py`,
cwd the session OS worktree. It verifies old receipt/hash/relevant-input
identity, evaluates current metadata once with IFD disabled, compares retained
objects exactly and confirms retained pure-check bodies/wiring/shared inputs.
Outputs are disposable under
`/tmp/2026-12-08-test-suite-performance-guest-retirement/`.

**Metadata and commit complete:** operation
`a62e8f3841f34a72b88ecddf306624eb` passed exit0 in90s, command session36670;
all work joined. Lead forwarded authoritative terminal result. Inspection of
`/tmp/2026-12-08-test-suite-performance-guest-retirement/summary.json` confirms
actual174→173 discovered parents,108→107 CI parents and311→299 CI scripts.
Exactly the named parent and twelve script keys disappear. All173 retained
parent records, including cost/resource/script metadata, match the prior
verified source. Pure check/evaluator/CI wiring unchanged; shared input behavior
unchanged except the unused runtime-only export. NFS and kernel umbrella are
identical. Resulting ranks across all173 parents:41 rank1,41 rank5,82 rank10,
8 rank20 and1 rank50.

New additive retirement commit **`9783ab9dafae103d6df34a2f3b02709f2df6c366`**,
tree **`7854ca9879b9fa23c6aeb0081f4bee571c969db5`**, directly follows d1ef52;
worktree/index clean. Command
`nix develop --command git commit -F /tmp/2026-12-08-test-suite-performance-guest-retirement/message`
passed Nixfmt, required KernelEntryCorrectness and all message hooks, with only
TextWidth advisories (>72, all lines≤80). No hook bypass. The five-file change
is2 insertions/703 deletions. The prior published/reviewed three commits were
not rewritten.

Complete final base-to-head series:

1. `078164c443cb7014b76c84b6ac663f86c2a7aef0` shared scheduler;
2. `b6e54a564aab2817d5d796e6947dd6cd56764cce` calibrated costs/kernel dedup;
3. `d1ef52fbace36e9f31b418ed0767f57fed6a5c95` user-retired two host cases;
4. `9783ab9dafae103d6df34a2f3b02709f2df6c366` newly user-retired guest transition.

No obsolete WIP/fixup/transitional implementation remains; the fourth commit is
an independent new user decision after publication, not a caused fix to fold
into earlier reviewed/pinned source. No migration, dependency/channel/input or
pin stream changed. The previous historical baseline is retained only by active
pure-check consumers as established above.

Package complete and ready for acceptance/affected independent final review.
Capacity available after delivery. Lead owns that review, publication and later
measurement. No full VM/CI/deployment/review/push/lifecycle operation was launched
by this owner; session/team unchanged.

**Consumer boundary:** vpsAdmin source72d2eb754abfcde250739dd9fa2a2d03d187edb7
and provider pind1ef52 remain untouched. This patch changes OS-owned test
registration/exclusive fixtures/comments only. Shared runtime/framework/package
interfaces used by that consumer are unchanged; no companion pin/CI campaign is
required. No claim is made that every successor OS store path equals its parent.

History/migrations: new user decision follows published d1ef52 as one distinct
logical commit. No old history rewrite, migration or dependency/pin stream.


## December 8: explicit runner choice preparation

Lead assigned the single workflow edit under architect0's released
“one choice for both jobs” brief. Base is accepted guest-retirement
`9783ab9dafae103d6df34a2f3b02709f2df6c366`, tree
`7854ca9879b9fa23c6aeb0081f4bee571c969db5`; session identity/environment,
roster and clean source were reverified. One exclusive edit/index/commit window
was used, preserving all prior published/reviewed history.

Final new commit **`95d63c9226e7835b6db788aa87581849f9eae3af`**, tree
**`ad585faaecc2f6892a9bb36241fc2e31fe784bf3`**, directly follows9783ab9.
Worktree/index clean. Exactly one project file changes:
`.github/workflows/ci.yml`,10 insertions/2 deletions.

The optional `workflow_dispatch.inputs.native_runner` choice defaults to
`self-hosted` and offers only `self-hosted` and `vpsadminos-runner3`. Its input
help explains the dedicated large-runner target. Both `jobs.build.runs-on` and
`jobs.test.runs-on` use the identical scalar expression:

```yaml
${{ github.event_name == 'workflow_dispatch' && inputs.native_runner || 'self-hosted' }}
```

Architect0 explicitly confirmed the scalar form is consistent with the brief
and smaller than the illustrative array. Default/absent/empty dispatch input
and all non-dispatch events select `self-hosted`. An explicit dedicated choice
selects only that label for both jobs: busy/offline/unavailable availability is
not an input to the expression, so the job remains queued rather than falling
back to the generic pool. The choice is a label, not a runner name or ID lookup.

Everything else is unchanged: both jobs and `needs: build`; all triggers,
checkouts/source binding, commands, profiles, native test arguments, prebuild,
timeouts/resources, upload/evaluation/cleanup contracts and imported action refs.
No native-only/source-override input, helper/script/product-doc change or benchmark
framework was added. No runtime, fixtures, cost/lock/package input or consumer
source/pin change.

### Quick proof and action references

Read the full workflow and current workspace verification procedure before edit.
Only external imported action is existing `actions/checkout@v7` in both jobs;
local composite action references remain unchanged. Official upstream tag read
(`git ls-remote --refs --tags --sort=-version:refname` against actions/checkout)
confirmed newestv7.0.1 and v7 both resolve
`3d3c42e5aac5ba805825da76410c181273ba90b1`. No action ref was selected/updated;
no unrelated action upgrade was introduced.

Existing Ruby/Psych YAML parser was used; no Nix/VM or full metadata rerun.
Exact check command:
`ruby /tmp/2026-12-08-test-suite-performance-runner-choice/check.rb`.
It passed before commit and again on final95d63c:

- Parses the complete YAML; validates the optional choice schema/default/options.
- Requires the exact same approved Actions expression in both jobs and intact
  build→test graph.
- Checks16 event/input combinations: push, pull_request, schedule and dispatch
  against absent, empty, default and dedicated inputs. Both jobs select the
  intended label in every case.
- Removes only the new input and normalizes only both `runs-on` values to the
  baseline, then compares both full parsed workflow semantics and literal
  source text to9783ab9. Every other workflow byte/command/profile is identical.
- `git diff --check` passes. Object equality confirms `tests`, `test-runner`,
  `osvm`, `os`, `flake.nix`, `flake.lock` and `nix/flake` equal9783ab9. Prior
  verified107-parent/299-script/native profile evidence remains applicable;
  it is still attributed to its original tested source, not a new CI pass.

Parsed scenarios/summary are disposable at
`/tmp/2026-12-08-test-suite-performance-runner-choice/summary.json`.
Actionlint was not installed in the ambient toolset; this narrow approved
literal expression was validated with existing YAML parsing, structural/textual
comparison and finite cases rather than fetching a new lint environment.

Normal command
`nix develop --command git commit -F /tmp/2026-12-08-test-suite-performance-runner-choice/message`
passed required KernelEntryCorrectness and all message hooks without warnings.
The configured hooks are active; no hook bypass. No Nix source file changed,
so the Nixfmt hook had no applicable file. No CI/VM test or runner administration,
SSH host inspection, publication, deployment or lifecycle action was performed.

### External prerequisite and review boundary

The lead/operator must verify that the live `vpsadminos-runner3` label exists
and uniquely selects the intended existing large runner10916 (or supply a
verified replacement literal for review) **before publication/manual launch**.
The organization API label inventory is unavailable to this package, and a
worker name/local empty-label declaration does not prove server-side labels.
No private credentials or runner registration/settings were touched. An absent
label queues; the workflow deliberately contains no capacity fallback.

This package prepares a concrete committed result while that external
verification remains pending. It makes no claim that the label is currently
installed or that performance acceptance is complete. Lead owns acceptance,
affected independent review, label confirmation, publication and later controlled
large-runner CI measurement. Capacity available after this delivery.

Complete final base-to-head series (basef2b3b982… unchanged):

1. `078164c443cb7014b76c84b6ac663f86c2a7aef0` shared scheduler;
2. `b6e54a564aab2817d5d796e6947dd6cd56764cce` calibrated costs/kernel dedup;
3. `d1ef52fbace36e9f31b418ed0767f57fed6a5c95` user-retired two host cases;
4. `9783ab9dafae103d6df34a2f3b02709f2df6c366` user-retired guest transition;
5. `95d63c9226e7835b6db788aa87581849f9eae3af` optional manual runner routing.

No obsolete WIP/fixup/transitional implementation or superseded pin stream;
no database/persistent-state migration, dependency/pin update or production
runtime contract change. New fifth commit is the distinct requested measurement
control and preserves the previous four exact heads.


## December 8: rejected routing detour removed from delivery

The user explicitly rejected the routing detour: “no. you simply let the runs
finish. then you can compare how long a previous run on the same runner took.
it’s that simple.” This supersedes the earlier large-label gate and one-choice
control preparation. Lead assigned a scoped history correction only; no new
content, CI action, label/runner administration or source testing.

Verified clean starting feature head
`95d63c9226e7835b6db788aa87581849f9eae3af` was saved as descriptive local backup
`refs/heads/2026-12-08-test-suite-performance-rejected-runner-routing`.
Under documented `nix develop`, ordinary scoped
`git rebase --onto 9783ab9dafae103d6df34a2f3b02709f2df6c366 95d63c9226e7835b6db788aa87581849f9eae3af 2026-12-07-test-suite-performance`
removed only the rejected unpublished final workflow commit. Normal hooks
remained enabled. No broad reset/clean/stash, hook bypass, new commit, prior
published-history rewrite or unrelated-file change.

**Current exact head:** `9783ab9dafae103d6df34a2f3b02709f2df6c366`.
**Current exact tree:** `7854ca9879b9fa23c6aeb0081f4bee571c969db5`.
Worktree/index clean, branch `2026-12-07-test-suite-performance`, and
`git diff --exit-code 9783ab9 HEAD` is empty. The local origin-tracking ref and a
fresh read-only GitHub Git-ref API lookup both equal9783ab9. That API read did
not mutate a remote ref or launch CI; no SSH/admin action was performed.
The backup ref still points exactly to95d63c9.

Current complete delivery series is again the four accepted commits:
078164c4 (scheduler), b6e54a56 (cost/dedup), d1ef52fb (host retirement),9783ab9d
(guest retirement), on basef2b3b982. The prior95d63c9 review/control is historical
rejected work, not an available input, outstanding label prerequisite or current
fifth delivery commit. Exact9783 source, inventory107/299 and existing evidence
are restored; no metadata/test/review rerun or new content commit is needed.
No migration or pin stream changed. Lead's same-source run continuation and
same-runner historical comparison are outside this history-only package.
Capacity available; session/team unchanged and open.

## CPU-view memory inquiry: reservation versus workload

Read-only scope: selected delivery9783ab9 and current clean experimente91 have
identical CPU-view fixture/common/script/machine-resource sources. No checkout,
ref/index/source mutation, Nix/build/VM/SSH/API/profiling/CI action was performed.
Only this evidence note was appended; consumer72d2/pind1 remains unchanged.

**The16GiB is inherited2×8GiB VM RAM, not an explicit CPU-view workload need.**
[cgroups-v2 fixture](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/tests/suite/kernel/cpu-view/cgroups-v2.nix#L31)
defines unstable`cgv2` and`stable` machines. The
[common machine](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/tests/suite/kernel/vpsadminos/common.nix#L96)
sets8vCPUs/2sockets×4cores and imports the tank fixture, but sets no memory.
Both therefore inherit
[`boot.qemu.memory = 8192`](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/os/modules/system/boot/qemu.nix#L285).
That global default changed2048→8192 in
[9bfb4ebfcde92f752220f86d563c2034a85957b1](https://github.com/vpsfreecz/vpsadminos/commit/9bfb4ebfcde92f752220f86d563c2034a85957b1),
“os: use8G RAM for make qemu”(2020). Its message supplies no CPU-view-specific
minimum or measured memory rationale.

The second VM was added by
[3bee5e339dd23fb57d57955f7a63cbb9d0cac03f](https://github.com/vpsfreecz/vpsadminos/commit/3bee5e339dd23fb57d57955f7a63cbb9d0cac03f),
“tests: exercise native affinity in existing CPU-view CI”(December6). The
unstable kernel retains quota/cpuset virtualization semantics; the stable guest
checks native amd64 and IA32 short-buffer syscall behavior against its own
catalog kernel. Both roles are intentional coverage, not duplicate memory
stress. Collapsing them onto one kernel would remove that distinction.

[Metadata accounting](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/tests/make-test.nix#L415)
sums every configured machine before admission:2VMs,16384MiB RAM,16384MiB
shared-memory budget,16vCPUs and8192MiB maximum single VM. This reserves the
whole parent for its full lifetime, even before the later stable VM starts.
RAM and shared-memory are separate admission constraints, not evidence that
the parent consumes32GiB. `testScriptJobs=6` does not multiply this into six
workloads: there is one script and the worker count is the minimum of scripts
and configured jobs. The cgroups-v1 standalone fixture has only one8GiB/8CPU VM.

CPU shape is material: active8CPUs, cpusets2–4/2–5, quota rounding up to/above
host capacity, and stable128possible/8present CPUs exercise affinity buffer
boundaries, including a65-bit virtual mask. Retain all of it. The
[CPU-view script](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/tests/suite/kernel/vpsadminos/cpu-view.nix#L158)
uses an Alpine container with Python for proc/sysfs/cpuset/nproc/getconf/affinity
queries; the stable section creates another small Alpine container. No
memory-limit, OOM, allocation stress, large payload or RAM-size assertion appears
in this script. The Go native probe allocates a requested byte buffer plus
32guard bytes; these cases use small4/8/16byte masks and invalid lengths, not
gigabytes. The128possible CPUs and6500%virtual quota do not launch128CPU workers.

Both VMs nevertheless boot full vpsAdminOS with ZFS tank on a10G disk, osctld,
rootfs/cache and container/package setup. Those need headroom; source alone
cannot certify how much. No CPU-view-specific ARC cap/minimum is configured.
The apparent`zfs_arc_min=1GiB` in the ZFS option file is an **example**, not an
active default. `system.squashfsMemoryMiB=2048` in the base test config controls
the **build-time compressor cache**, not a2GiB guest RAM allocation or floor.
Do not use either as a proven runtime requirement.

Retained completed logs establish launch configuration and successful coverage,
not peak usage: full9783 run48022479891/attempt2 and e91 run48104112585/attempt1
both execute165CPU-view examples successfully. Their launch receipts record
8192MiB/8CPUs for each VM. At9783 unstable launches12:24:39Z, stable12:35:58Z;
at e91 unstable19:14:37Z, stable19:32:05Z. Both then coexist until teardown.
Parent durations844.65s/1351.36s are observations, not memory measurements.
CPU-view artifact logs contain no peakRSS/VmHWM, guestMemAvailable or ARC-use
receipt. A reservation log saying16GiB cannot establish16GiB consumption or
the safe lower limit. Existing artifact paths are the CPU-view subtree
`os-test-kernel__cpu-view__cgroups-v2-43ee5270/` in artifacts16170520184 and
16205773340; no new evidence collection was needed.

**Smallest coverage-preserving proposal, unimplemented:** override memory only
in this cgroups-v2 fixture for both existing machine configs; do not lower the
global/common default, CPUs/topology, kernels, scripts or assertions. A4GiB-per-
VM candidate would halve this parent's declared RAM/shared-memory reservation
to8GiB while retaining both coverage roles. **4GiB is a candidate for proof,
not a validated limit or promised saving.** First metadata must show only those
two memory fields/derived resources changed and the exact165example/kernel/
topology inventory retained. Then one bounded focused run of the existing
`'kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2'` on the chosen exact source must
complete both boots/pool/container setup, all165assertions and cleanup without
OOM/kernel/ARC trouble. Preserve current deadlines and use existing logs; no
new monitoring framework. Normal duration has been14–23minutes plus unknown
preparation; stop unexpected local kernel builds. That proves only the chosen
launch, not a universal minimum or full-concurrency reliability; later normal
integration must retain that limitation. If the reduced fixture fails, restore
its original sizes rather than weaken assertions or tune unrelated defaults.
Architect/lead must settle/release any implementation/check package; none is
implicit in this inquiry. Capacity available.

## December 8: bounded preservation of active preparation evidence

At `2026-12-08T11:08:58Z`, one read-only SSH capture preserved existing
preparation files from run48022479891, attempt2, native job147395911817 on
`gh-runner2.int.vpsadminos.org` (agent4793). Whitelisted runner metadata,
Worker3491338 ancestry to Ruby3491532, Ruby's checkout cwd and
`--state-dir=/ci/os-test-runner-109335108-48022479891-2` independently establish
runner/run/attempt. The checkout branch ref read exactly
`9783ab9dafae103d6df34a2f3b02709f2df6c366`; its local immutable Git object gives
tree `7854ca9879b9fa23c6aeb0081f4bee571c969db5`. Remote Git was unavailable;
the numeric native-job mapping is the lead's assignment rather than a separately
read GitHub job record.

Logical source directory:
`/ci/os-test-runner-109335108-48022479891-2/prebuild-20261208-3491532-yhztpy/`.
Because the job has a private mount namespace, files were read through
`/proc/3491532/root` with that exact logical path. Ordinary root SSH used
BatchMode, bounded connection timeout and strict host-key checking. No private
credentials or environment were read, and no remote file, job, Git metadata,
Nix store, service, lock or resource was modified.

Local outputs share prefix
`ci-performance-raw/vpsadminos-48022479891-attempt2-prebuild-capture-`:

| Suffix | Bytes | SHA256 |
| --- | ---: | --- |
| `build.log` | 3,811,385 | `b52635287f7fe49b7d153bb49093a5e60351b3212bd8c21ca35f1231450a8860` |
| `selection.json` | 33,258 | `3ee44917b9a7d7ce482ea8b8c2aab858b5a997eb2d8f2b2314e44993b63229af` |

The sibling `receipt.json` records identity, source paths, capture time, sizes,
mtimes, hashes and proof limits. Each exact destination was verified Git-ignored
and untracked before writing (`.gitignore:7:/work/*/**`; no tracked raw files).
Each source was read once to its initial observed size. Sizes and mtimes remained
stable during that read, but these are **active-job prefixes/snapshots, not proof
of final completeness**. The optional process-statistics snapshot was omitted
to preserve the bound. No repeated copy, CI console polling, test/build, broader
diagnosis or job intervention occurred. All capture commands completed; no read
session remains active. Product source/design/plan/state are unchanged. Lead
owns any later analysis; capacity available and session/team unchanged.

## December 8: completed attempt2 failure diagnosis

Bounded diagnosis reused implementer3's single download of native job147395911817
from run48022479891/attempt2 on runner2/agent4793, exact source
`9783ab9dafae103d6df34a2f3b02709f2df6c366` / tree
`7854ca9879b9fa23c6aeb0081f4bee571c969db5`. No SSH, CI rerun, build/test,
profiling, source edit or commit was performed. The OS worktree remains clean at
that head; consumer72d2 and its d1 provider pin remain unchanged. No migration,
dependency stream or history change applies to this investigation-only package.

Evidence beneath `ci-performance-raw/`:

- Console: `vpsadminos-48022479891-attempt2-job147395911817.log`.
- Artifact16170520184: `vpsadminos-48022479891-artifact16170520184.zip`, name
  `os-test-logs-48022479891-2-native`, 2,314,652 bytes, owner3-verified SHA256
  `e9aeb3c471e085b29e3adb6f91ebb3010cccd5f39aebea1bbd44a31f84162891`.
- Extracted failure directory:
  `vpsadminos-48022479891-artifact16170520184/os-test-kernel__syslogns-9e2ad793/`.
  Its `test-result.txt`, `test-runner.log`, `cgv2-console.log`, `cgv2-shell.log`
  and `cgv2-log.log` establish the failure and launch/snapshot identity.
  Raw evidence is ignored/untracked; owner3 owns the collection receipt.

**Observed failure:** `kernel/syslogns#syslogns`, script1201.02s /
parent1202.94s. The script starts at12:23:09Z; QEMU launches12:23:10Z; the
1200-second boot wait expires12:43:10Z; teardown ends12:43:12Z.
`OsVm::TimeoutError: Timeout occurred while waiting for pool "tank" to become active`
comes from `wait_for_boot` inside `wait_for_osctl_pool`, invoked by
`ensure_kernel_machine` in `before(:suite)`. No syslog assertion was executed;
the apparent pool wording is not evidence that pool import was reached.
The guest console contains SeaBIOS/iPXE and `Booting from ROM..`, then a screen
clear and eventual host TERM; no Stage1/Stage2 output. The shell log contains
only `SHELL: 0`. This establishes failure before the guest shell became ready;
it does not locate a specific firmware/kernel instruction or prove a pool fault.

Source anchors at the tested head:
[suite setup](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/tests/suite/kernel/vpsadminos/syslogns.nix#L16),
[shared boot helper](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/tests/suite/kernel/vpsadminos/common.nix#L136),
[1200-second deadline](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/osvm/lib/osvm/vpsadminos_machine.rb#L27),
[boot wait](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/osvm/lib/osvm/machine.rb#L467),
[direct boot arguments](https://github.com/vpsfreecz/vpsadminos/blob/9783ab9dafae103d6df34a2f3b02709f2df6c366/osvm/lib/osvm/machine.rb#L956).

The existing boot-failure snapshot reports QEMU PID3928134 alive, stateS,
UTIME125917/STIME1054 ticks, RSS849385 pages, one runnable vCPU and other vCPUs
blocked. No tick rate/page size was captured, so no derived CPU/RSS measurement
is claimed. No guest program counter/stack or full QEMU command line was saved;
the launch receipt deliberately omits other arguments. This limits root cause.

**Passing input comparison:** same-run `kernel/cpu-view/cgroups-v2` cgv2 boots
at12:24:39Z, reaches examples12:25:39Z, and passes its parent in844.65s. Its
launch receipt matches the failed syslog VM exactly for all recorded image
inputs and topology:

| Input | Exact recorded value |
| --- | --- |
| QEMU | `/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4/bin/qemu-kvm` |
| Kernel | `/nix/store/r68kanh47x70p8fq8nd4msiv55p3zja6-linux-6.18.49/bzImage` |
| Initrd | `/nix/store/wx3ny4xjm9bynrkw00a1zzh0f2jhw53s-initrd/initrd` |
| System | `/nix/store/nq5if9j7rv9ji3cbk5wffacqgmad4p09-vpsadminos-system-vpsadminos-26.05.git.9783ab9` |
| Squashfs | `/nix/store/2gw77wi3mxcbzhfgglkfnvfsg2rl0lbp-squashfs.img` |
| Topology | direct boot;8192MiB;8CPUs;2sockets×4cores×1thread |

Both registrations use the same `common.mkMachine { cgroupsVersion = 2; }`;
the CPU-view parent's additional stable VM is separate. The same-run umbrella
cgv2 also boots24s after the failed launch using the same QEMU/kernel/initrd
and topology, with different system/squashfs paths. Historical retained console
run47829589381 shows the syslog parent passing94.86s and all9examples; Nov18
run44221856155 shows it passing88.01s. Historical images are not asserted equal.
The feature's baseline-to9783 diff changes only `schedulingCost = 1` in the
syslog registration; its body, common helper and osvm are unchanged. Ordering
can change overlap/admission, but that does not prove a causal scheduler fault.

**Conclusion and timing boundary:** early-boot timeout is proven; specific
product/fixture/KVM/firmware/contention cause is unresolved. Same-run successful
exact-image boot argues against deterministic image corruption, without proving
transience or excluding a timing-dependent kernel/environment bug. No supported
source fix follows from this evidence. Do not mask it with retry, timeout,
resource or assertion changes. All107parents/299scripts were attempted,
106parents succeeded, and only this script unexpectedly failed. The driver's
separate scripted initial retry is not the final unexpected failure. With
stop-on-failure=false, NFS continued to13:00:16Z and passed5315.87s; suite runtime
was5315.92s. The failed boot ended17m04s before the last parent, so it was not
the direct final tail; its occupied8CPU/8GiB may have indirect contention effects
that are not measured. This remains failed qualification despite complete
attempted selection; the syslog assertions remain unqualified.

**Smallest proposed next check, not launched:** use the existing native CI
interface at exact9783 with `test_suite=ci`, `test_tag=ci`,
`test_pattern=kernel/syslogns#syslogns`, prebuild=true and stop_on_failure=false,
on the same actual runner2 if available without runner-control changes. The
corresponding existing command is
`./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir "$TEST_RUNNER_STATE_DIR" -f --jobs auto -t ci --prebuild -- 'kernel/syslogns#syslogns'`.
Retain the default8CPU/8GiB/2socket4core VM, all9assertions and existing1200s
boot deadline; compare the realized input paths above before interpreting it.
Historical normal parent cost is about1–2minutes; failure can consume20minutes
plus preparation. Current cache/store retention and preparation cost are unknown;
reuse available exact closures and stop an unexpected local kernel build.
A focused pass would qualify those assertions for that launch, not explain the
failed launch or establish reliability under full-suite concurrency. A focused
repeat failure with the same existing snapshot/console could narrow the gap.
Any launch and remaining integration/review decision stays with lead; no blind
full-suite rerun or new diagnostic framework is proposed. Architect confirmed
no already-known mechanism requiring a source fix. Capacity available.

## December 8: terminal focused syslog verification receipt

One bounded read of completed run
[48066779620](https://github.com/vpsfreecz/vpsadminos/actions/runs/48066779620),
attempt1, confirms SUCCESS at exact source
`9783ab9dafae103d6df34a2f3b02709f2df6c366` / tree
`7854ca9879b9fa23c6aeb0081f4bee571c969db5` (native console Source/Tree).
Actual env and selection confirm ci/tagci, prebuild=true,
stop-on-failure=false and exact pattern `kernel/syslogns#syslogns`.
Only1parent/1script was selected and completed; all9examples succeeded.
The assertions cover host messages hidden from each container, container writes,
cross-container message isolation, and host visibility of host/container messages.
Script74.5s; parent94.19s. Existing console and artifact parsing asserts unique
example indices1–9, exact selection/source, Stage1+Stage2, and all11 recorded
launch fields equal to the full attempt2 failure receipt.

| Actual completed job | Worker | UTC interval | Result |
| --- | --- | --- | --- |
| Build147478762294 | runner2/agent4793 |13:07:44–13:33:11 |success |
| Native147494852020 | **runner1/agent10650** |13:33:12–13:36:30 |success |

Prebuild13:33:57.577–13:34:47.381Z completed one configuration. QEMU launched
13:34:48Z, console reached Stage1/Stage2, and examples began13:35:32Z.
The default1200s `wait_for_osctl_pool` deadline remains unchanged at the exact
tested source; no explicit timeout override is present in this test's setup.
The successful launch receipt matches **every value in the preceding failed
launch input table**, including QEMU/kernel/initrd/system/squashfs storepaths,
8192MiB,8CPUs/2sockets×4cores×1thread and direct boot. This equality is from
actual saved launch records, not inferred from source SHA. Both records omit
other QEMU arguments, so equality of the full argv is not claimed. Source,
profile, assertions and deadline were not modified to obtain the pass.

Downloaded once each, after verifying exact destinations ignored/untracked:

- `ci-performance-raw/vpsadminos-48066779620-attempt1-job147494852020.log`:
  57,677 bytes; SHA256
  `cd0535a9aa2944237354c069c37604261d18e86a8e9931dc0bd3f8847e2e3d79`.
- `ci-performance-raw/vpsadminos-48066779620-artifact16173805000.zip`:
  74,621 bytes; SHA256
  `5a9dcea7d4a7381cd8fba5b464778c999002f3a9a9ec033c06fe07076b73d2ff`,
  verified against GitHub artifact digest. Name
  `os-test-logs-48066779620-1-native`;13files extracted under the same prefix
  without `.zip`, including the syslog launch/console/shell/result logs and
  prebuild log. Archive members checked for traversal/symlinks before extraction.
- Sibling `vpsadminos-48066779620-attempt1-{run,jobs,artifacts}.json` retain
  terminal event/job/worker/source metadata; `focused-summary.json` retains the
  local extraction assertions and actual input values.

The nine previously unexecuted assertions now passed on this **focused launch
on runner1**, while the other106parents passed in the full runner2 attempt.
Full run48022479891/attempt2 remains failed; its same-worker timing observation
is unchanged. The precise early-boot cause/transience and full-concurrency
reliability remain unresolved. No additional CI/retry is proposed by default.
No fetch/build/VM/SSH/admin/poll/watch/source change, commit, migration, consumer
pin update or lifecycle action was performed in this inspection; all download
commands terminated. Only these two owned evidence notes and ignored raw outputs
were written. Lead owns acceptance; capacity available, session/team unchanged.

## December 8: approved NFS split implementation

The user's explicit “proceed” authorized the released design's two independent
protocol groups. This adds one logical commit after published9783; it does not
rewrite the prior reviewed/pinned source. Exact implementation base:
`9783ab9dafae103d6df34a2f3b02709f2df6c366`, tree
`7854ca9879b9fa23c6aeb0081f4bee571c969db5`. Final head:
`e91de4b5b9255ff2919aae2342a482e26164073b`, tree
`edb1c414fe44cd75615b708ebaa5daf7e5cf0ec6`. Feature worktree/index are clean.

Five files,169insertions/53deletions:

- `tests/suite/osctl/nfs-cancellation-common.nix`: validated nonempty,
  duplicate-free subset of3/4.0/4.1/4.2, default allfour; caller tags defaultci;
  protocol selection and normal selected/completed25-cycle receipts.
- `tests/suite/osctl/nfs-cancellation.nix`: existing template mechanism for
  fixed groups`v3-v40`(3,4.0) and`v41-v42`(4.1,4.2), unique names/IDs,
  unchanged shared stable-kernel and machine construction. Invalid groups fail.
- `tests/all-tests.nix`: two CI instances plus the original unsplit diagnostic,
  now tagged`nfs-cancellation-full` outsideci.
- `docs/os/testing.md`, Stable-kernel NFS cancellation CI: durable selectors,
  per-protocol cycle depth, resources/isolation and server-history tradeoff.
  Lead applied its main-agent writing audit; allthree wording edits included.
- `test-runner/spec/test_runner/nfs_cancellation_kernel_release_spec.rb`:
  lead-approved narrow fifth-file extension updates the existing canonical
  registration expectation for the two fixed template instances and unsplit
  non-CI tag, preserving all retired-matrix exclusions. No new test framework.

### Quick proof and actual inventory

Evidence/check inputs live under
`/tmp/2026-12-08-test-suite-performance-nfs-split/`.

| Check | Actual result / evidence |
| --- | --- |
| `python3 .../metadata.py`, managed operation`6cc80b197c664d59b603a1dc1d41e06b` |PASS,exit0,83.5s,session65864 joined; `after.json` / `metadata-summary.json` |
| `nix-instantiate --eval --strict --json --option allow-import-from-derivation false .../fixture.nix` |PASS; six invalid protocol inputs and five invalid group inputs refused; defaults and direct/JSON template dispatch preserved; `fixture.json` |
| `python3 .../source-check.py` |PASS; helper-input block and script bodies/waits/25-cycle loop/setup/cleanup byte-identical after removing protocol-loop replacement and two receipt additions; wrapper kernel/machine construction whitespace-equivalent |
| `nix develop .#test-runner --command ... coverage.rb` |PASS; actual TestEvaluator registers baseline/full66, grouped34+32; disjoint protocol-qualified union; NFSv3-only two examples exactly once; suite/context setup/cleanup retained; `coverage.log` / `example-inventory.json`. Hooks/examples/guests were not executed |
| Same shell,`selection.rb` |PASS; real TestScriptList and TagFilters select exactly bothCIgroups for`osctl/nfs-cancellation@*`, zero for old exact+ci, original full direct selector/fulltag, allthree when untagged; `selection.log` |
| Same shell, existing state/tenant specs |8examples,0failures,0.168s; `state-tenant-spec.log` |
| Same shell, existing port-reservation specs |9examples,0failures,0.067s; `ports-spec.log` |
| Same shell, existing NFS kernel-release spec,`NIX_PATH=nixpkgs=$TEST_RUNNER_NIXPKGS_PATH` |27examples,0failures,6.22s; `nfs-spec.log` |
| `git diff --check` / required commit hooks |PASS; final`commit-final.log`: Nixfmt,RuboCop,KernelEntryCorrectness and all message hooks pass without warnings |

Exact check arguments (cwd the OS feature worktree above; stdout paths are in
the evidence directory named above). Ruby commands ran inside
`nix develop .#test-runner --command bash -euo pipefail -c '…'`:

```sh
python3 /tmp/2026-12-08-test-suite-performance-nfs-split/metadata.py
nix-instantiate --eval --strict --json --option allow-import-from-derivation false /tmp/2026-12-08-test-suite-performance-nfs-split/fixture.nix
python3 /tmp/2026-12-08-test-suite-performance-nfs-split/source-check.py
bundle exec ruby -Itest-runner/lib -Iosvm/lib -Ilibosctl/lib /tmp/2026-12-08-test-suite-performance-nfs-split/coverage.rb
bundle exec ruby -Itest-runner/lib -Iosvm/lib -Ilibosctl/lib /tmp/2026-12-08-test-suite-performance-nfs-split/selection.rb
bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/test_state_spec.rb test-runner/spec/test_runner/nfs_cancellation_tenant_probe_spec.rb
bundle exec rspec -I osvm/spec osvm/spec/osvm/port_reservation_spec.rb
export NIX_PATH="nixpkgs=$TEST_RUNNER_NIXPKGS_PATH"
bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/nfs_cancellation_kernel_release_spec.rb
```

Formatting used`nix develop --command nixfmt` on the three owned Nix paths.
Commit command:`nix develop --command git commit -F /tmp/2026-12-08-test-suite-performance-nfs-split/message`;
the final message-only amendment used the same command with`--amend`.
Both were wrapped in`bash -euo pipefail` and piped through`tee` to retain the
actual hook output and exit status; no hook bypass.

The metadata command used the existing evaluator's`testsMetaAll` mode with
`tests/test-configs/ci.nix`,IFD disabled and no realization/VM execution. It reused
the accepted9783 guest-retirement`after.json` baseline, SHA256
`445e15466a8370e5348c9b10b087a80554ecb9368b46bae0d9d0750f33950d40`;
no duplicate baseline evaluation. Actual discovery173→175; ordinary
CI107parents/299scripts→108parents/300scripts. Only the unsplitci→fulltag change
and two template parents differ; allother172metadata records are identical.
Each group has1VM,8192MiB RAM/shared memory,4CPUs,rank50 and`testScriptJobs=1`.

After the authoritative metadata terminal, duplicate validation was changed from
`pkgs.lib.unique` to the equivalent pure-builtins count of selected supported
protocols. This preserves existing minimal callers and their mocks without a
new library dependency. It changes no valid-profile output; the final Nix
fixture and existing NFSspec pass cover it. Lead accepted that narrow
equivalence boundary for reuse of6cc's valid-profile metadata; no second full
metadata evaluation. The five-file diff includes no other framework/runtime,
workflow,resource,prebuild,timeout,helper,dependency or test-script source change.

Real state-directory identities differ (`...v3-v40-94c19053` versus
`...v41-v42-9bcd19c3`). Actual machine socket hashing gives distinct
`bf4231a06a9aec72` / `9995599198b18fa9`. The existing executor reserves four
multicast ports under`test:<parent path>` before forking; its actual scoped
allocator gives disjoint four-port sets for these IDs, and existing independent
process/lock tests pass. No host network/VM was started by these checks.
Guest server/client/iptables/trace/file names remain local to each separate VM.
Runtime isolation and cleanup still require the future integration run.

All66protocol-qualified examples and100total forced-stop cycles remain:
34examples/50cycles in3+4.0 and32examples/50cycles in4.1+4.2. The actual
25iteration loop, readiness/ABI/kernel checks, helpers, waits, deadlines and
cleanup bodies are retained. The change removes the original **single
four-protocol VM lifetime from CI**; separate two-protocol histories are an
explicit coverage-context tradeoff. The unsplit diagnostic preserves that
history via`./test-runner.sh test --prebuild -- 'osctl/nfs-cancellation'`.
CI/localtagci uses quoted`'osctl/nfs-cancellation@*'`; old exact workflow pattern
withci selectsnothing. An untagged all-tests invocation includes allthree.
The existing whitelisted example filter is unchanged and remains diagnostic.

Initial generic`nix develop` Ruby registration failed because that shell lacks
pry; using documented`.#test-runner` resolved it without source changes.
The first successful commit had only message-width warnings; amending this
unpublished new commit's message under normal hooks removed them. No WIP/fixup
or separate repair commit remains. No kernel/image build or long test launched.

### Review, history and next boundary

Complete delivery series on frozenbase
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`:

1. `078164c443cb7014b76c84b6ac663f86c2a7aef0` shared cost scheduler.
2. `b6e54a564aab2817d5d796e6947dd6cd56764cce` costs/kernel dedup.
3. `d1ef52fbace36e9f31b418ed0767f57fed6a5c95` user-retired host transition.
4. `9783ab9dafae103d6df34a2f3b02709f2df6c366` user-retired guest transition.
5. `e91de4b5b9255ff2919aae2342a482e26164073b` independent NFS groups.

Rejected95d63c9 remains only on its descriptive local backupref, outside delivery.
No superseded implementation, migration, repeated pin stream or dependency
update was added. Consumer72d2/pind1 stays unchanged: this is OS suite selection
and fixture composition, with no exported runtime/framework/package interface
change. Lead noted staging's later28f31fdb containerStable lock refresh; this
package deliberately retains the frozen9783 inputs, without rebase/pin refresh.
Lead owns freshness assessment before publication/integration.

Documentation routing: durable developer-facing selector/coverage contracts
belong to`docs/os/testing.md`; temporary commands/results/CI and decision
provenance stay here. No broad README, product runtime or upgrade-policy update
is needed. No push, reviewer invocation, VM/fullCI, SSH/admin, deployment,
integration or lifecycle action occurred. Prior9783 failure/focused-pass evidence
remains attributed to its original source; it does not qualify grouped execution.

Lead accepts this committed package and invokes affected independent final
review before publishing/one full measured CI. That run must establish both
groups' assertions/cycles/isolation/cleanup, actual admission/overlap, preparation
and total native time against the prior full run on the actual same worker.
Extra setup/contention or imbalance may offset overlap; no halving or guaranteed
minutes are claimed. No further check/research campaign is part of this package.
Capacity available; ownership retained for review findings, session/team open.

## December 8: bounded diagnosis of the NFS-split full-run failure

Run[48104112585](https://github.com/vpsfreecz/vpsadminos/actions/runs/48104112585),
attempt1, native job147629838675 on runner3/agent10916, is **failed** at exact
source`e91de4b5b9255ff2919aae2342a482e26164073b` / tree
`edb1c414fe44cd75615b708ebaa5daf7e5cf0ec6` (console Source/Tree).
Native16:45:23–19:37:22Z; wholeci/tagci/empty pattern/prebuild enabled,
stop-on-failure=false. All108parents/300scripts were attempted,107parents passed;
the only final unexpected failure is`dist-config/netif-bridge`/default.
The scripted driver retry is not this final unexpected failure. No early stop
or runner5 involvement is inferred; this actual job usedrunner3.

Implementer3 owns the single collection and timing/coverage/baseline assembly.
This diagnosis reused its ignored/untracked local files only:
`ci-performance-raw/vpsadminos-48104112585-attempt1-job147629838675.log` and
artifact16205773340, name`os-test-logs-48104112585-1-native`, ZIP
`ci-performance-raw/vpsadminos-48104112585-artifact16205773340.zip` (2,527,732bytes;
SHA256`934a273fde3c4607ce9dd9ebcdecd89cd61986d8fd6039f2a213ad8a32c1a421`,
owner3 verified against GitHub), with826extracted files under its suffixless
directory. Failure subtree`os-test-dist-config__netif-bridge-5148d1a9/` contains
the runner trace, shell transcript, failure diagnostics and launch record.
No duplicate download or historical timing collection was performed.

Input provenance limit from owner3's shared receipt: both NFS guests report
build-info revisione91 with`revisionDirty:true`, while the console prints the
exact committed HEAD/tree above. Evaluated configuration JSON is absent from
the artifact. Thus the reported checkout revision and actual saved launch paths
are established, but the committed tree alone cannot prove byte equality of
every evaluated input. The dirty flag's cause was not investigated and is not
attributed to this failure.

### Proven failure and precise evidence limit

Parent admission18:30:42.598Z; script exception18:35:10Z after268.0s; parent
teardown ends18:36:00.342Z after317.74s. The exception is
`OsVm::TimeoutError` for
`osctl ct exec testct-042c networkctl --json=short status eth0`, output
`error: SIGTERM`. This is the first status query inside the DHCP renewal loop,
not an early-boot failure or a failed lease-timestamp assertion.

The preceding static/no-DHCP bridge assertions succeeded. DHCP guest readiness,
active networkd, static addresses, absence of static Gateway=, DHCP default route
and ping also succeeded. Relevant shell/guest records (UTC):

| Observation | Result |
| --- | --- |
| Initial DHCPACK18:33:35.043 |server grants192.168.1.200 |
| Pre-renewal`networkctl status`18:34:48–55 |success7.04s; LeaseTimestampUSec15818737 |
| `networkctl renew`18:34:55–18:35:03 |success8.09s |
| Renewal DHCPACK18:35:03.259 |server acknowledges same client/address |
| First post-renewal`networkctl status`18:35:03–10 |terminated7.09s; outer timeout status124,`replies_consumed` |

The fixture explicitly gives each post-renewal query`timeout: 10` inside its
60-second renewal polling loop. The existing driver subtracts20%protocol reserve
and10%kill reserve at that budget, leaving approximately7seconds for the guest
command. Its trace shows the outer timeout's124reply consumed; it is not an
unknown stream state. This aborts the script before parsing a new lease record,
before comparing timestamps, and before later same-networkd-PID and live
reconfiguration assertions. Successful DHCPACKs show renewal activity, not that
all expected lease/gateway properties or post-renewal command correctness passed.

Neighboring simple`osctl ct exec` queries take5.66–12.02s, including a9.5sPID
query; this establishes little timing margin, **not the cause of slowdown**.
The saved VM snapshot reports load1.45/1.02/0.45 and about5033MiB available.
Its bounded blocked-task section contains no captured blocked task identifying
the killed command. The guest networking journal snapshot reports a bad-file-
descriptor opening its journal and no entries. No live stack of the timed-out
networkctl/process chain, host contention interval or conclusive systemd failure
is retained. Thus an actual command hang and load-dependent slowness cannot be
distinguished. Do not label it harmless fixture flakiness or a gateway product
regression, and do not increase timeouts/retry to obtain green evidence.

Exact source anchors:
[renewal query/deadline](https://github.com/vpsfreecz/vpsadminos/blob/e91de4b5b9255ff2919aae2342a482e26164073b/tests/suite/dist-config/netif-bridge.nix#L117),
[guest/protocol timeout split](https://github.com/vpsfreecz/vpsadminos/blob/e91de4b5b9255ff2919aae2342a482e26164073b/osvm/lib/osvm/shell.rb#L349).
The bridge fixture, networkd backend and osvm/test-runner runtime source have
no diff9783→e91. Earlier full run48022479891/attempt2 at9783 passed this parent
in200.73s and its first post-renewal query in2.87s. Both actual launch records
use the same QEMU
`/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4/bin/qemu-kvm`,
kernel`/nix/store/88hv7hil5bf7gcpw6q4h1mywxwwhpdqz-linux-6.12.121/bzImage`,
initrd`/nix/store/apx3v36xin5rzqgq1yiriv5f5vwr9ddv-initrd/initrd` and
8192MiB/4CPU/4core/1socket direct topology. System/squashfs paths differ:
9783`fyr7m5lj2r07qkvr5bc673z4y96dhigz…` / `3mjwvb05vjkdaax7j3kg5aykhqz34qr2…`
versus e91`4kqfv2dmcpkjmhq0ar8c0ndx4pvmzvl9…` / `c2l7j9h3fq4hx12xc2k05wx9di54c9nq…`.
Worker/concurrent selection also differ; unchanged source does not prove that
the new two-NFS overlap had no indirect pressure effect, or that it caused one.

### NFS-specific result, without an overall success claim

Both split parents pass their complete34/32example sets and emit allfour
`protocol=… completed_cycles=25` receipts. The NFSv3-only two examples pass.
Actual separate state directories retain the expected94c19053/9bcd19c3suffixes;
launch records show distinct QEMU PIDs3107774/3107850, both launched17:34:12Z
with8192MiB/4CPUs each. Poweroff commands exit0 (19.32s/12.89s), final QEMU
exit0 and destroy occur19:03:21Z/19:00:12Z respectively. No NFS assertion,
kernel-health, trace-cleanup or shared-state error is reported. The pair truly
overlapped and completed100cycles; overall qualification still failed elsewhere.
Bridge failure finished18:36Z, long before19:37:07Zsuite end, so no direct
early-stop/tail saving is inferred. Owner3 owns actual net timings and the
same-worker baseline; these NFS pass/overlap facts alone prove no speedup.

### Smallest next decision, no check launched

There is no supported narrow source correction from the saved evidence.
Architect confirmed no already-known mechanism/fix. Keep exacte91 clean;
no timeout/resource/assertion weakening, speculative network redesign or
automatic rerun/repartition/revert is justified by this diagnosis alone.
If the lead chooses one additional faithful focused check, use the existing
native interface at exacte91 with ci/tagci/prebuild=true/stop-on-failure=false,
pattern`dist-config/netif-bridge`, all original assertions and the10sprobe/60s
renewal deadline. The current command is
`./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir "$TEST_RUNNER_STATE_DIR" -f --jobs auto -t ci --prebuild -- 'dist-config/netif-bridge'`.
Prefer the actual failing worker3 if naturally available, without runner changes.
Prior parent duration3:21/thisfailure5:18 suggests a several-minute parent;
preparation/cache availability is unknown and normal build dependencies can add
cost. Stop unexpected local kernel builds. A focused pass would execute the
missing renewal/reconfiguration assertions for that launch; it would neither
explain this killed query nor establish full-concurrency reliability. A repeat
failure may narrow the same saved interface evidence. No check is launched or
required by default; lead/architect decide the timing-margin/product boundary
and the split's net outcome using owner3's terminal phase comparison first.

Only this evidence appendix was written. No source edit/commit, CI/test/build,
Nix evaluation, SSH/profiling/runner action, consumer/pin change, migration,
publication/integration/deployment or lifecycle action occurred. Prior receipts
remain intact. Worktree/index remain clean at e91/treeedb1; full five-commit
history and consumer72d2/pind1 remain as above. Capacity available.

## December 8: delivery selection after the NFS experiment

Architect/lead rejected the NFS split for delivery under the experiment's
accepted stop rule: the measured run did not establish the requested native/NFS
envelope improvement. This is **not** a claim that splitting caused a regression
or the unresolved bridge failure. Preserve that experiment and its evidence.

Verified clean current experiment checkout at
`e91de4b5b9255ff2919aae2342a482e26164073b`, tree
`edb1c414fe44cd75615b708ebaa5daf7e5cf0ec6`. Created only two previously absent
local branch refs, without checkout/switch, force or source/index mutation:

| Local ref | Exact head | Exact tree | Commits afterf2b3base |
| --- | --- | --- | ---: |
| `2026-12-08-test-suite-performance-nfs-split-experiment` |`e91de4b5b9255ff2919aae2342a482e26164073b` |`edb1c414fe44cd75615b708ebaa5daf7e5cf0ec6` |5 |
| `2026-12-07-test-suite-performance-delivery` |`9783ab9dafae103d6df34a2f3b02709f2df6c366` |`7854ca9879b9fa23c6aeb0081f4bee571c969db5` |4 |

Commands were ordinary`git branch <name> <exact-SHA>` after clean/head/ref
checks, then`rev-parse`, `rev-list --count` and clean verification. Existing refs
were required absent or equal; neither existed, so no ref was overwritten.
Current checked-out branch remains`2026-12-07-test-suite-performance` at e91;
its local origin-tracking ref also equalse91. No new remote read/fetch/push was
needed or performed. This is retained origin-tracking equality, not a fresh
remote lookup. Published feature history and portal registration are unchanged.
Rejected-routing backup95d63c9 remains untouched.

Selected delivery contains exactly the prior four accepted commits:
078164c4 scheduler, b6e54a56 costs/kernel dedup, d1ef52fb host retirement,
9783ab9d guest retirement, on exactbasef2b3b982. NFS splite91 remains only the
fifth experiment commit and is excluded from that local delivery ref.
No reverse-patch/new content commit, history rewrite, migration or pin stream.
Consumer72d2/pind1 remains unchanged. Prior9783 checks/reviews retain their
original applicability; its full run48022479891/attempt2 is still failed and its
focused syslog run48066779620 passes all9assertions only for that launch.
Selecting an identical existing source needs no new metadata/review/CI and does
not turn the failed full run green. The e91 bridge failure/cause remains
unresolved; its66/100NFS pass and phase evidence remain historical experiment
results. No test/build/CI/SSH/admin/deploy/integration/lifecycle action occurred.
Capacity available; session/team unchanged and open.


## CPU-view local RAM candidate implementation and runtime preparation

Implemented the released one-file brief on new successor branch
`2026-12-08-test-suite-performance-memory-nfs` from exact delivery
`9783ab9dafae103d6df34a2f3b02709f2df6c366` /
`7854ca9879b9fa23c6aeb0081f4bee571c969db5`.
Final CPU commit `fae5143d9f842e938c10dd92f0d3d88afc6a4d3e`, tree
`93cb17e5f68fdc9cf3ef8bb3a253d0dce51ef2d9`:
`tests/kernel: size CPU-view guests locally`. Only
`tests/suite/kernel/cpu-view/cgroups-v2.nix` changes,5insertions/1deletion:
local `boot.qemu.memory = 4096` through each existing machine's extraConfig.
Both kernel roles,8CPUs each, topology/128possibleCPU option, all165examples,
script, deadlines, cleanup, global/shared defaults and107/299CI scope remain.
4096MiB remains a candidate for runtime validation, not a proven minimum.

Ordinary `git switch -c` created the previously absent successor and switched
correctly, then post-checkout Overcommit refused an unrecorded signature. No
source edit ran in that failed command. Verified actual clean9783 checkout and
trusted hook config equality with e91, then recovered via documented
`nix develop --command overcommit --sign`; no hook bypass or repeat branch
creation. Preserved published featuree91, explicit NFS experimente91, old
local delivery9783 and rejected95backup refs unchanged. No fetch/rebase/pin
refresh or portal registration change. The worktree/index were clean at CPU
commit delivery; the index window was then explicitly released to implementer2
for disjoint NFS work. No subsequent CPU source/index action is assigned here.

### Actual quick verification

Evidence directory:`/tmp/2026-12-08-test-suite-performance-cpu-memory/`.
One registered evaluation, operation`6cc80b197c664d59b603a1dc1d41e06c`,
**PASS exit0/84.1s**, session45231/allownedwork joined. Exact command
`python3 /tmp/2026-12-08-test-suite-performance-cpu-memory/check.py`, cwd OS
feature worktree. It invokes
`nix-instantiate --eval --strict --json --option allow-import-from-derivation false /tmp/2026-12-08-test-suite-performance-cpu-memory/metadata.nix`
once to obtain actual full-suite metadata and target evaluated configuration.
No baseline re-evaluation: reused accepted9783 guest-retirement after.json,
SHA256`445e15466a8370e5348c9b10b087a80554ecb9368b46bae0d9d0750f33950d40`.
The script/one-file identity bound that receipt to the frozen candidate inputs;
commit changes no checked source content. Outputs:`evaluated.json`,
`after.json`, `target.json`, `summary.json`.

Actual173discovered/107CIparents/299scripts; allother172metadata records are
identical. Target retains2machines/16CPUs, one script, same rank and
`testScriptJobs=6`; RAM/shm16384→8192MiB, maximum guest8192→4096MiB.
Actual stable/cgv2 configs each4096MiB/8CPU/2sockets×4cores×1thread;
selected kernels6.12.121/6.18.49, initrds, kernel parameters and stable128possible
CPU extra option match the prior selected configuration. Changed guest system/
image derivations are expected; identical images are not claimed.

`python3 .../source-check.py` PASS: reversing only the two local RAM overrides
returns the exact baseline wrapper bytes; no other script/helper/CPU/kernel/
common/global input changes. `nix-instantiate --parse` and `git diff --check`
PASS. Formatting:`nix develop --command nixfmt tests/suite/kernel/cpu-view/cgroups-v2.nix`.
Actual evaluated Ruby script registration under
`nix develop .#test-runner --command bash -euo pipefail -c 'bundle exec ruby -Itest-runner/lib -Iosvm/lib -Ilibosctl/lib /tmp/2026-12-08-test-suite-performance-cpu-memory/coverage.rb > /tmp/2026-12-08-test-suite-performance-cpu-memory/coverage.log'`
PASS: exactly165full example names equal retained9783 passing CPU-view receipt,
suite setup/cleanup retained. This registers through the actual evaluator; it
executes no guest, hooks or example bodies. Same check proves the existing real
brace-glob/tagci matcher selects only CPUv2 and original unsplit NFS when that
optional combined pattern is used. Inventory:`example-inventory.json`.

Normal commit command:
`nix develop --command bash -euo pipefail -c 'git commit -F /tmp/2026-12-08-test-suite-performance-cpu-memory/message 2>&1 | tee /tmp/2026-12-08-test-suite-performance-cpu-memory/commit.log'`.
Required Nixfmt/KernelEntryCorrectness and all message hooks PASS without
warnings; RuboCop has no applicable Ruby file. No extra unit framework or
implementation-mirroring test was added. Lead accepted the source/quick/commit
milestone and assigned affected independent review; runtime remains unproven.

### Prepared faithful local runtime, not launched

Read-only feasibility snapshot used existing `/dev/kvm` permissions, proc data,
actual selected kernel paths and existing ResourcePool detectors only:
uid1000 has KVM read/write;64online/affinityCPUs;96537MiB assigned RAM /
61450MiB available;48268MiB shm /33980MiB available. Both exact selected
kernel bzImages already exist locally. `local-feasibility.json` and
`resource-detector.json` retain these observations. No device activation,
VM/profiling/SSH/API/store query/realization/build was performed. These facts
make a local run feasible at the snapshot, not reserved capacity or a guarantee
that every closure is cached/rooted. Recheck normal runner eligibility at launch.

Smallest existing CPU-only invocation, **prepared only**, after final review
and lead authorization on the frozen exact head:

```sh
./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir /home/aither/workspace/ai/vpsfree.cz/work/2026-12-07-test-suite-performance/ci-performance-raw/local-cpu-view-fae5143-attempt1 -f --jobs auto -t ci --prebuild -- 'kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2'
```

Lead prefers one combined local batch after independently reviewed NFS work
is ready. Same command takes quoted pattern
`'{kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2,osctl/nfs-cancellation}'`
with a fresh owned state path named for that **final exact head**, not the CPU
intermediate. Existing matcher proof selects exactly those two parents; no
native-only workflow/source override or new runner control is needed. CPU-only
requests8GiB/16CPU; combined requests3VMs/16GiB/20CPU and16GiBshmbudget. The
ordinary ResourcePool/reserves decide whether they fit. This is not a request
to start either command, nor a dependency delaying CPU review.

Before launch verify state path ignored/untracked and absent/owned, run the
existing monitored command once, and retain standard `test.log`, prebuild
selection/build log, evaluated per-parent config and all machine/runner logs.
Existing prebuild holds invocation-owned derivation and manifest GC roots
through runtime/cleanup, then removes them. No roots are created by this
preparation-only package. If outputs are needed for later repeat/copy/recovery,
the launch owner must protect each actual output with a named session GC root,
verify roots and record its release condition under storage policy; printed
kernel paths alone do not provide that protection.

Unchanged kernels may reuse local/cache outputs, but reduced RAM and changed
source can require fresh system/image/other closure realization. Do not equate
cached kernels with zero preparation or identical closures. CPU runtime history
is14:05–22:31 plus unknown preparation; combined originalNFS adds its about
89minute observed workload with possible overlap, not an additive guaranteed
bound. Stop unexpected local kernel compilation and diagnose substitution.
The existing manual CI pattern is also supported but runs an upstream build
(~25minutes recently), and publishing can trigger an ordinary full suite;
local focused execution avoids those automatic costs. No push/CI launch here.

Require both VM boots/tank/container setup, all165CPUassertions, clean teardown
and no observed OOM/kernel failure. A pass validates the chosen launch only,
not a universal RAM floor/full-concurrency reliability or a quantified speedup.
On failure restore the original local RAM sizes rather than weaken assertions
or tune global ZFS. Lead owns all actual launch/observation/publication choices.

Full successor history on f2b3 is078164c4,b6e54a56,d1ef52fb,9783ab9d,
fae5143d9: prior four delivery commits plus one coherent CPU RAM commit.
Rejected NFS splite91 and routing95 stay on their preserved refs outside this
series. No superseded pin stream, migration, consumer72d2/providerd1 update,
runtime/framework/schema/default change, integration/deployment/lifecycle or
long VM/CI action. No broad product documentation addition is useful for a
local fixture sizing candidate; its rationale/result limits belong here and
in the owning design brief. Capacity available, CPU findings ownership retained.


## Combined local validation: prepared exact invocation, not launched

Owner1 owns preparation/result assembly and CPU failure triage; owner2 owns NFS
failure triage. Lead owns the sole monitored launch after affected final review.
Both intended commits are now at clean final source
`406b75524817c6205faa66a72aeddd448cb8e3d3`, tree
`678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`, successor branch
`2026-12-08-test-suite-performance-memory-nfs`. Owner2's two-file NFS commit
follows CPUfae5143; NFS59quick examples/hooks passed, CPU metadata/165registration
and review passed. NFS review remains the launch gate. No source/index/ref or
owner2 evidence/reviewer report was changed by this preparation package.

Exact monitored source argv, cwd and immutable input boundary:

```text
argv: ["bash", "/tmp/2026-12-08-test-suite-performance-combined-406b75524817/run.sh"]
cwd: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos
revision: 406b75524817c6205faa66a72aeddd448cb8e3d3
tree: 678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5
wrapper SHA256: 55717c5ad6a43f3dfc4b575dfbcfc6572885773c05e0080956804b46b36b89ec
```

The small standard logging/identity/status wrapper (`bash -n` PASS) contains one
runner invocation, never a build/test retry:

```sh
./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir result/os-test-406b75524817-attempt1 --fresh --no-stop-on-failure --jobs auto -t ci --prebuild -- '{kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2,osctl/nfs-cancellation}'
```

`-f` is exactly `--fresh`: reset only this invocation's managed test disks;
it is not failfast. The explicit `--no-stop-on-failure` keeps the default false
and preserves both-parent attempted accounting after an unexpected test failure.
The ordinary executor records expected-failure/attempt semantics, releases each
parent's resources, performs independent guest cleanup and reports aggregate
unexpected results after runtime. Both selected parents have normal one-attempt
semantics; the wrapper adds none. Infrastructure failure can still prevent
execution and must be reported incomplete rather than manufactured as a result.
Normal destructive=true stops/kills/finalizes guests and deletes their managed
disks, while standard logs/config/failure diagnostics remain. This is authorized
test teardown, not session/service/lifecycle cleanup. No guest timeout, resource
limit, assertion, cycle or scheduling default is changed.

Exactly two full scripts/parents are selected by the already-proven real matcher:
CPU165examples/both4096MiB8CPU guests; original NFS66examples/one8192MiB4CPU VM,
four protocols/25cycles each. NFS additionally requires exactly four distinct
`NFS cycle mount reader guard matched protocol=X init_pid=N` receipts for
3/4.0/4.1/4.2, all four original25-cycle examples completed, no example filter,
and successful cleanup/kernel-health checks. Runtime helper/PID/read-pair
validation remains owner2's contract; no unit-only substitute is selected.
Total admission demand3VMs/16GiB RAM+shm/20CPUs; normal auto ResourcePool decides
eligibility at launch. Reused KVM/kernel/capacity observations are snapshots,
not reservations, all-closure cache guarantees or repeated measurements.

Verified before preparation, and rechecked by the wrapper immediately before
any run write: exact clean head/tree; relative state and absolute log/receipt
paths all absent, Git-ignored and untracked; no overwrite. Runtime state:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos/result/os-test-406b75524817-attempt1`.
The CLI intentionally receives its relative path: existing executor Unix sockets
then have at most71bytes (example `result/os-test-406b75524817-attempt1/socks/<16hex>-shell5.sock`),
where the long absolute workspace path exceeds sockaddr limits. No socket/source
workaround, symlink service or new runtime framework is introduced.

Standard console and identity/status receipt:

- `ci-performance-raw/local-cpu-nfs-406b75524817-attempt1.log`;
- `ci-performance-raw/local-cpu-nfs-406b75524817-attempt1.receipt.txt`.

The state directory itself is created atomically at launch only after absence
checks. The console tee also retains `state/test.log`; pipeline statuses preserve
both runner and logging failure. Start/end UTC, complete head/tree/profile and
exit statuses are recorded without environment/credential dumping. Nonempty
VPSADMINOS_CONFIG or NFS example-filter overrides refuse before execution.
No runtime state/log/receipt has been created now. `/tmp/.../preparation.txt`
contains the frozen command receipt; script alone is prepared, not executed.

Root protection uses the existing launcher/runner: `result/test-runner` is its
normal output link; prebuild creates invocation-owned derivation/manifest roots
under the standard user runtime root registry and retains referenced closures
through all selected runtime and cleanup scopes, then releases them normally.
No extra root or realization is created here. At launch the watcher should retain
standard prebuild selection/build log and evaluated config receipts; any output
needed later for copying/repeat/recovery must first receive an explicitly named,
verified registered root with owner/release condition. Existing printed kernel
paths alone do not prove protection. Retain raw logs for result/failure analysis;
owned guest disk cleanup is normal, no store/shared-resource cleanup authorized.

Expected workload NFS63–89minutes and CPU14–23minutes with possible overlap,
plus unknown preparation/cache/other closure work. No upstream CI build,
publication or automatic full suite. At15minutes of preparation report current
phase/progress/build facts and reassess cost; this is an escalation checkpoint,
not a quiet-build timeout or automatic kill. Escalate unexpected heavy builds,
root/provenance failure or missing selected coverage. Stop unexpected local
kernel compilation by gracefully interrupting only the known owned command
process/PTY, then join it and preserve logs; never kill unrelated processes or
repeat/tune the command automatically. A prebuild failure may mean neither
parent ran and cannot count as runtime qualification.

Prepared handoff is complete pending lead's review/release. No test/Nix build,
VM, CI/SSH/admin/profiling/metrics call, source/index/ref change or duplicate
metadata/feasibility campaign occurred. Result ownership remains with this
package after the lead's single launch; no independent next package is queued.


### Combined wrapper preflight repair before first test execution

Operation`6cc80b197c664d59b603a1dc1d41e06d` exited128 before any run mutation:
quiet`git check-ignore` accepts one pathname, while the initial wrapper passed
both log and receipt. The wrapper was wrong; no test assertion failed. Its
firstmkdir, receipt write and runner call occur after that check. Reconciled
exact406b/tree678 clean source and confirmed state, console and receipt all
absent/non-symlinks, so no runner/Nix/prebuild/VM/root activity was reached.

Repaired only that line into two single-path quiet checks; the complete
runtime/mutation tail is byte-identical. Corrected wrapperSHA256 is
`f42d2254b4272b9081786bac842c956a63efb262b367b54cd20a8db9143c646f`.
Same exact argv/cwd/profile/selection and unusedattempt1paths as above. Executed
the **actual full corrected preflight prefix** under`bash -euo pipefail`, exit0,
then deliberately stopped before its firstmkdir/runner invocation. `bash -n`
also passes; allthree runtime destinations remain absent afterward. Evidence:
`/tmp/2026-12-08-test-suite-performance-combined-406b75524817/preflight.log`
and`preflight-repair.json`. No source/index/ref/build/eval/test/VM/CI/SSH/admin
or lifecycle action, no automatic retry. Lead may register one fresh operation
for the corrected wrapper; prior operation is a preparation failure only.


## Completed local CPU-view and original NFS validation (406b755)

Operation`6cc80b197c664d59b603a1dc1d41e06e` completed **PASS0**, log exit0,
PTYsession35651/allownedwork joined. Exact reviewed source
`406b75524817c6205faa66a72aeddd448cb8e3d3`, tree
`678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`; final read-only status confirms
clean head/tree. No new run, collection, eval/build/test, API/SSH/profiling,
source/index/ref or cleanup/lifecycle action was performed in result assembly.

Actual retained selection contains exactly2parents/2scripts; both have
`expected_success`. Full successful example names match the retained baseline
inventories: CPU165unique plus NFS66unique =231, no skipped/partial substitute.
CPU boots both guests at **4096MiB/8CPU**: unstable6.18.49 for quota/cpuset and
stable6.12.121 for nativeamd64/IA32affinity; stable128possibleCPU option retained.
Actual launch records and initial evaluated config read agree. Both reach
Stage1/Stage2, active tank and container setup; all165assertions and cleanup pass.
No observed OOM/oom-kill/Killed-process/BUG/Oops/panic/KASAN fatal marker in the
three guest consoles. This validates this launch, not a universal RAM floor or
full-concurrency reliability; peak memory/ARC consumption was not measured.

NFS retains the original **single8192MiB/4CPU VM and four-protocol history**,
with66examples(18v3 +16each4.0/4.1/4.2), including bothv3specials. Allfour
25-cycle stress examples pass (100cycles total). Exactlyfour successful
reader-equivalence guards occur with protocol/PID4.1/17239,3/49499,
4.2/80581,4.0/111695. Shell records contain100hostmount reads using100unique
fresh initPIDs, allstatus0, each followed by cancellation controls using that
samePID. No example filter was enabled. Original final unmount/trace disable/
trace removal and guest shutdown complete; allthreeQEMU processes exit0,
kill records sayNONE, and destroy records are present.

### Actual paired reader cost and phase boundaries

Each row is the new host reader immediately paired with the original attached
reader in **this same guarded cycle**, with full parsed record equality and
bothstatus0. Values are existing shell-log elapsed seconds, rounded there to
hundredths; they are not whole-test/profile estimates.

| Protocol | New`cat /proc/<initPID>/mounts` | Original attached`cat /proc/mounts` |
| --- | ---: | ---: |
|4.1 |0.06 |3.07 |
|3 |0.05 |2.78 |
|4.2 |0.05 |2.54 |
|4.0 |0.05 |2.54 |
|Total |**0.21** |**10.93** |

Targeted read work is materially lower in these pairs:10.72s/98.1%less elapsed,
about52times lower. All100newhostreads total6.18s (median0.06,min0.03,max0.66);
remaining96reads total5.97s. The four retained original guards add10.93s, so
captured mount-read+guard work totals17.11s, excluding PID queries, mounts,
control checks, writes, deliberate sleeps and other workload. No extrapolated
whole-test saving or cross-worker speedup is inferred. NFSstress examples took
879.31/789.92/794.16/788.32s for4.1/3/4.2/4.0 respectively; these are not new
reader-only costs.

| Authority / phase | Actual result |
| --- | --- |
|Wrapperreceipt UTCstart→end |2026-12-08 21:46:43→23:33:10 =**106:27** |
|First runtime message |21:49:59UTC |
|Native suite |**6190.53s(103:10.53)** |
|CPUparent |1269.71s(21:09.71) |
|NFSparent |6190.52s(103:10.52),lastfinisher |
|Pre-runtime combined remainder |about196.47s(3:16.47),includes launcher/discovery/prebuild |

Prebuild selection/build records prove one slice/two configurations and normal
instantiate/realize/manifest validation. Its stage markers have no timestamps,
so isolated prebuild time is **unknown**; do not reconstruct fractions from file
mtime or the absence of an escalation. Monitor`elapsedMillis=9870000` conflicts
with commandreceipt/runtime times and is not used for performance. No controlled
local-before run exists; neither106:27nor parent durations establish whole-CI
speedup. Actual runtime pool52GiB RAM/25.2GiBshm/96CPUs uses unchanged defaults
(includingCPUovercommit); smaller CPUparent reserved8GiB/16CPU, NFS8GiB/4CPU.

### Teardown, provenance and retention

Narrow checks of the exact recorded identities found QEMUPIDs1244760/1244761/
1399146, virtiofsPIDs1244658/1244659/1398911 and runner1208910 absent. No socket,
managed`.img` file or host mount entry referencing this exact state remains.
These checks plus normal exit/destroy receipts establish no surviving recorded
owned VM/process/mount; they are not a host-wide process/storage audit.

Wrapper preflight bound a clean exacthead/tree; saved guests report revisione406b
with`revisionDirty:true`. The cause of that flag was not investigated. Both
runtimeconfig symlinks resolved at initial inspection and actual parsed values
were recorded in the tool receipt; targets disappeared before later regular-copy
retention, after prebuild's normal roots were released. **Full retained evaluated
runtime configs are therefore unavailable.** No restore/eval/build/root mutation
was attempted. Preserve symlink provenance, actual launch/input records and
initial extracted facts; the CPUquicktarget.json has its own earlier scope and
is not mislabeled a retained runtimeconfig.

Raw evidence remains in OS`result/os-test-406b75524817-attempt1/` (standard
parent/guest logs, results, originalconfig symlinks, prebuildselection/buildlog)
and session`ci-performance-raw/local-cpu-nfs-406b75524817-attempt1.{log,receipt.txt,summary.json}`.
The ignored/untracked summarySHA256 is
`ad56bdc416a5244b41d90450de7194437d87239047588d6cac05aa9a627db0c6`.
No duplicate artifact collection. Current consumer is candidate acceptance and
the changed-head full-CI comparison; release condition is lead completion of
that acceptance/remaining proof and no unresolved failure need. No cleanup here.
Invocation roots`/run/user/1000/os-test-runner-prebuilds-1000/1208910-b4c089e22d89dbe0.root`
and`1208910-a0cdaf09a8940981.root` are absent after normal scope release.
`result/test-runner` still points to`/nix/store/g7sa6gxwynvk70c031jvrwv7kza70km9-test-runner`;
this normal launcher link protects that package, not all former config outputs.
No future reuse of unrooted outputs is assumed or assigned.

Focused candidate behavior and targeted read reduction pass within those limits.
Earlier9783/e91full failures remain unchanged; this is not full-suite green.
Lead/architect accepted406successor and own publication/one necessary full-CI
measurement. No source fix, extra run or investigation follows automatically.
Result packet complete; capacity available, CPU findings ownership retained.


## Completed Livepatch failure diagnosis — run 48188755809, attempt 1

Read-only terminal-run collection and bounded diagnosis; no reproduction or
source change. Workflow418457006 (`.github/workflows/livepatch-qualification.yml`)
ran exact `406b75524817c6205faa66a72aeddd448cb8e3d3`. Local source remains clean
at that head/tree `678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`.
The separate main full CI48188755744 was not queried, watched or altered.

The failing row is **6.12.113.7--set-vendor-aged-transition--intel**,
job147917651119 on **gh-runner5.int.vpsadminos.org / ID12483**,
2026-12-08 23:52:13–23:57:26UTC. Step9, “Verify and run the selected stable row”,
failed after successful preparation and guest boot. Actual parent is
`kernel/livepatch-set@6.12.113.7--set-vendor-aged-transition--intel`, script
`default`. Its sole semantic-profile example entered at23:56:53UTC and failed
at23:56:56 after3.35s; parent60.22s, script38.2s. Guest command
`livepatch-generic-workload start` returned1 after0.86s:

```text
livepatch-generic-workload: worker identity changed during cleanup
```

This is workload startup/ownership-check failure before the aged-transition
qualification, not a boot/prebuild timeout. The source
`tests/suite/kernel/livepatch-set.nix:258` starts the workload before aging,
forward/reverse patch operations and their progress checks. Those later
qualification checks did not execute for this row. Guest saved config records
8192MiB,8CPUs and kernel6.12.113 (kernel path
`/nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113/bzImage`);
it does not use CPU-view's4GiB override. Standard failure diagnostics ran and
`poweroff -f` later returned0 in2.89s. Workload cleanup itself did not report
completion; successful VM shutdown must not be relabeled successful ownership
cleanup.

### Identity mechanism and remaining cause gap

In `tests/suite/kernel/livepatch-set/workload.nix:270–304`, startup records each
worker PID,PGID and `/proc/PID/stat` startTime, then validates readiness/snapshot.
Any exception invokes `cleanup(allow_partial=True)`. In cleanup:353–361 it writes
`stop`, classifies recorded processes and refuses any `foreign` identity.
That second exception masks the original startup exception in the CLI output.
The classifier:69–93 requires recorded PID=recorded PGID=both observed PID/PGID,
matching startTime, and exact argv tokens `worker` plus the dimension. A mismatch
in either sampled stat or the command tokens can return `foreign`; ordinary
missing processes and matching zombies have different classifications.

The saved artifact contains neither `/run/livepatch-generic-workload/pids.json`
nor its worker logs/error files, and no failure-time observed PID/PGID/startTime/
argv values. The later standard process snapshot has no workload processes.
**The failing dimension, numerical expected/observed identity and original
startup exception cannot be recovered from this evidence.** PID reuse, a race,
worker error, product/fixture/environment cause and transience remain unproven.
No behavioral fix, timeout increase, resource change or retry is justified.
Existing `tools/livepatch/tests/generic-safety.sh` owns classifier/cleanup/startup
quick cases; no tests were executed in this investigation. Lead assigned separate
diagnostic design to preserve original/cleanup errors and existing identity files;
implementation/reproduction is not released by this report.

A narrow `git diff 9783ab9..406b755 -- tests/suite/kernel/livepatch-set.nix
 tests/suite/kernel/livepatch-set tools/livepatch
 .github/workflows/livepatch-qualification.yml` returned no changes. This
establishes unchanged compared source paths, not causal independence from changed
concurrent conditions. Same-run metadata records the AMD aged counterpart and
other rows as successful; their consoles/artifacts were not collected. The user's
earlier runner5 shutdown is context, not demonstrated cause.

### Closure and coverage boundary

Exact terminal metadata has44 qualification rows:43successful and1failed.
All48jobs comprise45success,2failure and1skipped. Discovery/build-capture passed;
the other failure is closure job147952089995 on runner2ID4793,
2026-12-09 01:01:45–01:02:07UTC. Its step “Require one accepted receipt for every
planned row” reports at01:02:02UTC `receipt count does not match the plan`.
The failed row artifact has `test-result.txt=unexpected_failure` and no
`result.json`. `tools/livepatch/run-profile.sh:174–181` refuses that native
outcome before producing a receipt; `tools/livepatch/verify.sh:136–140` then
requires the planned receipt count. Closure failure is the expected consequence
of an incomplete qualification receipt set, not a second guest assertion failure.
No full campaign acceptance, harmless-flake claim or CPU/NFS causal claim follows
from43successful rows. No successful-row log campaign or historical baseline
assembly was needed.

### Single collection, commands and retention

All paths below are under the verified ignored/untracked session directory
`ci-performance-raw/`; destinations were checked before writing. Exact APIs:
`gh api repos/vpsfreecz/vpsadminos/actions/runs/48188755809/attempts/1`, its
`/jobs` and `/jobs?page=2`, run `/artifacts` and `/artifacts?page=2`, plus
`gh api --allow-escape-sequences repos/vpsfreecz/vpsadminos/actions/jobs/JOB/logs`
for only the two failed jobs147917651119/147952089995. Only necessary failed-row
artifact16230318782 was downloaded once. No successful-job logs/bulk artifacts,
SSH, active-run reads, build/eval/VM/test/profiling or CI mutations occurred.

Metadata uses prefix `vpsadminos-livepatch-48188755809-attempt1-` with
`run.json`, `jobs.json`, `jobs-page2.json`, `artifacts.json`,
`artifacts-page2.json`. Failed consoles are `job147917651119.log` and
`job147952089995.log` under that same prefix. Primary SHA256 receipts:

| File | Bytes | SHA256 |
| --- | ---: | --- |
| run.json |13346|6007ee6c96d98adbf252ebe6682cb1ffadbd4ac0e1f3be4dbf4ae6a669cecbca|
| job147917651119.log |44464|6c86f9569a3837fc556091003a7d41096fbfafb1eb7b22ece62adf3c535f7001|
| job147952089995.log |67143|ed2c0084c198846106943fecb43afb0d260116cbad7c228ac46ca5ca59c858ca|
| vpsadminos-livepatch-48188755809-artifact16230318782.zip |150449|98af3b09bdbe1f3c963b7b61a44b86bc1ef40abed3ad0ff7004cefa409b494d3|

Artifact name is
`livepatch-result-6.12.113.7--set-vendor-aged-transition--intel-48188755809-1`.
The ZIP hash matches GitHub's digest. Extraction validated that no absolute,
traversing or symlink members existed;13regular files remain in the suffixless directory.
The guest subtree is
`os-test-kernel__livepatch-set__6.12.113.7--set-vendor-aged-transition--intel-77495d61/`,
including regular `config.json`, shell/console/diagnostics/test-runner logs and
outcome. Standard prebuild selection/buildlog and runner status remain alongside.
These raw files are disposable supporting evidence under workspace retention;
Markdown preserves the conclusion and limitations. No artifact cleanup performed.

Source inspection used narrow `rg`, `sed`/`nl`, saved-log Python parsing and the
path-scoped Git comparison above. Final `git status --porcelain=v1` was empty;
`git rev-parse HEAD HEAD^{tree}` confirmed406/678 unchanged. All owned local
command sessions joined. No source/index/ref/commit or plan/state/design mutation.
Only this receipt and the current results failure boundary were edited. Package
complete; capacity available. No further work or rerun is implied.


## Local Livepatch diagnostics successor — ready for affected review

Implemented the lead-accepted December9 two-file brief on previously absent
local branch `2026-12-09-test-suite-performance-livepatch-diagnostics`, starting
at exact published `406b75524817c6205faa66a72aeddd448cb8e3d3` /
`678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`. One new logical commit:
**408729edc5dffae3aefd0752d110920bc9a0e57b**, tree
**7f79293dd276645df323523dc487dc52d80825f3**. Final source/index clean.
Only `tests/suite/kernel/livepatch-set/workload.nix` (82+/5-) and
`tools/livepatch/tests/generic-safety.sh` (149+) changed: total231+/5-.
No push, remote refresh, rebase or history rewrite. Published406, e91 feature/
experiment, old9783delivery and rejected95routing refs remain unchanged; exact
final mapping is retained in `/tmp/2026-12-09-test-suite-performance-livepatch-diagnostics/final-refs.json`.

The helper preserves the initiating startup exception/traceback, captures
failure evidence before partial cleanup, attempts that cleanup exactly once,
and labels capture/cleanup failures as secondary without replacing the original.
Non-Exception control-flow propagation remains intact. The fixed snapshot reads
only `pids.json` plus `error.<dimension>`/`<dimension>.log` for six existing
dimensions. Directory-relative no-follow opens, nonblocking admission and regular
file checks reject symlinks/FIFOs/directories; descriptor cleanup is explicit.
Each tail is bounded to8KiB, with128KiB aggregate file budget (13fixed files
permit at most104KiB). UTF-8 replacement cannot expand an emitted file payload
past its cap. Missing/unreadable/truncated evidence is marked; owner.json,
environments and arbitrary argv are not captured.

Foreign identity diagnostics contain expected PID/PGID/startTime, the actual
first/second deciding stat, and worker/dimension token membership booleans. There
are no extra proc reads, guard reorder or arbitrary command-line output.
Dimensions, ownership schema, progress/aging, deadlines, signal eligibility and
success JSON remain unchanged. Failed cleanup emits no successful cleanup
receipt; successful partial cleanup may retain its existing cleanup JSON while
startup still fails. These are diagnostic corrections, **not a demonstrated fix
for run48188755809 or qualification of its missing row**. Cause remains unknown.

### Quick evidence and repaired harness boundary

All temporary quick inputs/logs are under
`/tmp/2026-12-09-test-suite-performance-livepatch-diagnostics/`.
Known quick checks ran inline: `bash -n tools/livepatch/tests/generic-safety.sh`,
`nix-instantiate --parse tests/suite/kernel/livepatch-set/workload.nix`, and
Python compilation/execution of the existing generated-helper CLI heredoc against
the actual Nix-imported workload text. Rendering used its existing Python/coreutils
store substitutions and writeTextFile text, not a copied Python implementation
or guest build. The existing Nix fixture JSON was materialized as immutable text.
`matrix-final.log` records PASS0 for startup evidence, classifier/terminal-cleanup
and CLI matrices. An initial local check found fdopen's directory rejection
preceded explicit regular-file handling; descriptor checks/close were corrected
before final matrix proof. No behavioral guard change was needed.

New meaningful cases cover six primary/secondary exception combinations, original
traceback and non-Exception propagation, one cleanup call, capture-before-removal,
actual deciding first/second stat/token facts with exact read counts, unavailable
diagnostic sink, all13file caps including invalid UTF-8, partial/missing files,
symlink/nonregular refusal and owner-token exclusion. Existing real-child natural
exit/reap, owned/gone/exited, no-foreign-signal and success/result cases remain.

Prepared wrapper `quick.sh` SHA256
`488807a2d03dc04733a20fcde343a4c366238e427370a4a5e8b89ba62cfc1a21`
ran once under monitor6cc80b197c664d59b603a1dc1d41e06f/session67832:
`nix develop --offline --command bash /tmp/2026-12-09-test-suite-performance-livepatch-diagnostics/quick.sh`.
Terminal127 after25.6s was a **harness failure**, after formatter/helper/context/
validator/convergence stages passed. Its relative profile_runner failed after
`profile-fixture.sh:186` intentionally changed into the synthetic fixture root.
The canonical Nix caller supplies absolute paths. Three `receipt count does not
match the plan` messages were expected missing/canceled/duplicate negative cases
inside guarded tests. No application input changed to repair this harness.

The monitor's final tool receipt is authoritative; requested quick.log does not
exist and a full original output file is not claimed. Source hashes stayed
`307f9f8b7c9bf5ebf22f03a0e8e6e23a786f5442c077814aa33fb0c6d3742940`
(workload) and
`444b1e64e14995f82534a59a89a8ac0f545a6af45e61b012961124e6bc82b185`
(test). Already-passed matrices were not rerun for confidence or missing logs.

The pending original profile tail was extracted with its unchanged synthetic
plan/capture/marker setup into `remaining-profile.sh`, using absolute runner,
validator/context/fixture paths. Actual symlink-target/config preflight ran before
any profile case. It first caught the tiny unrooted fixture JSON removed by GC;
no pending test ran in that failed preflight. The exact text/store path was
restored and protected by a temporary invocation-owned root, released with the
normal fixture trap. No derivation/image/kernel was built. Then:
`nix develop --offline --command bash /tmp/2026-12-09-test-suite-performance-livepatch-diagnostics/remaining-profile.sh`
returned0, including the original successful handoff and all refusal cases.
The `semantic log is outside the state directory` message is the guarded
outer-log-as-semantic rejection. Final markers report both profile handoff and
generic safety validator matrix passed. Earlier prefix proof plus this pending
tail complete the quick batch; the original whole-wrapper127 is not relabeled0.

Normal commit command:
`nix develop --offline --command git commit -F /tmp/2026-12-09-test-suite-performance-livepatch-diagnostics/message`.
Nixfmt and KernelEntryCorrectness pre-commit hooks passed; commit-message hooks
passed with one nonblocking TextWidth warning (>72, all lines<=80). The initial
post-checkout signature refusal was recovered with installed Overcommit's normal
`--sign` after reading unchanged declared configuration; no bypass. No further
source or history polish after this committed head.

| Retained quick evidence | SHA256 |
| --- | --- |
| matrix-final.log |b88b89578a0aa34a1e0ee9f50ed5ac79c23cf757fa00e1ec037286f5b8724270|
| remaining-profile.sh |1957824a34718c1af353966ecca4d8ed92fe3d3fee56088288af2133b4144ec1|
| remaining-profile-final.log |e5b54382e392346752dba3aa17034cc5824c2f16bb4c3ac848fb2565bfca3dbb|
| commit.log |5160862ad29a5d12f16ce650ab5cbf1722a4532edb1e3b7bd7e7b10c5f016c14|

### Complete series and remaining boundary

Full historical base is `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`.
The final seven logical commits are:

1. `078164c443cb7014b76c84b6ac663f86c2a7aef0` shared cost queue/random ties.
2. `b6e54a564aab2817d5d796e6947dd6cd56764cce` calibrated costs/kernel CI dedup.
3. `d1ef52fbace36e9f31b418ed0767f57fed6a5c95` user-retired host transition.
4. `9783ab9dafae103d6df34a2f3b02709f2df6c366` retired guest upgrade fixtures.
5. `fae5143d9f842e938c10dd92f0d3d88afc6a4d3e` local CPU-view RAM candidate.
6. `406b75524817c6205faa66a72aeddd448cb8e3d3` original NFS reader refactor.
7. `408729edc5dffae3aefd0752d110920bc9a0e57b` failure-evidence preservation.

No obsolete experiment/control commit is in this delivery series; earlier
published/pinned history is retained. No migrations, dependency/pin refresh or
repeated pin stream introduced. Consumer72d2/provider d1 unchanged. This package
changes no workflow, runner, guest resources, test selection or assertions and
requires no full metadata re-evaluation. Its distinct helper derivation must not
be attributed to measured406. No VM/livepatch reproduction, full NixOS/kernel
build, SSH, API, profiling or CI action occurred. Separate406full-CI diagnosis
belongs to owners2/3 and is not asserted green here. Lead owns acceptance, affected
independent final review, publication and any later runtime decision. All owned
local sessions joined; no next package executing. CPU/NFS and prior failure proof
keep their original scope; no new runtime qualification claimed.


## OS integration preparation — patch-equivalent f07 successor

Preparation complete for the user's “okay, merge it” authorization
(vpsadminos→staging); **not merged or pushed by this package**. Fresh SSH fetch
found target `df9ccc94642bc9daa5942624403e30e989c4b617`, tree
`36b09d95d294bb45273b2462798841cae52da3d0`. Old reviewed range was
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70..408729edc5dffae3aefd0752d110920bc9a0e57b`
(old final tree `7f79293dd276645df323523dc487dc52d80825f3`). New local branch
`2026-12-09-test-suite-performance-os-integration` was created at408 and rebased
normally onto freshdf9, yielding **f07dfccace52119c46da1981bddf4d8777692a1c**,
tree **825d4aed03b96e7bbd0067bd2993c748188d0b6f**. No conflicts or content edits.
All seven `git range-diff` rows are `=`; old/new final trees differ only in
`flake.lock`. Final source/index clean. Every preexisting performance ref,
including published408/406, e91 feature/experiment,9783delivery and95backup,
was checked unchanged against the saved pre-preparation mapping.

| Old logical commit | Equivalent new commit |
| --- | --- |
|078164c443cb7014b76c84b6ac663f86c2a7aef0|7dd151c7565d50a6916dace3321af62dff500825|
|b6e54a564aab2817d5d796e6947dd6cd56764cce|be47352021ee1e551bdee0c6169e2b35da507414|
|d1ef52fbace36e9f31b418ed0767f57fed6a5c95|3c6484ddf7e2a1f856039a090004507188b51aa3|
|9783ab9dafae103d6df34a2f3b02709f2df6c366|ed1eafed312749d07b4841cdb1ab42b8e1b68e60|
|fae5143d9f842e938c10dd92f0d3d88afc6a4d3e|071ef5f5665b3d6bbe84a88e7a4a1bb166ce6231|
|406b75524817c6205faa66a72aeddd448cb8e3d3|25809c093b9eed1ca289e87a174f8a44524551c0|
|408729edc5dffae3aefd0752d110920bc9a0e57b|f07dfccace52119c46da1981bddf4d8777692a1c|

These remain seven coherent changes: scheduler, costs/kernel dedup, host/guest
upgrade retirements, CPU-view RAM, NFS reader and Livepatch diagnostics.
No obsolete e91/95 experiment is in this series, no migrations or feature pin
stream was introduced, and no published history was rewritten. Consumer72d2's
d1 provider pin is untouched by OS preparation. Independent original-range
reviews remain retained; lead owns affected rebase/history review and reuse.

### Baseline interaction and checked scope

Target advancement is two upstream commits,28f31 anddf9, touching only12lines
of `flake.lock`: containerStable
`dd3cfcafd3168dacca0c76edcb40f60247041ade`→`c8885d2a398f53541d10ffc942829889bb43c941`
and unstable
`c555305170f8bdcc9d420912c04cdf3d6d61d08c`→`f13cc2263db2091fb4650f8029eb334455cbde33`.
Primary nixpkgs remains `e4bae1bd10c9c57b2cf517953ab70060a828ee6f`; other input
nodes, kernel selectors/build definitions and all feature source are unchanged.
The changed inputs feed26.11/unstable container templates and pure compatibility/
persistence checks. Generated guest locks copy the full source graph, so stable
provenance/store identities can also change. Native resolver cases use separate
22.11/24.05 repository images and do not qualify these new local templates.
This is not an identical-derivation assertion.

One bounded exact-target metadata collection found kernel workflow48335012299,
attempt1, SUCCESS atdf9; all9checks/jobs (detection+8kernels) passed. This is kernel
build evidence, not native-container proof. Combined with feature-patch equality,
retain OS full48206835624/attempt2 at408,107parents/299scripts, and prior local
focused231examples/100NFS cycles within their tested scope. New-input proof is
specified below. No new VM, full CI, kernel/image build or baseline was launched.
The unresolved supporting Livepatch startup cause remains unresolved; diagnostics
and native full success do not retroactively qualify its failed row.

### Actual quick outcomes, including the scope interruption

Final-head normal `bundle exec overcommit --run` under declared `nix develop`
passed KernelEntryCorrectness, Nixfmt and RuboCop; shell syntax/diff checks passed.
Normal configuration signing was prepared outside any claim; no bypass.

Original wrapper `quick.sh` ran once under operation6cc80b197c664d59b603a1dc1d41e070.
The initial1–3minute estimate was wrong: the canonical module matrix can force
roughly26 full NixOS configurations, including unchanged historical/alias cases.
The one authorized process snapshot at16:26:33Z found its exact first evaluator
using497.44CPU seconds over512.61elapsed (~97%CPU), with no children/builders.
This was computation, not a demonstrated missing dependency. Lead superseded
that oversized scope. At16:31:49Z the module evaluator had completed and the
next template client was active. One authorized SIGINT went by pidfd only to
that verified client1769350/startTicks343587261, under the exact wrapper tree.
At16:32:23Z all three recorded wrapper/client identities were absent. Native
monitor then confirmed exit1/all work joined. This is **intentional scope
interruption, not an assertion failure or timeout**; approximate monitor elapsed
2700000ms is not used as performance authority.

The actual emitted module JSON is retained separately and all values are true:
exports/groupedSyntax/guestLibrary/legacy, real releases24.11/25.11/26.05/26.11,
all nine selector entries and unsupported-release refusal. Stage transition plus
complete JSON proves this PASS; no partial template or persistence PASS is claimed.
Neither these completed checks nor hooks were repeated.

Superseding minimal wrapper `bridge-quick.sh`, SHA256
`afa497cdb3982e24bca421cff7c26f3a4971e3598b0acb6eb1cf38434c1fc852`, ran once:
`nix develop --offline --command bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-07-test-suite-performance/ci-performance-raw/os-integration-20261209-attempt1/bridge-quick.sh`.
Operation6cc80b197c664d59b603a1dc1d41e071/session69113 confirmed **PASS0 at
16:38:16Z; all work joined**. Every evaluation disabled import-from-derivation.
No product source or running wrapper was changed to narrow the batch.

The three existing-expression projections and inspected outputs are:

- Templates `--apply 'v: v.inputLocks'`: all six26.05/26.11/unstable minimal/
  impermanence lock-graph assertions true.
- Standalone `--apply 'v: { stable = v."26.11"; unstable = v.unstable; }'`:
  actual derivations `/nix/store/a63hx44nk5bsxwfgfliyn5m4az3z0q6y-nixos-system-nixos-26.11pre-git.drv`
  and `/nix/store/la8s06lnm2fjg4rjw2yg9sl2nnryy23p-nixos-system-nixos-27.05pre-git.drv`.
  These are evaluations, not realized/running guests.
- Direct existing persistence function, `.assertions.releases.unstable`:
  ordinary/legacyOrder/promotion true; alternatives.sysusers/userborn both true.
  Bindings are exact f07 `vpsadminos.outPath`, x86_64-linux, current locked primary/
  unstable/impermanence inputs and existing fixtures.oldSource1150e37. No flake
  passthru `deepSeq` or historical controls. Expression SHA256
  `e1f25f5aca15f7d17cb07c5e3dfd1438e1506cfb3f00b9a6bcd7e5162d40f34f`.

Standard UTC stage marks16:36:37→16:38:16 give1:39 for those three projection
stages: lock graphs3s, standalone27s, selected persistence69s. This excludes
unknown outer environment/monitor overhead and is not a VM/performance result.
All three stderr logs are empty. Inspected output SHA256 values:

| Raw output | SHA256 |
| --- | --- |
|bridge-input-locks.json|a5fed7471a6547239bc3e57e72018002ba6e40b4d4ed8d61cfe235b8ed9735ee|
|bridge-standalone.json|4f980b8c23aaf54f8fdc6e4125916a458a42d6970f65078cd8f4c4a6f2f23f8a|
|bridge-persistence.json|b2bd8ea70f30788d3db166a53e563efd62e417a5e1a9cd629e02821bd29b6458|
|completed-modules.json|4d483308b033bdef47ad0f93455867f5b5ca323b42a566103b06addb42f2b958|

Raw/equivalence/input/command/hook receipts are under the verified ignored and
untracked `ci-performance-raw/os-integration-20261209-attempt1/`, including
`final-receipt.json`, `range-diff.txt`, `rebase-inputs.json`, the original interrupted
log, interruption/quiescence identities and `lead-commands.md`. Original matrix
and replacement results retain separate scopes; no missing result is relabeled.

### Prepared target and lead-only ordinary integration commands

Clean detached target:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos-staging-target-20261209`
remains exactdf9/tree36b. Feature worktree remains cleanf07/tree825d. Pre-commit,
post-merge and post-checkout hooks are installed/executable in the shared Git
directory. Actual target post-merge hook/trust preflight passed at unchangeddf9;
source/target `.overcommit.yml` SHA256 are both
`94ef6446fbb985c77838135a064548e41243afee72f3c2cfd3f8eb01d3b09261`.

Lead enters the prepared declared source environment **before taking a claim**:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos
nix develop --offline --command bash
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos-staging-target-20261209
```

After affected review/acceptance and lead's short claim, recheck remote staging
againstdf9, feature identity, cleanliness and ancestry; if target moved, reconcile
outside the claim. Ordinary commands, kept separate to inspect actual hook output
before pushing (Git may return0 after a post-merge hook error):

```sh
git merge --ff-only f07dfccace52119c46da1981bddf4d8777692a1c
git push origin HEAD:refs/heads/staging
```

SSH origin is `git@github.com:vpsfreecz/vpsadminos.git`. Lead proves remote equality
and releases before records/CI. No claim, merge, default/feature push, consumer
change or lifecycle cleanup was performed by this package; all refs/worktrees
are retained. New-template runtime qualification remains broader than this pure
bridge and is left to ordinary default-push CI under the accepted design. This
package is ready for lead acceptance and affected rebase/history review, not a
claim that the rebased SHA already has a new full-CI result. Capacity available;
findings/fixes remain owned. No implicit next package.


## Post-merge Livepatch failure — f07 / run48353015088 attempt1

Bounded terminal-only collection verified **vpsfreecz/vpsadminos**, workflow
**418457006**, `.github/workflows/livepatch-qualification.yml`, run
**48353015088/attempt1**, exact source
**f07dfccace52119c46da1981bddf4d8777692a1c**, event **push**, ref **staging**,
completed **failure**. Run URL:
https://github.com/vpsfreecz/vpsadminos/actions/runs/48353015088/attempts/1.
No other push CI was queried/watched or changed.

Only qualification row **6.12.113.7--set-vendor-busy-transition--intel** failed:
job **148481526502**, runner **gh-runner2.int.vpsadminos.org /4793**,
2026-12-09 16:59:00–17:02:20UTC. Failed step9 “Verify and run the selected stable
row” ran16:59:23–17:02:12. Actual parent is
`kernel/livepatch-set@6.12.113.7--set-vendor-busy-transition--intel`, script
`default`; one semantic-profile example failed after65.77s (script102.43s,
parent120.82s). Preparation/boot and workload startup succeeded. This is a
**cleanup ownership-guard failure**, not the earlier observed startup boundary.

### Initiating observed failure and diagnostic evidence

Saved guest transcript establishes:

- `livepatch-generic-workload start` returned0 at17:00:50–51UTC in1.21s.
- Seven inserts, seven disables and seven removals returned0; all14progress and
  all16snapshot commands returned0. Convergence polls that initially returned1
  later succeeded; they are not the failing outcome. Final uname returned base
  `6.12.113`. Final snapshot at17:01:53UTC had forkExec24000 and positive counters
  for all six dimensions.
- Immediately afterward, `livepatch-generic-workload cleanup` returned1 in0.17s.
  The actual deciding diagnostic is:

```json
{"commandRead":true,"dimension":"forkExec","dimensionToken":false,"expected":{"pgid":2454,"pid":2454,"startTime":3803},"observed":{"pgid":2454,"pid":2454,"startTime":3803,"state":"R"},"stage":"command","workerToken":false}
```

The following error is `worker identity changed during cleanup`. The new
reviewed diagnostics therefore retain the actual dimension, command-check stage,
expected/observed identity and token-membership facts. PID/PGID/startTime match
in the deciding stat; neither required command token matched. This does **not**
prove PID reuse or an actually foreign process, and it does not distinguish an
empty command line from other nonmatching bytes. Command length/argv and worker
lifecycle at that instant were not recorded. No arbitrary argv/env collection
was attempted.

Source `tests/suite/kernel/livepatch-set/workload.nix:124–163` returns this
classification only after both identity/state checks and the existing command
read. Cleanup:430 requests stop before classifying. That ordering does not prove
a retained stop inode or that the worker observed stop. Later standard diagnostics
have no row for PID2454; they do not recover failure-time process state. The
artifact lacks workload pids/error/log state files. Startup-specific capture was
not exercised because startup succeeded: no primary startup exception or
secondary capture/partial-cleanup error is present. `livepatch-set.nix:258–291`
uses ensure for cleanup; the recorded sequence reaches its final successful
snapshot before ensure. There is no observed earlier failed transition command
to blame or to identify as masked.

No cleanup-complete JSON or successful semantic marker was emitted; runner.status
is1 and test-result is `unexpected_failure`. Later semantic/kernel-health
qualification and successful result receipt are not established. VM `poweroff -f`
returned0 in1.82s at17:02:02–03UTC; that is separate from failed workload cleanup.

### Inputs, comparison and unresolved mechanism

The retained regular config binds profile `set/vendor-busy-transition`, set
`6.12.113.7`, tag `intel-kvm`,8192MiB and8CPUs (8cores/1socket/1thread):

- Kernel: `/nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113/bzImage`.
- Initrd: `/nix/store/35r1243bdfrjpbv6lgwm4qpalvpgr65d-initrd/initrd`.
- System: `/nix/store/c38r4xjzjx9rc6h4rfn3x3j175g0km55-vpsadminos-system-vpsadminos-26.05.git.f07dfcc`.
- Squashfs: `/nix/store/g9l2mjnllbx967z0bi877j6czfnj6q9p-squashfs.img`.
- QEMU: `/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4`.

Provider checkout and embedded capture sourceRevision both identifyf07. Local
comparison with the retained406 failed artifact confirms equal RAM/CPU/kernel/
initrd fields; system/squashfs differ. Different row, worker and helper/system
inputs prevent a same-execution claim. Earlier48188755809 failed aged/intel
startup on runner5 before qualification; current busy/intel startup and recorded
patch/progress sequence succeeded, then cleanup failed. A shared underlying
mechanism is **not established**, nor is a diagnostic-change regression.

The remaining gap is why the deciding command read lacked both tokens while the
sampled identity fields/state matched. Exit-window/empty-cmdline semantics versus
a genuinely mismatched live command cannot be resolved from these retained facts.
Architect0 received exact records/source interfaces for lifecycle interpretation;
no collection was delegated. No behavioral fix, guard weakening, timeout, retry
or reproduction was released. Any further proof needs a separately settled
lifecycle/classification brief and authorized narrow evidence/check, not another
blind qualification run. No CPU/OOM/network/kernel cause is asserted.

### Campaign outcome and single collection

44qualification rows have43success and1failure. All48jobs have45success,
2failure and1skipped: discovery/build-capture succeeded, ordinary CI was skipped,
and closure job148521723201 on runner1/10650 failed at17:43:44UTC with
`receipt count does not match the plan`. The failed row produced no `result.json`;
this is the known missing-receipt closure consequence. Profile-log upload and
normal job cleanup succeeded.43successful job outcomes do not make the campaign
green, and successful patch commands do not make this failed profile accepted.

Raw destination was checked ignored/untracked before writing:
`ci-performance-raw/livepatch-staging-f07-48353015088-attempt1/`.
Collected once: exact attempt metadata, jobs and artifact listing (per_page100),
only the two failed-job consoles, and only failed-profile artifact **16311111412**
`livepatch-result-6.12.113.7--set-vendor-busy-transition--intel-48353015088-1`.
The49MB capture artifact and successful-row logs/artifacts were not downloaded.
ZIP158570B, SHA256
`9e7b47a65ae128137733624530c8b10d42477c668519a5ae2a39a7dee1eb95f2`
**matches GitHub**. Download bound16MiB; extraction bound32MiB/128members/8MiB
perfile. Validated no absolute/traversal/backslash/symlink/nonregular/encrypted
members;13regular files expand to1,006,523B under `artifact-16311111412/`.

Console SHA256 values:
`job148481526502.log` =
`db5bdf703c264e30eed5085fee56c25629eef28bd1c4afd2268802d9e7e3f3ae`;
`job148521723201.log` =
`ee487426b6b55fbdb5d31a7cc89d9fee474f5bd289965567f05ec45a93ecce14`.
`receipt.json` retains all metadata/file hashes, exact sequence/inputs and limits;
`sequence-summary.json` links the deciding start/final-snapshot/cleanup records.

Commands were bounded `gh api repos/vpsfreecz/vpsadminos/actions/runs/48353015088/attempts/1`,
its `/jobs?per_page=100`, run `/artifacts?per_page=100`, failed-job `/logs` and
artifact16311111412 `/zip`, plus local saved-text/config parsing and narrow source
reads. No rerun/dispatch/cancel/watch, SSH, runner action, VM/build/evaluation,
profiling, source/index/ref/pin/default mutation, or lifecycle cleanup occurred.
Only this owned Markdown note and ignored raw evidence were written. All local
command sessions joined. Diagnosis package complete; capacity available. Lead
owns acceptance and any next design/reproduction decision; no implicit repair.


## Natural-exit observation preflight — prerequisite unavailable

Lead released one actualforkExec natural-exit observation (single child at a
time,50exits/30s maximum; no behavior change). **The observation was not launched.**
At2026-12-09 17:57:44UTC the retained regular helper
`/tmp/2026-12-09-test-suite-performance-livepatch-diagnostics/livepatch-generic-workload`
matched prior SHA256
`f20358fc1d6e15ff549de22a14d0370eaf32f8f6197ed400d9596b10eaed2841`.
The current f07 workload source matched
`307f9f8b7c9bf5ebf22f03a0e8e6e23a786f5442c077814aa33fb0c6d3742940`.
However, its exact configured executable prerequisites both fail
existence/regular-file/executable checks:

- Interpreter:
  `/nix/store/8c1z94bwsks8ij1bzxbcrvq5a29xca5w-9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/bin/python3`.
- TRUE:
  `/nix/store/na7b262iy5in1wj5rkdbwpm9llgshcdw-jk4zvn7jb9fcpy4qidz31z521z6p1ij0-coreutils-full-9.11/bin/true`.

The earlier CLI/mocked matrix loaded the Nix-imported helper text through its
external Python runner; its PASS did not establish the availability of these
configured paths for an actualforkExec worker. No claim is made about when or
why the dependencies became unavailable. No alternative interpreter/TRUE was
selected, no source/helper/binding repaired, and no build/evaluation/realization
or store search was attempted. Required executable roots cannot truthfully be
claimed for absent paths.

Receipt: `ci-performance-raw/livepatch-staging-f07-48353015088-attempt1/exit-observation-preflight.json`.
This is a **prerequisite gap**, not a negative race observation or CI cause.
Zero test children/sessions/stopfiles were created, no signal sent, and no owned
process remains; all local commands joined. Lead received the exact gap before
any repair. Further execution depends on a valid protected existing helper and
its configured executables, or a separately released fixture-preparation choice.
No automatic repair, observation retry, behavior fix or next package follows.


## Bounded natural-exit observation — mechanism possible, CI cause unproved

One released observation completed under native operation
**6cc80b197c664d59b603a1dc1d41e081**, session46044, **exit0/all work joined**.
The first worker's natural exit supplied the target observation, so the attempt
stopped immediately; no50-exit campaign or repeat was performed.

The immutable f07 pure producer was the existing qualification quick-fixture
selection: primary nixpkgs imported for x86_64-linux, then first package in the
first module from `tests/suite/kernel/livepatch-set/workload.nix`. Source SHA256
`307f9f8b7c9bf5ebf22f03a0e8e6e23a786f5442c077814aa33fb0c6d3742940`
and lock SHA256
`b908d866e14db205dc1b2dea8e685a2f53e824dd20309d023dfd442c9716f5e8`
were asserted. Selected text-helper derivation was
`/nix/store/x5v5vnrk0q6vhxrp7k5cwsr3zyrgdpbw-livepatch-generic-workload.drv`.
The observed Nixv4 metadata and dry plan admitted only that helper build with
four ordinary userspace inputs, not a system/kernel/VM/livepatch-module build.
Preparation took4.0625s; total preparation+observer receipt4.4303s.

Actual rooted helper:
`/nix/store/w9l1pmsfdivh2s74hgr9y4wss2cg6shd-livepatch-generic-workload/bin/livepatch-generic-workload`,
SHA256 `6d8c075fb25401fae936bc085acf5358708440966f1753972d2aa70d593e15b8`.
Its real declared interpreter is
`/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/bin/python3`;
TRUE is `/nix/store/p7ip75rls2g87d1yy4568djpa244c7ww-coreutils-9.11/bin/true`.
Regular/executable files and configured/resolved package roots were verified
against the saved rooted closure. No ambient runtime or literal path replacement
was used for the actual worker. The old retained script's unavailable dependencies
had yielded no observation; original operation080 likewise launched no probe
because its decoder assumed the older derivation JSON layout. Its files/hashes/
failure receipt remain in `exit-observation-operation080/`. The one repair used
actual selected Nixv4 metadata (basename keys/output, inputs.drvs), not guessed
formats or a new broader dependency audit. No hypothesis result is attributed080.

On host **aitherdev/Linux6.18.57/x86_64**, the observer ran the unchanged actual
`worker("forkExec")` body with unique temporary STATE/counters and its synchronous
TRUE child operation. It waited for real counter progress, requested natural
exit with its own stop file, and invoked the unchanged classifier before reap.
The adapter observed the original stat/command reads without inserted delays or
fabricated data; no raw argv, environment or owner tokens were recorded.

First attempt: session-leading PID/PGID **2770271**, startTime **344261800**,
ready=true. After91classifier samples, the deciding sample was:

```json
{"stats":[{"pid":2770271,"state":"R","pgid":2770271,"startTime":344261800},{"pid":2770271,"state":"R","pgid":2770271,"startTime":344261800}],"command":{"byteLength":0,"workerToken":false,"dimensionToken":false},"classification":"foreign"}
```

Both actual stat reads matched the owned identity and reportedR; the command
byte length came from that same deciding read. The worker subsequently exited0
and was joined. Observation time0.202664s, one worker attempt, allChildrenJoined
true, signalsSent0. Bounds remained50sequential exits/30seconds; no further trial
followed the positive. Only normal disposable STATE teardown occurred after join.

This establishes that the unchanged helper can classify a genuine naturally
exiting worker as foreign while both sampled stat states still readR and the
command bytes are empty. It **does not establish the command length in CI**,
reproduce runner2's Linux6.12.113 guest, prove the exact cause of run48353015088,
resolve the earlier406 startup failure, or qualify the failed43/44campaign.
The CI mismatch could still have had nonempty nonmatching bytes. No production
behavior/guard/signal/deadline change, VM/CI retry or further research was performed.
Architect received the actual result for a separately released correctness brief;
this observation does not authorize implementation.

Exact monitored argv was `python3` plus the absolute
`exit-observation-prepare.py` in the failed-run raw prefix, cwd the OS worktree.
Repaired driver SHA256
`d9f3088ca450aeeb1ff106466ae69b0343f13cf2bbc136c26dacbdbbe5b9ab36`;
unchanged observer
`c6ca0b201f4060c482abd21afd2e262f78693fa4c2fca79c32cec42ff4b41aef`.
Actual receipts/hashes:

- `exit-observation-preparation-interface1.json`:
  `52a0cc131a656e0045f945570bbd8ff54dba3ff93cc82885a51ba69525ba7650`.
- `exit-observation-result-interface1.json`:
  `d66ea39e7360b60d6e05606094c8f8351e2f8dc3bb12b4f7a4e3e206a6b4ac0d`.

All metadata, dry plan, build/closure logs and combined
`exit-observation-completed-receipt.json` remain under
`ci-performance-raw/livepatch-staging-f07-48353015088-attempt1/`.
The indirect GC root **exit-observation-fixture-result** remains there, pointing
to the actualw9helper output, for interpretation and any subsequently authorized
fix dependency. No root removal or lifecycle cleanup was performed. No product
source/index/ref/default/pin mutation, full-system build, SSH or CI action.
Receipt package complete; capacity available, future concrete fix ownership
retained only on separate lead release. No implicit next package.

## Empty-command exit window correction — committed, ready for affected review

The separately released two-file correction is local commit
**0131d33dbbf08c28512dd7fb09579292a189519d**, tree
**c0c4506d08c58f390d3b1d679e588d399b299b93**, directly atop integrated base
**f07dfccace52119c46da1981bddf4d8777692a1c**, tree
`825d4aed03b96e7bbd0067bd2993c748188d0b6f`. Isolated worktree:
`worktrees/2026-12-07-test-suite-performance/vpsadminos-livepatch-exit-window`;
branch `2026-12-09-test-suite-performance-livepatch-exit-window`.
Its source/index are clean. The registered primary worktree remains clean at
f07; published/integrated history and old retained refs were not rewritten.

Only `tests/suite/kernel/livepatch-set/workload.nix` and
`tools/livepatch/tests/generic-safety.sh` changed (116 additions/26 deletions;
production helper diff8 lines). Exactly empty raw command bytes become internal
`unresolved` only after both existing identity and terminal-state checks.
Cleanup passively waits within the unchanged20+5seconds/50ms budget; only a
fresh owned classification permits signaling, foreign still aborts, and success
still requires every worker gone before path removal. Startup/readiness,
initial snapshot, snapshot and progress remain owned-only. NUL-only/nonempty
wrong tokens, identity changes and read failures retain their prior guards.
No additional proc reads, diagnostics, public schema, worker dimensions,
signals, deadlines, resources or coverage changes were introduced.

**Actual quick evidence:** native083, session25836, exit0/all work joined;
`ci-performance-raw/livepatch-unresolved-candidate/resume-receipt.json` records
matrix start18:49:48.008437Z/end18:50:22.088178Z, **34.0799s** matrix time
(native operation reported62s including its overhead). All required markers
passed in `matrix-resume.log`: context parity/rejection; initialization;
unresolved cleanup; startup failure evidence; identity/terminal cleanup; CLI;
aged-transition helper/consumer; completed-disable convergence; profile handoff;
final safety validator. Printed startup tracebacks, three receipt-count refusals
and semantic-path refusal are expected negative controls, not hidden failures.
The deterministic cleanup cases cover empty→Z/X→gone, persistent-empty timeout,
final-phase empty, later identity/token mismatches and mixed fresh-owned signals;
they require no premature receipt, retained paths on failure and unchanged
clock/read budgets. The existing single real-child terminal/reap control remains
part of this matrix; the081 natural-exit observation was not replayed.

The failed082 attempt is preserved with original files/hashes under
`operation082/`: helper/format/runtime/profile preparation succeeded, then the
first new cleanup test hit a test mock binding TypeError. Adding `autospec=True`
to that one Path.read_bytes patch fixed its missing instance argument. The nine
affected cleanup cases passed in `cleanup-case-isolation.log` before083 ran the
complete existing matrix on changed test content. No production change or
repeated helper preparation was needed. Resume preflight also corrected its
own overly strict runtime lstat check to resolve Nix's Python executable symlink;
that preflight failure launched no matrix. Original failed receipts remain.

The actual source-bound candidate helper remains rooted at `helper-result`,
output `/nix/store/a2akh2layd4cscfv4d6n7l5hirm5n6c7-livepatch-generic-workload`,
helper SHA256 `9f3bfd7ad2074e3d3db0c92767af83eb5a286570d1c5598f2ec9f2d6bd973985`.
082 used the existing pure userspace producer with primary f07 nixpkgs;
Nixv4 metadata/dry plan allowed only its text-helper source build. Its declared
Python3.13.18/TRUE coreutils9.11 and closure membership were verified;083 reused
that unchanged rooted helper/runtime. `profile-config-root` retains the canonical
r4mivd1 profile JSON. These roots and the separate081 observation root remain
for review/interpretation; no root or lifecycle cleanup was performed.

Exact083 outer command was `nix develop --offline --command bash -c` with
`cd <isolated-worktree> && exec python3 <raw-prefix>/resume-check.py`, cwd the
established primary OS worktree. The driver/receipt preserve all absolute
canonical matrix argv and fixture bindings. Driver SHA256
`531542c7f8c261597e97de3913bf750dd65360127cf653b90887f72ffddbad24`.
Nix/Bash/embedded-Python grammar and nixfmt proof were retained; no whole-repo
hook run was added. The normal enabled `git commit -F <raw-prefix>/commit-message.txt`
used the same declared environment: Nixfmt, KernelEntryCorrectness and all
commit-message hooks passed (`commit.log`). No hook changed the tested bodies.
Committed and tested SHA256 values match exactly:

- workload.nix: `634f08e54c5be9717886d1f909ff8a6fcbf04fe3364b21f42291f0277d10dd90`.
- generic-safety.sh: `1b7db6d0c074fa8839a5d8eba20a524043112a7501e372a9a34284551a4a31fa`.

`final-commit-receipt.json` binds clean heads/trees, committed hashes, original
and passing log/receipt hashes, and retained roots. Whole new base-to-head series
is this one coherent commit; no superseded/fixup commits, migrations or dependency
update streams. The seven integrated base commits and consumer pin are untouched.
Source comments explain the internal passive-state invariant; incident/commands
belong here rather than in general product documentation. Lead owns acceptance,
retained-reviewer invocation and any later publication/integration decision.

**Limits:** this fixes the locally proved possible false-foreign mechanism.
It does not establish CI48353015088's unknown command byte length or qualify its
failed43/44 campaign, and does not resolve the older406 startup failure. No new
CI, VM, SSH, probe, full-system build, push or integration occurred. All local
commands joined. Implementation/quick/hooks/evidence package complete; capacity
available, fixes ownership retained, no implicit next package.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/

## Follow-up fix integration preparation — lead-only merge/push handoff

Lead accepted0131d33 and reviewer0's independent all-four-lane HIGH/no-findings
review, then relayed explicit user approval **“Merge the follow-up fix”** for
0131d33→OS staging. This package prepares that integration; lead retains the
actual claim, fresh target check, merge, SSH push and remote equality proof.
Session/current and live roster were verified; implementer1 retains
workspace_write. Workspace/repository instructions and selected coordination
guide were read; no claim was acquired.

One ordinary SSH fetch, `git fetch --no-tags origin
refs/heads/staging:refs/remotes/origin/staging`, from the auxiliary OS worktree
completed; its FETCH_HEAD and origin/staging remain exact
`f07dfccace52119c46da1981bddf4d8777692a1c` /
`825d4aed03b96e7bbd0067bd2993c748188d0b6f`. No target drift, rebase or repeated
matrix was needed. Reviewed0131d33/treec0c4506d and both tested source hashes in
the preceding packet were verified unchanged.

All three worktrees below are clean, including their indices:

| Worktree under worktrees/2026-12-07-test-suite-performance/ | Attachment | Exact head/tree |
| --- | --- | --- |
| vpsadminos | 2026-12-09-test-suite-performance-livepatch-exit-window |0131d33dbbf08c28512dd7fb09579292a189519d / c0c4506d08c58f390d3b1d679e588d399b299b93 |
| vpsadminos-livepatch-exit-window | detached |0131d33dbbf08c28512dd7fb09579292a189519d / c0c4506d08c58f390d3b1d679e588d399b299b93 |
| vpsadminos-staging-target-20261209 | detached |f07dfccace52119c46da1981bddf4d8777692a1c / 825d4aed03b96e7bbd0067bd2993c748188d0b6f |

The auxiliary used ordinary `git switch --detach 0131d33...`, then the primary
used ordinary `git switch 2026-12-09-test-suite-performance-livepatch-exit-window`,
both inside the established declared f07 Nix environment with enabled hooks.
The unchanged target's actual `git hook run post-merge -- 0` preflight passed;
no merge occurred. Shared pre-commit/post-checkout/post-merge hooks remain
installed/executable, and every checkout's .overcommit.yml has unchanged SHA256
`94ef6446fbb985c77838135a064548e41243afee72f3c2cfd3f8eb01d3b09261`.
Existing trust was sufficient; no hook bypass or signing repair was needed.

The f07 declared environment was retained before the branch handoff with
`nix develop --offline --profile <raw-prefix>/integration-f07-environment`.
Here `<raw-prefix>` is this session's
`ci-performance-raw/livepatch-unresolved-candidate`. The indirect profile points
to `/nix/store/2swkm8xbr0ki8kvgjl2fcvnnipqmpv1a-vpsadminos-env`, SHA256
`c655bd8de14c7915a8672cccd4ecfbfe9a1f09fe4f6bc5380734a3f043041b0d`.
The first preparation command finished both switches and target hook preflight,
then its reporting assertion incorrectly expected this environment output to be
a directory. Actual Nix profile metadata identifies a regular environment file;
documented saved-profile re-entry subsequently passed exit0, confirmed Ruby3.4.12,
bundler, nixfmt1.5.0 and Python3.13.18, and reconfirmed all three clean identities.
No branch operation, hook or test was repeated for that reporting correction.
This f07 hook environment is appropriate because its definitions/dependencies
are unchanged by the two-file fix; actual013 helper proof remains the separate
rooted083 evidence above.

Lead can initialize this exact prepared shell **outside the claim**:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos
nix develop --offline /home/aither/workspace/ai/vpsfree.cz/work/2026-12-07-test-suite-performance/ci-performance-raw/livepatch-unresolved-candidate/integration-f07-environment --command bash
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos-staging-target-20261209
```

After the lead's short approved claim and fresh target/source/cleanliness checks,
the ordinary commands are separate so actual hook output is inspected before
pushing (Git can return0 despite a post-merge hook failure):

```sh
git merge --ff-only 0131d33dbbf08c28512dd7fb09579292a189519d
git push origin HEAD:refs/heads/staging
```

Origin remains `git@github.com:vpsfreecz/vpsadminos.git`. Reconcile any later
remote drift outside the claim. All nine retained session feature refs remain
present at their intended heads, including old integrationf07, diagnostics408,
measurement406, experiment/published-e91, delivery9783, rejected-routing95 and
the older6b7 backup; only worktree branch attachment changed. No source/index
content, feature/default head, consumer pin, root or evidence was removed or
rewritten. All commands joined. No repeated matrix, publication, CI, VM, probe, SSH
host access, merge/push, portal/state write or lifecycle action occurred.
Preparation complete/capacity available; lead owns manifest/comparison and
integration. Existing qualification/CI causality limits remain unchanged.
