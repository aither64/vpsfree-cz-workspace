# vpsAdmin compressed-send policy evidence

Owner: implementer1. Accepted brief: [design.md](design.md).

## Revision and scope

- Repository: `git@github.com:vpsfreecz/vpsadmin.git`.
- Registered worktree: `worktrees/2026-11-26-compressed-zfs-send/vpsadmin`.
- Feature branch: `2026-11-26-compressed-zfs-send`; target: `master`.
- Exact base: `99207a8dcd92f5907c52dbc99af52b30aa7ecac1`.
- Current policy commit after review correction/consolidation:
  **`5629c06e68a1e03b564fb6a485ef20e55c3dd4f3`**,
  `libnodectld: send compressed ZFS blocks by default`.
- Final head: **`cc494afeca6757a7cafb7476271e0342e7347b1b`**,
  `tests: verify stored bytes after backup and download transfers`.
- Worktree clean; two final logical commits. Final independent review and
  follow-up completed without remaining findings; lead explicitly released
  publication. Feature published as recorded below; no merge or deployment.
- Baseline advanced from investigation by four unrelated API/WebUI/backup-disable
  commits. Owned config/stream/download runtime files were unchanged; existing
  storage README additions were preserved.

Three production files implement the accepted contract:

| File | Change |
| --- | --- |
| `libnodectld/lib/nodectld/config.rb` | Default `zfs.send.compressed` true; validate explicit booleans and mapping shape for YAML/secret loads and runtime patches before using them. Invalid patches leave policy unchanged. |
| `libnodectld/lib/nodectld/zfs_stream.rb` | Capture daemon boolean on construction; allow explicit captured value from download estimation. Preserve properties false and large_block true. Shared libosctl defaults unchanged. |
| `libnodectld/lib/nodectld/commands/dataset/download_snapshot.rb` | Capture once on command execution; pass same boolean to incremental estimate and direct full/incremental send. Add only conditional `-c`; retain gzip, no `-L`, snapshot flags and file/checksum behavior. |

Supporting changes:

- `libnodectld/spec/nodectld/config_spec.rb`: missing/true/false, invalid scalar
  and mapping values, typed runtime patch and load rejection.
- `libnodectld/spec/nodectld/zfs_stream_spec.rb`: full/incremental actual
  command and estimate flags in both modes; one config read per fresh stream.
- `libnodectld/spec/nodectld/commands/dataset/download_snapshot_spec.rb`:
  default compressed full/incremental exports, explicit false, captured policy
  shared with estimate, unchanged gzip/no-L strings.
- `libnodectld/spec/support/cfg_helpers.rb`: policy default in shared test config.
- `docs/storage/README.md`, `docs/storage/download.md`: policy/default/opt-out,
  strict booleans, receiver feature compatibility, osctld delegation, gzip and
  no-L behavior. Lead completed required writing pass before commit.

No API, database/schema, generated client, persistent transaction/log, dependency
pin or standalone tool changes. CT migration/copy remains OS-owned.

## Quick checks

All checks below used the repository-declared Nix environments. No VM integration
test was launched before final review.

| Check | Result / evidence |
| --- | --- |
| Focused libnodectld RSpec, initial isolated run | **32 examples, 0 failures**, exit 0. `/tmp/compressed-zfs-send-vpsadmin-policy-check.log`. |
| Focused RSpec after RuboCop corrections | **32 examples, 0 failures**, exit 0; seed 45366. `/tmp/compressed-zfs-send-vpsadmin-specs-final.log`. |
| Final consolidated policy with rejected-secret reload regression | **33 examples, 0 failures**, exit 0; seed 1181. `/tmp/compressed-zfs-send-vpsadmin-consolidated-specs.log`. |
| Touched seven Ruby files, RuboCop 1.85.1 | **7 files, no offenses**, exit 0. `/tmp/compressed-zfs-send-vpsadmin-rubocop-2.log`. Initial run found four style offenses, all corrected before final specs. |
| `git diff --check` and cached equivalent | Pass. |
| Required Overcommit hooks | **All passed** on final commit: Nixfmt, VpsadminApiI18n, MigrationSpecs, VpsadminWebuiI18n, RuboCop; commit-msg hooks passed with advisory text-width warnings (all lines still within required 80 columns). `/tmp/compressed-zfs-send-vpsadmin-commit-plain.log`. No bypass. |

Focused RSpec command, from `libnodectld/`:

```sh
bundle exec rspec spec/nodectld/config_spec.rb \
  spec/nodectld/zfs_stream_spec.rb \
  spec/nodectld/commands/dataset/send_spec.rb \
  spec/nodectld/commands/dataset/local_send_spec.rb \
  spec/nodectld/commands/dataset/download_snapshot_spec.rb
```

## Environment and failed setup attempts

The declared component shell uses shared `/tmp/dev-ruby-gems`. Its installed
base64 0.3.0 directory contained no library files. First run stopped before any
examples (`LoadError: base64`), log
`/tmp/compressed-zfs-send-vpsadmin-focused-specs.log`. One reinstall restored
base64; next run reached MariaDB setup but stopped on another missing registered
gem file (`active_record/base`), log
`/tmp/compressed-zfs-send-vpsadmin-focused-specs-2.log`. No product failure was
claimed. After coordination with implementer0/lead, no further shared-cache
mutations occurred.

Successful setup isolated `GEM_HOME`, `GEM_PATH`, and `BUNDLE_PATH` under
`/tmp/compressed-zfs-send-vpsadmin-policy-gems`. `nix print-dev-env .#libnodectld`
provided the exact declared toolchain; the final automatic shellHook evaluation
was omitted to avoid its shared-cache install. Its required exports were
reproduced explicitly, followed by fresh `bundle install` and a dependency smoke
loading base64/ActiveRecord before specs.

- Ruby: `/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12/bin/ruby`.
- OS input: `/nix/store/dmfpxayn42w7b4kym8sdps3amh8n0239-source`, revision
  `e9d55bada43c888ae91139d549d156a0831817de`.
- Native helper: `/nix/store/brl96zbc8mvx5xg55ax1zia1i9147wf3-libosctl-native-dev-26.05.0`.
- MariaDB bootstrap reported 11.4.13, REPEATABLE-READ,
  `innodb_snapshot_isolation=0`.
- Setup script: `/tmp/compressed-zfs-send-vpsadmin-policy-check.sh`;
  reusable exact environment: `/tmp/compressed-zfs-send-vpsadmin-run-env.sh`.
