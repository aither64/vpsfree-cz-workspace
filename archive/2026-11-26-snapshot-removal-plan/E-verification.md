# Package E: storage verification and KB preparation

Owner: implementer4, retained Sol/xhigh with workspace_write; capacity confirmed
with no previous package. The bound session identity was verified by
`dev-session current` in this session's tracking directory; both DEV_SESSION
environment variables were absent. This record contains this session's own
work and canonical Git-source references, with no other-session content.

## Current delivery

**Storage verification passed at clean `6dd2e06b51ee54ee57e9e115e849717a6223094e`: all five examples, native/wrapper exit 0, 61m20s total.** Local VM resources returned after exact effect accounting. The final section and [terminal receipt](e-storage-run-6dd2e06/terminal-receipt.json) contain the evidence. KB assessment and optional unpublished candidates are accepted; no remaining E check is queued. Lead accepted the complete E package at this exact head after inspecting the terminal receipt and final summary. E retains source/failure follow-up ownership; capacity is available, with no new package or check queued.

- Repository/worktree: `worktrees/2026-11-26-snapshot-removal-plan/vpsadmin`;
  branch `2026-11-26-snapshot-removal-plan`.
- Implementation baseline: `99207a8dcd92f5907c52dbc99af52b30aa7ecac1`.
- E source: `tests/suite/storage/dataset-snapshot-removal.nix` and its
  scenario-only `dataset-snapshot-removal-common.nix`.
- Original reviewed E head from B's authorized replay receipt is
  `44a76f5f1e8e61189616d88fc2aedee17bb22ea4`, parent
  `355433439b422234cc33f0ca686f920642b9bad4`. E originally committed
  `838af886c12e24c6c765819ac3526c3233e80e3f`, parent
  `6103662dd71f55073a9b85be5ce251e64d32c561`, in the lead-authorized third
  exclusive window. Exactly three paths: the two scenario files above and
  the single registration in `tests/all-tests.nix`, 507 insertions total.
  No migrations, schema, runtime commands, dependency pins or generated files
  are introduced by E.
- Narrow R2 follow-up is committed as
  `84bfc24b42bd2effc2e6e99b8e0479288ddde71d`, parent
  `d0f549280b2f87d0a31c1e3ae1da2dc71a441f58`; see its review/commit addendum
  below. This was the immutable input to the first failed storage run.
- Current accepted fixture-corrected source is
  `830242d322cb8762d7cd152150ab37c79ec82de6`, parent
  `84bfc24b42bd2effc2e6e99b8e0479288ddde71d`. Its scenario/helper blobs remain unchanged through the successfully tested final head `6dd2e06b51ee54ee57e9e115e849717a6223094e`.
- Lead accepted the source-readiness milestone on 2026-11-27 from this record
  and a targeted scenario sample. This accepts coverage/source preparation,
  not runtime success or package closure. E retains commits, hooks and fixes;
  A → B → E index order and the explicit window requirement remain in force.
- A owns runtime selector/tag and CI validation and prepared/format-checked the
  single `tests/all-tests.nix` registration for `storage/dataset-snapshot-removal`
  (name `storage-dataset-snapshot-removal`; tags `ci`, `vpsadmin`, `storage`).
  A originally left this hunk uncommitted so its first API/export head stayed self-contained.
  The lead explicitly authorized E to stage/commit that one registration hunk
  alongside its two scenario files in the third window. That commit is complete;
  no other shared selector content was changed by E.
- Design.md's settled v1 fields/digest/error marker are confirmed by A and
  architect0. No consequential deviation is requested. A confirmed the actual
  `response.dataset` preview envelope and top-level HaveAPI stale error; the
  scenario uses the existing raw CLI's unwrapped dataset response. Inspected
  A's [actual stale endpoint fixture](api-fixtures/stale.json): `status:false`,
  `response:null`, localized message, and top-level
  `errors.manifest_digest:["stale_preview"]`. A reports its endpoint assertion
  also proves no task queued. This is API evidence, not a storage runtime pass.
  Also inspected A's [actual preview](api-fixtures/preview.json) and
  [preview description](api-fixtures/description.json): the preview contains
  `response.dataset` with manifest version 1, digest and full manifest, source
  and backup locations, and an empty `_meta` without a receipt. Description
  declares a nonblocking POST, recursive false / disable_plans true defaults,
  hash output under dataset, and manifest type exactly `Custom`. A reports the
  removal description requires manifest_digest. These confirm the scenario's
  API assumptions; isolated schema export remains C's post-commit dependency.

## Acceptance represented in source

The two-node scenario reuses remote-common's real VPS, pool, snapshot, rollback,
backup, child-dataset and storage-inspection helpers. A repeated rollback creates
nested branch origins. The fixture additionally copies one real ZFS snapshot
into a separate historical tree with shared SIP membership, creates an empty
branch and empty tree, and maintains a second backup pool that becomes closed
but available. Fixture DB rows have matching real storage; no fake storage
commands or general test framework are added.

The test covers complete root-only preview/defaults, repeatable digest and no
task/storage/plan effects; stale snapshot drift; rejection of an unavailable
closed target before deletion; partial deletion after an injected backup hold;
actual remaining DB/ZFS path reconciliation; ordinary failed-chain release;
and a deliberate new-preview retry. It checks branch-before-origin command
ordering and the global source-last command boundary. Independent pools may
interleave, so partial-effect proof requires actual earlier backup snapshot
deletion rather than assuming one complete pool is deleted first.

It verifies all selected SIPs, memberships, branches, trees and logical
snapshots disappear; DIP shells and their ZFS GUIDs survive. Live source text,
checksum, dataset identity/history, quotas/properties, VPS configuration,
resources and running state survive both failure and success. A logical child
retains history under default recursion false, then loses it under explicit
recursion true. Unrelated source/backup history, files and shared-plan membership
remain intact throughout.

Cached scheduler action IDs/members are fed to the ordinary chain entry points
after default plan removal and must create no work/history. A owns the real-DB
concurrent loaded-object proof. Explicit disable_plans false retains memberships;
the real daily plan has one group-snapshot action and selects one open backup
destination. The corrected fixture exercises those retained actions and uses an
ordinary explicit backup for the other pool. Each destination creates a fresh
tree/full first stream followed by an incremental in the same tree. Both backup
copies' restored snapshot files are checked, and scheduled actions remain intact.

