---
lifecycle: archived
---

# 2026-09-11-devcluster-packaging-investigation

## Current status

Implementation, history cleanup, deployment and user-authorized integration are
finished. The user explicitly chose the passing shorter verification as the
merge gate and directed us not to wait for full OS CI. User-requested resource cleanup is complete: all four feature worktrees and
both stopped test clusters are removed. Branches, tracking and handoff files
remain, and the session stays open.
No archive, delete or session closure was requested.

Former worktrees were under worktrees/2026-09-11-devcluster-packaging-investigation/,
with branch 2026-09-11-devcluster-packaging-investigation:

| Project | Final head | Integration |
| --- | --- | --- |
| vpsadminos | 15802517e2d92dda4ddc07ebac3d1d7ea087b430 | Fast-forwarded and pushed to staging |
| vpsfree-dev-workspace | c4df3838de8b42083bd43e86bfdff7d45a7e952f | Fast-forwarded and pushed to master |
| workspace | da639eb240d0e7bea874bf6aaf8aa575f67d73b7 | Fast-forwarded and pushed to shared master |
| vpsadmin | 8d0ccafd5b307115ddc4b1f24152ba30ed52e893 | Unmodified validation input, local branch |

Remote feature refs equal the remote default heads in all three changed projects.
Their clean worktrees have been removed. Workspace integration preserved every pre-existing
modified file and the shared index, verified with before/after hashes. The
workspace feature was rebased onto another session's tracking commit 941bf0ae;
its flake/configuration files and resulting deployed package are unchanged.
Fresh temporary target worktrees passed their relevant checks and were removed
with non-force git worktree remove. Feature branches remain; portal metadata retains every final head.

The six OS commits became two functional commits, 9ff85c8a3 and 15802517e.
Before rebase the squashed tree exactly matched 1b6566219; after rebase the
feature diff is byte-identical. Only inherited upstream flake.lock differed.
The OS and workspace feature rewrites used explicit leases. Existing reviews
remain applicable; history-validation.md records the mapping and verification.

Deployed package: /nix/store/aamx7bqmg406w3zrfnvpd60knhrgps4s-dev-workspace-0.2.0.
Stable command resolution and router/portal/Codex/tmux service health pass.
Generic runtime dependencies are unchanged. Both providers passed bridge start,
live update, ordinary restart and host/container marker checks. vpsAdmin also
retained API VPS1 and passed API stop/start. All three NixOS guests passed
active-toplevel equality and validity of every closure reference after restart.

Before cleanup, both clusters were stopped with all five images retained;
retained-images.json records that acceptance inventory. The explicit cleanup
request then removed both clusters, their images and socket/state directories. The vpsAdmin stop
used its existing DNS timeout fallback, followed by a confirming second stop.
The OS validation probe now waits for SSH and container metadata before strict
marker assertions, matching its existing control-channel readiness contract.
No product behavior was changed for those validation timing failures.

Short verification passes: OSVM 118 examples, runner 235 examples, normal hooks,
QEMU disk lifecycle, full organization/workspace flake checks, eight packaged
configurations and both runner loads. Organization feature CI 34686202032,
OS RSpec 34686156376 and RuboCop 34686156220 pass. OS feature CI 34686156204
has passed build/cache and AMD/Intel livepatch jobs; its full suite was still
running at the final snapshot. Default-branch runs 34688125397 (OS) and
34688141237 (organization) also continue. The user waived waiting for these
runs as a merge gate; they were not cancelled. See history-ci-status.json.

Kernel/NFS/livepatch repairs belong to the separate user-owned follow-up.
The standalone nfs-livepatch-handoff.md records the default-kernel selection
mismatch and the distinct NFS teardown fault, with evidence and repair boundaries.
Matching staging symptoms were not treated as resolution. No kernel or fixture
repair was made here; the password-reset session remains untouched.

Temporary bootstrap/config GC roots, integration worktrees and local validation
helpers/logs are removed after their useful evidence was recorded. The initiative cluster state is now removed; shared provider credentials
remain untouched in their normal private locations.
Initial tracking commits f50473c and 175313b remain the baseline; later tracking
updates stay in the shared working tree under normal checkpoint rules.

Handoff: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-11-devcluster-packaging-investigation/

## Investigation history

Investigation started September 11. The process had no DEV_SESSION_SLUG and
`dev-session current` returned no session. Created this separate initiative with
`dev-session start devcluster-packaging-investigation --no-attach --no-codex
--json`; the target session remains untouched.

## Commands run

- Committed initial tracking as shared-workspace `f50473c` after fetching origin
  and verifying shared master matched origin/master; no unrelated paths staged.
- Fetched organization upstream; FETCH_HEAD is `0a9c974994746e2a6d9d74e83cde8abbf0e65f0a`.
  This bare clone has no remote.origin.fetch mapping, so existing origin/master
  is stale; used the freshly fetched HEAD for the current-source comparison.
- Ran independent installed-payload `nix eval --offline --impure
  --no-write-lock-file` probes for both `cluster-config.drvPath` and
  `runner.drvPath`, overriding inputs to the original logged OS and vpsAdmin
  revisions. No source/default-branch update was needed to reproduce.
- Repeated evaluation with isolated copies containing proposed package assets
  and current OS runner dependency arguments. Used generated temporary SSH
  fixture material and an empty certificate fixture directory for evaluation.
- Inspected runner-build dry run, then built both temporary runner derivations
  and executed them without arguments to exercise Ruby/library loading only.
- Ran existing devcluster_status_test.rb from an isolated source copy through
  pinned Nix Ruby with the actual installed runtime contract.
- Probed the actual lock function with a failing callback command and marker.

- Read target tracking and original cluster-start.log.
- Inspected installed stable wrappers and extension catalog.
- Inspected organization extension source, local AGENTS.md and workspace config.

## Results

- Both configurations fail on absent defaults. vpsAdmin runner separately fails
  on the shared source outside its nested flake root.
- vpsAdminOS runner first fails on an uncalled overlay function. Correcting it
  exposes missing vpsadminosRubyGemConfig; adding that resolves dependency eval.
- An additional vpsAdminOS probe with the dependency fixes but the original
  `../lib` reference reproduces the same invalid-store-path error as vpsAdmin.
- With all temporary packaging/dependency corrections, both cluster config
  derivations and both runner derivations evaluate. Both runner packages build
  and show expected usage with exit 2, proving their Ruby dependencies load.
- Existing tests: 46 runs, 516 assertions, zero failures/errors/skips,
  49.202217 seconds, seed 26910.
- Lock callback probe returns zero after a deliberate `false` and executes the
  following marker. Original target logs corroborate build failure followed by
  launcher execution. Add explicit failure propagation to the repair scope.
- Evaluating vpsAdmin config performed a small source-preparation derivation.
  Runner builds involved four wrapper/bundle/stub derivations. No VM closure or
  Linux kernel was built and no VM was started.
- Findings, source history, recommended minimal repair, alternatives,
  compatibility constraints and the required two-provider acceptance matrix are
  in `investigation.md`. Full VM startup/update/restart is explicitly unverified.

## Investigation handoff (superseded by implementation below)