- `flake.lock` SHA256:
  `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- Effective ignored component `Gemfile.lock` SHA256:
  `7fd157b83a2e51405bd006ac82086cbfdffd1293d3f9d27a10b7e8a5a57d5c5e`.

Hooks use declared `.#vpsadmin` tools and this worktree's `.gems`, exported by
`/tmp/compressed-zfs-send-vpsadmin-run-hooks-env.sh`. They are installed and
active at the repository's hooks path; `overcommit --sign` refreshed config
trust. Initial plain Git could not find Overcommit because root gem layout
requires both `.gems` and `.gems/ruby/3.4.0` on `GEM_PATH`. A `bundle exec git`
attempt activated Overcommit but leaked root Bundler setup into the API hook.
The correct final command is ordinary `git commit` with both GEM_PATH entries;
it runs the unchanged hooks without parent Bundler activation. The API hook
independently runs `cd api`, `BUNDLE_PATH=.gems`, so a declared
`nix develop .#api --command bash -c 'bundle exec rake vpsadmin:i18n:health'`
installed required local `api/.gems` even for changes with no API files; that
setup/health command completed with exit 0. Log:
`/tmp/compressed-zfs-send-vpsadmin-api-hook-setup.log`. No hook was disabled.

## Review and remaining gates

Whole-branch history: one policy commit and one independent integrity-test
commit above the exact base; no obsolete implementation streams or transitional
commits remain after the consolidation described below.
**No migrations**, released/deployed/externally consumed branch state, or
history-rewrite migration provenance. No dependency pin changes. Original review
range was `99207a8dcd92f5907c52dbc99af52b30aa7ecac1..2bb1da20647b52f7084abe86eca8e1b5c5fb33a0`;
9 files, 197 insertions, 11 deletions. Final two-commit range below includes the
Important reload correction and five integrity tests and needs affected-lane
review. Lead owns final independent review invocation.

Focused tests verify policy/command construction, not actual ZFS data integrity.
After final review, run only this existing vpsAdmin batch, each via
`./test-runner.sh test NAME` from the exact final feature worktree:

| Test name | Changed entry point covered |
| --- | --- |
| `storage/backup-full-incremental` | Local wrapper full/incremental send/receive. |
| `storage/backup-full-incremental-remote` | Remote wrapper + mbuffer full/incremental send. |
| `storage/rollback-from-remote-backup` | Backup-to-primary restoration through the same wrapper. |
| `storage/snapshot-download-full-stream` | Direct full ZFS stream and gzip. |
| `storage/snapshot-download-incremental-stream` | Direct incremental stream and estimate selection. |

Use final vpsAdmin head with its **unchanged locked** OS input
`e9d55bada43c888ae91139d549d156a0831817de`; this verifies the existing libosctl
option contract without a pin update or unrelated OS input changes. Lead may
select the separately reviewed OS head for a combined run, but must record that
changed input graph and resulting derivations. The source-only coverage check
below found missing content assertions in this proposed batch; the current tests
do not yet establish the required data-preservation acceptance. The separate OS-owned regression and policy
verification covers CT delegation and the two-hop ZFS bug; no API or client
broad suite is proposed. Live sender/receiver ZFS and pool features remain
rollout gates.
No merge, deployment, pool change or PR is authorized by this package.

## Bounded integration-definition inspection

At unchanged exact head `2bb1da20647b52f7084abe86eca8e1b5c5fb33a0`, read only
the five selected definitions and the helpers they invoke. No tests, builds or
evaluation were run; no repository files were changed. **All five have an
integrity-oracle gap** and need the small test-only additions below before the
expensive batch can prove data survival. Existing metadata assertions remain
useful and should be preserved.

| Selected test, source under `tests/suite/storage/` | Current proof / precise gap | Smallest test-only addition |
| --- | --- | --- |
| `backup-full-incremental.nix:247`, `:260`, `:281` | Full plus two incremental backups assert trees/branches/snapshot names and ZFS snapshot existence (`:255`, `:266`, `:288`); no known payload is written or read. | Write known versioned content before the first, second and third snapshots; read the corresponding destination branch snapshot and compare exact original bytes after each backup, including a retained earlier version after incremental receive. Local helpers for mountpoint/text can be test-local since this definition does not import remote-common. |
| `backup-full-incremental-remote.nix:57`, `:99`, `:125` | Correct send/recv node handles and remote snapshots/rotation are checked (`:75`, `:112`, `:140`); no payload assertion. | Reuse existing text helpers to write versioned source content before each snapshot and compare it on node2's received branch snapshot after full and incremental backups. |
| `rollback-from-remote-backup.nix:48`, `:76`, `:104` | Waits for rollback completion/running VPS, checks branching and later backup handles; no restored content comparison. Also does not establish target snapshot absent from primary before rollback, or require restore send/recv handles. | Write distinct known content before each snapshot, verify chosen snapshot is available only on backup (use existing managed retention/removal), assert actual remote send/recv restoration, then compare primary restored bytes with chosen version and later backup bytes with a new known version. |
| `snapshot-download-full-stream.nix:53` | Writes `root/stream.txt = "stream sentinel\\n"`; only header dump (`:84`, `:93`), export metadata and file existence (`:98`) are asserted. No receive/readback. | Receive gzip-decoded export into a disposable test dataset and compare `root/stream.txt` with the independent sentinel; preserve existing header and format checks. |
| `snapshot-download-incremental-stream.nix:53`, `:66` | Writes `root/base.txt` base/next versions; only from/to GUIDs (`:117`), metadata and file existence (`:122`) are asserted. | Export/receive the full base first, then receive the incremental export into the same disposable dataset; compare base snapshot bytes to `"base version\\n"` and final snapshot bytes to `"next version\\n"`. |

Helper evidence is limited to what settles the oracle question:
`remote-common.nix:1615` waits for backup chain success, and `:1652` composes
snapshot + backup, with no hidden data assertions. Download readiness at `:1548`
requires a nonempty stored SHA256 value but does not compare file bytes against
it; `:1599` only runs `gzip -dc | zstreamdump -v`. Existing
`write_dataset_text` (`:2873`), `read_dataset_text` (`:2882`) and `file_checksum`
(`:2901`) supply small reusable primitives for an independently known payload.

That preparation package stopped at these gaps. The lead subsequently allocated
the fixes below while preserving the original review record.

## Allocated review correction and integrity-test follow-up

The lead accepted the audit and separately allocated the smallest five-file
test-only changes. It also returned reviewer0's Important policy finding:
loading base/default configuration before rejecting an invalid secret override
could replace an active false policy with true. The correction assembles a local
candidate, publishes only after all YAML/secret validation and mode checks, and
returns false without callbacks on rejected reload. Its regression compares the
entire retained config, keeps false, verifies no callback/DB refresh, then accepts
a later valid reload and normal callbacks. Focused config specs: **15 examples,
0 failures**, seed 60162, exit 0; two-file RuboCop clean. Logs:
`/tmp/compressed-zfs-send-vpsadmin-config-review-fix-final.log` and
`/tmp/compressed-zfs-send-vpsadmin-config-review-fix-rubocop.log` (initial lint
found one verifying-double style offense, corrected before final check).

The five test deltas preserve all prior metadata assertions and add:

- Local and remote backup: independently known, versioned content written
  before each snapshot; exact bytes read from destination snapshots after full
  and both incremental backups, including an older retained snapshot.
- Restore: existing source retention keeps latest only; target snapshot must be
  absent from primary API/ZFS and present on backup before rollback. Require
  actual send/recv/recv-check handles, exact restored version 2 on primary and
  independently known later version 4 in the new backup head snapshot.
