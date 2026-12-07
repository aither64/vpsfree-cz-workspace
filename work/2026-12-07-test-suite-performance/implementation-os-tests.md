# OS cost annotations and kernel dedup implementation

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