If the hold failure becomes fatal or leaves uncertain effects/pending metadata,
the scenario must fail and retain the ordinary failure evidence. It performs no
manual lock release, database repair, forced clone/hold cleanup beyond releasing
its own injected hold, or automatic mutation retry. Such a result returns to A
and the lead for diagnosis; it cannot be converted into a pass by fixture repair.

## Quick checks and deferred run

Completed on the unchanged source before the E commit, with results reused
within their source-only scope:

- `nix-instantiate --parse` for both new files: pass.
- `ruby -c` for each file's extracted embedded Ruby body: pass.
- Repository-pinned nixfmt 1.5.0 format/check: pass, using realized
  `/nix/store/y7dzw78kc9rcr53j9zzsjw3imljn4ax4-nixfmt-1.5.0/bin/nixfmt`.
  The tool path was resolved from this repository's exact flake input. No shared
  shell-hook/bundle setup was repeated while A recovered Overcommit.

Affected source checks were repeated after the final E edit and pass. The first
extraction command needed adjustment for nixfmt's multiline assignment; its
format-aware rerun compiled both complete embedded bodies successfully.
Required hooks ran during
E's authorized commit window. The lead invokes independent final review only
after all intended source commits and quick checks pass. No long real-ZFS or
Playwright integration, independent review, deployment or KB capture has run.

The successful commit command was
`nix develop .#vpsadmin --command git commit -F /tmp/snapshot-removal-e-commit-message.txt`,
terminal status 0. Nixfmt, MigrationSpecs, VpsadminWebuiI18n and VpsadminApiI18n
all passed. Commit-message hooks passed with warnings for body lines over 72
columns; every line satisfies the repository's required maximum of 80.
No hook was bypassed. Initial attempts from an incomplete minimal shell stopped
before a commit: overriding GEM_PATH hid Overcommit's REXML dependency, then
gettext/MariaDB were unavailable. Using the full repository Nix shell resolved
both environment issues without source changes or duplicate hook installation.

Verified series at E's completed window:

| Package | Exact head | Parent |
| --- | --- | --- |
| A | `10df8f0230507d63551ec727605c61dca3c7985c` | `99207a8dcd92f5907c52dbc99af52b30aa7ecac1` |
| B | `6103662dd71f55073a9b85be5ce251e64d32c561` | `10df8f0230507d63551ec727605c61dca3c7985c` |
| E | `838af886c12e24c6c765819ac3526c3233e80e3f` | `6103662dd71f55073a9b85be5ce251e64d32c561` |

E's index ownership was explicitly returned after terminal status and read-only
verification of the head and empty index. E's three paths are clean. At that
boundary the worktree retained one unrelated unstaged modification to
`tests/playwright/webui/specs/storage-backup-export.spec.cjs`; B confirmed it is
its lead-assigned bilingual desktop/mobile follow-up. E preserved that path.
Later history changes belong to their named owner and must refresh these refs;
this table is exact-window evidence, not an assertion about a future moving head.
No migrations appear in E's commit or the complete baseline-to-E A+B+E diff.
No superseded E approach, dependency stream or transitional migration exists.
No push, independent review or integration was performed by E.

B's later lead-authorized viewport fixup/autosquash replay completed with
terminal status 0 and explicitly returned index ownership. B's final receipt
maps old B/E range
`10df8f0230507d63551ec727605c61dca3c7985c..838af886c12e24c6c765819ac3526c3233e80e3f`
to new range
`10df8f0230507d63551ec727605c61dca3c7985c..44a76f5f1e8e61189616d88fc2aedee17bb22ea4`:
new B is `355433439b422234cc33f0ca686f920642b9bad4`, and new E is
`44a76f5f1e8e61189616d88fc2aedee17bb22ea4`. Exact A remains new B's parent and
an ancestor. B proved all three E blobs, author/date and message identical;
the final tree adds exactly its accepted bilingual desktop/mobile viewport
patch to old E. B reports clean tree/index and no push. Lead and R received
the old/new equivalence evidence. E made no Git mutation and reuses unchanged
source-only checks rather than rerunning them. Use new E for later reviewed
verification, subject to any later intended source commits. No migrations or
E-source consolidation boundary changed in this replay.

### Review correction: ordinary daily-plan destination

The independent reviewer found that reviewed E
`44a76f5f1e8e61189616d88fc2aedee17bb22ea4` wrongly expected two cached backup
actions from the ordinary daily plan. `DatasetPlans::Executor#add_backup` selects
one open destination with `take!`; earlier explicit backups do not create a
second scheduled action. This was a deterministic fixture error, not evidence
of a runtime failure or a product plan-semantics change.

Lead assigned the narrow correction to E. The committed change is confined to
`tests/suite/storage/dataset-snapshot-removal.nix`: assert one backup action,
derive its destination rather than assume a pool, execute that retained action
for both full and incremental transfers, and invoke ordinary `fire_backup` for
the other destination. Preserve both pools' new-tree/same-tree, stream snapshot
names and payload assertions, plus verify cached jobs stay unchanged. No helper,
production semantics, dependency or migration change. Diff: 19 insertions,
5 deletions. The observed branch head before editing was
`d0f549280b2f87d0a31c1e3ae1da2dc71a441f58`; reviewed E44a76f remains the original
source-review reference.

Affected quick checks passed: pinned nixfmt --check and nix-instantiate --parse
for the scenario pair, complete embedded Ruby syntax for both bodies, and
git diff --check for the changed scenario. No VM execution or broad check ran.
E made no staging/commit mutation while A's docs-only reviewfix1 window owned the
index. The lead targeted-inspected and accepted the +19/-5 correction under
narrow-fix step 9, then granted an exclusive one-file commit window. No broad
review rerun or VM run was required at this source-fix boundary.

