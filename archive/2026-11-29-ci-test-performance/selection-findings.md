# vpsAdmin CI selection and build orchestration findings

Investigation owner: implementer1. Read-only source investigation on 2026-11-29;
no builds, CI reruns, source edits, branch operations, or lifecycle actions.
This file is investigation evidence, not an implementation/design approval.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Conclusions

- Subset selection is active, occurs before selected VM image builds, and is
  passed through to the pinned runner. There is no source evidence that CI builds
  all unselected test images before applying its filter.
- The three representative long/full runs used explicit full-suite rules for
  seeds, migrations, or package metadata. These are intended coverage policy,
  not evidence of a broken selector.
- Selected mode can remain broad: the selector unions every matching rule's
  tags, and tags select domains as well as individual browser scripts. A
  migration-specific rule does not override the general VPS/storage rule.
- The strongest first optimization from the supplied timing evidence is
  scheduling the long WebUI parent earlier, preserving the identical selected
  script inventory, resource reservations, and execution semantics. The pinned
  executor currently shuffles parent tests; the inspected CLI has no parent
  ordering option. This requires a bounded runner change, not a YAML flag.
- CI has no workflow concurrency/cancellation group. Latest-only branch
  cancellation is not automatically coverage-preserving: each push normally
  selects only its own `event.before..HEAD` changes.
- Separate correctness gaps exist in push trigger coverage and empty-base
  fallback semantics; neither explains the observed slow full runs.

## Exact source identity and reproduction

GitHub API `GET repos/vpsfreecz/vpsadmin` reported default branch `master`.
`GET repos/vpsfreecz/vpsadmin/commits/master` returned
`8df386afd5c32d8c03589fa4bd60f77509780a90` (default head inspected below).
The canonical bare clone already contained this commit and all compared heads;
no fetch or worktree was needed. The bare clone's symbolic `HEAD` was older, so
all substantive reads used explicit commits, never implicit `HEAD`.

| Run supplied by implementer0 | Exact vpsAdmin head | Selection configuration difference from inspected default |
| --- | --- | --- |
| 45903067333 | `e046879320e1e362d525462eeca3a33761246dc5` | None |
| 46230309922 | `cd5f2c65c3b548f5f920495ef2c3dc5805c27558` | `nodectld/**` / `libnodectld/**` additionally selected `admin` |
| 46193471520 | `0fd224ed2145eb2f213ebc2624d15728d008942f` | Incident-evidence path mappings additionally present |
| 46005898765 | `a8ef7163832f3c246bb3927f00d68dd5a001818b` | None |
| 46068555665 | `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` | None |

Across all five heads and current default, `.github/workflows/ci.yml`,
`tools/select_ci_tests.rb`, `tests/ci-tags.nix`, `tests/make-test.nix`,
`test-runner.sh`, and `flake.lock` are byte-identical. Current object IDs:

| Path | Blob |
| --- | --- |
| `.github/workflows/ci.yml` | `56dd185cf0343fbbd3c38845098496212235ad97` |
| `tools/select_ci_tests.rb` | `a99b5f2f7e44451d6862d9e6eaf99561dd57b440` |
| `tests/ci-selection.yml` | `1ca7f2ef4b7fdf944e00bb41db7cf2a6a9aee0db` |
| `tests/ci-tags.nix` | `b7949a7faaca228319066a7747c2c20e3c620f8c` |
| `tests/make-test.nix` | `4db02531c297468582b8cbfdc750533fed184e26` |
| `test-runner.sh` | `b86a1f48637759b455de01119698feea0d26af9f` |
| `flake.lock` | `e53d2b042cbe8b874e593b49ac6e09cfc315e3ce` |

The lock pins vpsAdminOS to
`e9d55bada43c888ae91139d549d156a0831817de` and its followed nixpkgs to
`94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`. The top-level package/runner comes
from that vpsAdminOS pin (`flake.nix:146–179`). Shared workflow actions use
floating `@staging` references (`ci.yml:167,198,210,219,225`); their resolved
execution revisions are outside this source-only report. Do not equate the
floating action revision with the locked runner revision.

Commands used (all from the coordination workspace; substitute exact heads/paths
from the tables):

```sh
dev-session current
dev-session team list 2026-11-29-ci-test-performance --as-is
gh api repos/vpsfreecz/vpsadmin --jq '{default_branch,updated_at,pushed_at}'
gh api repos/vpsfreecz/vpsadmin/commits/master --jq '{sha,commit: .commit.message}'
git --git-dir=repos/vpsadmin.git show 8df386afd5c32d8c03589fa4bd60f77509780a90:.github/workflows/ci.yml
git --git-dir=repos/vpsadmin.git rev-parse 8df386afd5c32d8c03589fa4bd60f77509780a90:tools/select_ci_tests.rb
git --git-dir=repos/vpsadmin.git diff cd5f2c65c3b548f5f920495ef2c3dc5805c27558 8df386afd5c32d8c03589fa4bd60f77509780a90 -- tests/ci-selection.yml
git --git-dir=repos/vpsadminos.git show e9d55bada43c888ae91139d549d156a0831817de:test-runner/lib/test-runner/cli/command.rb
```