If implementation is requested, reuse this initiative and create an organization
extension worktree. Implement package boundaries, OS runner compatibility and
failure propagation, then commit/quick-check/review before live integration.
Use the stable dispatcher for candidate deployment and separate bridge clusters;
do not reset/adopt the password-reset session. No user input is needed to finish
the investigation report.

## Cleanup

Temporary evaluation/build/test scratch was created under
`/tmp/devcluster-packaging-probes-rraotntg`. Useful sanitized results are in the
report and evidence artifact; transient copies and generated SSH fixture keys
were removed at handoff. The first scratch removal encountered read-only shared
directories inherited from the Nix store copy; made only owned scratch
directories writable and completed removal. Built Nix outputs may be
garbage-collected normally.
No follow-up tracking-only commit is due on this short investigation; leave the
report/state/portal and durable note changes available in the working tree.

No other session files or clusters modified; no VMs or kernel builds started.
Keep this session open for follow-up; no archive/delete requested.

## Implementation phase (September 11)

The user approved implementation and user-profile deployment, with feature branches
retained and no merges. Reusing this explicitly selected initiative despite the
process lacking DEV_SESSION_SLUG; stable commands use the explicit slug.
The initial tracking commit is f50473c. Plan updated for the approved execution.

- Organization worktree: worktrees/2026-09-11-devcluster-packaging-investigation/vpsfree-dev-workspace,
  branch 2026-09-11-devcluster-packaging-investigation, base 0a9c974994746e2a6d9d74e83cde8abbf0e65f0a.
- Workspace feature worktree: worktrees/2026-09-11-devcluster-packaging-investigation/workspace,
  same branch name, base shared master f50473c. Shared checkout stays on master.
- Investigation-only scope statements above describe the completed prior phase;
  this implementation phase and updated plan now control the work.

### Implementation progress

- Committed package assets/docs as 55830a7 and OS runner dependencies as 30516d8.
  Package install checks and full package build passed. Its inherited generic
  checks passed (285 Ruby / 2737 assertions, 73 host / 438 assertions, declared
  sandbox skips; Go packages passed). Initial install test used coreutils/cmp;
  corrected it to diffutils/cmp before accepting the build.
- Failure propagation and actual-command regression tests committed as 35a7090:
  6 tests / 110 assertions pass, 46.4 seconds. Existing status/lifecycle tests
  also pass: 46 tests / 516 assertions, 49.9 seconds.
- Verified official action tags over SSH: checkout v7.0.1 and install-nix-action
  v31.11.1 remain latest. CI smoke step retains those refs.
- Added locked smoke inputs: vpsAdmin 8d0ccafd5, OS staging 3eaf7b732 and status
  587cd65b. The main nixpkgs/generic runtime inputs remain unchanged. Compared
  OS changes since the original diagnostic pin; latest staging includes kernel
  updates, so live VM builds still require an explicit cache check.
- Validation input worktrees registered under this initiative, same branch:
  vpsadmin at 8d0ccafd5 and vpsadminos at 3eaf7b732. No application edits.
  The OS post-checkout hook refused its changed signature after checkout was
  created. Inspected .overcommit.yml, retried registration successfully and
  entered its Nix shell to sign the verified configuration normally.
- The first packaged smoke invocation evaluated config drvPath and text in
  separate Nix processes. Consolidated them using --apply to avoid duplicate
  expensive machine evaluation, stopped the superseded invocation and started
  the final version. This is a test-runtime improvement, not a failed result.
- Corrected smoke test decoding: Nix fromJSON rejects writeText content carrying
  store context. Return raw text through nix eval --json, decode in Ruby instead.
- Override assertion initially used node1.memoryMiB. Inspection after its failure
  found vpsAdmin uses this for DB seed total_memory but hard-codes QEMU memory
  (test.nix:1614). This pre-existing limitation is outside the packaging repair;
  test supported bridge and SSH-forward overrides for both providers instead.
- Both expected Linux 6.12.109 kernel outputs are advertised by configured caches
  (nix path-info reports substitution, 13.5 MiB combined download). Full actual
  closure dry-run remains required before live starts.
- General review found no Blocking/Important issues and one Advisory: OS docs
  incorrectly mention a refresh step. Will remove that word from the OS section.

### Review reconciliation

All four fresh review lanes used gpt-5.6-sol/xhigh, high risk due to host lifecycle,
persisted cluster state and deployment. Reports are review-{general,architecture,
scope,risk}.md. Initial heads: general/architecture/risk 54b1d7a, scope 961dadf.
No Blocking findings. Reconciled findings:
- Architecture Important: exported overlays + shared local runner constructor.
  Implemented; no vpsAdminOS API change. Rerun architecture for this new helper.
- Risk/scope Important: implicit minimum OS source interface. Documented minimum
  6f9b2c755 (or compatible newer) and operator rebase requirement. Runner interface
  evaluation is forced before cluster-config builds, with a direct missing-overlay
  error. Older retained branches require source update; state/disks stay compatible.
- Risk Important: unchecked ready/PID/socket/log prep under conditional locking.
  Added explicit returns and regression with retained readiness + failed cleanup.
- Risk Important vs scope Advisory: transactional forced certificate replacement
  predates this range. Accepted as an existing residual, not a claimed guarantee:
  cert init/import --force (including documented encrypted-CA fallback) can lose
  old credential files if replacement fails late. This repair stops subsequent
  build/deploy work on failure; it does not promise atomic credential replacement.
  Full staging/rollback is separate credential hardening, outside the accepted
  packaging/failure-propagation boundary. No use of --force certificates is needed
  for live acceptance; do not replace another session's shared CA here.
- Risk Advisory: per-cluster config replacement now uses a same-directory temp
  file and removes that temp on failed jq/mv; original config survives parse error.
- General Advisory: removed nonexistent OS update refresh phase from docs.
- Narrow lifecycle remediations passed focused tests: 7 runs / 118 assertions,
  no failures/errors/skips, 52.9s. No reviewer rerun merely for these direct fixes.
- Smoke at 961dadf completed: both providers, bridge/local, default/override,
  eight configurations plus both built/loaded runners pass. Shared runner helper
  follow-up needs its own build/load verification before deployment.
- Committed remediation series was reworded only (no tree change): current head
  d2380cb, dependency builder 447d37c, failure propagation 8c3c7e2, assets55830a7.
- Initialized only this initiative's two configs through installed stable config
  commands. Shared credentials were already present; existing certificate covers
  every configured domain. No CA/key replacement needed or performed.
- Bridge probes: .41/.53/.61/.62/.71 did not respond; br0 up and no cluster QEMU
  processes found. Fresh probes will precede launch if time has elapsed.
- Actual OS config dry-run:90 small derivations,20 substitutions; no kernel
  compilation. Inspected linux-6.12.109-modules derivation: a buildEnv symlink
  union with depmod over cached kernel and ZFS outputs; modules-shrunk only copies
  the selected module closure. NixOS kernel advertised by cache.nixos.org and OS
  kernel by cache.vpsadminos.org. vpsAdmin actual-config dry-run still underway.
- Final shared-helper packaged smoke at tree d2380cb completed successfully:
  eight actual packaged configuration cases and both runner builds/loads.