The correction committed as `84bfc24b42bd2effc2e6e99b8e0479288ddde71d`, parent
`d0f549280b2f87d0a31c1e3ae1da2dc71a441f58`, using
`nix develop .#vpsadmin --command git commit -F /tmp/snapshot-removal-e-r2-commit-message.txt`.
Terminal status 0; Nixfmt, MigrationSpecs, VpsadminWebuiI18n and VpsadminApiI18n
all passed. Commit-message hooks passed with advisory subject/body width warnings;
every line is within the required 80-character maximum. No bypass. Fresh
post-command inspection confirmed exactly the one accepted file, clean worktree
and empty index; E explicitly returned index ownership before record updates.

Original reviewed range ends at E44a76f; the later A documentation correction
d0f5492 and E R2 correction 84bfc24 remain explicit follow-ups. No autosquash or
rebase occurred. New scenario blob is
`ae9eba568c943ff97c5d7bfb4bf94fbafed1da35`. Helper blob
`030ef2b7f43f1b1320bf01f9de642c26c6d819ec`, registration blob
`07a0658ec833d5e430ca9648eb3ae3f98cd11e65`, flake.lock blob
`e53d2b042cbe8b874e593b49ac6e09cfc315e3ce`, API, packages and flake.nix are
unchanged from d0f5492. The correction changes the test source and requires the
later real-storage run; it does not make the full scenario patch-equivalent.
No production/protocol/dependency stream or migration changed, and no migration
appears in the complete baseline-to-84bfc24 diff. No push or long runtime/KB
operation was performed. Lead and R received this committed correction receipt.

Prepared storage command, only after final committed review and lead release:

```sh
./test-runner.sh test storage/dataset-snapshot-removal
```

Canonical cwd is the vpsadmin worktree above. Bind monitoring to the exact final
committed head, complete flake.lock/input graph and A's final selector/runtime
sources. Preserve the runner's native exit code, result directory, per-example
output, node command logs and failing chain/DB/ZFS evidence. This is one isolated
two-node scenario, using the existing test configuration and seed identities.
Estimated execution budget is 20–40 minutes after closures are prepared; this
is a planning estimate, not a measured result. Escalate at 45 minutes to inspect
the remaining example/build state without declaring failure or rerunning.
Individual storage chains already have a 1200-second bound. Builds/cache misses
are separate from VM execution. Stop an unexpected local kernel build under the
workspace verification procedure; do not silently permit it. Report fatal or
uncertain command/confirmation state promptly, preserving locks and evidence.

Use the monitor skill's fresh installed verification-watcher policy for the
authorized long command, or its explicit visible parent fallback if unavailable.
Source checks stay inline. A owns
selector validation; PHP/React owners provide their own exact focused browser
commands. This package does not schedule or launch their checks.

### Authorized storage run at 84bfc24

Lead accepted final source/history review and narrow-fix reconciliation in
`review.md`, then released the exact isolated command on clean
`84bfc24b42bd2effc2e6e99b8e0479288ddde71d`. No source/index edit preceded launch.
Operation ID `d783da68-cbd2-41bb-b6d6-7f5db38b5b33`; native exec session `33811`.
Command launched once at 2026-11-27 11:02:33 +0100; runner selected exactly
`storage/dataset-snapshot-removal` and started it at 11:02:58.

The current `/home/aither/bin/dev-session` wrapper selects
`/nix/store/n2192vx80yfylnqqich8839xx20ais7i-dev-workspace-0.2.0`. Read its
catalog digest `1184a2cf511b6e77ff7afe12433027abe06e8bb0b897f39cffc26efd443d1a7c`
and matching `dw_c699c3bf36ffc569cca1d7f83580bf68e6fffbb536cfad0d` TOML:
Luna/low, operation lifetime, max 1, full_access, danger-full-access/never.
The exposed delegation launcher cannot bind this named utility TOML identity;
E reported that limit and reconciled that no watcher or test had launched.
The skill's visible parent fallback therefore owns this single run; no utility
identity/slot was consumed and no duplicate watcher or command was launched.
Parent remains active and owns interpretation, diagnosis and next-step proposals.

Raw durable artifacts are in ignored `e-storage-run-84bfc24/`:
`input-receipt.json`, complete `flake-metadata.json`, `command.log`, `started-at`,
and terminal `exit-status`/`finished-at` when available. The input receipt binds
cwd, argv, exact clean head and scenario/helper/shared-fixture/registration/
machine/wrapper blobs. Self source is
`/nix/store/gcyfilr4m3844k7a1kmhdf8xi74v076g-source`. Locked graph includes
vpsadminos `e9d55bada43c888ae91139d549d156a0831817de`, primary nixpkgs
`94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`, unstable nixpkgs
`2786a2a72088ecf32aea5b3ec52099e6a7cff78f`, impermanence
`fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2`, its nixpkgs
`e4bae1bd10c9c57b2cf517953ab70060a828ee6f`, home-manager
`c47b2cc64a629f8e075de52e4742de688f930dc6`, ruby-lxc
`004bf35eb90d41ba60b347b5b1e73d868a4f95d9`, and netlinkrb
`d9de53d843d2586ffa5b7b404887fa801c697ddf`. The metadata retains every NAR hash
and follows edge rather than relying on this abbreviated prose graph.

Initial repository-source derivation:
`/nix/store/qmi2jablfyxb05ifm9zc9qdm2si0jggb-test-runner-repository-source.drv`.
Runner state is `/tmp/os-test-runner`; reservation is three machines,
24 GiB RAM, 24 GiB shared memory and 16 CPUs. At launch the runner's limits were
53.1 GiB RAM and 28.4 GiB shared memory; lead was informed for C/D coordination.
Preparation completed at 11:07:24; guests launched at 11:07:40–42. Actual config
derivation is
`/nix/store/p9wd5jigygyk9lmwf94v6b6hdda9plzi-os-test-storage-dataset-snapshot-removal.json.drv`,
output `/nix/store/gywlsn200706gfqn5q9y3pycrndx6lsg-os-test-storage-dataset-snapshot-removal.json`.
The runner package is `/nix/store/33m7zqaxlkby67k1ppvq06q8vm6m3wlr-test-runner`.
Its repository snapshot
`/nix/store/zg1664ary9c3f80m8ri2iwdldmv1kcfm-source` is retained by
`/nix/store/x1g9ah4l5hq16yjjr7b5ccp58zfrckcc-test-runner-repository-source`;
seven relevant source files matched the recorded checkout byte-for-byte.

