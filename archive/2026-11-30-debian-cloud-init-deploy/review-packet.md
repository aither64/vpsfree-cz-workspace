# Cloud-init package-index refresh — review packet

Implementation owner: implementer0. Design: work/2026-11-30-debian-cloud-init-deploy/design.md.
Repository: git@github.com:vpsfreecz/vpsadmin.git; target master.
Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-debian-cloud-init-deploy/vpsadmin.
Base: 8df386afd5c32d8c03589fa4bd60f77509780a90.
Final head: 31586a347d3d99ef75c0fc980b5a8633058f80c1.

## Requested behavior

Attempt `apt-get update || true` before the existing Debian/Ubuntu install;
attempt `apk update --update-cache || true` before the existing Alpine/Chimera
install. Keep refresh and install on separate lines in the existing `set -e`
script. Refresh failure continues with unchanged diagnostics; install failure
remains fatal before enablement and seed writing. Other distro commands,
package arguments, transaction output and permissions remain unchanged.

Explicit user decisions: refresh failure is non-fatal; Gentoo stays unchanged.
No new abstraction, upgrades, retries, mirror policy, persistence, API, UI or
logging. Prior strict-refresh investigation is superseded by this user policy.

## Files and commit disposition

- libnodectld/lib/nodectld/vps_user_data/cloud_init.rb: three command-string
  replacements and one comment explaining use of cached metadata on refresh
  failure.
- libnodectld/spec/nodectld/vps_user_data/cloud_init_spec.rb: one local spec
  executes generated scripts with `/bin/sh` and PATH-isolated package-manager
  doubles; stubs enablement and seed actions to harmless markers. Four distro
  branches x two refresh statuses x two install statuses = 16 behavior cases; 100 lines, local to the owning spec.

One coherent commit: implementation and its regression coverage are inseparable.
Complete series (8df386afd5c32d8c03589fa4bd60f77509780a90..31586a347d3d99ef75c0fc980b5a8633058f80c1):

```text
31586a347d3d99ef75c0fc980b5a8633058f80c1 libnodectld: refresh indexes before installing cloud-init
```
No prior feature commits, superseded code, migrations, schema changes, generated
artifacts, dependency/input/channel updates or repeated-update streams. No
release/deployment/external-consumer migration provenance applies. The feature head was subsequently published after the independent review
below; no code has been merged into master or deployed by this package.

## Quick verification

- Ruby syntax and `git diff --check`: pass.
- Full libnodectld RuboCop: 408 files/no offenses, exit 0.
  `nix develop .#vpsadmin --command bash -c 'cd libnodectld
  BUNDLE_GEMFILE=../Gemfile bundle exec rubocop'`
  Root bundle supplies lint gems absent from the component Gemfile; cwd selects
  the component's inherited configuration.
- Focused RSpec: PASS, 18 examples/0 failures, random seed 39836, MariaDB
  11.4.13, watcher reports exit 0 (~88 seconds including fresh bundle setup).
  Exact files: spec/nodectld/vps_user_data/cloud_init_spec.rb and
  spec/nodectld/commands/vps/deploy_user_data_spec.rb. Full durable output:
  worktree/.gems/cloud-init-checks.log. Native command session 32905 joined.
- First required hook-backed commit refused before commit: API i18n hook lacks
  declared fresh-worktree API gems. Nixfmt, MigrationSpecs, WebUI i18n and
  RuboCop passed. Normal task-local API Nix shell setup succeeded (exit 0,
  38.4 seconds); unchanged commit retry succeeded with every pre-commit
  hook and commit-message hook passing. API translation health accounted for
  most commit duration (~minute). Commit-message TextWidth emitted nonfatal
  >72-column warnings; all lines meet the mandatory 80-column limit.
- Independent review passed with no findings; feature publication completed.
  CI is in progress; lead owns fixed-run observation. See receipt below.

Exact focused-spec invocation (prepared ignored launcher, entered from repository root):