- vpsAdmin actual-config dry-run completed:256 derivations (configuration files,
  app closures, module unions, initrds and disk images),33 substitutions/247.5MiB.
  No Linux kernel derivation will compile; both kernel outputs are cached.
- Minimum-interface negative check and independent reviewer probe on an actual
  retained pre-minimum OS worktree fail before configuration construction with
  the intended diagnostic. No older worktree or its state was modified.
- Architecture and risk reruns at exact head d2380cbe77f711627ba461ef9359724b6255a5db
  completed with no Blocking/Important/Advisory findings. Original architecture
  finding resolved; deliberate minimum-source contract verified. No other lane
  rerun needed for direct checks/docs/config-temp remediations. Rerun reports added.
- Full flake check and branch CI are next, followed by consumer pin/profile build.
- Organization feature pushed at d2380cb; Check workflow34622101634 running:
  https://github.com/vpsfreecz/dev-workspace/actions/runs/34622101634.
- Workspace pin generated with nix flake update vpsfree-dev-workspace. Recursively
  compared resolved lock dependency graphs (including follows/node renames): generic
  runtime bcbaf825d71285cbbd05b56e78bc386f2df480bd and package nixpkgs
  d58a46e3bc02d91ebe04667f8397752a749c0024 unchanged with all their dependencies.
  New lock nodes belong only to the development-cluster smoke inputs.
- Workspace deployment-contract check passed:3 tests/14 assertions. Candidate
  package build in progress. Pin is a mechanical dependency update, so no extra
  mandatory review lane is required beyond the reviewed consumer contract.
- Full local nix flake check completed successfully; extension suites 46/516,
  7/118,10/33,38/191,31/125,42/194,43/825 (one declared skip), and inherited
  generic runtime Go/Ruby checks passed (285/2737 with12 skips,73/438 with3 skips).
- Workspace feature2c81615 committed and pushed. Its candidate package built at
  /nix/store/aq0akirnaxra9nrqgmdx3lacnn7mqv7l-dev-workspace-0.2.0; checks passed.
  Workspace repository has no branch Actions run. Organization CI passed flake
  check and is running the packaged smoke step.
- Prebuilding both dry-run-reviewed VM closure derivations while CI runs; no
  deployment or VM startup yet. This uses only this initiative's configuration,
  worktrees and existing credentials, and cached kernels.
- Candidate and previous runtime-contract.json are byte-identical. KVM read/write
  and qemu-bridge-helper access are available; allowed bridges include br0.
- Existing portal HTTPS endpoint responds401 at the authentication boundary.
  Ambient/system curl trust rejects its private issuer before any switch;
  an unauthenticated --insecure probe establishes reachability only. No credentials
  sent and no TLS configuration changed. Durable curl-trust note records this.
- CI34622101634 passed on exact organization head d2380cb in10m5s, including
  full flake check and packaged smoke. No failure/rerun/superseded run occurred.
- Both VM closure builds completed successfully. Repeated dry-runs using the
  actual site-config candidate package select the exact prebuilt configs:
  OS /nix/store/0846i5ggq5gd70z0pc8hpgd84lq1gfz2-os-test-vpsadminos-devcluster-2026-09-11-devcluster-packaging-investigation.json
  vpsAdmin /nix/store/75li7w6qsj3m2hcs0zdpw2harmkmqpdb-os-test-vpsadmin-devcluster-2026-09-11-devcluster-packaging-investigation.json.
- Starting approved workspace-host switch from workspace feature worktree.
- Profile switch completed successfully: aq0akirnaxra9nrqgmdx3lacnn7mqv7l,
  Codex generation22 with compatible0.154.0, previous profile retained. Portal,
  router, Codex and tmux services active. No system configuration deployed.
- Timer-triggered workspace-codex-reconcile-pending crossed the transition lock
  at18:38:49 and was rejected18:39:03 with the designed superseded-generation
  diagnostic. Rerunning that service under the new generation; not an app defect.
- Fresh .71 address probe was clear; stable vpsadminos-devcluster single/bridge
  start launched for this initiative, with private transient logging.
- OS cluster start completed successfully, status running/ready on bridge and SSH
  reachable. First boot had a long quiet early phase; investigated before treating
  it as failure. A short isolated one-vCPU/no-disk kernel probe produced normal
  boot output and expected missing-root panic. It does not indicate a kernel bug.
  The managed VM subsequently became ready without configuration changes/retry.
- Reconciliation retry completed Result=success/ExecMainStatus=0 after startup
  released its lifecycle lock. Recorded this expected-generation refusal in notes.
- OS container create/start/stop/data-marker checks are running over stable SSH.
- OS acceptance: osctld healthy, tank pool active, Alpine packaging-smoke created,
  started, stopped without forced kill and restarted. Container marker survived;
  host marker written under /tank. Updating hostname to dev-os1-updated through
  this initiative's config to exercise an actual closure change.
- Found separate existing generic-dispatch behavior: stable SSH passes command
  arguments, but system_env!/Open3.capture3 closes stdin. A bash -s stdin script
  exits0 without executing. Re-ran via safely quoted bash -c command arguments;
  real checks passed. Do not claim stdin/interactive SSH repaired; generic runtime
  pin is explicitly unchanged. Durable note records cause/workaround/follow-up.
- OS real update succeeded: copied and activated new toplevel
  yn0cw40bn14c43amz5i4nr60d7nyjd48-vpsadminos-system-dev-os1-updated-26.05pre-git.
  No kernel build. Verifying both markers, then stopping/restarting the VM.
- OS markers survived live update. Runtime hostname remains dev-os1 until reboot,
  while /run/current-system changed to the updated-hostname toplevel; restart now
  exercises activation of that configuration at boot.
- OS stable stop completed, runner exited and result-config GC root removed.
  Tank disk retained. Stable restart with single/bridge now in progress.
- OS restart passed: hostname dev-os1-updated, osctld healthy, host and Alpine
  container markers unchanged. Container was stopped after VM boot and was
  explicitly started again for the marker check. Final stable stop succeeded;
  OS tank disk retained, runner/GC root removed. OS acceptance complete.
- Fresh probes of vpsAdmin .41/.53/.61/.62 addresses were clear. Starting stable
  single/bridge vpsAdmin cluster now (services, node1 and default two DNS VMs).
- First vpsAdmin start exited1 after all four VMs reached runner readiness: the
  automatic node refresh attempted SSH before node1's bridge address was ready
  and received255/No route to host. VMs remain owned/running; failure propagation
  correctly stopped refresh. Added a bounded harmless SSH readiness probe for
  services/node refresh and a transient-transport regression, now quick-testing.
  This real live failure extends the repair within its startup boundary; record
  new review/CI/profile heads before accepting repeated start.

SSH readiness follow-up committed as 3d83a8392cd77fb7e92587ed4ea1a5cc665bd3fb. Focused actual-command tests: 8/124 pass; bash syntax and diff checks pass. High-risk four-lane review requested before deployment.