| Guest | Exact system output |
| --- | --- |
| services | `/nix/store/ldwv5k7jd7pjkidclj0np2c9l64y2zqw-nixos-system-vpsadmin-services-26.05pre-git` |
| node1 | `/nix/store/rgkk37wfvp55ir29gyb512r79d189k03-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba` |
| node2 | `/nix/store/japxjjv1xy59rj7wgc26c2n93qxcfrfa-vpsadminos-system-vpsadmin-node2-26.05.git.e9d55ba` |

Result directory is
`/tmp/os-test-runner/os-test-storage__dataset-snapshot-removal-fa774f5a`.
Its test-runner, shell, console, virtiofs and per-machine command logs retain
build/DB/ZFS/task evidence. `actual-test-config.json`, `actual-test-script.rb`,
`actual-store-paths.txt`, NAR/reference metadata and the complete recursive
`actual-input-derivations.json` are retained in the ignored run artifact directory.
The latter is 26,741,898 bytes, SHA-256
`4673ffabfae297647cc6487e89f1f95eb969f056b69cf263f8004b57c3474341`;
actual script SHA-256 is
`aab002b38fa2c61437c52fab8a1edbe6846ff3139d4a441930b6fa9867406f5f`.
First fixture example began at 11:14:54 and failed at 11:30:25 after 931.13
seconds. Its exact first failing command was
`vpsadminctl --raw dataset.snapshot create 3 -- --label unrelated-removal`,
11:30:13–11:30:25, status 1, `Action failed: object not found`. The fixture
created its unrelated top-level dataset directly on the VPS hypervisor pool,
without a VPS record. Existing Dataset::Snapshot::Create requires
`Vps.find_by!` for a hypervisor root before constructing a snapshot chain.
This identifies an E fixture gap rather than a snapshot-removal product result.
Earlier real snapshots/rollbacks on the properly created VPS had progressed.

The first setup aborted before root plan registration and preservation proofs
were fully initialized, so dependent examples cannot establish acceptance.
The runner's native implementation has launch-time stop-on-failure at the
test/script boundary and no live graceful after-current-example interface.
Its example evaluator continues the declared sequence; E did not send signals,
invoke private stop helpers, or mutate guest queues/chains/locks. Lead was
informed promptly of the first cause and the supported fixture proposal:
use existing create_vps plus dataset_info for the unrelated data on the same
hypervisor pool, preserving its shared group-plan membership and proof keys.
The lead later narrowed the source-edit restriction after the existing sealed
config/repository receipts proved the active evaluator never rereads mutable
worktree scenario code. E prepared only the disjoint draft described below;
the actual running config still had original script SHA-256 `aab002...` and its
old standalone fixture. No stage, hook mutation or new VM run preceded terminal
accounting, and the draft was never relabeled as the failed run's input.

The original command terminated with status 1 at 11:44:53: 2,540 seconds total,
2,515.06 seconds reported by the runner and 2,201.36 seconds for the script.
All six examples failed. The remaining outcomes follow incomplete setup:
closed-pool flag was never changed, plan/job and proof fields were unset, and
the source marker file was never written. The last example reached its backup
payload read and failed because that marker was absent. These dependent
outcomes do not establish storage/API acceptance. No unexpected kernel build
occurred, no retry ran, and the failed source/input graph remains immutable.

Native guest cleanup completed at 11:44:52. Recorded QEMU PIDs 2362750,
2362799 and 2362852, wrapper/runner/child PIDs 2313266, 2313270 and 2316381
were all absent after terminal return; no process referred to the exact result
directory and no run lock remained held. The graph receipt command's session
99814 had already ended with status 0; no watcher or other E tool session
remained active. Shared memory returned to 48 GiB available (168 KiB used).
Cleanup was the runner's ordinary path, with no manual chain/queue/lock or
signal intervention. The stopped guest disks and all logs remain in the exact
result directory; `terminal-receipt.json` and `test-result.txt` were retained
in the ignored artifact directory. Lead received this terminal/resource proof
promptly so B could use the released native resources.

### Causal fixture correction after the first storage run

Lead accepted the narrow source diff under direct review step 9: one scenario
file, 7 insertions and 3 deletions. Setup becomes an existing supported
`before(:context)` hook, preserving every topology/assertion; the unrelated
fixture uses existing `create_vps` plus the same `dataset_info` readiness loop
already proven by the target fixture on the same node and pool. Its dataset,
copy, full-name, file, backup and shared-group-plan proof keys are unchanged.
The selected framework invokes context and example Procs with the same lexical
self; this scenario uses instance variables and no `let` helpers. A failed
context hook aborts dependent examples without a new guard or runner framework.

Focused checks passed on the changed scenario: repository-pinned Nixfmt check,
Nix parse, complete embedded Ruby syntax and diff whitespace. API snapshot
lookup equivalence is established by the existing hypervisor/VPS guard and
the first run's successful target snapshots using the reused creation helper.
No additional boot-only reproduction or broad API/UI/export check was run.
Only after original terminal/resource accounting, E staged the one accepted
file and ran ordinary commit hooks in the exclusive authorized window. Commit
`830242d322cb8762d7cd152150ab37c79ec82de6`, parent
`84bfc24b42bd2effc2e6e99b8e0479288ddde71d`, completed with status 0 using
`nix develop .#vpsadmin --command git commit -F /tmp/snapshot-removal-e-fixture-commit-message.txt`.
Nixfmt, MigrationSpecs, WebuiI18n, ApiI18n and all commit-message hooks passed
without warnings or bypass. Fresh Git inspection confirmed only the accepted
+7/-3 scenario diff, clean worktree and empty index; E explicitly returned the
index. A mistyped full SHA in the first report was immediately corrected to
the verified SHA above; it was never a source/input reference.