```sh
nix develop .#libnodectld --command bash "$PWD/.gems/cloud-init-rspec.sh"
```

The launcher runs from the shell-selected libnodectld directory:

```sh
unset RUBYOPT
export GEM_HOME="$VPSADMIN_REPO_ROOT/libnodectld/.gems"
export GEM_PATH="$GEM_HOME:$VPSADMIN_REPO_ROOT/.gems"
export BUNDLE_PATH="$GEM_HOME"
export BUNDLER_VERSION=4.1.1
export PATH="$VPSADMIN_REPO_ROOT/.gems/bin:$PATH"
bundler_entry="$VPSADMIN_REPO_ROOT/.gems/gems/bundler-4.1.1/exe/bundle"
ruby "$bundler_entry" install
ruby "$bundler_entry" exec rspec spec/nodectld/vps_user_data/cloud_init_spec.rb spec/nodectld/commands/vps/deploy_user_data_spec.rb
```

Commit command: `nix develop .#vpsadmin --command git commit -F
/tmp/2026-11-30-debian-cloud-init-commit-message`, successful after API hook
setup `nix develop .#api --command bundle check`. Fresh `git fetch origin`
after commit confirms origin/master remains the exact base above.
`dev-session worktree capture-comparison` recorded that base and final head.

## Environment failure and recovery evidence

The declared libnodectld Nix shell initially used pre-existing shared
`/tmp/dev-ruby-gems`. Its installed Bundler 4.0.23 lacks `bundler/env.rb` and
`bundler/cli/check.rb`, although its cached gem archive contains both. An explicit
complete nested Bundler 4.1.1 made `bundle check` pass, but actual RSpec loading
then found missing `active_record/base.rb`. A bounded scan also found missing
ActiveModel `validations.rb` and ActiveSupport `core_ext.rb` despite top-level
require files/gemspecs being present. Thus gem metadata satisfaction did not
establish usable dependency contents. The cause of the historical pruning or
corruption is unknown; shared files were not repaired.

Use the declared Nix component shell but clear broken `RUBYOPT` preloading,
bootstrap from the complete task-local root `.gems` Bundler 4.1.1, and install the
declared test bundle into ignored task-local `libnodectld/.gems`. Prepared small
ignored launcher scripts save full output to `.gems/cloud-init-checks.log`.
The first monitored multiline wrapper had a serialization error; only each
underlying lint/spec status was accepted, and the replacement uses a file argv.
Two later monitor starts used invalid 33-character caller IDs and explicitly
submitted nothing. The unique standalone native spec run then passed; neither
refusal was a runtime-availability defect.
No product changes were made for the environment issue.

## Documentation routing and fidelity

- Cached-metadata policy -> libnodectld maintainers, local implementation
  rationale -> inline comment in CloudInit#install_command -> three command
  strings and behavior spec.
- Package-manager compatibility/failure limits -> design owner and reviewer,
  current-session design/evidence -> design.md and original APK evidence report
  -> official APK 2/3 option/update source and the focused shell regression spec.
- Individual verification/setup recovery -> developers resuming this package,
  execution evidence -> this packet and ignored check log -> actual command
  results and file presence scan above.

Checked docs/README.md, docs/overview.md and docs/operations/nodectld.md. No
standalone product documentation update is useful for this bounded internal
installer fix: the lasting rationale is next to the changed behavior and the
spec records the failure policy. Existing public operations, interface contracts
and recovery procedures are unchanged; nothing moved or retired.

## Compatibility, risk and remaining limits

Supported source-image scope includes Alpine 3.20–3.24 (APK 2/3), rolling Chimera
(APK 3), and Debian/Ubuntu versions in the design. `--update-cache` is deliberately
explicit for APK 2/3 compatibility. Source definitions do not identify versions
or source configuration of existing guests. Refresh is not an atomic snapshot;
offline/EOL/broken repositories and mirror changes can still cause install
failure. Refresh can partially update indexes, and that guest state is not
rolled back. No API/schema/protocol change or coordinated-node update is needed;
only new installation attempts differ between old/new node packages. Rollback
restores the daemon package, without undoing installed guest packages/indexes.