Deployed-base vpsAdmin diagnostics: manual refresh passed after bridge SSH became reachable. MySQL, API, supervisor, both DNS bind/nodectld units, node osctld/nodectld and tank pool healthy. Corrected the acceptance CLI URL-specific credential config inside this disposable services VM; seeded API node query passed. VPS creation validation ongoing.

## Readiness review remediation

General and risk found that ConnectTimeout cannot bound authentication/session stalls.
The follow-up now sets BatchMode=yes and IdentitiesOnly=yes and uses coreutils
timeout with a five second per-attempt bound capped by the remaining 120 second
deadline, plus a one second forced-kill grace. A stalled attempt returns its
non-255 error immediately. Actual remote actions are still never retried.
The probe reuses machine_host/ssh_opts, independently of the public SSH command.
Coreutils was already a runtime dependency; no new configuration/dependency/state
contract. A real hanging SSH stub now proves timeout124, no remote action and lock
release. Full actual-command suite9/130 passes, syntax/diff clean.
Reviewed original 3d83a839 is retained in history by Git but amended into final head:
9e8783d68fdf40de04683e419d4f373bc27e3730

Rerun general, risk and architecture on this narrow change from original readiness
head; scope remains the same bounded readiness behavior. No live use of new code yet.

Final readiness reruns at 9e8783d: general, architecture and risk report no findings; prior Important timeout issue resolved. Scope review accepted bounded behavior. All use gpt-5.6-sol/xhigh. No outstanding blocking/important findings. Full flake, packaged smoke and branch CI now rerun. Upstream organization master remains0a9c974; workspace rebase onto shared masterf50473c is already up to date after fetch (remote masterb5e74dd).

vpsAdmin base acceptance: API created VPS3 (Alpine,1GiB RAM,2GiB disk, no assigned IPs). The first512MiB request failed expected seeded environment minimum; no package defect. API stop/start passed; container /root/packaging-marker and host /tank/devcluster-packaging-marker survived. Stopping the owned cluster before follow-up profile deployment; retained disks will test restart compatibility.

Final workspace pin1c534c2 pushed, package built at /nix/store/x20iwwg5ap9cx1qxwj44xfjcdxxrd2sg-dev-workspace-0.2.0; extension tools0w1zl4fzvbvjsbhl66bw9yg07l2pzrxx. Full final local flake check and deployment contract3/14 pass. New live configuration dry-run requires no VM build; runtime contract byte-identical. Both owned clusters are stopped with all disks retained. CI34627082837 is in packaged smoke step; local packaged smoke running. No superseded active branch runs to cancel (previous run completed successfully).

Final CI34627082837 passed in10m9s on9e8783d; durable ci-result.json captured. Final local packaged smoke passed all eight config cases and both runner loads. Supported user-profile switch completed to x20iwwg5ap9cx1qxwj44xfjcdxxrd2sg; Codex generation23/0.154.0 compatible. Prior aq0akir profile retained. Started final vpsAdmin bridge acceptance on retained disks.

After final switch: router, portal, Codex, tmux and reconciliation units healthy; no failed user services. Stable portal URL reconfirmed. Read-only ancestry check confirms the password-reset session's recorded OS input2166e593 (September7) already contains the supported6f9b2c755 interface; the minimum is not an additional blocker for that recorded input. Final vpsAdmin start is booting all four VMs using unchanged prebuilt configmj9dbxpd / output75li7w6q.

## Persistence extension after live restart

The final bridge restart proved SSH waiting works, then exposed osctld socket/pool
readiness. The new node wait observes both ZFS import and osctld active state before
any filesystem/device mutation, with a180-second process timeout and one second
forced-kill grace. Actual remote-script tests cover delayed and never-ready pools.
Focused command suite11/139 passes. Initial new test failed only because the fake
nodectld socket was absent; fixed the fixture to model it without writing host /run.

The same restart exposed a distinct data-loss behavior in upstream
osvm/lib/osvm/nixos_machine.rb: prepare_disks unconditionally deletes and recopies
the NixOS root disk. Services MySQL had no VPS rows after reboot while node CT3
retained its files. Only this initiative's disposable data was affected. The
password-reset session remains untouched.

Extend the affected vpsAdminOS repository from validation-only to an implementation
branch: add an opt-in preserve_root_disk keyword on NixosMachine, default false for
ordinary isolated tests. Copy new roots atomically, continue preparing extra disks,
and retain explicit destroy/reset behavior. The organization runner requests this
option for NixOS guests and refuses an OSVM input lacking it before any VM starts.
This intentionally raises the vpsAdmin provider's OS input minimum to the new
feature revision. Pin it in packaged smoke inputs; current/older standalone OS
provider sources still use the previous overlay minimum. Keep all branches unmerged.
No production daemon, schema, protocol, kernel or coordinated node update changes.
The generic workspace runtime remains unchanged.

For retained NixOS roots, configuration closures must be copied/activated with
update while the VM is running before restarting with a changed configuration.
Do not restart existing NixOS disks using an older provider/OSVM combination: its
fresh-image policy can erase them. No root data conversion is required; existing
complete images are reused. Follow-up tests will create a new API VPS record in
the fresh fixture database and prove both its row and container data survive a
full stop/start. The earlier orphan CT3 is retained as evidence, not reset.

Publish reviewed OSVM feature first, update organization test pin and consumer pin,
then deploy the user-profile package. Use the already reviewed deployed provider
for independent configuration-update checks while preparing this fix; do not run
the new runner before mandatory review.

Persistence review packet covers org9e8783d..19238ca and OS3eaf7b732..e6c4c5cfa. General/architecture/risk lanes running; scope follows when a slot frees. All sol/xhigh. OSVM111 specs and hooks pass; provider commands11/139 and runner contract3/7 pass. Companion OS feature published to resolve exact test pin; OS branch RuboCop green, RSpec/CI running. No new VM start uses unreviewed code.

### Persistence review acceptance

All four standalone lanes (gpt-5.6-sol/xhigh) reviewed organization 9e8783d..19238ca
and vpsAdminOS 3eaf7b732..e6c4c5cfa with no findings. Reports are
review-persistence-{general,architecture,scope,risk}.md. Remaining acceptance is
actual packaged runner loading and retained-root/DB/container restart. The
accepted compatibility limits are existing-root completeness, required running
guest closure update before changed-config boot, and destructive old-runner
rollback. No new protocol/state schema or production node update is required.
Removed owned generated libosctl/tmp before the final source evaluation.

Final generated workspace pin 7f083fb changes only organization source and the
test-only devcluster-vpsadminos node. Recursive generic dependencies are identical.
Deployment contract passed 3 tests / 14 assertions. This mechanical pin update
meets the mandatory review skip criterion; functional heads were reviewed in all
four lanes. Fetch completed; an initial rebase correctly refused the uncommitted
pin, then after committing rebase onto shared master was already up to date.
Organization feature CI 34631425856 is running at 19238ca. No superseded active
branch runs existed. OSVM RuboCop and RSpec CI passed; OS full CI 34630335805 continues.