Corrected scenario blob is `09191f5e04ab1f34427427df62d14df6ae8482e3`.
Helper `030ef2b7f43f1b1320bf01f9de642c26c6d819ec`, registration
`07a0658ec833d5e430ca9648eb3ae3f98cd11e65`, flake.lock
`e53d2b042cbe8b874e593b49ac6e09cfc315e3ce`, API, packages and flake.nix are
unchanged from the failed run's source. No migrations occur in this correction
or the complete baseline-to-830242d diff. The original failed graph/config and
script belong solely to 84bfc24; no new graph or result is claimed for 830242d.
The supported hook intentionally changes setup + six examples to setup + five
examples while retaining every topology assertion and real acceptance check.

Lead accepted this narrow correction under step 9. B now owns the sole local
VM slot at exact 830242d; E must not launch concurrently. A's publication
preparation established source-level CI eligibility: the feature ref is absent,
remote master/merge-base remains exact 99207a8d, and the first-push diff includes
both tests/all-tests.nix and tests/ci-selection.yml. Either forces full `tag=ci`;
the corrected scenario is registered with that tag. The push workflow has no
branch restriction and its self-hosted test job invokes
`./test-runner.sh test --state-dir "$TEST_RUNNER_STATE_DIR" -f --jobs auto --filter 'tag=ci'`.
Push stop_on_failure defaults false. This is A's source inspection, not an
observed run or proof the scenario passed.

Lead owns publication release and exact-run runtime observation. A reported the
released ordinary SSH publication complete at exact
`830242d322cb8762d7cd152150ab37c79ec82de6`, fresh feature-head equality,
unchanged remote master 99207a8d, and clean source/index. Integration workflow
`228803702`, run `45985677817`, attempt 1 has that exact head and was in progress
at discovery. Lead has these IDs and owns its runtime observer. No dispatch or
duplicate local run was launched by A/E. Existing workflow_dispatch inputs are
only mode full|auto and stop_on_failure Boolean, with no scenario/filter input;
both modes select full tag=ci at this head. Confirm selected-script
summary and storage scenario result; full logs are uploaded only for failure or
cancellation, so a green aggregate alone is insufficient per-scenario evidence.
Remote CI can provide E runtime proof while B runs. Otherwise E waits for B's
resource return and explicit release. No local rerun or duplicate watcher was
launched by A/E. No extra check, VM, source edit, push or KB operation is
authorized by this wait. Conditional next local command is:

```sh
./test-runner.sh test --stop-on-failure storage/dataset-snapshot-removal
```

Bind that single run to a freshly verified exact accepted head/input receipt and
current monitoring policy after release. The CLI flag stops at test/script
boundaries; the context hook is what prevents dependent execution after setup
failure. Do not repeat the old failing input. Reuse unchanged source-only
evidence only within its scope. The first run measured about five minutes of
closure/image preparation, 7.5 minutes of guest/services startup, 15.5 minutes
to the fixture failure and dependent execution to 42m20s total; a new run needs
an updated budget based on these observations, while its 45-minute escalation
reports actual progress rather than declaring success/failure or killing work.

## Bounded external KB assessment and optional candidates

Lead released this existing acceptance requirement without VM use, alongside
B's sole local browser run. A fresh SSH fetch and ls-remote confirmed KB contract
master `c064b4fe87d66486c5eb8f43cb278a464d8574ab`; fresh remote feature equality
confirmed PHP/API `830242d322cb8762d7cd152150ab37c79ec82de6`; PR 338 read confirmed
React `189ce85e5836df5ecc3d098e6202fdbb943fdd96`. This assessment uses those exact
current sources, not the earlier cached-baseline observation. Canonical AGENTS,
the complete `docs/webui-change-workflow.md`, and routed workspace guidance were
read. Its old schema-4 example does not override current workspace schema 5.

Materialized canonical Git snapshots and exact-source temporary navigation/
capture inputs live under ignored `kb-impact-830242/`. The canonical
`tools/check-contract.rb` ran with the repository-pinned Ruby 3.4.9
`/nix/store/k5zrvznvg3h4b7spivvflxsb1xxw1i0k-ruby-3.4.9/bin/ruby`, passing
47 controls, 38 paths, 35 bound capture concepts and 3 semantic selectors, with
no label/fingerprint drift. `source-receipt.json`, `contract-check-receipt.json`
and `contract-check.log` retain command, exact inputs and result. No fingerprints
were blindly refreshed and no new destructive intent reused an existing ID.

PHP adds an inline options form after the existing admin cleanup form on the
dataset editor. `dataset_snapshot_removal_available()` requires isAdmin plus
both complete POST/action contracts; the route repeats the gate. Existing
backup forms, VPS routes and documentation landmarks are unchanged. B confirmed
these exact source facts and its role/capability regression evidence. React
adds a card after the existing plans/cleanup block, renders null for member,
support, unauthenticated or incomplete capability, changes no routes/sidebar/
member labels, and adds no KB link. D supplied exact source/tests and existing
189ce85e bilingual desktop/mobile evidence in `d-react-evidence.md`; E did not
repeat a browser run. React fixture images remain separate from PHP KB captures.

Canonical capture login selects test-user1, seeded at member level 1. The only
dataset routes in the entire capture inventory are create and mount; no concept
visits editor/plans/removal. Storage screenshots visit unchanged member backup,
VPS dataset, mount and export surfaces. Together with explicit null/admin gates
and unchanged surrounding declarations, this supports **no affected existing
member capture or member navigation behavior**. No capture regeneration or new
admin walkthrough is indicated for this feature; this does not claim new live
capture or deployed-feature proof.

Twelve fresh read-only `kb-page get` production sources were reviewed, all exit 0:

| Wiki | Exact page IDs |
| --- | --- |
| Czech | `navody:vps:datasety`, `navody:vps:kvm`, `navody:vps:zalohy`, `navody:vps:exporty`, `navody:vps:obnova_webu_zo_zalohy`, `navody:vps:sprava` |
| English | `manuals:vps:datasets`, `manuals:vps:kvm`, `manuals:vps:backups`, `manuals:vps:exports`, `manuals:vps:vpsadminos:storage`, `manuals:vps:management` |