Other source reads were bounded to the workflow, selector/config/tags, test
wrapper/flake, metadata/filter/build entrypoints, their directly referenced
package inputs, and required instructions/docs. Lines below are exact lines at
the inspected commits. GitHub line links use immutable source heads.

## Intended and actual selection contract

Authoritative documented policy: `tests/README.md:86–131` and
`docs/agent-instructions/testing.md` require conservative affected-area
selection, full fallback for unknown runtime paths, and selection/tag maintenance
when files move. API full/core topic exact-once coverage is a separate contract;
this investigation proposes no change to those workflows or manifests.

[Workflow source](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/.github/workflows/ci.yml#L3):

| Event/stage | Actual behavior |
| --- | --- |
| Push | Path-gated at lines 4–20, all matching branches; deleted pushes skipped at line 46. No `pull_request` trigger. |
| Schedule | Weekly Sunday 02:30 UTC; full `tag=ci` at lines 75–77. |
| Manual | `mode=full` default, optional `auto`; stop-on-failure default false (lines 21–37). Full bypasses path selector by design. |
| Auto diff | Prefer available nonzero `event.before`; otherwise fetch default and use merge-base (83–95). Missing merge-base chooses full (97–99). |
| Path selection | Ruby receives sorted unique changed paths (102–106), before preview or execution. |
| Preview | Runner `ls --filter`; selected mode with zero matches falls back to full (118–144). |
| Execution | Same preview-output filter goes to `test --jobs auto -f`; optional stop-on-failure (169–190). `-f` resets managed disks, not Nix cache. |

[Selector source](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tools/select_ci_tests.rb#L41):
each path first checks skip, then full, then unions all matching select-rule tags
(41–74,98–108). Any unmapped runtime path forces full. With no runtime paths it
skips. Selected expression is `tag=ci && (tag=A || tag=B ...)` (117–127).

Full rules include flake/workflow, packages, NixOS modules, API config/dependencies,
migrations/seeds, shared transaction roots, plugins, framework/config/tag files
and common test files (`tests/ci-selection.yml:32–59`). This intentionally makes
many dependency/security/infrastructure changes full-suite changes.

Broadness is explicit, not a late filter:

- General VPS paths select `vps` plus three WebUI tags (245–256); migration
  paths additionally select `vps-migrate`, `storage`, `storage-migrate`
  (258–264). Because rules union, the latter does not narrow the former.
- Storage paths select `storage` plus browser storage coverage (278–297).
  Backup/rollback/download rules add specific tags, without subtracting general
  storage coverage.
- `nodectld/**` and `libnodectld/**` select six broad domains (476–479).
- Every shared Playwright helper under `tests/playwright/webui/lib/**` selects
  `webui` (76–95), even if a more specific helper rule also matches.
- Derived tags (`ci-tags.nix:120–245`) add domains to tests and browser scripts;
  `make-test.nix:7–29` applies them. Runner `TestScript#initialize` merges parent
  tags with script tags (`test_script.rb:27–35`), so parent `webui` selects every
  WebUI script, while specific tags can select individual scripts.

An isolated, temporary-only Ruby diagnosis loaded the exact committed selector
and rules with `--config`, fed seven representative path lists, and removed its
temporary directory on exit. It did not use Nix or run tests/builds. Results:

| Input | Actual result |
| --- | --- |
| Empty list | `skip`, reason `no changed files` |
| `webui/pages/page_login.php` | `selected`: `auth,webui-auth` |
| `tests/playwright/webui/specs/auth.spec.cjs` | Same `auth,webui-auth` |
| `api/models/transaction_chains/vps/migrate.rb` | `storage,storage-migrate,vps,vps-migrate,webui-vps-admin-core,webui-vps-lifecycle,webui-vps-user-core` |
| `tests/playwright/webui/lib/pages/security-advisory.cjs` | `alerts,support,webui,webui-security-advisories` |
| `flake.lock` | `full`, explicit full rule |
| `api/new-runtime.rb` | `full`, unknown runtime fallback |

These diagnose rule behavior only; exact selected test inventory comes from
the actual runner logs, supplied by implementer0.

## Runner handoff, builds, resource scheduling and cache limits

[Pinned runner CLI](https://github.com/vpsfreecz/vpsadminos/blob/e9d55bada43c888ae91139d549d156a0831817de/test-runner/lib/test-runner/cli/command.rb#L15):

1. `ls` and `test` each call `select_test_scripts` (15–29). This evaluates script
   metadata and then applies label/tag/expression filters (119–131).
2. Because CI supplies no positional exact path, `TestScriptList#matching`
   enumerates all metadata (`test_script_list.rb:27–36`, `test_list.rb:30–31`).
   `NixCli#eval_tests_meta_all` invokes `nix-instantiate --eval --strict --json`
   (`nix_cli.rb:25–31,60–68`), with `testsMetaAll` returning `flake.testsMeta`
   (`nix/evaluate-tests.nix:97–106,126–127`). Full metadata evaluation is not a
   request to build every test's JSON/image closure.
3. Each CLI invocation also resolves/roots the repository snapshot
   (`cli/command.rb:138–142`, `repository_source.rb:25–30,103–127`). That small
   `nix-build` uses `resolve-repository-source.nix:7–12`, a local wrapper linking
   the flake source. It should not be confused with a VM-image build.
4. Filtered scripts alone go to `Executor` or optional `Prebuild`
   (`cli/command.rb:59–73`). Executor groups them by parent and shuffles both
   parent order and each parent's script order (`executor.rb:160–172`).
5. `--jobs auto` allows up to the number of selected parents
   (`cli/command.rb:106–116`), subject to CPU/memory/shm resource admission
   (`executor.rb:211–254`). It does not mean unbounded VM concurrency.
6. Without prebuild, a worker reserves the parent's VM resources before running
   it (`executor.rb:190–227`); the evaluator then builds its configuration
   (`test_evaluator.rb:40–53`, `test_config.rb:8–11,32–35`) via `nix-build` for
   that selected test (`nix_cli.rb:33–35,71–79`). Builds and VMs can therefore
   overlap across selected workers; nominal VM resources remain reserved while
   a child prepares its images.

`--prebuild` exists but defaults false (`cli/app.rb:61–65`); CI omits it.
`Prebuild#open` groups/deduplicates selected parent identities, makes one batch
build, validates complete unique coverage, then starts runtime
(`prebuild.rb:27–52,93–113`). It caps local Nix build jobs by inherited max-jobs
and available memory/8192 MiB estimate (`66–90`). It preserves selected tests,
but there is no measured speedup here and the reported WebUI build/setup cost
is small compared with browser runtime. It is not the preferred first change.

Runner script concurrency is `min(testScriptJobs, selected_script_count)`
(`test_evaluator.rb:589–594`); metadata defaults `testScriptJobs` to 1
(`nix/lib.nix:121,136`). The WebUI parent defines many independent scripts and
does not declare a script-jobs override in its inspected top-level definition.
Do not increase browser parallelism casually: scripts share a cluster and
database fixtures. The minimal recommendation leaves that behavior unchanged.

No explicit binary-cache setup, Nix `max-jobs` override or cache upload step
appears in this workflow. Builds inherit runner/daemon settings. Whole-repository
first-party source inputs (`packages/ruby-source-gem-config.nix:30–39`,
`nixos/overlays/default.nix:51–76`) and revision-labelled aggregate source
(`packages/source/default.nix:15–26`) can invalidate outputs across source heads.
The API environment also uses the revision in its name
(`packages/api/common.nix:11–17`). This establishes dependency coupling, not its
runtime cost, missing substitutions, or repeated heavy derivations. Those require
implementer0's actual logs; no cache audit/build was performed here.

Timeouts: one self-hosted workflow job, 780 minutes total; test step 720 minutes
(`ci.yml:43–47,169–174`). Runner default machine-command timeout is 900 seconds
(`cli/app.rb:112–116`); individual scenarios may override it. Stop-on-failure is
false by default and only stops scheduling after a parent has an unexpected
result (`executor.rb:200–205`), not on every expected-failure example.

## Correlation with supplied run evidence

The following are implementer0's log findings, not independent timing reads.
The accepted timing/artifact evidence is [run-findings.md](run-findings.md).

| Run | Actual selection | Scripts / parents |
| --- | --- | --- |
| 45903067333 | Full: `api/db/seeds/test.nix` | 137 / 119 |
| 46230309922 | Full: `packages/libnodectld/Gemfile.lock` | 139 / 120 |
| 46193471520 | Full: `api/db/migrate/20261125120000_add_vps_evidence.rb` | 139 / 121 |
| 46005898765 | Selected: `admin,node,nodectl,tx`; one runtime path; six WebUI scripts | 27 / 22 |
| 46068555665 | Selected: eleven domain/script tags; nine runtime paths; eight WebUI scripts | 107 / 100 |

The first three reasons match `full` policy. The last two demonstrate actual
subset execution; the larger 107-script selection is broad policy, not a
failure to forward the filter. Implementer0 found no actual zero-match fallback
in these samples. Shell-body log echoes must not be counted as fallback events.

Implementer0's final artifact evidence for run 46230309922 confirms WebUI
dispatch at 12:01:49Z, first script at 12:04:58Z, 19 sequential scripts ending
at 15:32:28Z and parent completion at 15:33:15Z: 211.44 minutes occupied, with
a 2h14m41s tail after all other tests and only 3m09s build/setup before the first
script. The successful
full baseline also had a 160.54-minute WebUI execution and about 2h09 tail.
These support earlier scheduling of the long selected parent. They do not
demonstrate a general build-cache bottleneck. Pre-job delay and occupied-job
time remain separate; source selection cannot explain time waiting for a
self-hosted runner.

## Proven gaps versus policy insufficiency and hypotheses

### Reproducible correctness gaps, outside the slow-run cause

- **Push trigger omissions:** tracked runtime directory `download_mounter/` and
  invoked wrapper `test-runner.sh` are absent from `ci.yml:5–20`. A push changing
  only either path does not trigger this workflow, so the conservative unknown
  runtime fallback is never reached. `VERSION` is also consumed by the overlay
  but absent from these paths. Add intended runtime/build entrypoints to the
  trigger; add a direct download-mounter mapping if desired, otherwise retain
  full unknown fallback. This omission does not cause excessive full runs.
- **Empty baseline case:** manual `auto` on the current default head, or a
  push with missing/zero/unavailable before whose head equals fetched default,
  computes `base=HEAD`; the diff is empty and the selector skips. Verified
  merge-base of inspected HEAD and matching `origin/master` is that HEAD; the
  isolated selector returns skip for its empty path list. The workflow's full
  fallback tests only missing base, not a self-base. This is a coverage gap for
  default-branch before-unavailable cases, and ambiguous behavior for manual
  auto, not evidence of broken subset selection in the sampled runs. Define
  the intended auto baseline and conservatively use full when none represents
  changes needing verification. Do not unconditionally treat all empty diffs
  as failures: legitimate no-change/new-branch cases exist.

### Policy/ordering insufficiency supported by evidence

- Random parent dispatch can put the longest selected WebUI parent late.
  Earlier dispatch is the narrowest proposed performance package with no
  coverage reduction. Likely files are pinned OS `executor.rb` queue ordering,
  its existing executor specs, and documentation/configuration for a general
  ordering policy; vpsAdmin may need an explicit CI preference/metadata only
  if the chosen general interface requires it. No parent-order CLI option
  exists in the inspected test options. Architect owns the final interface.
- Broad tag unions are correct under current rules but sometimes exceed the
  README's migration-specific example. Narrowing them is a coverage-policy
  decision that needs affected-area reasoning and exact inventory comparison;
  it should follow scheduling improvements, not be presented as a selector fix.

### Unmeasured candidates and constraints

- Repeated snapshot/metadata work occurs in preview and execution. Logs show
  two source-wrapper builds, but this alone does not justify a new runner API
  or shared mutable manifest/cache.
- Prebuild may improve build/runtime resource separation; measured benefit is
  unestablished. It already avoids unselected parents and cannot remove the
  browser script runtime.
- A workflow concurrency group could reduce superseded queue work, but ordinary
  latest-only semantics can drop coverage: push A changes path X; push B changes
  Y; cancel A; B only selects Y. Preserve accumulated unvalidated paths or use a
  justified tested baseline/full superseding run. Exact-input duplicate removal
  is narrower, but equality must include effective selection/event inputs,
  not just source SHA. No cancellation policy change is authorized here.
- Shared actions float at staging; runner host cache/concurrency configuration
  and actual effective action SHAs are not established by the checked-in
  vpsAdmin workflow. No broad runner/host audit is needed to deliver this report.

## Proposed first package and acceptance boundaries

Implement an architect-approved way to dispatch the selected long WebUI parent
early within the existing runner, without changing selected inventory, resource
admission, scripts, retry semantics, expected-failure handling or CI full/skip
fallbacks. Keep a general-purpose OS runner interface rather than embedding
vpsAdmin policy in it. Test ordering deterministically in existing executor
tests, including absent/unselected priority entries and existing resource limits;
compare selected inventories and result accounting before/after. An eventual
single representative approved CI run should measure occupied time and tail,
separately from queue delay; no speedup claim precedes that result.

Trigger/auto-baseline corrections can be a separate small correctness package
with source-level event/base cases. They do not need a new performance campaign.
Leave tag narrowing, split jobs, browser concurrency and cache redesign as
follow-up proposals unless existing evidence establishes a specific need.

No source deliverable, commit, deployment or integration is part of this
investigation. Lead owns plan/state/tracking commits and acceptance; architect0
owns synthesis. Package is ready for acceptance, with capacity available after
that report. Remaining timing/artifact ownership stays with implementer0.