Final full local flake check passed, including command suite 11/138 in the Nix
sandbox and runner contract 3/7; focused ambient count was 11/139 because of the
lock timing assertion. Existing generic sandbox skips remain declared. Workspace
package build passed at /nix/store/qvdcxfks49mhgpamiy07qr0h95skzpia-dev-workspace-0.2.0,
organization tools /nix/store/rp7la245cxkzg68mwpims5mbsc9bp42x-vpsfree-dev-workspace-tools-0.1.0.
Runtime contract is byte-identical to the deployed predecessor.

Final live update with OSVM source e6c4c5cfa passed on all four vpsAdmin VMs.
Verified API VPS1/hostname and read-only host/container markers after the update.
Two initial check invocations mistakenly passed local Python orchestrators as
remote Bash; both failed parsing before checks, corrected by running Python
locally. Corrected checks passed. Final packaged smoke passed all eight
configurations and both runner builds/loads. Stopping vpsAdmin for deployment;
standalone vpsAdminOS remains stopped with retained disks.

Organization CI 34631425856 passed at final 19238ca; ci-result.json updated.
Final profile switch succeeded to qvdcxfks49mhgpamiy07qr0h95skzpia. Router, portal,
Codex, tmux and reconciliation path/timer active, no failed user services.
Both clusters were stopped during the switch. The vpsAdmin final bridge restart
is now running; all three NixOS root images existed before start. The prior
shutdown waited for each DNS nodectld systemd stop timeout (90 seconds), an
unchanged guest-service behavior. No force-stop/reset was used.

For context on the broad OS CI duration, inspected previous staging CI
34398676068: its test suite ran about55 minutes and failed kernel/livepatch-kernel-identity
and osctl/nfs-cancellation; both livepatch vendor jobs passed. This is baseline
evidence only, not an explanation or waiver of any current feature result.
Final installed-package standalone OS restart added to acceptance after the
shared-runner changes. Initial inode comparison during vpsAdmin config evaluation
was pre-launch only; repeat it after successful startup for actual reuse evidence.

Final-restart command correction: omitted --network selected local despite the
retained bridge config. Stopped the owned OS VM normally and sent TERM to the
verified owned vpsAdmin runner during start (PID2264659, complete own tuple
checked) so it entered cleanup. No disk reset occurred; all NixOS root image
inodes/sizes match before start. Repeat both starts explicitly with --network
bridge. This operator invocation error is not accepted as bridge evidence.

Correction to the preceding network diagnosis: source and QEMU arguments prove
only the OS provider defaults to local; vpsAdmin was already on bridge. The
vpsAdmin interruption was unnecessary. Its cleanup stopped services before
node1 completed Stage1, leaving set-clock DNS retries without its services VM.
Verified node1 QEMU's parent2264659, name, exact owned tank image/socket and
Stage1 state before considering TERM to QEMU2266102. The guard refused the
action because Stage2 had started meanwhile; no QEMU signal was sent. Let
normal cleanup complete and verify retained data after retry. No other
session/process was signaled. Keep this interrupted attempt separate
from successful lifecycle acceptance.

Node1 remained in the set-clock retry loop after services shutdown, before
runner shell readiness. The normal machine.stop call waits for that shell with
the inherited900-second default before its fallback. Reverified the exact
owned QEMU tuple/parent and sent TERM to node1 QEMU2266102 to end the interrupted
disposable test, using the same VM termination action as the runner fallback.
No disk file was reset or removed. Final bridge acceptance must verify host and
container markers after this interruption as well as NixOS database persistence.

Final installed-package OS acceptance passed on explicit bridge networking:
start returned0, hostname dev-os1-updated, osctld running, host marker retained,
Alpine packaging-smoke container started and its marker retained. Stopping it
with disks retained. The corrected vpsAdmin bridge retry started only after the
interrupted prior runner exited and status confirmed stopped.

Final vpsAdmin bridge start returned0 with automatic SSH/service-seed/pool
refresh; no manual refresh was needed. API VPS1/hostname survived the complete
stop/start, as did host and container markers. Services mysql/API/supervisor,
both DNS bind/nodectld units, node osctld/nodectld and active tank pool passed.
Current node closure z0jb05xb0sayd46swvd26pa9643sj8ff and services closure
iqq7sqz5m90579j5p5fvnqkk49m5idrh match the final pre-stop update. Final live runner
PID2284737 reused all three NixOS root image inodes/sizes. API lifecycle check
on retained VPS1 is running before final cluster shutdown.

Retained VPS1 passed API stop and start; both host/container markers passed
again afterward. Started final vpsAdmin stop. Workspace feature has no GitHub
Actions runs; local deployment contract/package checks cover the consumer pin.
For the longer OS CI, job metadata identifies gh-runner1 (suite) and gh-runner2
(Intel livepatch). Read-only SSH probes as the current user and root were denied;
no remote command ran or runner state was changed. Continue through GitHub CI
results/artifacts. Do not assume current failures match the previous baseline.

Final vpsAdmin stop returned0. Both stable status commands report stopped/bridge.
Config GC roots are absent, with four vpsAdmin disk images and one standalone
OS disk image retained. An initial stronger assertion about PID/readiness file
removal failed: vpsAdmin used its existing120-second stop fallback and retained
stale PID/ready markers; its runner process is gone. Repeating the idempotent
stop command clears those stale markers without changing disk data. No session cleanup,
archive, branch deletion or integration is scheduled. Broad OS CI still pending.

Stop-path investigation: each DNS nodectld service can wait90 seconds, while
the existing provider allows120 seconds for the complete sequential shutdown
then kills the owned runner/socket processes. Final stop log explicitly reports
killed after timeout. This predates the reviewed changes and also occurred on
the pre-retention shutdown that the subsequent successful restart validated.
Record as an existing graceful-shutdown limitation; do not claim all vpsAdmin
stops were graceful. The API/container stop/start itself completed normally.

After idempotent stop cleanup, both providers have no runner PID/readiness files
or config GC roots, and a process inventory finds no owned runner, QEMU or
virtiofsd process. All five disk images remain. All four project worktrees are
clean at the recorded heads. No final-code changes followed mandatory review.

Broad OS suite completed with76/79 tests passing, three failed scripts. Full
feature and preceding staging artifacts were inspected; see ci-investigation.md.
Livepatch missing-file and NFS hard/soft mismatch reproduce the baseline; current
NFS cleanup also faults in rpc_cancel_tasks. Memory-view setup failed on Alpine
DNS/index/package404. All affected fixtures use the unchanged OS machine class.
NixOS driver integration and OS driver integration passed. Treat these as
separate OS/test issues, with no blind rerun or unrelated kernel changes here.
Intel livepatch CI still running.

## Handoff

Implementation and installed-package live acceptance are complete. Final remote
feature heads exactly match the clean local worktrees. Both providers are stopped
on bridge, with no owned runner/QEMU/virtiofsd processes and all disks retained.
The password-reset session needs OSVM commit e6c4c5cfa (or a compatible backport)
in its selected OS input before retrying; this initiative did not touch it.

Generic SSH stdin forwarding, DNS graceful shutdown, and the broader OS CI
failures are separate follow-ups documented here. The Intel livepatch job passed; all jobs are complete. The three investigated
suite failures mean the whole OS pipeline remains red. No current-head workflow was cancelled or blindly
rerun. Repository runner-status API access is also unavailable (403); no further
credential/access changes were attempted.