Real APT/APK/guest/network operations were not tested. The local regression spec
proves generated shell control flow, diagnostics and deployment sequencing with
safe doubles. No long integration or live deployment was run. Optional later
existing deployment integration case checks plumbing, not real index semantics.

Suggested review risk high under mandatory skill's host/node-behavior trigger,
although the patch is localized. Applicable lanes: general, architecture and
repetition, scope/proportionality, risk/compatibility. Lead owns reviewer selection
and invocation; saved reviewer0 settings must be retained. Review must conclude
on complete history, no migrations/repeated streams, documentation placement,
failure policy and test isolation before publication starts automatic long CI.

## Required hook setup

The fresh worktree had installed Overcommit hooks but no trusted configuration
signature, so initial worktree checkout finished while its post-checkout hook
returned failure. Standard `overcommit --sign` and `overcommit --sign pre_commit`
after reading the config/custom hooks reconciled trust; retrying dev-session
worktree registration succeeded. No hooks were disabled.

The first commit then refused in VpsadminApiI18n because api/.gems had not been
initialized. Its command deliberately uses the API Gemfile and task-local
BUNDLE_PATH=.gems even for this libnodectld change. Standard `nix develop .#api`
dependency setup prepares the exact declared hook environment; it changes no API
source. Complete output is retained in `.gems/cloud-init-api-setup.log`.

## Complete committed diff