- Full download: pipefail-enabled gzip decoding into a disposable ZFS receive
  dataset; read both current and snapshot sentinel bytes; destroy readback data
  in ensure.
- Incremental download: obtain and receive a full base before incremental
  receive, compare base/current bytes after each receive and both snapshot
  versions afterward; destroy readback data in ensure.

Quick checks on all five changed definitions passed: `nix-instantiate --parse`
and Nix-interpolated testScript `ruby -c`. The direct-import expression
`/tmp/compressed-zfs-send-vpsadmin-render-tests.nix` uses the repository's
make-test wrapper with an identity makeTest function to extract scripts; it
does not evaluate machine derivations or establish guest behavior. Rendered
scripts are `/tmp/compressed-zfs-send-vpsadmin-<test-name>.rb`. No registration,
name or path changes, so existing CI selectors remain applicable. No VM tests,
builds or feature push have run for the delta.

Both separate logical commits passed mandatory hooks: policy correction
`3081cf62e57e12785524b0bc148eece19c2ed21f`, test delta
`7f81a65f672707c389543388a7a517920c85d2e4`. An interactive rebase fixed up the
correction into original policy `2bb1da20647b52f7084abe86eca8e1b5c5fb33a0`,
yielding policy `5629c06e68a1e03b564fb6a485ef20e55c3dd4f3` and test commit
`873cc3e406d9eb516ed9e4ce5aeb458e2f293fa2`.
`git diff --exit-code` proves both policy tree equality (3081cf62e vs 5629c06e6)
and complete tree equality (7f81a65f6 vs 873cc3e40); `git range-diff` maps the
unchanged test patch and the folded policy correction. No migration or externally
consumed boundary required retaining the superseded correction commit.

One final fixture refinement was amended into the owning test commit:
`zfs recv -F -u` only on the disposable incremental-download readback dataset,
because the base live-content comparison may update atime before incremental
receive. Architect0 approved this bounded fixture choice; managed/source
receivers are unchanged. Exact expected contents and both snapshot assertions
remain. The final one-line delta passed Nix parse/rendered Ruby syntax and all
mandatory amend hooks. Logs:
`/tmp/compressed-zfs-send-vpsadmin-config-fix-commit.log`,
`/tmp/compressed-zfs-send-vpsadmin-integrity-commit.log`,
`/tmp/compressed-zfs-send-vpsadmin-consolidate.log`,
`/tmp/compressed-zfs-send-vpsadmin-integrity-amend.log`.

Final range for affected-lane/full-branch review:
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1..cc494afeca6757a7cafb7476271e0342e7347b1b`.
Final policy `5629c06e68a1e03b564fb6a485ef20e55c3dd4f3` is tree-identical to
intermediate correction `3081cf62e57e12785524b0bc148eece19c2ed21f`. The final
test commit has the same five-file/108-line patch as its predecessor except the
explicit one-line `-F` fixture refinement described above. Overall diff:
14 files, 343 insertions, 20 deletions; no migrations, dependency/pin updates,
API/client/log changes or obsolete transitional commits. All intended changes
committed, worktree clean, final diff whitespace check passes. No local VM integrations
run by this owner; the five named VM scenarios and receiver/fleet
compatibility checks remain unverified until the lead's post-review batch.

## Feature publication and CI handoff

On 2026-11-26 at 22:28:57 UTC, verified identity/roster/access and clean owned
worktree. `git fetch origin` completed; remote default `master` remained exact
base `99207a8dcd92f5907c52dbc99af52b30aa7ecac1`, so no target movement or rebase.
Published over SSH with:

```sh
git push -u origin HEAD:refs/heads/2026-11-26-compressed-zfs-send
```

The initial ambient-shell push was refused locally by the installed Overcommit
signature context before remote publication. Remote read confirmed no feature
branch. Repeating the exact push in the established declared root Nix/hook
environment passed without bypass. Log:
`/tmp/compressed-zfs-send-vpsadmin-push.log`.

Fresh `git ls-remote --heads origin` proved feature ref
`refs/heads/2026-11-26-compressed-zfs-send` equals exact final head
`cc494afeca6757a7cafb7476271e0342e7347b1b`; master still equals the base above.
Local HEAD/upstream equality and clean worktree were reverified. No default
branch mutation, PR, deployment or local VM tests. Portal comparison captured
with `dev-session worktree capture-comparison ... vpsadmin --as-is`, recording
exact base/head above.

GitHub Actions records from this push, all provider `github`, repository
`vpsfreecz/vpsadmin`, attempt **1**, head
`cc494afeca6757a7cafb7476271e0342e7347b1b`:

| Workflow / exact source | Workflow ID | Run ID | Job ID / observed state |
| --- | --- | --- | --- |
| CI, `.github/workflows/ci.yml` | 228803702 | [45905000812](https://github.com/vpsfreecz/vpsadmin/actions/runs/45905000812) | 140199532891, `Run selected ci-tagged tests`, queued |
| RuboCop, `.github/workflows/rubocop.yml` | 229534945 | [45905000738](https://github.com/vpsfreecz/vpsadmin/actions/runs/45905000738) | 140199532220, `rubocop`, in_progress |
| libnodectld Specs, `.github/workflows/libnodectld-specs.yml` | 247475646 | [45905000763](https://github.com/vpsfreecz/vpsadmin/actions/runs/45905000763) | 140199532923, `libnodectld specs`, in_progress |

Bounded run/job reads found no immediately failed job or step; conclusions were
null at this snapshot. These records establish source identity, not CI success.
No CI rerun, start or cancellation was performed. Lead owns ongoing observation
and remaining batch coordination; owner retains responsibility for fixes.

## Prepared one-shot local VM batch (not launched)

Launcher:
`verification/run-vpsadmin-storage-cc494afe.sh` (under this session directory).
Lead launches it once through the selected monitor/fallback after the raw OS
regression, and only if existing CI is not already covering the same five
scenarios. This preparation did not invoke a test, build, Nix evaluation or Git
mutation.

The locked runner accepts **one** `[path-pattern]`, not five positional names:
`test-runner/lib/test-runner/cli/command.rb:29` reads only `args[0]`.
`test_script.rb:40` applies `File.fnmatch?` with `File::FNM_EXTGLOB`.
Singleton default scripts use bare test paths (`test.rb:75`,
`test_script.rb:44`), so one quoted brace pattern selects the exact five paths
in one runner invocation and retains shared resource accounting:

```sh
./test-runner.sh test --stop-on-failure \
  --state-dir /tmp/os-test-compressed-zfs-send-vpsadmin-cc494afe-batch1 \
  'storage/{backup-full-incremental,backup-full-incremental-remote,rollback-from-remote-backup,snapshot-download-full-stream,snapshot-download-incremental-stream}'