Removed seven owned credential-bearing temporary scripts/logs after preserving
sanitized results. No generated source scratch remains. Useful review, smoke,
CI and live evidence is linked from the portal manifest. No session archival or
branch/worktree deletion is authorized or scheduled.

Consolidated September11 end-of-day coordination checkpoint: preserve the deployed
implementation, reviews, live acceptance and known CI limitations while feature
branches remain unmerged. This is the first tracking-only checkpoint after the
initial commit. Shared master was fetched and is linear; only this initiative's
records and its own durable notes will be staged. The workspace feature remains
at its deployed head and will rebase again before any future integration.

Read-only handoff check found no dedicated vpsAdminOS worktree under the
password-reset slug. Select or attach a source containing the companion OSVM
fix there; do not assume an existing OS checkout can simply be rebased.

Final CI result arrived just after coordination checkpoint175313b: Intel
livepatch passed, all jobs are complete, and the OS workflow is failed only for
the three investigated suite cases. The local read-only watch exited normally;
no workflow or watch process was cancelled. Updated final CI artifacts/state
remain in the working tree under the rule against per-result tracking commits.
Removed the reproducible downloaded suite bundles after committing curated
evidence. No further required implementation, deployment or live validation
work remains; feature integration and the documented independent issues remain
for follow-up. Both owned clusters remain stopped with retained disks.

## Per-disk implementation quick verification

Core generic descriptor/preparation, rootDisk export/legacy input, per-disk
QEMU launcher policy and RSpec VM fixture implemented. Test/debug shared state
and --fresh implemented, including a parent lock registry that closes inherited
locks in forked workers; state locks cover result publication and worker errors
join remaining workers before returning. This avoids orphaned work and locks
retained by unrelated worker children. New unit cases exercise these paths.

OSVM118/0 and test-runner233/0 passed; later added executor/CLI coverage is being
verified. The shell-launcher Nix check passed without any kernel/VM build
(four small derivations, deliberate failed-copy fixture retained its old data).
Both new VM configs evaluate. Consumer contract3/9 passed. RuboCop clean.
Initial shell/RSpec load-path/TMPDIR issues are recorded in the durable note;
Minitest in the available Ruby does not include mock/stub, so consumer fixtures
verify the constructor boundary directly without that dependency.
Upstream staging remains3eaf7b732 and organization master0a9c974; no rebase needed.
Workspace feature rebased onto shared master175313b before the next pin/review.
Overcommit requested renewed configuration signing after entering the normal
root bundle; inspected the unchanged configuration and signed it normally.
No live cluster action has run in this follow-up.

Core commit872222439 and organization consumer50c91f1 prepared. Full runner
unit suite235/0 now passes, including fresh/debug CLI aliases, constructor
forwarding, lock contention, inherited locks and worker cleanup. OSVM118/0,
consumer3/9, RuboCop and Nixfmt pass. Both image-reuse checks passed unchanged.
OSVM/Nix disk behavior and test-runner CLI/state ownership are separate functional
commits; the consumer follows the shared API in its own commit. Deployment pins
will be separate from functional changes. Mandatory review covers these deltas
from the previously deployed/reviewed heads; earlier deployed history is retained.

All follow-up changes committed cleanly for review:
OS93c47378912af5955b3e0d2321ab7b7740482e72 (pushed),
organizationf225b2acd95da50556afb95d7eb0223531485d7d (pushed),
workspace944d9f09bca949c18c7cf6e9846153fbc6292b68 (local after rebase).
Workspace deployment contract3/14 passed. Only extension and OS smoke-input
lock nodes changed; generic runtime dependencies remain unchanged.
Mandatory general/architecture/risk reviews running with sol/xhigh; scope
follows when a slot frees. See disk-review-packet.md. OS CI34641542401 and
RSpec34641542362 triggered automatically by publication; RuboCop34641542358
already green. Organization CI34641602361 running.

### Per-disk review and remediation

All four mandatory lanes completed at the packet heads using gpt-5.6-sol/xhigh.
General, architecture and scope reported the same Important finding; risk
reported it as Advisory. Reconciled as Important: evaluator children closed
their own lock, allowing concurrent state access after parent exit. Fixed
narrowly in amended OS commit227d590c9de6fcae8b589c6b517dcab47299092c: with_lock
yields its FD and fork keeps the owning FD while closing unrelated worker FDs.
The two-state process regression proves both behaviors, and the full runner
suite passes235/0 after the fix. Normal commit hooks pass. No new public contract
or design boundary, so focused verification satisfies review remediation; no
review rerun required. Long integration checks can now start.

Installer regression attempt fails during evaluation with null revision in
os/modules/installer/cd-dvd/channel.nix. The identical command against deployed
OS e6c4c5cfa reproduces it. Default revision is nullable; flake snapshots and
worktrees lack the .git directory used by the old metadata detection. This is
an existing installer-source issue, not caused by disk preservation. Keep it
separate; firmware disk handoff has unit coverage and remaining VM checks run.

OS old-head RSpec/RuboCop and both livepatch jobs pass; broad suite pending.
Organization old-head CI34641602361 passed. Ambient git push invoked another
bundle's Overcommit context and refused before publication; rerun in the root
Nix shell. Exact pin resolution attempted before successful push returned404;
no lockfile change from that attempt.

### Per-disk integration progress

Final reviewed runtime heads: OS227d590c9, organization4499ef78682ad61c85bb33dd825f144bebc24574,
workspacee890598a2f6068f353e6d00981f2b784e0b128f2, all pushed. Only outdated
OS CI34641542401 was cancelled after force-push. New OS CI34642943769 runs;
RSpec34642943778 and RuboCop pass. Organization CI34643064655 runs.
Full local organization flake checks pass; packaged smoke passes eight configs
and both runner loads. Workspace contract3/14 passes; package built at
/nix/store/9qm3s1pbkgl4cfyszq3qlr571ihs73g2-dev-workspace-0.2.0.

NixOS driver passed. CLI accepts one glob only: the initial multiple positional
selectors only ran driver/nixos. Corrected remaining selection to a brace glob.
Multi-script start-stop uses #alpine-latest, not #alpine. Selected scripts were
verified from printed list. New disk fixture hit a data-marker failure after
root-marker retention passed; investigate SATA device identity before accepting.
vpsAdminOS test VMs currently stall at early boot, unrelated to data reset so far.

Installer workaround uses an isolated git archive of committed227d590c9 plus
its actual .git-revision, the supported release source metadata format. The
original snapshot evaluation limitation remains separate. Dry-run succeeds
without a kernel build; the real installer test is running. No project code
changed for this workaround.

Starting authorized profile switch after package checks. For retained vpsAdmin
roots, recovered the prior rendered configuration lzlj8qny14r29j7gbch76pb6dxdgl2i8
with the exact previously activated closures. A temporary bootstrap retains
the installed provider's lifecycle/process/bridge checks and uses that config
for its first boot, under the runtime's actual shared generation lock. New
runner will read legacy diskImage through generic normalization. Subsequent
update and restarts use unchanged stable commands. No disk reset, source
worktree swap, or password-reset-session mutation. Bootstrap prepared only.