```diff
diff --git a/libnodectld/lib/nodectld/vps_user_data/cloud_init.rb b/libnodectld/lib/nodectld/vps_user_data/cloud_init.rb
index 49fbb96a1..af3b94023 100644
--- a/libnodectld/lib/nodectld/vps_user_data/cloud_init.rb
+++ b/libnodectld/lib/nodectld/vps_user_data/cloud_init.rb
@@ -72,17 +72,18 @@ module NodeCtld
       end
 
       def install_command
+        # Let installation use cached metadata when refreshing fails.
         case @os_template['distribution']
         when 'almalinux', 'centos', 'fedora', 'rocky'
           'dnf install -y cloud-init'
         when 'alpine'
-          'apk add cloud-init'
+          "apk update --update-cache || true\napk add cloud-init"
         when 'arch'
           'pacman -Sy --noconfirm cloud-init'
         when 'chimera'
-          'apk add --no-interactive cloud-init'
+          "apk update --update-cache || true\napk add --no-interactive cloud-init"
         when 'debian', 'ubuntu'
-          'apt-get install -y cloud-init'
+          "apt-get update || true\napt-get install -y cloud-init"
         when 'opensuse'
           'zypper install -y cloud-init'
         when 'gentoo'
diff --git a/libnodectld/spec/nodectld/vps_user_data/cloud_init_spec.rb b/libnodectld/spec/nodectld/vps_user_data/cloud_init_spec.rb
new file mode 100644
index 000000000..2464df0da
--- /dev/null
+++ b/libnodectld/spec/nodectld/vps_user_data/cloud_init_spec.rb
@@ -0,0 +1,100 @@
+# frozen_string_literal: true
+
+require 'spec_helper'
+require 'open3'
+require 'nodectld/vps_user_data/cloud_init'
+
+RSpec.describe NodeCtld::VpsUserData::CloudInit do
+  let(:execution) do
+    directory = Dir.mktmpdir('cloud-init-spec')
+    { directory: directory, event_log: File.join(directory, 'events'), script_paths: [], results: [] }
+  end
+
+  after do
+    FileUtils.rm_f(execution[:script_paths])
+    FileUtils.rm_rf(execution[:directory])
+  end
+
+  {
+    'debian' => ['apt-get', 'update', 'install -y cloud-init'],
+    'ubuntu' => ['apt-get', 'update', 'install -y cloud-init'],
+    'alpine' => ['apk', 'update --update-cache', 'add cloud-init'],
+    'chimera' => ['apk', 'update --update-cache', 'add --no-interactive cloud-init']
+  }.each do |distro, (manager, refresh, install)|
+    context "with #{distro}" do
+      let(:handler) do
+        described_class.new(101, 'cloudinit_config', '#cloud-config', { 'distribution' => distro })
+      end
+
+      before do
+        command_path = File.join(execution[:directory], manager)
+        File.write(command_path, <<~SH)
+          #!/bin/sh
+          case "$1" in
+            update)
+              printf 'refresh %s\n' "$*" >> "$EVENT_LOG"
+              printf 'refresh stdout\n'
+              printf 'refresh stderr\n' >&2
+              exit "$REFRESH_STATUS"
+              ;;
+            add|install)
+              printf 'install %s\n' "$*" >> "$EVENT_LOG"
+              exit "$INSTALL_STATUS"
+              ;;
+            *) exit 99 ;;
+          esac
+        SH
+        File.chmod(0o755, command_path)
+
+        allow(handler).to receive(:enable_command).and_return('printf "enable\n" >> "$EVENT_LOG"')
+        allow(handler).to receive(:fork_chroot_wait).and_yield
+        allow(handler).to receive(:add_user_data) { File.open(execution[:event_log], 'a') { |f| f.puts('seed') } }
+        allow(handler).to receive(:osctl).with(
+          %i[ct runscript], [101, anything], { run_container: true, network: true }
+        ) do |_command, args, _options|
+          execution[:script_paths] << args.fetch(1)
+          stdout, stderr, status = Open3.capture3(
+            {
+              'PATH' => execution[:directory],
+              'EVENT_LOG' => execution[:event_log],
+              'REFRESH_STATUS' => refresh_status.to_s,
+              'INSTALL_STATUS' => install_status.to_s
+            },
+            '/bin/sh', args.fetch(1)
+          )
+          execution[:results] << [stdout, stderr, status.exitstatus]
+          unless status.success?
+            raise NodeCtld::SystemCommandFailed.new('osctl ct runscript', status.exitstatus, stdout + stderr)
+          end
+        end
+      end
+
+      [0, 17].product([0, 23]).each do |refresh_exit, install_exit|
+        context "when refresh exits #{refresh_exit} and installation exits #{install_exit}" do
+          let(:refresh_status) { refresh_exit }
+          let(:install_status) { install_exit }
+
+          if install_exit == 0
+            it 'installs before enabling and writing the seed, preserving refresh diagnostics' do
+              handler.deploy
+
+              expect(File.readlines(execution[:event_log], chomp: true)).to eq(
+                ["refresh #{refresh}", "install #{install}", 'enable', 'seed']
+              )
+              expect(execution[:results]).to eq([["refresh stdout\n", "refresh stderr\n", 0]])
+            end
+          else
+            it 'propagates installation failure before enabling or writing the seed' do
+              expect { handler.deploy }.to raise_error(NodeCtld::SystemCommandFailed)
+
+              expect(File.readlines(execution[:event_log], chomp: true)).to eq(["refresh #{refresh}", "install #{install}"])
+              expect(execution[:results]).to eq([["refresh stdout\n", "refresh stderr\n", 23]])
+              expect(handler).not_to have_received(:fork_chroot_wait)
+              expect(handler).not_to have_received(:add_user_data)
+            end
+          end
+        end
+      end
+    end
+  end
+end
```

## Handoff state

All intended changes committed; clean owned worktree. Independent final review
completed and feature branch published, with CI pending. No default-branch merge,
live guest operation, deployment or lifecycle action performed. Lead owns exact
CI observations and subsequent integration authorization; implementer0 retains
follow-up-fix ownership.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-30-debian-cloud-init-deploy/

## Independent review and publication receipt