```

Flags were verified by source/documentation reads only, at locked OS input
`e9d55bada43c888ae91139d549d156a0831817de`:
`test-runner/man/man1/test-runner.1.md:158` documents stop-on-failure;
`:170` documents state-dir; CLI `app.rb:116`/`:122` declares them.
Stop-on-failure stops new scheduling after unexpected exhausted results; active
tests finish normally. Default jobs is **1** (`app.rb:59`), with existing runner
resource accounting. No extra parallel runner or per-test loop is used.

Launch-time preflight requires exact reviewed head
`cc494afeca6757a7cafb7476271e0342e7347b1b`, clean tracked worktree, unchanged
flake.lock SHA256
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`, matching
session identity and no inherited source/config overrides. No input override,
fetch, rebase, lock update or retry is performed. Expected OS remains the locked
`e9d55bada43c888ae91139d549d156a0831817de` input. Existing output/state paths
make the launcher refuse reuse. All initial stdout/stderr goes to
`verification/vpsadmin-storage-cc494afe.log`; an EXIT trap writes the numeric
shell result to `verification/vpsadmin-storage-cc494afe.exit-status` on normal
shell exit. A hard-killed shell may leave that receipt absent, so retain the
lead's exact live exec handle until effects are reconciled.

Resource envelope from existing definitions (no evaluation): one-node cases
have one 8192 MiB / 8-vCPU services VM and one 8192 MiB / 4-vCPU node; remote
backup/restore cases add a second such node. With jobs=1, peak configured guests
are **24 GiB RAM / 16 vCPUs** (two-node cases), plus existing host reserves and
build overhead; runner shared-memory accounting also sums guest memory. Each
node declares a 20 GiB file-backed data disk (40 GiB virtual capacity for remote
cases), plus system/image closures. Scheduler defaults retain 8 GiB memory and
8 GiB shared-memory reserves and CPU overcommit 1.5; these are admission rules,
not guaranteed observed usage.

No measured duration exists for this revised batch. Planning expectation is
roughly **60–120 minutes with substitutions available**, not a timeout or a
success claim; uncached image preparation can take longer. Runner default
command timeout is 900 seconds, and existing backup-chain helpers allow 1200
seconds, with per-command overrides retained. There is no imposed total batch
deadline or automatic retry. Lead observes resource/preparation progress and
stops to investigate an unexpected kernel build under the existing verification
procedure. State/log files are retained for acceptance and failure diagnosis.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/

## Interrupted local batch reconciliation (2026-11-27)

Reconciled existing artifacts only; no test/build/evaluation was launched. Exact
worktree HEAD remains `cc494afeca6757a7cafb7476271e0342e7347b1b`, clean;
`flake.lock` SHA256 remains
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
Source snapshot from the original run is
`/nix/store/3yg092zgcs0hqck9j5l7jcz33vhhnhnr-source`, rooted through
`/nix/store/22k5v1xph594xcqi4dkl02jz45039rv2-test-runner-repository-source/source`.
Locked OS/input remains `e9d55bada43c888ae91139d549d156a0831817de`.

Original log: `verification/vpsadmin-storage-cc494afe.log`; original state root:
`/tmp/os-test-compressed-zfs-send-vpsadmin-cc494afe-batch1`.

| Scenario | Authoritative existing result | Remaining scope |
| --- | --- | --- |
| `storage/backup-full-incremental` | Six examples and final test success at 00:13:29 +0100; native `os-test-storage__backup-full-incremental-d3d28768/test-result.txt` = `expected_success` | Complete; do not rerun |
| `storage/snapshot-download-full-stream` | One example and final test success at 00:26:11 +0100; native `os-test-storage__snapshot-download-full-stream-fc4e1e09/test-result.txt` = `expected_success` | Complete; do not rerun |
| `storage/rollback-from-remote-backup` | Example 1/4 passed at 00:46:05; native `os-test-storage__rollback-from-remote-backup-56a0655b/test-runner.log` enters example 2 and never reports its result; no `test-result.txt` | Interrupted; rerun this whole stateful scenario, including setup; examples 2–4 unproven |
| `storage/backup-full-incremental-remote` | Never scheduled; no state directory or component result | Unrun |
| `storage/snapshot-download-incremental-stream` | Never scheduled; no state directory or component result | Unrun |

The top-level last line at 00:50:49 is a periodic status, not termination.
Rollback guest operations continued afterward: its `services-shell.log` last
starts `dataset.snapshot create ... remote-rollback-3` at 00:54:50 without an
END/status. There is no evidence of completed backup-only rollback/readback.
Lead reports sending SIGINT to parent runner PID 2458209 intending drain;
`verification/vpsadmin-storage-cc494afe.exit-status` contains `0`, mtime
00:54:58.468996570 +0100. This receipt records the launcher's shell status,
not completed coverage. The launcher has only an EXIT receipt trap. Locked
runner `executor.rb:85–95` stops scheduling/joins workers and rethrows exceptions;
normal completion emits the suite summary (`:99`), and component result files
are written only after child wait/results (`:744–782`). Neither exists for the
unfinished scope. Exact origin of the zero shell status cannot be recovered
from these artifacts after loss of tool handle 11759; no claim of successful
drain or product failure is justified. Treat the batch as interrupted, not green.

Read-only process/lock/socket checks found no original runner, matching QEMU,
held state lock, live saved helper PID or listening old-state socket. Rollback
retains services-root/node1-tank/node2-tank images and stale socket/PID/lock
files; its guest transaction state was interrupted. No persistent host or
production mutation is shown; disks were not mounted/inspected. No cleanup or
process signal was performed. Retain these artifacts; use fresh state below.

Prepared pending-only one-shot launcher:
`verification/run-vpsadmin-storage-cc494afe-pending.sh` (not executed), preserving
exact HEAD/clean-tree/lock/session/no-source-override preflights. Initial output:
`verification/vpsadmin-storage-cc494afe-pending.log`; numeric receipt:
`verification/vpsadmin-storage-cc494afe-pending.exit-status`; fresh state:
`/tmp/os-test-compressed-zfs-send-vpsadmin-cc494afe-batch2-pending` (absent at
preparation). INT/TERM handlers mark shell interruption as 130/143; completion
also logs the receipt/time. Component outcomes and a complete final summary
remain required even for exit 0. Bash syntax inspection passed; no VM was run.

Ready launch command, for lead-owned launch/monitoring only:

```sh
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-11-26-compressed-zfs-send/verification/run-vpsadmin-storage-cc494afe-pending.sh
```

Its single supported runner argv is:

```sh
./test-runner.sh test --stop-on-failure \
  --state-dir /tmp/os-test-compressed-zfs-send-vpsadmin-cc494afe-batch2-pending \
  'storage/{backup-full-incremental-remote,rollback-from-remote-backup,snapshot-download-incremental-stream}'
```

One invocation, jobs default 1, no retries or duplicate completed scenarios.
Resource envelope remains peak 24 GiB guest RAM/shared-memory and 16 vCPUs,
plus 8 GiB host memory/shared-memory reserves and preparation overhead; remote
cases have 40 GiB virtual data disks plus system images. Plan roughly 40–90
minutes with cached inputs (unmeasured pending batch; not a timeout). Parent
owns launch, resource admission and monitor; no source/Git/push/merge/deployment
or cleanup action was taken by this reconciliation package. Existing branch
history/no-migration evidence remains unchanged.