`production-read-receipts.json` records read timestamps, page IDs, file paths,
byte counts and SHA-256 values. The command supplies page source rather than a
production revision ID; no revision/complete release-manifest provenance is
claimed. Current media references match existing member concepts. The dataset,
KVM, export, recovery/storage and management prose needs no behavior change.
The two backup pages' absolute VPS deletion restrictions remain true for members
but were identified as an audience-framing ambiguity. Architect confirmed the
accepted design adds no member capability or support/on-demand purge policy;
the lead accepted the assessment and chose only an optional copy clarification.

Lead directly applied the context-owning EN/CS writing skill and supplied exact
wording. E inserted it mechanically in two local full-page candidates, preserving
surrounding flow and wrapping, with no other byte change outside the four exact
replacement spans. Every tag, link and media target is identical. The existing
vpsFree writing workflow and pinned EN/CS guides were read for fidelity; E did
not change the lead's copy or invent an admin procedure/service promise.

| Page | Source SHA-256 | Optional unpublished candidate SHA-256 |
| --- | --- | --- |
| `navody:vps:zalohy` | `0e69608a01510ebd780d98726ed837d318125eb6ab5fc1eb045f4ebe34b92748` | `180b8f7043c882dbdd4231f22cefcdfafab4acf8c7150e49cc9c99edc9931e77` |
| `manuals:vps:backups` | `bf33238145ed6c10f5f88c76f202f27123f2fac4fbe6ba568438b6efc54052a4` | `76429b85e3562da3c9eededfa88036a0e2d4d5f02da03d71679a2e8352065b67` |

Files: [Czech full-page candidate](kb-impact-830242/candidates/cs-navody-vps-zalohy.txt),
[English full-page candidate](kb-impact-830242/candidates/en-manuals-vps-backups.txt),
[exact diff](kb-impact-830242/candidate-diff.patch),
[source/candidate receipt](kb-impact-830242/candidate-receipts.json).
Each old span occurred exactly once; reverse application recovers the fetched
source byte-for-byte, and independent protected-markup comparison passed.

These are optional unpublished local candidates, not canonical KB source
changes. Per the lead's bounded release, no KB repository pin update/commit,
full bin/check, capture generation, new service/VM, full source inventory,
staging/release manifest or publication workflow was executed or claimed.
Production remains unchanged. Any future publication must re-establish source
revision freshness and run the separately authorized full guarded workflow;
this delivery asks for no production action. Lead inspected this assessment
and the exact candidate diff, accepted the protected-content/member-scope proof
and no-capture conclusion, and closed further KB discovery/workflow/capture work.
Optional unpublished candidates are neither a production release request nor a
blocker. E retains only corrected-storage ownership: capacity is available for
the conditional storage release after B's operation 95007 returns the local
resources, or exact lead-observed CI supplies scenario proof. No local launch
before explicit release and a fresh capacity/source check; no new package,
cleanup or lifecycle action is authorized.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/


### Released corrected storage run at d5c3065 (in progress)

Lead released the sole local VM slot after B95007 terminal/effect accounting
and accepted the bilingual locator correction. Clean exact head is
`d5c30654e8f0b89a602f730cbce41d3a2e4f155a`, parent
`830242d322cb8762d7cd152150ab37c79ec82de6`; scenario, helper, registration and
lock blobs remain `09191f5e`, `030ef2b7`, `07a0658e`, and `e53d2b04`.
This result is independent of the failed immutable 84bfc24 run above.

One command launched, operation `e04c84d2-6dfe-4083-87c6-1556efb95d79`, native
exec session `30893`, with a fresh owned state directory:

```sh
./test-runner.sh test --state-dir /tmp/e-sr-d5-wh9h3bt9 --stop-on-failure storage/dataset-snapshot-removal
```

Ignored [run artifacts](e-storage-run-d5c306/input-receipt.json) retain complete
locked flake metadata, tracked source tree, file hashes, argv, timestamps and
native stdout/exit receipts. Flake self source is
`/nix/store/jirdi6ms5vnpjvd3vijf2pgw91ks2pk5-source`. Fresh capacity admission
was 64,668 MiB RAM and 40,076 MiB shared memory after ordinary 8,192 MiB
reserves, with no environment overrides. Runner independently admitted
62.6 GiB RAM and 39.1 GiB shared memory, reserving three machines,
24 GiB RAM, 24 GiB shared memory and 16 CPUs. No oversized fallback is used.

Current selected package is
`/nix/store/4d0iy6lkl1jq9nngi9mkf3mb2ydj6vxi-dev-workspace-0.2.0`, catalog
`1184a2cf511b6e77ff7afe12433027abe06e8bb0b897f39cffc26efd443d1a7c`;
Luna/low/max1/full_access and matching `dw_c699c3bf36ffc569cca1d7f83580bf68e6fffbb536cfad0d`
TOML retain explicit danger-full-access/never. Exposed launcher still cannot
bind that utility identity; visible monitor-skill parent fallback owns the
single run, without a utility or duplicate command. Parent remains active.
Expected total budget is 40–70 minutes; 45 minutes is a progress escalation,
not a timeout or result. No product acceptance is claimed while running.

Actual prepared config is `/nix/store/y2scfj02pjmwqjlxzb0pb6l2c4rf0mg8-os-test-storage-dataset-snapshot-removal.json`, derivation `/nix/store/xq1w6y6vkizqq81d5lvbqkdrn234riva-os-test-storage-dataset-snapshot-removal.json.drv`. The evaluator
uses immutable repository `/nix/store/n783fvay5jl59f2ab8nwsp7i8wvkj6q2-source`; retained script SHA256 is
`f40da9c5a935b2ddc15c6c6e3c5058502243340c6bf44c326c6519a66d060bdb`. Complete recursive derivation graph is 26,741,986 bytes,
SHA256 `8823fe5d6db92b62b4e6143f9d84f9a771f579e036a22b2c2d55cacca50dc7f6`. All six receipt source comparisons matched; three
machine sharedFileSystems maps are empty, with no live worktree bind/read.
A and lead received this natural receipt before A's isolated endpoint-inventory
metadata edit; active run remains exact d5c3065.