Lead released feature publication after reviewer0 completed all four review lanes
on the exact base/head above with no findings; see [review.md](review.md).
Reviewer accepted full history, no migrations, no repeated update streams and
inline documentation placement. No substantive inputs changed afterward.

At 2026-11-30T10:47:59Z, the SSH feature push was complete and remote equality
verified. Before push, fresh fetch confirmed master still at the recorded base,
HEAD at the reviewed final head, and owned worktree clean. Command:

```sh
nix develop .#vpsadmin --command git push --set-upstream origin HEAD:refs/heads/2026-11-30-debian-cloud-init-deploy
git ls-remote --heads origin refs/heads/2026-11-30-debian-cloud-init-deploy
```

Push exit status 0; native session 54691 joined with no uncertain effects. Required
hooks remained enabled. `ls-remote`, local HEAD and local remote-tracking ref all
reported `31586a347d3d99ef75c0fc980b5a8633058f80c1`. No default branch was pushed.
The GitHub suggestion to create a PR was not acted on; none is required here.

Fixed-head GitHub Actions API returned these push runs for branch
`2026-11-30-debian-cloud-init-deploy`. Every run has attempt **1** and
headSha **31586a347d3d99ef75c0fc980b5a8633058f80c1**; all were in progress at
receipt time. Lead received these tuples for runtime observation:

