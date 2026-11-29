# VPS backup perex removal — P1 evidence

Owner: implementer0. Source and KB feature branches are session-owned; no merge,
deployment, cluster or production KB write is authorized or performed.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-backup-perex-removal/>.
Lead owns plan/state/portal and acceptance; architect0 owns [design.md](design.md).

Current package is P2, the approved refresh onto fixed source target
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`. Current published heads are
vpsadmin `8df386afd5c32d8c03589fa4bd60f77509780a90` and KB
`cd939375d64870264f2a934125001326699771e7`. Source quick checks, required hooks
and the full refreshed Composer suite pass. Retained reviewer0's final refreshed
assessment completed with no findings. Final KB static check and final-head
focused browser verification passed. P2 postrun input/freshness/resource evidence
is complete and accepted. The lead completed approved ordinary fast-forward
integration/push of both exact final heads into their remote `master` branches,
with remote equality/ancestry proof and both claims released. Current final P3
receipt and master-run inventory are at the end. Broader CI remains runtime-owned;
deployment remains unapproved and the UI is undeployed. No session lifecycle
action was requested or performed.
Original P1 review/check/browser receipts and exact ranges below remain intact;
they are not relabeled as tests of the new heads. Complete current P2 packet is
at the end. This member has performed no default integration or deployment.

## Intended result and source boundary

- Remove the complete capability/admin-gated per-VPS perex from
  `webui/forms/backup.forms.php`. Preserve the snapshot renderer, original VPS
  headings, filters and actions. Dataset settings retain the cleanup form.
- Correct `docs/webui-backup-cleanup.md` by deleting only the false VPS-backups
  entry-point sentence and reflowing the following sentence. Lead applied
  required user-facing writing and pinned English Humanizer directly.
- Adjust the existing administrator Playwright scenario in
  `tests/playwright/webui/specs/storage-backup-export.spec.cjs`: assert the
  shortcut is absent; directly open the root dataset confirmation with
  `recursive=1` and preserve the unchecked-recursion assertion. The existing
  storage fixture exposes this ID as `s.vps.backup.datasetId`
  (`tests/suite/webui.nix:4453`). No mirrored test framework is added.
- Mandatory WebUI i18n hook requires generated
  `webui/lang/locale/vpsAdmin.pot` reference/order refresh. Lead accepted this
  fourth file after the first commit attempt demonstrated staleness. No msgid
  or translation change is intended; generation uses `lang/scripts/locales-update`
  from the declared webui shell. Architect notified to reconcile the brief.
- React has no equivalent introductory perex. Its cleanup component remains in
  dataset Plans/settings. No React branch or edit is included.

## P1 original repositories, publication and complete history

| Repository | Feature branch | Exact base | Final head |
| --- | --- | --- | --- |
| `vpsfreecz/vpsadmin` | `2026-11-29-backup-perex-removal` | `e1ec33c7090c4d1cb94c0955f945c41a62604e87` | `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84` |
| `vpsfreecz/vpsfree-kb-contracts` | `2026-11-29-backup-perex-removal` | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` | `eb203c271a3154d77e62cbeccd7c7dfed10cbe08` |

Both are registered under `worktrees/2026-11-29-backup-perex-removal/` and use
canonical SSH remotes. A fresh vpsadmin fetch before commit confirmed the base
still equals `origin/master`; a fresh KB fetch also confirmed its exact base.
Portal comparisons captured both base/head pairs shown above.

Complete vpsadmin base-to-head series (one logical commit):
`0e6c892e8543fcd8ede0769ad8bb9761f90d1e84 webui: remove backup cleanup perex from VPS backups`.
Final diff: four paths listed above, **16 insertions / 25 deletions**. No
superseded approach, compatibility path, migration or repeated dependency update
exists in this series. The three-file source diff at the committed head matches
the tested SHA-256 below. Both project worktrees are clean.

Complete KB base-to-head series (one mechanical pin commit):
`eb203c271a3154d77e62cbeccd7c7dfed10cbe08 contract: pin removal of the VPS backup cleanup perex`.
Final diff is exactly `flake.nix`, `flake.lock`, `captures.json`,
`contract/navigation.yml` and `contract/pages.yml`: **8 insertions / 8 deletions**.
Four declarative revision fields were updated once; `nix flake update vpsadmin`
generated only that input's locked/original revision, timestamp and NAR hash.
No other input graph node changed. The vpsAdmin source NAR hash is
`sha256-fSlDJQNqTzvu55B6EPxoMW3V+RfdZDnXJoRHmERUyds=`;
KB lock SHA-256 is `555728a905df5142485b0f672969fdb180de007ebc27e2a707121d3995e2b64f`.
No fingerprints, controls, page bodies, scenarios or screenshots changed.

vpsadmin push effects reconciled: ambient-shell push session 76308 exited 1
before mutation on an Overcommit signature refusal. The same feature push from
the declared root Nix shell (session 49671) exited 0 and created the branch.
Fresh `git ls-remote` proved feature head equality with the exact vpsadmin SHA
above and master still at its base. KB push session 79971 exited 0 and created
its feature branch. Fresh `git ls-remote` likewise proved KB feature equality
with the exact KB SHA above and master still at its base. Neither repository
requires a PR; none was created. Defaults were not
modified.

No migrations, persisted-state conversions, API/protocol/SDK changes, downstream
deployment pins, or supported migration boundaries are introduced. No obsolete
implementation approaches remain in either final history. KB vpsadmin feature
pinning is one logical update stream represented by one final commit; there are
no repeated updates, superseded pins or retained historical boundaries needing
consolidation. No rebase/history refresh or migration rewrite occurred.

## Completed quick checks and preparation

- `git diff --check`: passes for the source change.
- `nix develop .#webui --command php -l forms/backup.forms.php`: passes.
- Pinned nixpkgs Node 24.22.3:
  `/nix/store/grckd44hm0r9lyyjwhw44nydki0k88sw-nodejs-24.22.3/bin/node --check tests/playwright/webui/specs/storage-backup-export.spec.cjs`:
  passes. Output selected via this repository's pinned nixpkgs input.
- Focused existing regression batch:
  `nix develop .#webui --command bash -c 'composer install && composer test -- --filter DatasetDisableBackupsTest'`:
  passes, **12 tests / 143 assertions**, exit 0 in 10 seconds. Lead-owned native
  operation `f1487f23e67a4216999476cfeb9d5341`, tool session 5712 joined;
  log `phpunit-cleanup.log`. Source patch identity before generated catalog:
  SHA-256 `18b1e20153958c6f0509073d9c7053f02b4eb49838503bb742233c6a953fa439`
  for `git diff` of the three owned files.
- Root hook preparation:
  `nix develop .#vpsadmin --command bash -c 'overcommit --sign && overcommit --install'`:
  passed, operation `7bf42d58ec74499292593fdc5d9bb009`, session 65335 joined,
  log `hook-preparation.log`. Worktree add initially finished Git checkout but
  failed unsigned post-checkout hook; registration was reconciled by re-adding
  the existing exact worktree with `--no-fetch`, preserving branch/files.