## Pending-only batch path-length failure (2026-11-27)

The native watcher launched the pending-only batch once at exact reviewed head
`cc494afeca6757a7cafb7476271e0342e7347b1b`; the launcher preflight recorded the
unchanged `flake.lock` SHA256
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
The run used the original immutable test configuration
`/nix/store/4mgwl4nz1095702a9aqpsxks24g4rcrr-os-test-storage-rollback-from-remote-backup.json`
and source snapshot `/nix/store/3yg092zgcs0hqck9j5l7jcz33vhhnhnr-source`.
Existing evidence was inspected only; no retry, build, evaluation, source edit,
Git/CI mutation, signal or cleanup was performed.

The first scheduled scenario, `storage/rollback-from-remote-backup`, failed
before any test example ran. All three per-machine virtiofsd logs under
`/tmp/os-test-compressed-zfs-send-vpsadmin-cc494afe-batch2-pending/`
report `Error creating listener: socket error: path must be shorter than
SUN_LEN`. The generated socket pathname is exactly 108 bytes, for example:

```text
/tmp/os-test-compressed-zfs-send-vpsadmin-cc494afe-batch2-pending/socks/73ac53cf65970525-fs-vmSharedDir.sock
```

The prior batch1 equivalent was 100 bytes and started VMs successfully. Because
the 108-byte Unix-domain `sun_path` also needs termination, virtiofsd did not
create the sockets. Each QEMU console then reports that its chardev socket does
not exist, and the node1, node2 and services QEMU processes exit status 1
immediately. Services made one internal startup attempt again with the same
result. The later Ruby `IO#wait_readable: stream closed in another thread`
inside `wait_for_vpsadmin_api` is downstream cleanup/wait fallout, not the
primary error and not evidence of a product failure.

The top-level log `verification/vpsadmin-storage-cc494afe-pending.log` records
one canonical `unexpected_failure` after 99.55 seconds, complete suite summary,
launcher exit 1 and stop-on-failure. The component `test-result.txt` also says
`unexpected_failure`. `storage/backup-full-incremental-remote` and
`storage/snapshot-download-incremental-stream` were not scheduled. Read-only
process, lock and socket checks found no batch2 runner, QEMU, virtiofsd, held
state lock or listening socket; every saved helper PID is dead. The run is
terminal and quiescent.

This is a verification state-path defect, not a vpsAdmin source defect or
shared-host/guest-image failure. It applies to every test using that overlong
state directory. The prepared OS application launcher uses a shorter mktemp
state path, so its held 16 GiB remote run does not share this cause; ordinary
resource sequencing remains the lead's responsibility.

Prepared corrected one-shot launcher
`verification/run-vpsadmin-storage-cc494afe-pending-p3.sh` with fresh outputs
`verification/vpsadmin-storage-cc494afe-pending-p3.log` and
`verification/vpsadmin-storage-cc494afe-pending-p3.exit-status`. It uses the
fresh short state root `/tmp/vpa-cc494afe-p3`. Its longest generated socket path
is 63 bytes:

```text
/tmp/vpa-cc494afe-p3/socks/73ac53cf65970525-fs-vmSharedDir.sock
```

That leaves 44 bytes below the 107-byte usable pathname limit. The launcher
retains the exact clean head, lock, session identity and no-override guards,
jobs=1 default, stop-on-failure and the same three-case pending-only selection.
It refuses existing log, status or state paths; INT/TERM receipts remain 130/143.
`bash -n verification/run-vpsadmin-storage-cc494afe-pending-p3.sh` passed. No
test, build or evaluation was run.

Ready lead-owned launch command:

```sh
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-11-26-compressed-zfs-send/verification/run-vpsadmin-storage-cc494afe-pending-p3.sh
```

Its single runner invocation is:

```sh
./test-runner.sh test --stop-on-failure \
  --state-dir /tmp/vpa-cc494afe-p3 \
  'storage/{backup-full-incremental-remote,rollback-from-remote-backup,snapshot-download-incremental-stream}'
```

That rerun is still required in full: rollback proved no examples in this
attempt, and the other two scenarios remain unrun. Its resource envelope stays
24 GiB guest RAM/shared memory and 16 vCPUs at peak plus the configured 8 GiB
host reserves and preparation overhead. Parent owns launch and monitoring.
Original batch1 and failed batch2 artifacts remain
untouched and keep their separate provenance.

## Completed five-scenario VM acceptance (2026-11-27)

The corrected P3 operation completed at 11:05:54 +0100. Parent joined native
exec 36190 with exit 0; observer receipt `708be7ce…` was terminal/quiescent.
`verification/vpsadmin-storage-cc494afe-pending-p3.log` records the final runner
summary, **3 scripts / 3 tests successful in 2856.57 seconds**, and launcher
exit 0; the separate numeric `.exit-status` is also 0. Read-only reconciliation
found no P3 launcher/runner, QEMU, virtiofsd, held lock or listening socket, and
all saved P3 helper PIDs are dead. No cleanup was performed.