Disk fixture failure diagnosed: the guest assigned root=sdb, data=sdc, scratch=sda
in the mapping probe. The fixture had written raw marker bytes to variable
sdX names. Fixed only the new fixture to use its configured PCI/AHCI paths,
assert block devices, and bind its ZFS pool to the first SATA port. Committed
ea362b3abeb414498be2302f883847cb9c0acff3 after evaluation and normal hooks.
This is a narrow test correction of reviewed behavior, not a driver change.
Interrupted only the obsolete fixture evaluator2533876 with SIGINT; it cleaned
up its VMs and released its own state lock. Other selected tests continue.
Corrected fixture runs in its own state.

Debug-fresh created a root marker, test --no-destructive ran the complete NixOS
driver successfully, and later debug verified the same marker unchanged. Both
modes resolve the same hashed directory. A new debug --fresh check follows.
Early OS boot progressed after several minutes; kernel-only diagnostics reached
mem auto-init clearing, so the earlier apparent stall was slow initialization.
Do not misreport this as a confirmed kernel hang. Installer built from the
exported revision and reached firmware boot with no kernel compilation.

User requested using ../../machines/vpsadminos/with-tank.nix for the disk
fixture. Replaced the repeated pool module/disk definition with that helper,
passed the stable pool layout through its config argument, and appended the
scratch disk to its returned disk list. The helper supplies the preserved
10G disk and its standard {machine}-sda.img filename. Evaluating the generated
configuration before committing; no runner or deployed cluster behavior changes.

Follow-up acceptance at22:46: both retained clusters are ready over bridge.
vpsAdmin API VPS1/hostname and node host/container markers pass. Standalone OS
host marker passes; its retained packaging-smoke container initially was not
visible because osctld pool import was still in progress. Once tank became
active, the existing container started and its marker passed. No recreation.
Both stable provider update commands are running.

The helper-reuse commit a8de619ef is committed/pushed; normal hooks and raw
configuration evaluation passed. Compared with the running ea362b3ab fixture,
only the default OS data-disk filename and source-dependent OS paths change;
test script and other machine settings are identical. Organization smoke pin
remains ea362b3ab because a8 changes only this independent test fixture.

Real debug/test/fresh sequence is complete: retained marker survives test
--no-destructive and reopening debug; debug --fresh removes it once, then a
new marker survives an in-session VM restart. Normal test then passed and
removed all managed images.

Installer first example hit its900-second boot deadline. The same guest then
continued into userspace, prepared both target disks and entered installation;
remaining examples continue. This is a failed local check, not a green result.
The observed early boot/memory initialization delay needs to be distinguished
from disk lifecycle failures. No kernel source/configuration was changed.

At22:47, df showed /dev/shm48GiB/48GiB full. Independent runner reservations
do not account for the combined integration processes and both clusters. This
is a validation orchestration fault: reduce the owned VM load before judging
boot timeouts. OS live update passed with current a8-derived system closure
4rcfi67g5ab8zmxr9mn3a7cjl62z8zl4; retained host/container markers passed.
Stopping that cluster normally to free8GiB, retaining its image.

At22:49, the old corrected fixture also exceeded its pool readiness deadline.
Its NixOS assertion had passed; OS boot had consumed most of the900 seconds.
Interrupted only owned evaluator PIDs2533889,2717662,2739939 (identity checked)
to release disposable VM backing memory and rerun the affected driver/fixture/
module checks under one bounded runner. Installer continues with4GiB.
No retained cluster images were removed.

Both stable live updates returned0. vpsAdmin copied/activated the a8-derived
closures on services, node1 and both DNS guests, then completed seed/pool
refresh. Standalone OS passed update and retained markers, stopped cleanly,
and is restarting with the new configuration over bridge. The affected test
VMs were cleaned up; /dev/shm dropped to16GiB used before serial reruns.

Standalone OS final restart passed at22:54: hostname dev-os1-updated, current
closure4rcfi67g5ab8zmxr9mn3a7cjl62z8zl4, original host/container markers,
container start and stop. Stable stop returned0 and retained its disk.
vpsAdmin after-update API/node markers passed. Its stop used the known timeout
fallback during DNS shutdown; repeated stop confirmed not running/cleared state.
Stable vpsAdmin restart now uses current a8-derived configured closures.

The bounded fixture still lacked a pool after boot with /dev/shm capacity
available. Interrupted only its evaluator2926053; remaining serial tests
continue. Debug at current a8 showed /dev/disk/by-path is absent on vpsAdminOS.
Its stable QEMU by-id links are QM00005(tank/AHCI0) and QM00007(scratch/AHCI1),
while sdX was again swapped. This is an additional fixture error, separate
from the earlier aggregate-memory fault. A2GiB diagnostic VM created/imported
tank using the available ID and started Alpine preservation successfully.
Prepared a narrow fixture correction: by-id for OS, explicit bounded device
check before pool wait, and2GiB RAM for this one-container test. NixOS paths
stay as already verified. No OSVM/runtime/kernel changes.

vpsAdmin stable restart returned0 with current configured closures. Final
API/data checks and VPS1 stop/start are running before final stop.

Final live cluster checks passed. After stable vpsAdmin restart, API VPS1
retained the expected hostname, both host/container markers passed, and API
stop/start completed. Markers passed again afterward. Final vpsAdmin stop
returned0 without timeout fallback; both stable status commands report stopped
over bridge. Retained images remain. Installing the final pin-only package.

The fixture quick JSON check caught that direct OS VMs ignore top-level
machine.memory; moved the setting to boot.qemu.memory in the with-tank config
argument. Final rendered memory is2048 and expected by-id references appear
in the script. The2GiB diagnostic pool/Alpine-container probe passed; its VM
stopped and disposable images were explicitly removed before closing debug.

Fixture-only commit1b6566219 passed JSON checks and normal Nixfmt/commit hooks.
Upstream staging fetched unchanged at3eaf7b732 before push. Final corrected
fixture runs in separate disposable state; kernel/OS-driver tests continue in
the bounded serial runner. Installer installation step passed in1433 seconds;
its log shows cached Linux with module/initrd assembly, no kernel compilation.
It is now booting the installed disk shared between the two VM definitions.

Final profile switch completed at23:11 to1kvgk55zc6z0j2nabiljhxq2m0yqll7q.
Router, portal, Codex and tmux units are active. Final image inventory: four
vpsAdmin images(services root, both DNS roots, node tank) and one standalone
OS tank image; no readiness markers remain. Removed obsolete temporary
bootstrap wrappers after stable restart acceptance. Latest OS head1b6566219
is pushed and CI34648101590 runs; superseded34645415490 cancellation requested.
Package input remains ea362b3ab, which contains the final runtime behavior;
subsequent commits only correct the independent preservation test fixture.

Post-switch pending reconciliation initially showed failure because its timer
started before the generation switch and waited across the transition. Logs
explicitly rejected that superseded command. Rerunning the installed unit
completed with Result=success/ExecMainStatus=0. This exercised the intended
generation guard, not a package incompatibility. Main runtime services stay
active. Curl's ambient/system CA bundle does not trust the internal issuer;
HTTP boundary probing uses no credentials and disables TLS verification, as
separate evidence from service health. No certificate/configuration change.