| Guest | Actual system output |
| --- | --- |
| node1 | `/nix/store/xdnnb4h6qydlzx05j01sdwwayqgk71wl-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba` |
| node2 | `/nix/store/p3fyjhzyrkvnxpiypmqm1g8pzlnxcnps-vpsadminos-system-vpsadmin-node2-26.05.git.e9d55ba` |
| services | `/nix/store/f8lf4ls5k9x5k41q7rcs5fdvs1gr5bny-nixos-system-vpsadmin-services-26.05pre-git` |


Workspace-update pause requested at 2026-11-27T13:08:40.416554+01:00. Current run remains incomplete: first two examples passed, third hold/removal example active; no terminal exit receipt. Checkpoint and current native process/log inventory retained in `e-storage-run-d5c306/pause-checkpoint.json` and `E-resume-checkpoint.md`. E retains VM slot/effects ownership; resources are **not returned**. No repair/retry/source mutation/forced lock or guest change. Resume must inspect partial effects before any command launch.

Second workspace-update pause at 2026-11-27T13:13:43.350943+01:00: original30893 survived/reconciled without retry;3/5 partial-failure/reconciliation/fresh-review retry passed317.43s,4/5 stale-job+explicit recursion passed156.6s. Fifth retained-plan/full+incremental continuation active. Exact d5 remains authoritative; no exit receipt, resources not returned. Latest ignored pause2 receipts and E-resume-checkpoint.md preserve current effects.


### Interrupted corrected run: partial evidence and resource return

The second workspace update interrupted native session `30893`; on resume
2026-11-27 13:18:21 it returned `Unknown process id`. Neither wrapper
`exit-status`/`finished-at` nor a terminal runner result exists. This is
**incomplete**, not a product failure or a full scenario pass. No retry occurred.

Four behavioral examples passed on immutable d5c3065:

| Example | Result / elapsed |
| --- | --- |
| Complete root-only preview, no task/storage mutation | passed, 125.00 s |
| Stale preview and unavailable closed destination reject before deletion | passed, 164.98 s |
| Hold-induced partial backup deletion, actual-effect reconciliation, preservation and fresh-review retry | passed, 317.43 s |
| Stale scheduled jobs and explicit descendant recursion | passed, 156.60 s |

Fifth example started 13:12:54. It created the retained ordinary plan and
`one-time-purge` snapshot, then entered its first pre-purge ordinary backup,
`Dataset::Backup.fire` source DIP 1 to destination DIP 2, chain 41.
Last saved poll at 13:15:30 returned state 1 (active). It had not reached the
explicit `disable_plans:false` removal or scheduled/both-pool full→incremental
continuation assertions. Those remain unverified. Guest disk images preserve
last persisted DB/ZFS/task state; no boot, repair, private helper or forced
queue/chain/lock change was used after interruption.

At 13:20:08, exact accounting found all 12 recorded wrapper/runner/QEMU/virtiofs
PIDs absent; no same-state process, open file descriptor, held lock or active
Unix socket remained. RAM available was 77,515 MiB; `/dev/shm` free 48,268 MiB.
Inert socket pathnames, PID files and guest images remain preserved.
[Accounting receipt](e-storage-run-d5c306/interruption-accounting.json) and all
`interrupted-*.log` copies retain the result. E **returned the local VM
resources** to lead scheduling, without claiming native cleanup or task success.

### Supported recovery assessment (source only)

The exact retained runner `/nix/store/33m7zqaxlkby67k1ppvq06q8vm6m3wlr-test-runner`
provides no supported continuation at the unfinished fifth example. Its native
CLI exposes `ls`, `test` and `debug`; selection is per test/script (this scenario
has one `default` script). `--state-dir` stores disks/logs and lock ownership.
`test_evaluator.rb:616-708` constructs a new `ScriptState`, evaluates the entire
script, then evaluates examples from index 1. Ruby fixture variables, root/child/
unrelated baselines and fifth-example locals were in the lost evaluator process.
`debug` opens a fresh interactive evaluator, not an execution checkpoint.
Reusing saved disks would not restore those invariants or establish a faithful
fifth-example continuation. No framework patch/harness/selective skip is proposed.

Shortest faithful proposed next batch, **only after lead scheduling/release**:
one complete unchanged `storage/dataset-snapshot-removal` with
`--stop-on-failure` and a fresh short owned `--state-dir`, bound to fresh clean
accepted final head and complete source/input/capacity receipt. Preserve this
d5 interrupted evidence separately; do not relabel it to the later
covered-endpoint-only final head or overwrite its saved state.

Estimate 60–80 minutes total: observed preparation 4m10s, context setup 30m08s,
first four examples 12m44s, plus the unfinished fifth and teardown. This is an
estimate; escalate at 45 minutes with concrete progress rather than infer failure.
The full rerun preserves all setup/topology assertions, root/child/unrelated
payload/checksum/GUID/quota/VPS and history/plan invariants, deliberate
hold/reconciliation/fresh-preview retry, disabled stale jobs/recursion,
explicit false retained plans, real scheduled destination plus other-pool
ordinary full→incremental continuation and backup payload checks.
No new VM, source/Git/CI/KB/lifecycle action was taken for this assessment.


### Released full storage run at 6dd2e06 (active)

Clean exact head `6dd2e06b51ee54ee57e9e115e849717a6223094e`, parent `fb1a387147397654addfa6a1d4369eb6ee56e14f`. Lead accepted browser-only successor plus conservative manual capacity admission. One command only: `./test-runner.sh test --state-dir /tmp/e-sr-6d-do1oudbs --stop-on-failure storage/dataset-snapshot-removal`. Native session4020; operationdc60e00c-812d-416f-8f75-63fd17d95b9f. Fresh complete tracked source/12 runtime+fixture+seed hashes and locked flake metadata retained under ignored `e-storage-run-6dd2e06/`; selfsource `/nix/store/rjar8i2az44d00i0l9kbc4c28hvk72sv-source`. Own admission RAM73111MiB/shm44957MiB each exceeded authorized43008MiB budget, defaults8192MiB reserves/no overrides, no additional unaccounted demand; no foreign identifying source retained. Current package6j7rpx catalog4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922, Luna/low/max1/fullaccess matching dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46 danger-full-access/never. Named-identity callable limitation requires visible parent fallback; no watcher/registration or duplicate command. Runner reserved3guests/24GiB RAM+shm/16CPU. Parent active,60–80min estimate/45min concrete progress milestone. Earlier interrupted d5 fourpasses remain separate partial evidence.