| Workflow | workflowId | runId / URL |
| --- | --- | --- |
| CI | 228803702 | [46403319355](https://github.com/vpsfreecz/vpsadmin/actions/runs/46403319355) |
| libnodectld Specs | 247475646 | [46403319305](https://github.com/vpsfreecz/vpsadmin/actions/runs/46403319305) |
| RuboCop | 229534945 | [46403319524](https://github.com/vpsfreecz/vpsadmin/actions/runs/46403319524) |

Expected selector output from the exact committed diff:

```text
mode=selected
filter=tag=ci && (tag=dns || tag=network || tag=node || tag=storage || tag=supervisor || tag=vps)
reason=matched 1 runtime path(s)
tags=dns,network,node,storage,supervisor,vps
```

`tests/ci-selection.yml:476–479` maps the runtime file; its skip rule covers the
new spec file. `tests/all-tests.nix:114` registers
`vps/deploy-public-key-and-user-data`; that suite explicitly carries `ci` and
`vps` tags at lines 23–27. The selector therefore includes the planned plumbing
case. CI's absent-base/zero-selected fallback broadens coverage rather than
skipping it. Actual selected list and case results still require run evidence.
No duplicate local integration was launched.

The plumbing case deploys `format: script` and verifies wrapper/user-script files
in the guest rootfs; it does not exercise CloudInit or actual APT/APK refresh.
The libnodectld Specs workflow runs the entire component suite, and RuboCop runs
repository lint. No real-manager/live-node verification is claimed.

### Actual integration selection evidence — pending output

Bounded read of exact run 46403319355 attempt 1 identified job 141795111866,
`Run selected ci-tagged tests`. `Select integration tests` step 4 was completed
with success, while `Preview selected tests` step 6 was still in progress;
preparation/test execution steps were pending. The GitHub job-log endpoint
`repos/vpsfreecz/vpsadmin/actions/jobs/141795111866/logs` returned HTTP 503 on
one bounded availability read. No actual expanded test-list proof is retained
yet. This does not establish test or workflow failure; expected selection above
remains declaration-based pending the completed output. Runtime owns workflow
observation; no duplicate polling, rerun or manual integration was started.

## User-requested focused integration — environment correction

After the user clarified that the requested focused test meant integration,
lead released only existing `vps/deploy-public-key-and-user-data`, without
waiting for entire CI. Unit-spec rerun preparation stopped before any run.
The one integration scenario uses script-format user data, not CloudInit.

The runner's default path snapshot included ignored local gems. The final run
therefore bound its supported `TEST_RUNNER_REPO_ROOT` to clean committed source
`/nix/store/cfimgww99lq46vda46ks72ycja0flj6j-source`, proven by Git-flake metadata
at revision `31586a347d3d99ef75c0fc980b5a8633058f80c1`, narHash
`sha256-1E/B+EZts9yi5fSnfyOQLo29T0DY91STNjw36b63vK4=`. Exact one-case listing
passed, and the monitored dry-run/test built/fetched the required closure with
no local kernel build. Existing JSON receipt:
`/nix/store/5k0z5arwb3mb9az3sx4f7gny1gm37b6m-os-test-vps-deploy-public-key-and-user-data.json`.

The first unique monitored run exited 1 after about 229.72 seconds, before
scenario assertions. UNIXServer rejected a 159-byte socket path at osvm/shell.rb:52.
This is the known runner state-path constraint documented in
[the workspace lesson](../../notes/vpsadmin/2026-11-03-native-runner-unix-socket-path-length.md).
The run log and detailed state log remain under the owning worktree:

- `.gems/user-data-integration/run.log`
- `.gems/user-data-integration/state/os-test-vps__deploy-public-key-and-user-data-011a37c6/test-runner.log`

Terminal watcher evidence reported no runner/QEMU remaining. Owner's bounded
process inspection found no matching run, and the exact old `.lock` was free
(nonblocking acquire/release succeeded). Normal cleanup removed all managed
`.img`, `.pid` and socket entries; logs/result/config symlink remain intact.
No product diagnosis or source change followed this pre-assertion failure.

Small environment correction prepared: allocate a fresh short real directory
with `mktemp -d /tmp/udi-XXXXXX`, yielding **`/tmp/udi-6UUCCG`**. Its session
ownership is recorded in the worktree's ignored
`.gems/user-data-integration-rerun/state-path`. Pinned runner socket hash length
is 16; generated shell/shell0/virtiofs path checks are 49/50/58 bytes, safely
within the 107-byte usable Unix pathname limit. This preserves the failed state.

New frozen launcher: `.gems/user-data-integration-rerun/run.sh`, SHA256
`900421d0efe66b9a60cac73cf59a299be02006c04a7ff32a065d929e02a5949d`.
It checks the same final head/clean tree, keeps the same committed store source,
unsets optional VPSADMINOS_CONFIG and runs only:

```sh
./test-runner.sh test --state-dir /tmp/udi-6UUCCG vps/deploy-public-key-and-user-data
```

No duplicate cold preflight, unit/lint/dependency run or new test scenario is
needed. Full rerun output goes to `.gems/user-data-integration-rerun/run.log`;
results/state use the short directory above. Lead owns fresh watcher dispatch;
implementer0 has not launched the rerun and retains diagnosis/evidence ownership.
Unexpected local kernel compilation must stop/escalate; normal runner cleanup
owns VM/disks, preserving evidence of unfinished effects. No real package-manager
or changed CloudInit-path verification is claimed by this scenario.

### Focused integration final receipt — passed

The short-state rerun completed successfully under exact native monitor
`375d3a12545042c28af5565db6d7934a`; native command session 92765 joined and
all owned cells ended, exit **0**. The runner selected only
`vps/deploy-public-key-and-user-data` at final head
`31586a347d3d99ef75c0fc980b5a8633058f80c1`, using the exact clean store source,
unchanged input graph and launcher SHA256 documented above.

The sole example passed in **275.73 seconds** at 11:34:50 UTC. The script
reported 695.47 seconds including suite setup; outer runner completion at
11:36:01 UTC reports **827.4 seconds overall**, one test script of one test,
**1 test successful**. `test-result.txt` contains `expected_success`.
The watcher's elapsed metric differs; native runner/example durations are the
receipt's timing evidence, with no inferred wall-time reconciliation.

Assertions passed for exactly one deployed public key, completed deployment
transactions, wrapper path and script payload (`deploy-user-data-sentinel`) in
the guest rootfs. Both VMs shut down normally. This proves the existing
script-user-data integration path; it does **not** exercise CloudInit or real
APT/APK refresh behavior. No full-CI wait or duplicate local suite was needed.

Final bounded host resource check found no process matching the exact short
state/launcher, and nonblocking acquisition of the exact runner `.lock`
succeeded. No VM disks or live sockets remain. Two obsolete virtiofs PID marker
files refer to exited processes and are retained with the logs; no deletion was
needed. Original failed-run evidence and successful-run raw logs/config/result
remain intact. No session lifecycle/service operation was performed.

Owned project worktree remains clean at the exact final head, with no product,
test, source, index, branch or published-head changes from this verification.
Focused integration request is complete independently of remaining broader CI.

## Approved vpsadmin merge preparation

User explicitly directed merge plus staging/production channel updates; lead
allocated only vpsadmin/master preparation to implementer0. Configuration work,
CI cancellation and approved integration driver remain lead-owned/delegated
separately. No deployment or session lifecycle action follows from this approval.

Fresh fetch and remote-ref read confirmed target master remains the exact reviewed
base `8df386afd5c32d8c03589fa4bd60f77509780a90`, and feature branch/local reviewed
head remains `31586a347d3d99ef75c0fc980b5a8633058f80c1`. Default branch is master,
SSH remote `git@github.com:vpsfreecz/vpsadmin.git`. Full one-commit range and
+104/-3 two-file diff are unchanged; ancestry holds, no rebase or refreshed
migration/equivalence evidence is needed. Reviewer0/focused-check evidence remains
applicable. No new tests or CI reruns were performed.

Prepared clean detached temporary merge target:
`/tmp/vpa-merge-20261130-njxSh6`, HEAD at the exact master above. Its ignored
`.gems` and `api/.gems` links point to the already complete owned feature bundles;
no installation run was needed. Overcommit hooks remain installed/executable,
configuration and custom-hook trust signatures were prepared normally after the
fresh target's initial trust refusal. Configuration loading succeeds. Repository
declares no enabled PostMerge or PrePush tasks; framework hooks/trust stay active.

Lead handoff: acquire only the vpsadmin repository claim, then fresh fetch and
exact-head/clean-target checks; ordinary `merge --ff-only` of reviewed head;
inspect hooks; nonforce SSH `push origin HEAD:refs/heads/master`; fresh remote
master equality; release claim immediately before records/CI/target cleanup.
Any stale target or hook intervention returns to unlocked preparation after
reconciling effects. Implementer0 acquired no claim and performed no default-branch
merge or push. All preparation command sessions finished; target retained for
the lead's approved integration driver.

### vpsadmin/master integration receipt

Approval: the user's current integration turn said **“ok, merge it. cancel the
full CI workflows to save time. update vpsadmin on staging/production channels in
vpsfree-cz-configuration”**. Lead interpreted and executed this as explicit
vpsadmin/master merge approval; channel updates are separate configuration work,
with no deployment or session lifecycle action authorized.

Lead executed the approved critical section under repository claim
`859e2243` (lead-reported identifier), using retained clean target
`/tmp/vpa-merge-20261130-njxSh6`. Fresh target/master remained
`8df386afd5c32d8c03589fa4bd60f77509780a90`; ordinary fast-forward merge to
reviewed head **`31586a347d3d99ef75c0fc980b5a8633058f80c1`** succeeded without
hook errors. SSH push `HEAD:refs/heads/master` to
`git@github.com:vpsfreecz/vpsadmin.git` succeeded. Fresh `ls-remote` proved
`refs/heads/master` equals that exact final head, and target remained clean.
All mutation sessions joined with no uncertain effects or repair required.

Lead checked exact ownership status held, released the claim and verified its
released state **before** records/CI work. Reviewed range, history and migration
conclusions are unchanged. Feature branch is retained; temporary merge target is
retained per lead direction, without cleanup or lifecycle action. Implementer0
performed only this receipt update, with no source changes or test reruns.