Final disk fixture OS retention example passed in302.72 seconds: pool and
container markers survive restart, temporary-root marker disappears and
scratch reads zero. Explicit reset example is running. Firmware install
rebuild passed in342.47 seconds; original suite has only its first-boot
timeout failure, and the exact first-example recheck remains in progress.

Performing a read-only current provider config evaluation after the fixture
commits: installed provider environment, lifecycle lock and runtime shared
generation lock are retained; only config action evaluates cluster-config.text.
Compare NixOS toplevels with those activated on retained roots to ensure the
next start at current head does not reference a missing closure. No VM starts
or disk changes are part of that evaluation.

Final fixture1b6566219 passed all3 examples and cleanup in605.43 seconds.
The current installed-provider evaluation changed NixOS toplevel paths after
the final fixture/package-source changes: services m110sxnianxaygxhbkb59yc4f9ind3rw,
DNS primary gf7s109wvfkkq3fmd8cfv2p410nk6952 and secondary
zxgdxgqw7lfjp9skgxq9qr7qcqav8i45. Those differ from the a8 closures activated
during full live acceptance. To leave the retained roots bootable at final
source, bootstrapping their known a8 config4gsim4ir37nznf9sj6yf7ljdhgx1ap1g
using the final installed provider/runtime generation guard and existing
provider lifecycle/identity/bridge checks; then stable update all and verify
the final configured NixOS closures exist before stopping. This is a closure
refresh, with no additional code/pin change or disk reset.

Installer first-example recheck passed in553.93 seconds with the same rendered
ISO/config,4GiB RAM and normal900-second boot timeout, including channel
registration and all installer-tool commands. Stopped the diagnostic VM,
destroyed its disposable images and exited Pry cleanly(return0). Original
suite stays failed for its first timeout; all remaining5 examples passed,
so all6 behaviors are validated across the original run and exact recheck.

## Final verification and handoff (September 12)

- The overnight local OS driver completed successfully in 1725.26 seconds.
  The bounded command's nonzero aggregate result includes an obsolete fixture
  that was deliberately interrupted; module-autoload and the OS driver passed.
  The final fixture ran separately and passed with normal image cleanup.
- Downloaded final CI run 34648101590 and its failed suite artifact. All
  relevant VM/disk/installer tests pass, including the full installer in one
  run. Both unexpected failures match the prior staging monitor-file/mount-option
  failures. Preserved exact excerpts and job results in the portal artifacts.
- Final installed stable `vpsadmin-devcluster update <slug> all` returned 0.
  Services, node1 and both DNS guests activated the final configured closures.
  All three NixOS guests passed active-toplevel equality and validity checks
  for every closure reference. API VPS1 and host/container markers passed again.
- Final stop returned 0 through the existing 120-second fallback. The DNS
  primary console showed the control daemon's 90-second systemd stop job.
  Runner PID 3000879 and all four QEMU PIDs exited. A repeated stable stop
  confirmed it was not running and cleared stale readiness metadata. Both
  stable status commands now report stopped, single topology, bridge network.
- Retained image sizes: services root 12884901888 bytes; each DNS root
  2578448384 bytes; each provider's node tank 21474836480 bytes. No retained
  image was deleted. Final fixture and installer recheck have no images left.
- Removed the temporary final bootstrap/config-evaluation wrappers and private
  captures after recording sanitized results. The final package remains
  1kvgk55zc6z0j2nabiljhxq2m0yqll7q; stable dev-session resolves to that store
  output. Portal, router, Codex and tmux services remain active.
- Remote feature refs match OS 1b6566219, organization 60649982 and workspace
  3b729b46. All four project worktrees are clean. No further source/pin changes,
  merge, session closure, archive or deletion were performed.
- Handoff: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-11-devcluster-packaging-investigation/

## September 12 history cleanup and deployment

OS rewritten head 15802517e was pushed with an explicit lease against the
previous 1b6566219 remote head. Organization c4df3838 and workspace 1de69c67
are committed and pushed. Targeted Nix updates changed only the organization,
OS and inherited OS Nixpkgs nodes; generic runtime dependencies are unchanged.
Normal OS hooks pass. No implementation review rerun is warranted for the
byte-identical feature patch; prior reviews and narrow remediations remain
applicable, with mapping in history-validation.md.

Final-head OS RSpec and RuboCop Actions pass. CI 34686156204 build/cache passes,
including both disk reuse checks; VM suite and livepatch jobs run. Organization
CI 34686202032 runs. Local full organization check/smoke and workspace package
build are in progress. Both retained bridge clusters remain stopped; the known
bootable vpsAdmin config remains GC-rooted for the final closure refresh.

Profile switch returned 0 to aamx7bqmg406w3zrfnvpd60knhrgps4s; stable command
resolution and router/portal/Codex/tmux service health are verified. Both retained
bridge starts are now running, vpsAdmin with its guarded known-config bootstrap
and OS through the normal installed command. Final OS AMD and Intel livepatch
Actions both pass; full suite and organization checks remain in progress.

Final organization flake check, eight configuration evaluations and both runner
loads pass; organization Actions 34686202032 passes. Standalone OS passed live
update and ordinary restart at closure wpspxy2wib658ajdnsh8azsq46rz2l4q, with
unchanged hostname, tank marker and container marker. Its final stop returned 0
and retained the tank image. Two premature validation attempts were diagnosed:
provider start waits for the VM control channel, before SSH and osctld metadata
readiness. A bounded service-readiness probe then ran all marker assertions
once successfully. No product behavior changed; see the new readiness note.

vpsAdmin stable update returned 0 and all three NixOS guests passed current
toplevel equality and validity of every closure reference. API VPS1 and both
markers pass. It is now undergoing normal stable stop/start on the exact new
configuration; final API lifecycle and disk inventory will follow.

The user authorized default-branch integration using the passing shorter
verification, without waiting for full CI. Both final cluster stops returned 0
(vpsAdmin through its existing DNS timeout fallback and repeated stop), and
both stable statuses report stopped/bridge. API stop/start and final markers
passed. OS staging and organization master are unchanged since rebase. Shared
workspace master advanced to 941bf0ae with another session's tracking commit;
rebase only the workspace feature onto it before fast-forward integration.
No other session's tracking files are modified by this work.

## Resource cleanup completed

User requested cleanup. Both stable provider resets returned 0. All four exact
worktree heads were proved ancestors of freshly fetched remote defaults and
removed without force through dev-session worktree remove. Branches and saved
portal head metadata remain. Tracking, reviews and the NFS handoff are retained.
No archive, session deletion, branch deletion, global credential removal or
other-session cleanup was performed.

The already-finished feature CI was inspected during cleanup: 77/80 tests pass.
The NFS teardown crash recurs with the exact previous stack; the monitor-file
failure also matches. The third failure is Alpine DNS/HTTP-404 setup failure
while installing Python, before the memory-view assertions. All six driver
tests pass. The standalone handoff and cleanup-ci-evidence.txt contain the
new evidence. Downloaded bulk logs were removed; no full CI wait or rerun.