- First commit attempt failed safely, creating no commit. Nixfmt,
  MigrationSpecs and PhpCsFixer passed; WebUI i18n identified required POT
  regeneration; API i18n lacked `api/.gems` dependencies. Declared `.#api`
  shell preparation passed: operation `830aa963d73e458b9f44f21a6b22a54c`,
  session 94929 joined, exit 0 in 60 seconds; 34 dependencies / 122 gems.
  Hooks are not bypassed.
  `locales-update` produced only POT and equivalent Czech PO reference/order
  changes, with no compiled MO change. The newly generated PO-only metadata was
  restored to its pre-generation version, retaining the accepted four-file
  boundary. PHPUnit's owned untracked cache was removed after its completed run.
  `nix develop .#webui --command lang/scripts/locales-health` then passed.
- Normal commit retry through `nix develop .#vpsadmin --command git commit -F ...`
  passed all mandatory precommit hooks (Nixfmt, MigrationSpecs, PhpCsFixer,
  WebUI i18n, API i18n) and commit-message hooks. Tool session 83064 joined,
  exit 0; parent observed this same existing command when it exceeded the quick
  expectation. No precise elapsed receipt was captured; no transferable
  completion interface existed, and lead accepted that monitor-skill fallback. Advisory message width
  warning at 72 columns did not violate the required 80-column maximum.
- Direct bounded semantic contract check:
  `ruby tools/check-contract.rb --vpsadmin-source /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-backup-perex-removal/vpsadmin`:
  passes, **47 controls / 38 paths / 35 capture concepts / 3 semantic selectors**.
  This supplements exact-feature pinning and the required `bin/check`.

## Documentation and KB impact

Feature behavior for developers/operators remains in
`vpsadmin/docs/webui-backup-cleanup.md`, linked from `docs/README.md`; the
entry-point correction is the smallest useful change. Storage safety, failure,
compatibility and recovery content stays in the existing cleanup and storage
documentation. Individual checks and exact revisions belong in this evidence,
not product documentation. No new operations or upgrade guide is useful for a
presentation-only deletion; a code revert restores the shortcut without data
conversion or deployment ordering.

Canonical workflow read: `vpsfree-kb-contracts/docs/webui-change-workflow.md`.
Keep semantic IDs `backups.vps` and `backups.vps.open`. Their path still means
opening the existing VPS backup list. The removed block has no semantic ID.

Reviewed navigation/capture bindings for pages: Czech `navody:vps:zalohy`,
`navody:vps:obnova_webu_zo_zalohy`, `navody:vps:exporty`; English
`manuals:vps:backups`, `manuals:vps:exports`,
`manuals:vps:vpsadminos:storage`. No label, route or member-visible navigation
meaning changes. No page body change or publication is warranted by this delta.

Capture concepts `exports/backup-export-list`, `restore-backups/backup-list`
and `backups/vps-backups` share `/?page=backup&action=vps`. The source/fixture
role assessment establishes no image impact, separately from green fingerprints:

- `runner/capture.cjs:79` logs in before fixtures/scenarios.
- `lib/browser.cjs:129` uses `cluster.account()`;
  `lib/connection.cjs:188` defaults to `test-user1`.
- `cluster/default-config.json:195` sets that member to level 1.
- `scenarios/storage.cjs:22–29` captures all three concepts without switching
  browser identity; fixture preparation does not switch it either.
- PHP `dataset_disable_backups_available()` rejects a non-admin before the
  capability lookup. The removed branch never rendered in these Czech/English
  member captures. Architect and lead accepted preserving all existing images.

Exact-feature pinning and publication are complete. `git diff --check` passed
for the KB commit. This repository declares no hook framework and has only
sample hooks. Required `nix develop -c bin/check` **passed, exit 0**, at exact
KB head `eb203c271a3154d77e62cbeccd7c7dfed10cbe08` and the lock identity above.
Lead reported native operation `192fcedd4d754b0c8e31f228775b8a33`, elapsed
**1118 seconds**, tool session **34718 joined/quiescent**. All groups completed
with zero failures, errors or skips. Final checks established:

- Navigation: 47 controls / 38 paths / 35 capture concepts / 3 selectors.
- Annotations: 98 bindings / 9 exceptions.
- Pages: 4 pages / 8 variants / 12 tests / 21 executable samples.
- Inventory: 60 concepts / 120 variants / 120 PNGs.

The quiet interval followed four passing groups (109 runs / 1312 assertions,
19 / 150, 45 / 1495 and 10 / 343). Source-only diagnosis identified the next
`test-runtime-verify.rb` group, including six captured full Nix configuration
evaluations with no per-evaluation timeout; no duplicate run or interruption was
used. The retained-socket failure text within the passing 45-run fixture group
does not contradict its successful native result. Full log location is to be
treated as unverified: no separate log file was supplied or verified. The
authoritative completion evidence is registered operation
`192fcedd4d754b0c8e31f228775b8a33`, its exact command tool session `34718`,
terminal exit 0/quiescence and the reported group/inventory results. Complete
utility output remains runtime-owned; availability of a separate full-output
artifact is an explicit minor evidence-storage limitation. No duplicate log
observation or passing-check rerun was performed to manufacture an artifact.

## Hosted CI identities

All vpsadmin runs below are attempt 1 at
`0e6c892e8543fcd8ede0769ad8bb9761f90d1e84`, obtained through bounded GitHub
inventory/API reads and sent to lead for runtime observation:

| Workflow | Workflow ID | Run ID | Status at inventory |
| --- | --- | --- | --- |
| i18n health | `307073542` | [46248374312](https://github.com/vpsfreecz/vpsadmin/actions/runs/46248374312) | Success (lead runtime observation) |
| CI | `228803702` | [46248374306](https://github.com/vpsfreecz/vpsadmin/actions/runs/46248374306) | Queued |
| Webui PHPUnit | `283542743` | [46248374311](https://github.com/vpsfreecz/vpsadmin/actions/runs/46248374311) | Success (lead runtime observation) |

Lead confirmed `runtime-ci` registration for all three exact runs.
KB bounded publication inventory at `eb203c271a3154d77e62cbeccd7c7dfed10cbe08`:
Check workflow `330789667`, run
[46248445402](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46248445402)
**succeeded at the exact KB head** (lead runtime observation). Managed page runtime workflow `336079991`, run
[46248445333](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46248445333)
was queued. Lead verified both attempt 1 and registered exact `runtime-ci`
observations. No result is inferred from inventory statuses.

## Review and longer verification

All intended changes are committed and published. Source quick checks and the
full monitored KB static check pass. [Independent final review](review.md)
completed with **no findings** across both complete ranges, full histories,
migration inventory and documentation placement. Focused browser verification
subsequently passed as recorded below. No source fixes or review rerun were
needed for this tested result. Exact-target ancestry/impact assessment remains
separate integration preparation; lead owns acceptance and implementer0 retains
current-package failure ownership.

Metadata-only coverage assessment establishes that existing vpsadmin
CI run `46248374306`, attempt 1 at the exact source head, includes the focused
browser script. `tests/ci-selection.yml` maps the changed PHP form and existing
spec to `webui-storage-backup-export`, `storage` and `storage-backup`; POT metadata
maps to broad `webui`. The selector unions these tags; docs are skipped. Thus
the expected filter for the four-file range is
`tag=ci && (tag=storage || tag=storage-backup || tag=webui || tag=webui-storage-backup-export)`.
`tests/ci-tags.nix`, `tests/make-test.nix` and `tests/suite/webui.nix` attach the
corresponding script/test tags including `ci`. Full fallback also includes it.
No selection test, CI/log polling or new check was run for this assessment.

Reuse the existing exact-head CI result once its **Preview selected tests**
step/job summary lists `webui#storage-backup-export` and its **Run tests** step
log establishes `Script 'webui#storage-backup-export' successful in ... seconds`.
The workflow tees runner stdout into `$TEST_RUNNER_STATE_DIR/test.log`, while
the GitHub step retains that success line on green runs. Full log artifacts are
uploaded only for failure/cancellation, so do not require a nonexistent success
artifact or infer per-script completion from the aggregate result alone.
`tests/suite/webui.nix:5095–5107` binds this script to the modified existing spec.
This supplies the accepted browser coverage without a duplicate local VM run.

If the existing hosted result cannot establish this focused coverage, the
accepted fallback native browser argv is:

```json
["./test-runner.sh", "test", "--jobs", "1", "--state-dir", "/tmp/2026-11-29-backup-perex-removal-browser-90166f6b", "webui#storage-backup-export"]
```

Run from the session vpsadmin worktree at
`0e6c892e8543fcd8ede0769ad8bb9761f90d1e84`, with its committed `flake.lock`
and no source edits. The unique state root must be new/owned by this invocation;
it avoids shared default `/tmp/os-test-runner` state. The pinned runner's
`test-runner/lib/test-runner/cli/app.rb` declares `--state-dir` for logs/state
and `--jobs` for scheduling; normal destructive disk disposal remains its
declared default. No custom runner or unrelated script selection is proposed.
Record its full log and resulting native runner artifacts beneath the owned
state root. Lead owns monitor registration/launch after final review.
At that prelaunch snapshot, vpsadmin CI and KB Managed page runtime remained
queued. The accepted local fallback subsequently passed as recorded below;
runtime observation retains ownership of hosted CI status.

### Bounded queue diagnosis, 2026-11-29

Following the lead's 15:16Z snapshot (both runs still queued more than five
hours after registration), one bounded read of the exact attempt-1 jobs and
runner metadata established:

| Exact job | Created UTC | Required labels | State / assignment |
| --- | --- | --- | --- |
| vpsadmin CI [141300640214](https://github.com/vpsfreecz/vpsadmin/actions/runs/46248374306/job/141300640214) | 09:38:05 | `self-hosted` | Queued; runner ID 0, empty name/group, no steps |
| KB managed runtime [141300876858](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46248445333/job/141300876858) | 09:39:02 | `self-hosted` | Queued; runner ID 0, empty name/group, no steps |

Both committed workflows declare `runs-on: self-hosted`. Ordinary repository
runner-list APIs succeeded for both repositories and returned
`total_count: 0`, `runners: []`. The evidence shows a runner-assignment wait;
neither job is executing a build or test. No repository-visible eligible runner
is registered. The exact organization-shared availability/policy cause remains
unknown: both organization runner-list and runner-group APIs refused HTTP 403,
requiring organization-admin or runners/runner-groups permission. No broader
authentication scope was requested or changed.

The shortest existing route to storage-browser proof that does not depend on
this queue is the accepted focused local command above, through lead-owned
monitoring in the session's own disposable state root. The lead may select that
fallback after checking local resource availability; runner administration or
changes to other sessions/machines are unnecessary to the package. Existing
hosted observers remain authoritative for CI status. No CI/log polling loop,
selection test, rerun, cancellation, runner mutation or local test launch was
performed for this diagnosis.

### Focused local fallback preflight, 2026-11-29 15:18:58Z

Read-only preflight found no source, ownership or observed runtime-capacity
blocker to lead submission of the accepted focused command:

- Exact vpsadmin HEAD remains `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84`;
  `git status --porcelain=v1` is empty.
- Working and committed `flake.lock` both hash to
  `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
  It pins vpsAdminOS `e9d55bada43c888ae91139d549d156a0831817de`, NAR hash
  `sha256-mKPHl/SUrgVdGjVvfv2+N06pGYo8F7vRZIPp7bgfFNA=`; other input identity
  is bound by that unchanged lockfile.
- `/tmp/2026-11-29-backup-perex-removal-browser-90166f6b` does not exist,
  including as a symlink. Its `/tmp` parent is root-owned mode 1777.
- The test framework conservatively sums all three declared machines even
  though this script prepares only node1: services 8192 MiB / 8 vCPU, node1
  and node2 each 8192 MiB / 4 vCPU. Request: **24576 MiB RAM, 24576 MiB shm,
  16 vCPU**. Sources are `tests/machines/cluster/mk-cluster.nix`,
  `tests/configs/nixos/vpsadmin-services.nix` and pinned framework
  `tests/make-test.nix:341–358`.
- Snapshot MemAvailable was 56728676 KiB; `/dev/shm` had 37010878464 bytes
  free. Default 8192 MiB reserves leave **47207 MiB RAM** and **27104 MiB
  shm**, above the complete request. Shared-memory margin after that reserve
  and request is **2528 MiB**. There are 64 effective CPUs; default CPU
  admission factor 1.5 gives 96. No tighter cgroup memory/CPU maximum or
  `TEST_RUNNER_*` capacity override was present. `/dev/kvm` is readable/writable.
- `/tmp` and `/nix/store` share the root filesystem with **165845499904 bytes
  (154.46 GiB) available**, and 41519525 free disk inodes. Declared node tanks
  total 40 GiB apparent size, leaving 114.46 GiB before the services image,
  closure copies and build scratch. The services image is `diskSize = auto`
  plus 512 MiB additional space; a strict construction-time disk bound was
  not measured by this non-building preflight.

The pinned runner samples memory/cgroup/shm/CPU availability and uses the
default reserves above. Its scheduling policy can run one oversized test alone
with a warning, so this independent positive fit matters; it is not a hard
resource-isolation guarantee. Admission uses live resource samples, not an
exclusive host reservation. This command keeps `--jobs 1` and default
`--prebuild=false`; no extra preparation campaign is proposed. Future concurrent
use can change availability, particularly the smaller shm margin.

Conclusion: **safe to submit the existing focused command on the observed
capacity; no concrete capacity insufficiency identified**. Lead owns launch and
monitoring; preserve the existing unexpected-kernel-build/source-mismatch
escalations. Browser behavior was unverified at preflight; its later passing
result is recorded below. The UI is not deployed.
No build, test, VM launch, directory creation or resource mutation was performed
for preflight.

### Focused browser operation — terminal PASS

Lead accepted the preflight with its stated shm and construction-disk limits,
then submitted the exact focused argv above at the unchanged source/lock
identity. Registered operation: `8ea0c71be6ac4b9dbde50c93d1caa4c4`.
Fresh native Luna/low watcher:
`01a227e5-c909-7000-b75a-ce1710e476d3`; lead verified running launch and turn
receipts. The watcher owned command execution and log observation; no duplicate
run or log observer was started. Lead accepted **PASS, exit 0**, exact command
tool session **52420 joined/quiescent**, and targeted log
[browser-check.log](browser-check.log). The run selected only
`webui#storage-backup-export`. Accepted native results:

- Browser example passed in **506.07 seconds**.
- `webui#storage-backup-export` script successful in **991.74 seconds**.
- Final test/run success in **1336.29 / 1336.3 seconds**.
- Runner wall timestamps: **16:22:32–16:44:48 +0100** on 2026-11-29.

Watcher-reported elapsed `2700000ms` is a separate measurement from the native
runner wall interval and is not used as the test duration. No product defect or
rerun is inferred from that difference. Browser verification now passes at
unchanged reviewed source `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84` with the
unchanged vpsadmin lock identity above. The UI is not deployed. No full backend
campaign, deployment or merge-readiness claim is made.

### Postrun freshness and owned effects, 2026-11-29 15:47Z

Both worktrees remain clean at their exact recorded feature heads, with the
same lock SHA-256 values. Fresh `git ls-remote` results:

| Repository | Remote feature | Remote master |
| --- | --- | --- |
| vpsadmin | `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84` | `426c87cabd524bb37f37d9f2aa80b1eb35fcd601` |
| vpsfree-kb-contracts | `eb203c271a3154d77e62cbeccd7c7dfed10cbe08` | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` |

vpsadmin master has moved from the reviewed/tested base
`e1ec33c7090c4d1cb94c0955f945c41a62604e87`. The new default object was not
available locally for ancestry assessment; no fetch/rebase/merge/push, KB repin
or source edit was performed. Preserve both original reviewed ranges. Later
lead-owned preparation first assesses ancestry and impact before deciding
whether a refresh or new equivalence/check evidence is required. No integration
approval currently exists.

Inspection was restricted to this operation's state root
`/tmp/2026-11-29-backup-perex-removal-browser-90166f6b` and the PIDs explicitly
recorded in its normal machine logs/pidfiles:

- `os-test-webui-fd1a3b33/test-result.txt` contains `expected_success`.
- Services QEMU PID **2586620** and node1 QEMU PID **2586847** are absent
  from `/proc`. Their logs record `qemu_exit STATUS: 0`, normal stop and
  `destroy`; node2 has no QEMU launch record.
- Retained virtiofs pidfiles refer to **2586625** and **2586371**, both absent
  from `/proc`. Own virtiofs logs record client disconnect and shutdown.
- The runner `.lock` has no corresponding held-lock record in `/proc/locks`.
  No VM disks or socket files remain beneath the owned state root. Native
  destructive cleanup completed for the recorded resources; no known VM or
  process effects remain. No global process scan was used.
- Retained disposable artifacts are **11 logs, 1 terminal result, 1 immutable
  configuration symlink, 1 unlocked lockfile and 2 stale pid records**:
  **1732608 allocated bytes / 1684690 logical bytes**. Configuration target:
  `/nix/store/id6258h8a13pvjnf9cr9bs1c9yy04prg-os-test-vpsadmin-webui.json`.
  Relevant run toplevels were services
  `/nix/store/ahq27bnfw0svq3rmhicv3n7jx91kf77y-nixos-system-vpsadmin-services-26.05pre-git`
  and node1
  `/nix/store/2aqdpl7s177iv4nifrznapcrfwl5vf1l-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba`.

No retained files were removed, no peer resource was inspected or changed, and
no session/machine lifecycle action was invoked. Broad hosted vpsadmin CI and KB
managed-runtime observations remain runtime-owned and are not duplicated here.

## P2 — fixed-target branch refresh (in progress)

Lead accepted P1 and allocated this package after explicit capacity confirmation.
The appended architect brief in [design.md](design.md) is accepted. Fixed source
target is `426c87cabd524bb37f37d9f2aa80b1eb35fcd601`; subsequent remote target
changes are outside this refresh. No merge/deployment approval is implied.

Original reviewed/tested ranges and their receipts above remain authoritative
for those old heads. Ordinary published lightweight recovery tags preserve
exact old revision accessibility without adding feature-branch registrations
or new delivery obligations:

- vpsadmin `refs/tags/2026-11-29-backup-perex-removal-reviewed-0e6c892e`
  → `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84`.
- KB `refs/tags/2026-11-29-backup-perex-removal-reviewed-eb203c2`
  → `eb203c271a3154d77e62cbeccd7c7dfed10cbe08`.

Source rebase completed cleanly and without repairs:

```text
git rebase --onto 426c87cabd524bb37f37d9f2aa80b1eb35fcd601 \
  e1ec33c7090c4d1cb94c0955f945c41a62604e87 \
  2026-11-29-backup-perex-removal
```

New source head: `8df386afd5c32d8c03589fa4bd60f77509780a90`, one unchanged
four-file feature commit above the fixed target. `git range-diff` reports
`1: 0e6c892e8 = 1: 8df386afd`. Both stable patch IDs are
`4800132ad860d5136e44c2c0e532d276cd462610`. The old/new feature-head diff is
exactly `webui/composer.lock` and `webui/php-packages.nix` (9 insertions /
9 deletions), matching the sole baseline dependency update. Those two files
match the fixed target byte for byte. No conflicts, source changes, migrations,
obsolete approaches or extra commits were introduced by replay. Whitespace and
existing JS syntax checks pass for this final source.

Changed input identities:

- Source `flake.lock` remains
  `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- New `webui/composer.lock` SHA-256:
  `5ccb87f343bb9ccb00badb2ef94455beaebde476c4fa0687890da2c1c70496f9`.
- New `webui/php-packages.nix` SHA-256:
  `61e8a34376fedc22b76bfe117382ddee62243f27afda2087265bd15197a904db`.

Requested lead-monitored batch: declared root shell
`overcommit --diff 426c87cabd524bb37f37d9f2aa80b1eb35fcd601`, followed by
declared WebUI shell PHP syntax, `composer install`, installed parser-version
output and full `composer test`. Installed Overcommit explicitly supports
`--diff` to run normal precommit hooks against the exact feature diff, avoiding
an unrelated whole-repository formatting pass. Commit message is unchanged from
the hook-reviewed original. Check operation:
`ed24c859-a34d-4845-84b9-2780df50eef7`, fresh native watcher receipt verified
by lead; log [refresh-phpunit-hooks.log](refresh-phpunit-hooks.log). This sole
registered operation completed **PASS, exit 0**; exact tool session **44152
joined/quiescent**, reported elapsed **121 seconds**. Lead accepted all required
hooks and PHP syntax. Composer installed/confirmed `nikic/php-parser` **5.10.0**,
revision `95d3450d7b8421795182fb4e310aa3c949423fa7`, from the refreshed lock.
Full PHPUnit **13.4.8** on PHP **8.4.28** passed **235 tests / 1946 assertions**,
with **1 warning and 1 deprecation**. The existing captured log reports counts
and progress markers but no diagnostic message explaining either issue; their
exact meaning and whether either predates this change are therefore unverified.
No baseline/preexisting classification, unrelated fix or passing-suite rerun is
claimed. No affected acceptance failure was reported.

Postcheck `git diff --exit-code HEAD` confirmed no tracked/index mutation. Only
the owned PHPUnit `test-run-history` cache was generated and removed after
terminal quiescence. Source force-with-lease publication then passed (tool
session 77363, exit 0), requiring remote old feature SHA `0e6c892e...` and
publishing `8df386afd5c32d8c03589fa4bd60f77509780a90`. Source recovery tag is
retained. KB lock generation, consolidated commit and publication subsequently
completed as recorded below.

Browser receipt reuse was assessed separately and is **not certified**.
The original exact test configuration, services root image/system, node and
kernel graph remain recorded in P1. The final candidate relevant derivation and
complete input-graph identity have not been established; an unchanged flake lock,
unchanged PHP and `noDev = true` do not prove equivalence. Source revision is
itself an input (`flakeRevision` feeds the vpsadmin overlay). No Nix evaluation
or infrastructure was added solely to chase reuse proof. Stop further reuse
investigation and obtain one focused final-head browser result after refreshed
independent assessment, from hosted exact-head proof or the accepted native
command with new, currently absent state root
`/tmp/2026-11-29-backup-perex-removal-browser-refresh-d7f232e8`.

### P2 final refreshed ranges and review packet

| Repository | Exact final base | Exact published final head | Complete series |
| --- | --- | --- | --- |
| vpsadmin | `426c87cabd524bb37f37d9f2aa80b1eb35fcd601` | `8df386afd5c32d8c03589fa4bd60f77509780a90` | One commit: `webui: remove backup cleanup perex from VPS backups` |
| vpsfree-kb-contracts | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` | `cd939375d64870264f2a934125001326699771e7` | One commit: `contract: pin removal of the VPS backup cleanup perex` |

Final portal comparisons were captured once after these head changes using
explicit known `--base`/`--head`, with no target discovery or source change:

- `dev-session worktree capture-comparison 2026-11-29-backup-perex-removal vpsadmin --as-is --base 426c87cabd524bb37f37d9f2aa80b1eb35fcd601 --head 8df386afd5c32d8c03589fa4bd60f77509780a90`
  returned exit 0 (tool session 72296 joined), receipt
  `{"base":"426c87cabd524bb37f37d9f2aa80b1eb35fcd601","head":"8df386afd5c32d8c03589fa4bd60f77509780a90","baseLabel":"Captured comparison"}`.
- `dev-session worktree capture-comparison 2026-11-29-backup-perex-removal vpsfree-kb-contracts --as-is --base c064b4fe87d66486c5eb8f43cb278a464d8574ab --head cd939375d64870264f2a934125001326699771e7`
  returned exit 0 directly, receipt
  `{"base":"c064b4fe87d66486c5eb8f43cb278a464d8574ab","head":"cd939375d64870264f2a934125001326699771e7","baseLabel":"Captured comparison"}`.

These persist under each repository's portal comparison. Initial registration
bases remain original source `e1ec33c7090c4d1cb94c0955f945c41a62604e87` and KB
`c064b4fe87d66486c5eb8f43cb278a464d8574ab`; no manual portal edit was performed.

Original reviewed/tested pairs are retained unchanged:
`e1ec33c7090c4d1cb94c0955f945c41a62604e87..0e6c892e8543fcd8ede0769ad8bb9761f90d1e84`
and
`c064b4fe87d66486c5eb8f43cb278a464d8574ab..eb203c271a3154d77e62cbeccd7c7dfed10cbe08`.
The original [review](review.md) and P1 operation receipts remain their own
evidence; no old nonancestor deployed/tested revision is described as merged.

Source final file inventory remains exactly:
`webui/forms/backup.forms.php`, `docs/webui-backup-cleanup.md`,
`tests/playwright/webui/specs/storage-backup-export.spec.cjs` and
`webui/lang/locale/vpsAdmin.pot` (**16 insertions / 25 deletions**). Beyond the
matching range-diff and stable patch IDs above, the complete old/new feature
diffs are byte-identical, SHA-256
`0eb347349f15eaa15416d3c36e2345d9058ca82c7162310712f57436c295b107`.
The old/new head diff is byte-identical to the exact old-base-to-fixed-target
baseline diff, SHA-256
`01827cbd263144c69bb6981c357a5aaaacc3e39431fb0c454a1614444e0492d8`.
Only the two expected development dependency files differ between feature heads.
The behavioral/docs boundary, safety/compatibility contracts and capture role
conclusion are unchanged. No migrations, transitional paths, new tests,
obsolete approaches or source fix commits exist in the refreshed range.

KB final file inventory remains exactly `flake.nix`, `flake.lock`,
`captures.json`, `contract/navigation.yml` and `contract/pages.yml`
(**8 insertions / 8 deletions**). The existing pin commit was amended,
consolidating the single logical vpsadmin input stream rather than retaining
a superseded follow-up pin commit. KB range-diff shows only the intended exact
source revision/NAR/timestamp update. JSON comparison with the original reviewed
KB lock proves **only `nodes.vpsadmin` changed**; all other graph nodes and
page/media/semantic/capture content are unchanged. No migration or retained
state/consumer boundary requires keeping an intermediate commit. Original exact
revisions remain reachable through the recovery tags above.

Final source pin in all five required places:
`8df386afd5c32d8c03589fa4bd60f77509780a90`, NAR
`sha256-mxP4O879YlOAgkHZ3wgAHgjrJ2Znp6jsbTcm2+lEvj0=`.
Final KB lock SHA-256:
`300840864a3ff1febeeed5bd503a1ead9452995096a885dd9a3e7c7fcb2b8062`.
KB whitespace passes; no hook framework is declared. The full exact-pin
`nix develop -c bin/check` is registered once at
`cd939375d64870264f2a934125001326699771e7`, operation
`ad870a0f-b252-4c13-a121-119a473e7047`. Fresh Luna/low watcher
`01a2280f-3a39-7e70-8870-bfc033507902` has lead-verified launch/turn receipts;
complete log [refresh-kb-contract-check.log](refresh-kb-contract-check.log) is
present. Lead accepted **PASS, exit 0**, exact sole command session **14622
joined/quiescent**, reported elapsed **478 seconds**. Passing groups and strict
inventory **60 concepts / 120 language variants / 120 PNGs** were accepted from
the targeted terminal sample. This member did not duplicate command/log
observation or rerun the check.

Both worktrees are clean. Source force-push session **77363** and KB force-push
session **68220** exited 0 with explicit expected-old-SHA leases. Fresh remote
feature queries proved equality with both final heads; fresh tag queries
proved both original recovery revisions. Default refs were not modified, and
later default advancement is not chased by this fixed-target package.

After confirmed branch supersession, bounded same-branch workflow inventory
and exact-run rechecks identified these cancelable old-head runs:

- vpsadmin old `0e6c892e...`: **46248374306**, in progress; cancellation
  request accepted, exit 0.
- KB old `eb203c2...`: **46248445333**, queued; cancellation request
  accepted, exit 0.

Lead subsequently confirmed terminal **CANCELLED** receipts for both old runs.
These intentional supersession outcomes are not product-test failures.
Completed old runs and all current-head/unrelated runs were left unchanged.
New run IDs were sent to lead for exact runtime registration:

| Repository/head | Workflow ID / name | Run ID | Publication snapshot |
| --- | --- | --- | --- |
| source `8df386af...` | `228803702` CI | `46281873289` | Queued |
| source `8df386af...` | `307073542` i18n health | `46281873272` | Success (lead runtime receipt) |
| source `8df386af...` | `283542743` Webui PHPUnit | `46281873263` | Success (lead runtime receipt) |
| KB `cd939375...` | `330789667` Check | `46282005725` | Queued |
| KB `cd939375...` | `336079991` Managed page runtime | `46282005844` | Queued |

No CI polling loop or duplicate watcher is running in this member thread.
Lead confirmed exact-head runtime-ci registration for all new source/KB runs.
Lead accepted retained reviewer0's bounded final refreshed-history assessment
with **no findings**, appended in [review.md](review.md). The independent result
confirms byte/range/stable-patch-ID equivalence, the development-only baseline,
one consolidated KB pin stream, no migrations/obsolete paths and retained
architecture/documentation/scope conclusions. The packet covers complete
old/new ranges, equivalence and expected baseline difference, final one-pin KB
stream, no migrations and unchanged behavioral/documentation boundary, while
preserving the original report. No new broad app audit is requested.

Refreshed review permits the final-head focused browser check. The native slot
remains owned by KB static operation `ad870a0f-b252-4c13-a121-119a473e7047`;
wait for its terminal result/slot release before the fresh preflight and browser
submission request, if hosted exact-script completion is unavailable. Exact
native proposal:

```json
["./test-runner.sh", "test", "--jobs", "1", "--state-dir", "/tmp/2026-11-29-backup-perex-removal-browser-refresh-d7f232e8", "webui#storage-backup-export"]
```

Use the source worktree at `8df386afd5c32d8c03589fa4bd60f77509780a90` with
source lock SHA-256 `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
The proposed root was observed absent and has not been created by this member.
Implementer0 owns the fresh source/state-root/resource preflight after refreshed
review and availability of the native utility slot; lead coordinates/submits the
browser operation and owns monitoring. No premature resource snapshot is taken
while the static check runs. P1 browser PASS is retained
only at its original source; strict final input/derivation reuse proof was not
established, so no further reuse investigation is proposed. No backend/React or
separate managed-page runtime campaign follows from this dev parser refresh.

### P2 final-head focused browser preflight, 2026-11-29 16:18:50Z

Following accepted refreshed review and terminal KB PASS/native slot release,
the released read-only preflight confirmed:

- Exact clean source HEAD `8df386afd5c32d8c03589fa4bd60f77509780a90`;
  working and HEAD `flake.lock` SHA-256 both remain
  `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- `/tmp/2026-11-29-backup-perex-removal-browser-refresh-d7f232e8` is absent,
  including symlink; parent `/tmp` remains root-owned mode 1777.
- Settled unchanged request: 3 declared machines, **24576 MiB RAM + 24576 MiB
  shm + 16 vCPU**. No requirement/Nix projection investigation was repeated.
- Fresh MemAvailable **55295588 KiB** leaves **45807 MiB** after the default
  8192 MiB reserve. `/dev/shm` free **37010878464 bytes** leaves **27104 MiB**
  after its reserve, giving **2528 MiB** margin over the full request.
- **64 effective CPUs**, no tighter cgroup memory/CPU cap and no
  `TEST_RUNNER_*` capacity overrides; KVM is readable/writable.
- Shared root/store/tmp available **153380532224 bytes (142.85 GiB)** and
  **41097598 free inodes**. Declared node tanks total 40 GiB apparent size;
  about 102.85 GiB remains before the auto-sized services image, closures and
  construction scratch. The previously stated unbounded-construction-size
  limitation and live shm contention limitation remain.

Conclusion: **safe to submit the exact final-head focused argv above on this
observed capacity; no concrete blocker**. Lead owns monitored submission.
No directory/resource mutation, build, test, Nix projection, moving-target
refresh or duplicate CI observation was performed during this preflight.
Browser verification was pending at this preflight; its final passing receipt is
recorded below. The UI is undeployed.

### P2 final-head browser submission and terminal result

Lead accepted the 16:18:50Z preflight without a repeat snapshot and submitted
the exact focused final-head argv/input above as operation
`90d76263-98bc-4d20-8c41-bdbd372b86c4`. Fresh native Luna/low watcher
`01a2281c-9646-7f83-836a-ea4c162e8232` has lead-verified running launch/turn
and selected package/catalog receipts. Full log requested:
`refresh-browser-check.log`; owned state root:
`/tmp/2026-11-29-backup-perex-removal-browser-refresh-d7f232e8`.

The watcher solely owns command execution/log observation; no duplicate run,
log polling, early process sweep or other test campaign is started. Source
`8df386afd5c32d8c03589fa4bd60f77509780a90` and KB
`cd939375d64870264f2a934125001326699771e7` remain sealed; no source/index,
rebase or push change was made while the check ran. Submission was initially
pending; the accepted terminal result is recorded below.
Implementer0 retains current-package failure diagnosis/fixes and the postrun
recorded-resource/input/evidence confirmation after the terminal report. No
merge, deployment or session lifecycle action is authorized/performed.

### P2 final verification/postrun completion, 2026-11-29 16:50Z

Final-head browser operation `90d76263-98bc-4d20-8c41-bdbd372b86c4` completed
**PASS, exit 0**, exact command tool session **39445 joined**, terminal chunk
**7dedc3**. The one selected script was `webui#storage-backup-export`, at source
`8df386afd5c32d8c03589fa4bd60f77509780a90`. Accepted native timing: example
**648.23s**, script **1282.39s**, test **1588.07s**, overall run **1588.1s**.
This supplies final-head proof directly; no old browser-receipt reuse is claimed.

The watcher omitted the requested redirect. **`refresh-browser-check.log` does
not exist**, and no outer `test.log` was retained under the owned state root.
Authoritative overall run/exit evidence remains the durable registered
operation/tool-session output. Existing native artifacts independently preserve
raw browser/example/script completion under
`/tmp/2026-11-29-backup-perex-removal-browser-refresh-d7f232e8/os-test-webui-fd1a3b33/`:

- `test-runner.log:8721–8723` contains:

  ```text
  [2026-11-29 17:37:08 +0100] [1/1] Evaluating 'webui storage backup export browser flow passes Playwright storage, backup, dataset, and export tests'
  [2026-11-29 17:47:56 +0100] [1/1] 'webui storage backup export browser flow passes Playwright storage, backup, dataset, and export tests' succeeded in 648.23s
  [2026-11-29 17:47:56 +0100] Script storage-backup-export finished in 1282.39s
  ```

- `services-shell.log:2578` contains `3 passed (10.7m)`.
- `test-result.txt` contains `expected_success`.

This missing standalone outer log is an explicit artifact-storage limitation;
it is not hidden by fabricating a path or rerunning the passing test.

Exact immutable configuration graph receipt:
`/nix/store/dgh2rryrfsps3r6brhrx59rnmj2f0kra-os-test-vpsadmin-webui.json`,
SHA-256 `4d038f70f6e630a82a384d167cef4c56eac86397d1595fc7333c384ec7fcdd25`.
It records all three declared machines and resource request; selected script
content SHA-256 is
`7577194e180595603889542eb3c6fb57d3459f9b459963f4b46f08544b50fb34`.
Relevant exact store graph roots from that receipt:

- Services system:
  `/nix/store/mc2mr37lns1dg5csdnbj8yjdrc0sbf4p-nixos-system-vpsadmin-services-26.05pre-git`;
  root image `/nix/store/zj2646kiy5vdrg7lcyiji17ybjlhvpk1-nixos-test-disk-image/nixos-test.img`;
  kernel `/nix/store/hmjinny6jrqzx3n3m9wi130ilcq3ciiy-linux-6.12.118/bzImage`;
  initrd `/nix/store/41fmmq30gz7k5qfin9nr3lcynzg6ms2z-initrd-linux-6.12.118/initrd`.
- Node1 system:
  `/nix/store/58x7cm1x61lsz4333y0avfb3r8mdnhq1-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba`;
  squashfs `/nix/store/7d2965lf0sq43zf43z1vm2nc1y1yfn07-squashfs.img`.
- Declared but unstarted node2 system:
  `/nix/store/9grid1mig1y9bq93yq9m2bs61bxr3y4c-vpsadminos-system-vpsadmin-node2-26.05.git.e9d55ba`;
  squashfs `/nix/store/4wbzxc4kbj3yg0r1ldlqlnrzkglmma6l-squashfs.img`.
- Node1/node2 kernel:
  `/nix/store/alkl9mci57k88bzql9n7rh609q9c5d73-linux-6.12.118/bzImage`;
  initrd `/nix/store/c8qldl842pb7j4q060kcj85l5xn9pgl1-initrd/initrd`.
- Selected Playwright suite:
  `/nix/store/dvscj30fzppc794wlccq1rji4fnbn9qw-vpsadmin-webui-playwright-suite`;
  runner `/nix/store/vxrnkidl8iqd7fddm16jigywggi3m2lm-vpsadmin-webui-playwright`;
  browser `/nix/store/jjp4d73gy6qfy887xaadgjyniris28v6-playwright-browsers`.
- Fixture inputs:
  `/nix/store/nhx5765yzci7rp1i0pihkkyxgr4avxkg-storage_topology_fixture.rb` and
  `/nix/store/pvg1ks78s96gh4zxiv75pllx730n3vnw-vpsadmin-webui-browser-fixtures.rb`;
  jq `/nix/store/6xykgw2bgwf1hc3299142m17xf4qzkys-jq-1.8.2-bin`.

Postrun local source and KB worktrees are clean at their sealed final heads;
source lock remains
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`, KB lock
remains `300840864a3ff1febeeed5bd503a1ead9452995096a885dd9a3e7c7fcb2b8062`.
Fresh remote refs confirmed:

| Repository | Feature ref | Target master |
| --- | --- | --- |
| vpsadmin | `8df386afd5c32d8c03589fa4bd60f77509780a90` | `426c87cabd524bb37f37d9f2aa80b1eb35fcd601` |
| KB | `cd939375d64870264f2a934125001326699771e7` | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` |

No baseline moved in this final snapshot; no fetch/rebase/push or target chase
was performed. Both original review/browser receipts and recovery tags remain.

Resource confirmation used only the refresh run's own machine records/pidfiles:
services QEMU **3110178**, node1 QEMU **3110195**, and virtiofs **3110184** /
**3110169** are absent from `/proc`; node2 has no launch. Machine logs show
normal `qemu_exit STATUS: 0`, stop and destroy; virtiofs logs show client
disconnect/shutdown. The owned `.lock` is not held, and no VM disk or socket
files remain beneath this state root. **No known owned VM/process effect
remains.** Native destructive cleanup completed for the recorded resources.
No broad process sweep, peer inspection, file removal or lifecycle action was
used.

Retained disposable state is **11 logs, 1 result file, 1 immutable config
symlink, 1 unlocked lockfile and 2 stale pid records**, **1556480 allocated bytes
/ 1502346 logical bytes**. These artifacts remain in place; no cleanup was
needed to establish quiescence. Full source warning/deprecation messages remain
unavailable in the earlier accepted PHPUnit summary, as already documented;
there is no demonstrated affected acceptance failure. P2 implementation,
quick/full checks, final static contract, refreshed review and final-head browser
criteria are complete. Lead owns acceptance, tracking and integration approval;
no default merge or deployment was authorized/performed.

## P3 — approved integration preparation (complete and accepted)

Lead assigned this bounded package after accepting P2 and recording the user's
explicit approval for `master` in both repositories. Lead alone owns repository
claims and merge/push drivers; implementer0 acquires no claims and does not
integrate default content. Initial fresh remote checks matched both approved
target snapshots and sealed feature heads before preparation:

| Disposable detached target cwd | Exact base | Feature to integrate |
| --- | --- | --- |
| `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-backup-perex-removal/vpsadmin-integration-target` | `426c87cabd524bb37f37d9f2aa80b1eb35fcd601` | `8df386afd5c32d8c03589fa4bd60f77509780a90` |
| `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-backup-perex-removal/vpsfree-kb-contracts-integration-target` | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` | `cd939375d64870264f2a934125001326699771e7` |

Each target was newly created with ordinary `git worktree add --detach` at
the explicit SHA, outside claims. No default/feature ref or peer worktree was
changed. Source creation ran through the declared root Nix environment and its
normal post-checkout hook succeeded. Both checkouts are initially clean and
detached. Repository instructions and workspace Git/commits procedure were read.

Source `.overcommit.yml` enables only PreCommit/CommitMsg overrides. Installed
Overcommit 0.76.0 defaults disable every PostMerge and PrePush plugin; no local
override enables one. The executable generic `post-merge` and `pre-push`
launchers remain installed and still require Ruby/Overcommit and valid trust.
Preparing the root Nix shell's declared Bundler dependencies plus
`overcommit --sign && overcommit --list-hooks` is running under lead-registered
operation `c0e474d4-8e78-4a26-bfe6-8eb25a0ebcac`, fresh native Luna/low launch
receipt verified. Its logging-only exec wrapper preserves status and writes
`integration-source-preparation.log`; the requested core command is unchanged.
Terminal preparation **PASS, exit 0**, sole session **26566 joined/quiescent**,
reported elapsed **41.7 seconds**. Complete
[integration-source-preparation.log](integration-source-preparation.log)
confirms root bundle setup, trust signing and hook listing. Lead accepted this
declared-environment readiness; this member did not duplicate setup.
No API gems, Composer vendor or tests
are required by these empty integration hook groups. KB declares no hook
framework and has no executable Git hooks beyond sample files. Its pinned
environment preparation completed without tests or application commands.
Final readback (session 26876, exit 0) reports `IN_NIX_SHELL=impure`, Git
`/nix/store/1k2lblqlj39azh6wn1sffa2869vrg3mr-git-2.54.0/bin/git`, exact
base `c064b4fe87d66486c5eb8f43cb278a464d8574ab`, and
`detached_clean=true`. The earlier combined preparation ended status 1 only
because an unguarded `git symbolic-ref -q HEAD` reports that status for detached
HEAD; the explicit final readback handles the expected detached state and passes.

Expected ordinary integration commands are supplied for the lead, **not run by
this package**. Enter each prepared repository Nix shell **before** acquiring its
separate short merge claim; do not initialize Nix/Bundler inside a held claim.
The source shell is `nix develop .#vpsadmin --command bash`, KB shell
`nix develop --command bash`. Then, only under the lead's approved claim, fresh
exact target/feature checks and clean state:

```sh
# Source target cwd, after the lead's fresh target/feature/clean-state checks
git merge --ff-only 8df386afd5c32d8c03589fa4bd60f77509780a90
# Verify HEAD=feature, ORIG_HEAD=426c87..., and git status --porcelain is empty
git push origin HEAD:refs/heads/master
# Verify fresh remote master=8df386af... before releasing the source claim

# KB target cwd, separately claimed after equivalent fresh checks
git merge --ff-only cd939375d64870264f2a934125001326699771e7
# Verify HEAD=feature, ORIG_HEAD=c064b4..., and git status --porcelain is empty
git push origin HEAD:refs/heads/master
# Verify fresh remote master=cd939375... before releasing the KB claim
```

The normal post-merge/pre-push hooks must remain active in those prepared
environments. Inspect effects after every merge regardless of its exit status:
HEAD/tree/index/ORIG_HEAD and remote refs distinguish a completed local
fast-forward from a failed hook or uncertain push. Stop/reconcile and release
ownership before any repair if a fresh target differs or a hook needs work.
No tests or CI waits belong inside claims. Feature refs and original recovery
tags remain retained. This package performs no merge, push, claim, deployment,
test rerun, cleanup or session lifecycle operation.

Final source readback established exact detached HEAD
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`, clean status, canonical SSH origin
and executable normal `post-merge`/`pre-push` launchers. Trusted hook listing
returned exit 0 in readback session **32387 joined/quiescent**, with PostMerge
and PrePush entries disabled. A preceding stripped `GEM_PATH` direct-Ruby
diagnostic failed to locate `rexml`; it was rejected as an incomplete environment
reconstruction, not a contradiction of the successful declared Nix preparation.
No dependency repair or further experiment was performed. The lead will use
**full warm declared Nix shells**, not reconstructed exports, for actual drivers.

P3 readiness is **accepted**; both preparation mutation windows are **closed**.
All member-owned preparation/readback tool sessions have completed, with no
outstanding launched command/cell effects. Exact source/KB cwd/base/feature
receipts above are the final handoff. No further shell commands, tests, claims,
merge, push, source mutation, cleanup or lifecycle action is performed by this
package. Lead owns the ordinary fresh-check/ff/hooks/push/proof/release sequence.

### P3 approved integration — final receipt

Approval wording: user **“approved”**, responding in the lead conversation to
the explicit question naming `master` in **vpsadmin** and
**vpsfree-kb-contracts**. Source: lead's P3 allocation and final integration
receipt relayed in this same session. Approval covered only those repository /
target pairs; no deployment or session lifecycle operation was included.

Prepared/reviewed/tested ranges retained without rewrite:

- vpsadmin `426c87cabd524bb37f37d9f2aa80b1eb35fcd601..8df386afd5c32d8c03589fa4bd60f77509780a90`.
- KB `c064b4fe87d66486c5eb8f43cb278a464d8574ab..cd939375d64870264f2a934125001326699771e7`.

The lead executed each approved integration separately in the full warm declared
Nix shell, preserving normal hooks and without bypasses, then verified remote
equality and released the exact authoritative claim before subsequent work:

| Repository / prepared cwd | Claim / held UTC | Actual merge/push evidence | Authoritative release |
| --- | --- | --- | --- |
| vpsadmin / `worktrees/2026-11-29-backup-perex-removal/vpsadmin-integration-target` | `1e7ac5e8-5e22-44c1-bfb8-b0a4b0153e60`, 17:27:33Z | Ordinary ff `merge_stage_exit=0`; HEAD `8df386afd5c32d8c03589fa4bd60f77509780a90`, ORIG_HEAD `426c87cabd524bb37f37d9f2aa80b1eb35fcd601`, clean; normal SSH `push_stage_exit=0`; remote master exactly HEAD | Exact held identity checked, **RELEASED 17:29:14Z**, revision **2**, resulting state reread/verified |
| KB / `worktrees/2026-11-29-backup-perex-removal/vpsfree-kb-contracts-integration-target` | `fe01f24b-e713-45de-b4ed-7dc092668852`, 17:29:40Z | Ordinary ff `merge_stage_exit=0`; HEAD `cd939375d64870264f2a934125001326699771e7`, ORIG_HEAD `c064b4fe87d66486c5eb8f43cb278a464d8574ab`, clean; normal SSH `push_stage_exit=0`; remote master exactly HEAD | Exact held identity checked, **RELEASED 17:30:46Z**, revision **2**, resulting state reread/verified |

KB registered alias is `vpsfree-kb-contracts`; its canonical common Gitdir is
`repos/vpsadmin-kb-captures.git`, with canonical remote
`git@github.com:vpsfreecz/vpsfree-kb-contracts.git`. This is an alias/path detail,
not another repository or delivery obligation. Source canonical SSH remote is
`git@github.com:vpsfreecz/vpsadmin.git`.

No claim remains held, and no tests/CI waits ran under ownership. Lead warm-shell
sessions **58632** (source) and **5295** (KB) exited/joined normally. Implementer0
did not execute merge/push, acquire claims or modify the temporary targets during
this follow-up.

One bounded independent postmerge read at **2026-11-29T17:32:46Z**, using only
feature worktrees, returned:

| Repository | Fresh feature ref | Fresh remote master | Exact final-head ancestry |
| --- | --- | --- | --- |
| vpsadmin | `8df386afd5c32d8c03589fa4bd60f77509780a90` | `8df386afd5c32d8c03589fa4bd60f77509780a90` | `merge-base --is-ancestor` exit 0 |
| KB | `cd939375d64870264f2a934125001326699771e7` | `cd939375d64870264f2a934125001326699771e7` | `merge-base --is-ancestor` exit 0 |

Thus both exact final feature heads are literally integrated into their remote
defaults. Original pre-refresh heads `0e6c892e...` / `eb203c2...` retain their own
review/test receipts and recovery refs; they are not described as literally
merged. Recovery tags remain:
`2026-11-29-backup-perex-removal-reviewed-0e6c892e` and
`2026-11-29-backup-perex-removal-reviewed-eb203c2`. Feature branches are retained.

Same-head new **master** workflow inventory from that bounded read, with exact
run API metadata, all **attempt 1**:

| Repository / exact head | Workflow ID / name | Run ID | Snapshot status |
| --- | --- | --- | --- |
| vpsadmin `8df386afd5c32d8c03589fa4bd60f77509780a90` | `228803702` CI | [46289804486](https://github.com/vpsfreecz/vpsadmin/actions/runs/46289804486) | Queued |
| same | `283542743` Webui PHPUnit | [46289804460](https://github.com/vpsfreecz/vpsadmin/actions/runs/46289804460) | Success |
| same | `307073542` i18n health | [46289804478](https://github.com/vpsfreecz/vpsadmin/actions/runs/46289804478) | Success |
| KB `cd939375d64870264f2a934125001326699771e7` | `336079991` Managed page runtime | [46289964658](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46289964658) | Queued |
| same | `330789667` Check | [46289964665](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46289964665) | In progress |

The run APIs confirmed branch `master` and the exact listed head for every entry.
These snapshots are not terminal predictions. Lead owns runtime registration
and follow-up observation; no member polling loop or duplicate watcher was
started. Read-only sessions **66618** / **3309** completed exit 0, with no
outstanding command effects.

P3 integration-evidence follow-up is complete. No new source/ref/temporary-target
mutation, tests, deployment, cleanup or lifecycle action occurred. Original
artifacts/receipts remain intact; the known missing outer browser log remains
explicitly documented alongside durable operation and retained raw proof.