Actual immutable boundary: repository `/nix/store/1z6illpfjhabxfvp6w8g0fkazrzavbmq-source` rooted by `/nix/store/z07jf5xz8s77ph0hs5vkzxns30zsry5f-test-runner-repository-source`, config `/nix/store/da1xvp6wi7m3qmwzng92qyrx814bpqds-os-test-storage-dataset-snapshot-removal.json`, derivation `/nix/store/5dzvz7p299ybykavkw1lpphk8kqpf9cy-os-test-storage-dataset-snapshot-removal.json.drv`. All12 launch source comparisons match; three guest sharedFileSystems empty. Script SHA256 `f40da9c5a935b2ddc15c6c6e3c5058502243340c6bf44c326c6519a66d060bdb`; full recursive derivation graph 26741986 bytes, SHA256 `1084f887e4fbf8c3b3e64687110b14f1b2ac1b48a8d3c73513215f2ec018c6f3`. Sealed receipt sent lead before any later source mutation.

| Guest | Actual system output |
| --- | --- |
| node1 | `/nix/store/300645irb2wyscb1zpq4h59bh5lan9kg-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba` |
| node2 | `/nix/store/bsiq3az7ipbiv0sgfmd2h0qp2favj5fi-vpsadminos-system-vpsadmin-node2-26.05.git.e9d55ba` |
| services | `/nix/store/4baj9981ah1rvikn3nb0n8y9nn1f884d-nixos-system-vpsadmin-services-26.05pre-git` |


### Final storage verification: PASS at 6dd2e06

The released unchanged real-storage scenario completed successfully on clean
`6dd2e06b51ee54ee57e9e115e849717a6223094e`, parent
`fb1a387147397654addfa6a1d4369eb6ee56e14f`. No source/index/commit mutation,
repair or retry occurred. Native session `4020` and wrapper both exited **0**.
Command started 2026-11-27 14:12:23 +0100 and finished 15:13:43: 61m20s wrapper,
3661.28s runner, 3362.62s script. Native summary: one test successful.

```sh
./test-runner.sh test --state-dir /tmp/e-sr-6d-do1oudbs --stop-on-failure storage/dataset-snapshot-removal
```

| Actual example | Result / elapsed |
| --- | --- |
| Complete root-only preview without task or storage mutation | passed / 122.28 s |
| Stale review and unavailable closed destination reject before deletion | passed / 170.14 s |
| Hold-induced partial backup deletion, actual-effect reconciliation, fresh-review retry | passed / 345.26 s |
| Disabled stale scheduled jobs and explicit descendant recursion | passed / 148.16 s |
| Explicitly retained plan, first full stream then incremental | passed / 687.61 s |

All reviewed assertions executed: source plus both backup pools, nested/shared
rollback history/nonhead snapshots/empty branch and tree containers; closed
available pool deletion and unavailable preflight rejection; selected history
removed while backup DatasetInPool shells remain; nonrecursive child preservation
and explicit recursive removal; default plan disabling and stale-job no-op;
explicit `disable_plans:false` retaining actual scheduled jobs, one ordinary
scheduled backup destination plus explicit ordinary Backup on the other pool,
first new full tree then incremental streams in the same head tree; both-pool
backup snapshot payloads. Source/child/unrelated payload text+checksum, dataset
GUID/properties/quota, VPS state and resource allocations, unrelated history,
backup data/plans and cached jobs remained equal to their baselines after partial
failure and successful deletion. The hold path failed nonfatally, proved actual
partial effects, reconciled DB/ZFS state and ordinary release, and required a
fresh preview before deliberate retry. No manual queue/chain/lock repair.

The source-only narrow correction and completed full run now supply the missing
retained-plan/full→incremental proof. This does not relabel the original failed
84bfc24 run or interrupted d5c3065 four-pass result; those retain separate
immutable inputs, artifacts and limits above.

[Terminal receipt](e-storage-run-6dd2e06/terminal-receipt.json) binds head, argv,
exit/timestamps, all log hashes and effect accounting. Complete stdout,
`test-result.txt`, runner/machine command/console/virtiofs logs, actual sealed
config/script, 12 source comparisons, locked flake metadata, store metadata and
complete recursive derivation graph are preserved in ignored
`e-storage-run-6dd2e06/`. Native run directory:
`/tmp/e-sr-6d-do1oudbs/os-test-storage__dataset-snapshot-removal-fa774f5a`.

At 15:14:17 the recorded wrapper PID 3816476 was absent and no same-state
process, open state FD, held lock or active Unix socket remained. Native cleanup
removed managed guest images; three inert virtiofs PID pathnames remain.
Input-graph helper 77781 ended 0, native source command 4020 ended 0, no watcher,
other operation-owned cell or pending tool session exists. Available RAM was
68,264 MiB and free shared memory 41,042 MiB. E **returned the local VM resources**
to lead scheduling. No claim about unrelated host processes is made.

Final source worktree/index is clean at the tested head. No new source file,
commit, history rewrite, migration, dependency update, CI poll, foreign mutation,
KB operation, deployment or session lifecycle action was performed. KB assessment
and optional unpublished candidates remain accepted separately. No storage
verification gap remains within this scenario; package acceptance and any final
cross-repository delivery decisions remain lead-owned.


### Explicit obsolete-state cleanup — 28 November

User-authorized exact five obsolete state/root candidates have been removed after fresh reference/ownership/retention audit and compact evidence preservation. One ordinary Nix dry run and one ordinary GC ended0; all target config/images are absent. Full measurements, provenance, concurrent-collector attribution and limitations are in [cleanup.md](cleanup.md). Historical raw run-directory links above now name removed obsolete data; preserved regular config/script/input graphs/native logs/receipts remain under this session's evidence directories. Source/storage/KB acceptance unchanged, no lifecycle or profile-generation action.