These operations used exact vpsAdmin head
`cc494afeca6757a7cafb7476271e0342e7347b1b`, tree
`53b591aa6b3b8e24a6bd958dd04a0a0d5f894e89`, `flake.lock` Git blob
`e53d2b042cbe8b874e593b49ac6e09cfc315e3ce`, and lock-file SHA256
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
The locked `vpsadminos` graph entry is revision
`e9d55bada43c888ae91139d549d156a0831817de`, NAR hash
`sha256-mKPHl/SUrgVdGjVvfv2+N06pGYo8F7vRZIPp7bgfFNA=`, materialized as
`/nix/store/dmfpxayn42w7b4kym8sdps3amh8n0239-source`; see the
[locked environment](#environment-and-failed-setup-attempts). The runner source
derivation is
`/nix/store/b4863y03pkdras4bij4qkp7i4im496zd-test-runner-repository-source.drv`;
its output `/nix/store/22k5v1xph594xcqi4dkl02jz45039rv2-test-runner-repository-source`
links source `/nix/store/3yg092zgcs0hqck9j5l7jcz33vhhnhnr-source`.

Actual executed JSON outputs and derivations:

| Scenario | JSON output | Derivation |
| --- | --- | --- |
| Local full/incremental backup | `/nix/store/nfjwfiivfn5b9xx4gj18szimy9a25fy8-os-test-storage-backup-full-incremental.json` | `/nix/store/080l2c4jxl0avd372bzkzn9s0v4brv79-os-test-storage-backup-full-incremental.json.drv` |
| Remote full/incremental backup | `/nix/store/af5mcbaq7dnnnpbylxj49vc6vkmvdnkq-os-test-storage-backup-full-incremental-remote.json` | `/nix/store/fnkgj5d8mxdvnynwc7ibgls9lw9hcylv-os-test-storage-backup-full-incremental-remote.json.drv` |
| Rollback from remote backup | `/nix/store/4mgwl4nz1095702a9aqpsxks24g4rcrr-os-test-storage-rollback-from-remote-backup.json` | `/nix/store/pjjnim4vnvxmavs5r8qjk9z8vlav3p1h-os-test-storage-rollback-from-remote-backup.json.drv` |
| Full snapshot download | `/nix/store/b3fl2mpv8n176s30d7fs89jlpq6v35if-os-test-storage-snapshot-download-full-stream.json` | `/nix/store/9nkc7r8jizsp1ncpw532qxmsnywryrq5-os-test-storage-snapshot-download-full-stream.json.drv` |
| Incremental snapshot download | `/nix/store/igvss283x7asphb3m46341crhz8wm83n-os-test-storage-snapshot-download-incremental-stream.json` | `/nix/store/k1nr9l6q65jx410lkjc15vp85b88rq54-os-test-storage-snapshot-download-incremental-stream.json.drv` |

Runtime logs identify QEMU
`/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4/bin/qemu-kvm`.
Remote cases used services system
`/nix/store/531mc1fdfvxapmlnhg1lbk07cnxbfkpy-nixos-system-vpsadmin-services-26.05pre-git`
and node systems `l3rprqvlgf14lx4xkyvv77pqqkycbkly` (node1) and
`7arii05n38xydnr6cvy03xz8c5gc9lgk` (node2), i.e.
`/nix/store/l3rprqvlgf14lx4xkyvv77pqqkycbkly-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba`
and
`/nix/store/7arii05n38xydnr6cvy03xz8c5gc9lgk-vpsadminos-system-vpsadmin-node2-26.05.git.e9d55ba`.
Local/download cases used services
system `znq0h722a15jlcw33gzy1n8myadkdv99` and node1 system
`/nix/store/yhvan62p1pq24jmagp5yw7rz3qq37plv-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba`;
the full services identity is
`/nix/store/znq0h722a15jlcw33gzy1n8myadkdv99-nixos-system-vpsadmin-services-26.05pre-git`.
Services ran kernel store path
`/nix/store/hmjinny6jrqzx3n3m9wi130ilcq3ciiy-linux-6.12.118`; nodes ran
`/nix/store/alkl9mci57k88bzql9n7rh609q9c5d73-linux-6.12.118`. All recorded node
system/squashfs closures contain
`/nix/store/vlv9kds4wafqnqbx8zcaiz5h149igh96-zfs-user-2.3-vpsadminos`.
The retained artifacts do not print a separate loaded ZFS kernel-module version;
the closure path is the strongest existing ZFS package identity, and no version
was fabricated or rerun.

Acceptance rests on component results and executed assertions, not a numeric
launcher status alone. Each actual JSON embeds the payload assertions below;
each component has `test-result.txt = expected_success`, and all matching
example events succeeded:

| Scenario | Result | Executed payload proof |
| --- | --- | --- |
| Local full/incremental backup | 6/6 examples; 1393.76 s | Writes independent `local backup version 1/2/3` contents (each repeated 1024 times); compares exact bytes in destination snapshots after full and both incremental backups, including retained earlier versions. |
| Remote full/incremental backup | 4/4 examples; 1045.08 s | Writes independent `remote backup version 1/2/3` contents on node1; compares exact bytes in node2 backup snapshot paths after full and incremental sends. |
| Rollback from remote backup | 4/4 examples; 1216.73 s | Writes `restore version 1/2/3`, proves version 2 absent from primary API/ZFS and present on backup, requires send/recv/recv-check handles, then compares restored primary bytes to version 2; later compares version 4 in the new remote backup head snapshot. |
| Full snapshot download | 1/1 example; 762.17 s | Receives the decoded stream into `tank/download-full-readback`, then compares `stream sentinel\n` in both live and received-snapshot paths. |
| Incremental snapshot download | 1/1 example; 594.74 s | Receives a full base and then the incremental stream into `tank/download-incremental-readback`; compares live bytes after each receive and both snapshot paths to independent `base version\n` / `next version\n` values. |

Thus all **5 selected scenarios / 16 examples** pass on the exact reviewed
source and locked graph. The original batch1 top-level exit-0 receipt remains
insufficient for its interrupted later work; only its already-final local backup
and full-download component successes are reused here. The failed batch2
108-byte-path receipt also remains historical provenance. P3 is accepted because
its exit/status receipts are accompanied by a complete runner summary, all three
component `expected_success` files and nine successful example events. Existing
[whole-branch history and no-migrations conclusion](#review-and-remaining-gates)
is unchanged. No test/build/evaluation/rerun, source/Git/CI/lifecycle mutation or
cleanup was performed while assembling this completion evidence.

## GitHub CI attempt 1 failure diagnosis (2026-11-27)

Exact run `45905000812`, workflow `228803702`, attempt 1, job
`140199532891` tested reviewed head
`cc494afeca6757a7cafb7476271e0342e7347b1b`. Step 8, **Run tests**, failed;
step 9 successfully uploaded artifact `vpsadmin-test-logs-45905000812`
(ID `15191246284`, 4,391,324 bytes, SHA256
`9c1f1ba8cc2925809cfe1dd9099c13b8c31961addab846e934b329caba702b8d`),
and step 10, **Evaluate test results**, correctly reported one unexpected
failure. The runner summary is 106 scripts / 99 tests: 98 tests successful and
only `webui` marked `unexpected_failure`.

The earliest concrete failure is in artifact path
`os-test-webui-fd1a3b33/test-runner.log`, script
`webui#storage-backup-export`, case “administrator backup cleanup confirmation
is scoped and localized”. At `lib/pages/auth.cjs:57`, the logout helper expected
`/Logout (test-admin)/`, but the page contained `Odhlásit (test-admin) ⯆` after
the localization case persisted Czech for that account. Later
`webui#networking-dns`, `webui#vps-lifecycle`, and
`webui#incident-escalation` encountered the same English-only helper assumption.
This is an unrelated WebUI test-state/locale defect, not a QEMU, guest, runner,
or compressed-send failure.

All five selected compressed-send acceptance scenarios succeeded in this job:
`storage/rollback-from-remote-backup` (696.05 s),
`storage/backup-full-incremental` (498.35 s),
`storage/backup-full-incremental-remote` (856.78 s),
`storage/snapshot-download-full-stream` (408.33 s), and
`storage/snapshot-download-incremental-stream` (304.2 s). Their artifact
components all contain `test-result.txt = expected_success`. No selected
scenario or changed compressed-send path failed.

A failed-job retry would be mechanically faithful to the same reviewed head and
workflow inputs, but it is not a credible corrective check: the first failure
follows a deterministic persisted-language transition inside the sequential
WebUI scenario. The smallest next action is to correct the WebUI fixture/helper
so logout/login either restores English or accepts the active locale, then rerun
the failed job. An unchanged retry may reproduce the evidence, but is not
expected to turn this attempt green. No CI rerun or mutation was performed.

## WebUI locale-fixture correction (2026-11-27)

The deterministic CI failure was corrected in one test-only commit atop the
reviewed/published compressed-send head:

- base: `cc494afeca6757a7cafb7476271e0342e7347b1b`
- head: `12f02d1f0b9d941212b8282ad10684cb842fbcc0`
- commit: `12f02d1f tests: restore WebUI locale after backup cleanup check`
- changed path: `tests/playwright/webui/specs/storage-backup-export.spec.cjs`

The localized backup-cleanup case intentionally persists `cs_CZ.utf8` for
`test-admin`, but previously called the shared English-only `logout()` helper
without restoring the account. The Nix WebUI test continues with the same
database, so later scripts logged that account back into Czech and failed their
English baseline. The case now uses the repository's established
`switchLanguage()` plus `try`/`finally` convention to restore `en_US.utf8` and
log out even when an assertion fails. Both English and Czech cleanup assertions
remain unchanged. The shared auth helper was deliberately not made
locale-agnostic: doing so would hide leaked fixture state and weaken the normal
English-baseline assertion for all callers. Production locale behavior and all
compressed-send code are unchanged.

Focused quick checks:

- locked-flake Node syntax:
  `nix shell --no-write-lock-file --inputs-from . nixpkgs#nodejs --command node --check tests/playwright/webui/specs/storage-backup-export.spec.cjs`
  — exit 0;
- Nix syntax: `nix-instantiate --parse tests/suite/webui.nix` — exit 0;
- CI selector regression: `ruby tests/ci-selection-test.rb` — 16 runs,
  55 assertions, 0 failures/errors/skips;
- runner discovery:
  `./test-runner.sh ls 'webui#{storage-backup-export,networking-dns,vps-lifecycle,incident-escalation}'`
  — exit 0 and listed exactly those four scripts; it launched no VM/test;
- `git show --check 12f02d1f` — exit 0;
- mandatory Overcommit pre-commit hooks in `nix develop .#vpsadmin`:
  Nixfmt, MigrationSpecs, VpsadminWebuiI18n, and VpsadminApiI18n all passed;
  commit-message TextWidth, SingleLineSubject, and TrailingPeriod all passed.

The first host-shell hook attempt was correctly rejected until the unchanged
Overcommit configuration and four repository-owned plugins were inspected and
signed. A second host-shell attempt lacked `msgattrib` and `mariadb`; the final
declared-shell run supplied both and passed every hook. No hook was bypassed.

The new range is exactly one logical commit, with no migration, dependency,
schema, API, production, or configuration changes and no obsolete follow-up
history. The branch is clean and one commit ahead of its published feature ref.
The earlier local commit IDs `22355bb`, `09be4af` were only unpublished amend
predecessors of the same patch; neither remains in the branch range.

Independent affected-lane review found no issues, after which the faithful
four-script WebUI VM check ran once with:

```sh
./test-runner.sh test --stop-on-failure \
  --state-dir /tmp/vpa-webui-locale-12f02d1 \
  'webui#{storage-backup-export,networking-dns,vps-lifecycle,incident-escalation}'
```

The runner completed **1 script / 1 test successfully in 3889.68 seconds** and
component
`/tmp/vpa-webui-locale-12f02d1/os-test-webui-fd1a3b33/test-result.txt`
contains `expected_success`. Its executed JSON is
`/nix/store/r4ghk5952hrwpk3nfqf6jzsmh4pj1429-os-test-vpsadmin-webui.json`
from derivation
`/nix/store/kdj9x481g7gnvqqpvwhwlzcyii4i8xn3-os-test-vpsadmin-webui.json.drv`.
The component log records this exact script order and timing:

| Script | Example result | Script time |
| --- | --- | --- |
| `incident-escalation` | 1/1 succeeded in 282.2 s | 723.76 s |
| `vps-lifecycle` | 1/1 succeeded in 858.44 s | 931.6 s |
| `storage-backup-export` | 1/1 succeeded in 484.08 s | 702.66 s |
| `networking-dns` | 1/1 succeeded in 848.84 s | 958.17 s |

Most importantly for the diagnosed state leak, `networking-dns` started at
18:09:20 +0100 immediately after `storage-backup-export` completed, and passed
at 18:25:18 +0100. This proves the localized backup case restored the shared
administrator preference before the next strict English-baseline caller. The
other two directly affected callers also passed in the same component.

Read-only quiescence reconciliation found both saved virtiofsd PIDs (`2086177`
and `2086243`) dead, no socket files under the state `socks/` directory, and no
process or listening Unix socket referencing the exact state path. No retry or
cleanup was performed. The previous CI artifact remains the authoritative
pre-fix failure; this retained state is the authoritative corrected run. No
push, CI retry, merge, deployment, or lifecycle action had occurred when this
receipt was assembled.

## WebUI correction publication and exact-head CI source (2026-11-27)

The reviewed and focused-VM-tested head was published without alteration over
the canonical SSH remote `git@github.com:vpsfreecz/vpsadmin.git`. Before the
push, the remote feature was
`cc494afeca6757a7cafb7476271e0342e7347b1b`, local head was
`12f02d1f0b9d941212b8282ad10684cb842fbcc0`, the worktree was clean, and the
old feature head was an ancestor of the new one. The normal, non-force push
fast-forwarded only
`refs/heads/2026-11-26-compressed-zfs-send` from `cc494afe` to `12f02d1f`.
Fresh post-push fetch and `ls-remote` reads both returned the exact local/remote
feature equality at `12f02d1f`; the worktree and tracking relation remained
clean.

The first push command was rejected locally before remote mutation because the
host-side Overcommit configuration signature was absent after the declared
shell had refreshed the hook installation. The unchanged repository
configuration had already been inspected; it was signed and the same normal
push then completed. No hook was bypassed and the failed attempt did not create
a workflow run.

Fresh default-branch inspection found that `master` had advanced from the
recorded historical base
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1` to
`991c455b1d515886642e680939fc2a5db8d39e87` through four unrelated commits:

1. `e9a527675 libnodectld: disable host-container collectors in minimal mode`
2. `f3a74127a nixos: enable nodectld watchdog supervision for every role`
3. `a8ef71638 nodectl: fix stop option parsing`
4. `991c455b1 packages: update gem dependencies`

`99207a8d` is an ancestor of the new default, with a symmetric count of `0 4`.
The lead explicitly retained the reviewed/tested feature head without rebase;
compatibility with current `master` is therefore a later integration refresh,
review, and check gate. It does not invalidate exact-head feature CI. The
post-push default read remained exactly `991c455b1d515886642e680939fc2a5db8d39e87`.

The portal comparison was captured explicitly using historical base
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1` and published head
`12f02d1f0b9d941212b8282ad10684cb842fbcc0`; `dev-session` returned
`baseLabel: Captured comparison`.

The push created this exact-head GitHub Actions source:

| Workflow | Workflow ID | Run / attempt | Head | Job | Status when captured |
| --- | ---: | --- | --- | --- | --- |
| `CI` | `228803702` | [`46043063780`](https://github.com/vpsfreecz/vpsadmin/actions/runs/46043063780) / `1` | `12f02d1f0b9d941212b8282ad10684cb842fbcc0` | [`Run selected ci-tagged tests` / `140655388795`](https://github.com/vpsfreecz/vpsadmin/actions/runs/46043063780/job/140655388795) | queued |

The run is push event number 1116 on branch
`2026-11-26-compressed-zfs-send`, created at 2026-11-27 17:35:39 UTC; its sole
job was created at 17:35:40 UTC. No manual rerun, cancellation, CI wait, merge,
deployment, cleanup, or lifecycle action was performed.

## Integration rebase preparation (2026-11-27)

The published and reviewed range
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1..12f02d1f0b9d941212b8282ad10684cb842fbcc0`
was rebased locally onto fresh `origin/master`
`991c455b1d515886642e680939fc2a5db8d39e87`. The prepared range is now:

1. `6225e41f0a4ec20575aec3a6fc239b322d00ccf0` — compressed-send policy;
2. `a000b85c1c3ba3b4fe38abfdd90de0c442222b9a` — storage payload assertions;
3. `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` — WebUI locale isolation.

The only replay conflict was the end of
`libnodectld/spec/nodectld/config_spec.rb`: current master had inserted its
runtime-mode example group where the policy commit inserted its configuration
examples. The resolution retains the master block unchanged, followed by one
separator line and the feature block unchanged. Production `config.rb` replayed
without conflict. Ordered stable patch IDs are:

| Commit | Old patch ID | Rebased patch ID |
| --- | --- | --- |
| policy | `6eacb321be212ea7c9d57cba63917a791dcac53d` | `c758af5b12ef5e3b5a4b2d6cb79cee8186425f39` |
| payload tests | `624b9d5ac7032bc422b0e6f76e0696d8c5c1edaa` | same |
| locale test | `52d882c22ec96750c74fdad6c31ce38bc1a04798` | same |

`git range-diff` marks only the policy commit `!`, showing the insertion context
after master's runtime-mode group; commits 2 and 3 are `=`. The semantic checks
are stronger than that context-sensitive first patch ID:

- all feature paths except `config.rb` and `config_spec.rb` are byte-identical
  between the old and rebased heads;
- the old and rebased production-config feature deltas have the same stable
  patch ID, `c9ff787c3253a32a8369fd76e5fb9e3a0af9bc7a`;
- the base-to-master and old-feature-to-rebased production-config deltas have
  the same stable patch ID, `66692c56c159530618706ad47002e48864d37d40`;
- the complete compressed-policy spec block has the same old/new SHA256,
  `9b5c308361a35b27043589afc0137877e4f87ade251c470be6fe6462f02edb1b`;
- master's runtime-mode spec block has the same master/rebased SHA256,
  `4cd05c84d41cd4ac37fabf9c396c583bb62841b66289d68b5e4661a107237add`.

Overlap-driven checks used the existing declared Ruby 3.4.12 environments:

- Ruby syntax for `config.rb` and `config_spec.rb`: both **Syntax OK**;
- combined `config_spec.rb`: **20 examples, 0 failures**, seed 3900, covering
  both master's runtime-mode behavior and the feature's compression, rejected
  load, callback and recovery behavior;
- RuboCop 1.85.1 on the two overlap files: **2 files, no offenses**;
- mandatory full-range ordinary `overcommit --run pre_commit --diff
  991c455b1d515886642e680939fc2a5db8d39e87`: Nixfmt, MigrationSpecs,
  VpsadminWebuiI18n, RuboCop and VpsadminApiI18n all passed;
- `git diff --check 991c455b..6c45b87a`: passed.

The first full-range hook attempt used `bundle exec overcommit`, the previously
documented unsupported form that leaks root Bundler activation into the API
child. It failed before the API task on missing API-local gems; the supported
ordinary invocation above then passed without a source change. Logs are
`/tmp/compressed-zfs-send-vpsadmin-rebase-config-check-final.log`,
`/tmp/compressed-zfs-send-vpsadmin-rebase-rubocop-final.log`,
`/tmp/compressed-zfs-send-vpsadmin-rebase-first-amend-hooks.log`, and
`/tmp/compressed-zfs-send-vpsadmin-rebase-overcommit-ordinary-final.log`.

The final local range is exactly three commits and 15 feature files. It contains
no migration, schema, dependency-lock, generated-client or alternate
implementation stream; master's dependency update is inherited from the new
base and is not replayed. The target is an ancestor of the prepared head and
the target/head symmetric count is `0 3`. The worktree is clean; the remote
feature remains at the prior published head `12f02d1f`, because this preparation
did not push or rewrite it. The prior reviewed storage and focused WebUI VM
receipts remain applicable to the unchanged feature behavior; only the actual
master overlap was rerun here, as directed. No long VM suite or CI was rerun.

The portal comparison is captured with exact base
`991c455b1d515886642e680939fc2a5db8d39e87` and head
`6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` (`baseLabel: Captured comparison`).
The prepared range still requires affected-lane review and lead-owned integration
claim, fresh target check and merge hooks before it can enter `master`.

## Rebased feature publication and CI sources (2026-11-27)

Affected-lane review reported no findings. A fresh SSH fetch immediately before
publication returned default `991c455b1d515886642e680939fc2a5db8d39e87`
and feature `12f02d1f0b9d941212b8282ad10684cb842fbcc0`, exactly the expected lease.
The clean local head was the reviewed
`6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`. The feature ref was then updated
with the exact lease:

```sh
git push \
  --force-with-lease=refs/heads/2026-11-26-compressed-zfs-send:12f02d1f0b9d941212b8282ad10684cb842fbcc0 \
  origin \
  6c45b87ab4f1934f90f0575f58e1149e72c8f0b6:refs/heads/2026-11-26-compressed-zfs-send
```

The push reported only the intended forced feature update. Fresh post-push SSH
fetch and `ls-remote` reads both returned feature `6c45b87a` and unchanged
`master` `991c455b`; local head, tracking ref and remote feature are equal, and
the worktree/index are clean. The exact comparison was recaptured with base
`991c455b1d515886642e680939fc2a5db8d39e87` and head
`6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`.

The push created exact-head attempt 1 sources at 2026-11-27 21:04:41 UTC:

| Workflow | Workflow ID | Run | Initial job source |
| --- | ---: | ---: | --- |
| i18n health | `307073542` | `46067883013` | WebUI `140737510282`; API `140737510836` |
| RuboCop | `229534945` | `46067883018` | `rubocop` `140737510110` |
| libnodectld Specs | `247475646` | `46067883030` | `libnodectld specs` `140737510663` |
| API Specs (topic parallel) | `234996228` | `46067883043` | matrix run source; 26 jobs were queued/started when read |
| CI | `228803702` | `46067883166` | `Run selected ci-tagged tests` `140737510832` |

Every run reports push event head
`6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`, attempt 1. The selected-test CI
run and job were queued when captured; the other workflows were queued or in
progress. These are source receipts only: no workflow was awaited, manually
rerun, cancelled or otherwise mutated. No claim, default merge, configuration,
deployment or lifecycle action was performed.
