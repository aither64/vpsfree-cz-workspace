# gh-runner5 repair rollout

User authorized deployment of the reviewed startup fix to gh-runner5 only.
Lead owns machine claim, preflight/activation and verification. No monitor,
alerter or other runner deployment is included. Implementer0 prepares build/copy.

- Source: `git@github.com:vpsfreecz/vpsadminos-org-configuration.git`,
  head `bb4927effc203991822e6672238f004ccddae578`, now merged into remote master.
  Parent/review base `6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc`.
- Configured selector `org.vpsadminos/int.gh-runner5`;
  SSH `root@gh-runner5.int.vpsadminos.org:22`, IPv4 172.16.4.41, VPS 31016,
  hosting node node1.stg.vpsfree.cz. Only this selector is authorized.
- Complete locked source/input graph:
  [gh-runner5-locked-inputs.json](gh-runner5-locked-inputs.json), derived from
  unchanged committed `flake.lock`, SHA256
  `c8074e62e902039e4279a6c02a605488a52c14b70c45f9de7ce53912c6eb8d37`.
  Root inputs map confctl→confctl, nixpkgs→nixpkgs_3,
  vpsadminos→vpsadminos_2; nested inputs/follows, exact revisions and nar hashes
  are preserved in that receipt. No uncommitted source or input mutation.
- Review: reviewer0 passed all four lanes on this exact head, per lead release.
  Startup semantics and quick checks: [review packet](review-packet.md).
  Initial runtime failure: [live verification](live-verification.md).

## Recovery baseline

Bounded SSH metadata read at 2026-12-06T11:10:21Z confirmed both
`/run/current-system` and `/nix/var/nix/profiles/system` resolve to:

```text
/nix/store/7lq8sk8cvimisiy8dv90ss6w56sixqqw-nixos-system-gh-runner5-26.05.20261204.64ac961
```

Profile symlink is `/nix/var/nix/profiles/system -> system-2-link`. Retain that
generation/closure. Under the machine claim, rollback is to run that exact
system's `bin/switch-to-configuration switch` and restore the system profile to
the same store path using the standard `nix-env --profile
/nix/var/nix/profiles/system --set STORE_PATH` procedure. Do not copy/create token
state. The prior unit has the known fresh-registration failure; rollback restores
the old system rather than claiming the runner will then become healthy.

First-use SSH host key was recorded normally with accept-new; existing changed
keys were not accepted. No credential values were read or recorded.

## Preparation

Build passed once in about71 seconds, outside machine claims:
`nix develop -c confctl build -y org.vpsadminos/int.gh-runner5`.
Log: [repair-build.log](repair-build.log). No unexpected kernel compilation.

- Local confctl generation: `2026-12-06--12-10-57`.
- Derivation:
  `/nix/store/m376rfh6v78nxqwf2yscx1jdmaayv98g-nixos-system-gh-runner5-26.05.20261204.64ac961.drv`.
- Built system:
  `/nix/store/zq8vca4l98idjsvfzrnpnvpik5yhxzs2-nixos-system-gh-runner5-26.05.20261204.64ac961`.
- Auto-rollback helper:
  `/nix/store/qd7nrf1yx0j8b4xgkw395bd8djrdbg61-auto-rollback.rb`.

Actual effective input paths/revisions/nar hashes are in
[gh-runner5-effective-inputs.json](gh-runner5-effective-inputs.json). They match
generation input store symlinks: nixpkgs64ac961 at qakjiwj…source;
vpsadminos2681f3ff at94229k…source. Confctl's descriptive generation
`inputs_info` reports older nested tool-input revisions e4bae1/67fcc173 instead;
that metadata discrepancy is preserved without repair. The actual evaluated
root inputs, complete lock graph and built paths establish this deployment's
source lineage; do not cite descriptive labels as the effective input identities.

Fresh copy-only watcher owns the single exact invocation:

```sh
nix develop -c confctl deploy --copy-only --generation 2026-12-06--12-10-57 -y org.vpsadminos/int.gh-runner5 switch
```

Copy passed once, exit0, about7 seconds. Log: [repair-copy.log](repair-copy.log).
All five closure items copied, including the exact zq8vca… system at item5/5.
Fresh build/copy watchers each used installed gpt-6-luna/low full-access policy;
all owned commands have completed. No activation performed by implementer0.

## Lead activation and verification

After copy success, acquire a fresh machine claim for the registered org
repository selector, verify that held binding and execute from the feature
worktree with its prepared `merge-org.env`. Read the dry activation plan before
the real switch; investigate unexpected changes outside the reviewed runner
unit/stateVersion correction before continuing:

```sh
confctl deploy --generation 2026-12-06--12-10-57 -y org.vpsadminos/int.gh-runner5 dry-activate
confctl deploy --generation 2026-12-06--12-10-57 -y org.vpsadminos/int.gh-runner5 switch
```

Run the two commands as separate calls, inspecting the plan between them. The
normal confctl switch retains its built-in auto rollback/health behavior. No
reboot, token writes, registration cloning or other host activation is needed.
Record command exit/status and reconcile unfinished effects before releasing.

Lead reported dry-activate exit0 with only its activation heading. Bounded source
inspection explains this: `Nix#activate` routes remote stdout to ConfCtl::Logger;
LogView renders only with a TTY, and Command.run deletes a successful log unless
kept. Thus the missing transcript is ordinary non-TTY output behavior. No second
dry activation was run by implementer0. Reviewed source/unit comparison establishes
the intended first-check privilege correction and runner5 stateVersion change;
no concrete unrelated activation concern was found. Old live closure is not
present locally, so no additional closure fetch/diff was introduced for the log.

Focused SSH checks after switch: current-system/profile equal zq8vca… above;
runner active/running and recent journal connects/listens without namespace
failure; token metadata remains root0600; new `.current-token` existence metadata
only; no failed runner unit. Inspect only safe runner identity/group/labels
metadata if needed, never `.credentials` or token values. No workflow dispatch.
Keep the earlier GitHub API403 and absent monitor metrics as known independent
limits unless newly authorized evidence resolves them. Both remote source heads
are integrated per lead proof; release the machine promptly after deployment
effects/lineage are verified. No session cleanup or lifecycle action is authorized.

## Post-switch verification

Read-only checks at **2026-12-06T11:18:42Z** passed the runner acceptance criteria:
`/run/current-system` and `/nix/var/nix/profiles/system` both resolve to
`/nix/store/zq8vca4l98idjsvfzrnpnvpik5yhxzs2-nixos-system-gh-runner5-26.05.20261204.64ac961`.
Runner is active/running, Result=success, MainPID/ExecMainPID4274,
NRestarts0 since12:17:56 CET. The process is `Runner.Listener` as
github-runner:github-runner. All four prestart commands exited0; rendered unit
text confirms first `+` guard, second `+` stock token prep, then plain configure
and workspace setup.

Sanitized new journal evidence (UTC):

```text
11:17:52 Configuring GitHub Actions Runner
11:17:55 Connected to GitHub
11:17:56 Started GitHub Actions runner
11:17:58 Connected to GitHub
11:17:59 Listening for Jobs
```

The bounded journal included older namespace failures before11:17:52, with none
after corrected activation. New `.current-token` exists root:root0600 (metadata
only). No actual workflow/job was dispatched or completed as part of this check.
Earlier KVM access proof remains applicable; GitHub API403 and absent monitoring
series remain independent limits, with no repeated queries.

Concrete permission finding: original `/private/gh-runner/token.txt` is now a
regular root:root0644 file and parent `/private/gh-runner` is
github-runner:root0700. Both differ from initial root:root0600/file and
root:root0700/parent. No value was read and no ownership change cause is assumed.
Lead authorized chmod0600 only conditional on a root-owned0700 parent; the final
metadata read fails that precondition. Owner stopped before mutation and reported
the unexpected ownership to lead for a revised exact correction. No permission
write, restart or resource/lifecycle action performed by implementer0.

Revised lead brief authorized the exact parent ownership correction under held
machine claim55. At **2026-12-06T11:20:22Z**, verified parent is a non-symlink
real directory and original token is a non-symlink regular UID0 file, then ran
only:

```sh
chown root:root -- /private/gh-runner
chmod 0700 -- /private/gh-runner
chmod 0600 -- /private/gh-runner/token.txt
```

Exit0. Final metadata is root:root0700 directory and root:root0600 regular file.
Runner remains active/running, Result=success, MainPID4274, NRestarts0. No
recursive operation, token read/rewrite, cached-state change or restart occurred.
All owner commands have completed; no uncertain effects remain. Lead owns fresh
remote integrated-lineage proof and prompt release of the exact machine claim.

## Runner6 deployment preparation — 2026-12-07

User authorized gh-runner6 deployment after confirming DNS deployed. Lead owns
claim/dry activation/switch/verification/release. Owner preflight/build/copy only;
no monitor/alerter/other-host deployment.

Reviewed org source `1394157498b94f49a32958fa70c996ca87ef5143`, integrated into
remote master; site inventory/DNS head `f43022f6dd5045c2843fce53e618d2203c0cc926`
also integrated per lead proof. Org feature checkout clean/exact. Lock SHA256
`6e066a45f2d052a12820e23ae32f34aa2c3bc3041b329e57ace4e5d3fcc8f59e`.
Complete graph: [runner6-locked-inputs.json](runner6-locked-inputs.json);
actual effective root input paths/revisions/nar hashes:
[runner6-effective-inputs.json](runner6-effective-inputs.json). Nixpkgs64ac961,
vpsadminos281e8cf0; no input changes for deployment.

Bounded preflight at **2026-12-07T10:44:10Z**: DNS172.16.4.42, live venet0
172.16.4.42/32, rootfs tank/ct/31023, AMD EPYC7H12 (AuthenticAMD), /dev/kvm
character device root:kvm0666. Bootstrap hostname nixos and runner unit
not-found/inactive are expected before first runner deployment. Original token
metadata: regular root:root0600 and parent directory root:root0700. No values,
registration or other host secrets read/copied. First-use SSH key accepted normally.
Exact selector `org.vpsadminos/int.gh-runner6`, SSH
`root@gh-runner6.int.vpsadminos.org:22`, VPS31023 on node23.prg.

Both old `/run/current-system` and `/nix/var/nix/profiles/system` resolve to:

```text
/nix/store/xw6fjs7cibxwjalr34g2aglvav4p6z9x-nixos-system-nixos-26.05.20261202.02c2b5b
```

System profile symlink is system-1-link. Retain the old generation/closure;
rollback under lead claim uses its exact `bin/switch-to-configuration switch`
and `nix-env --profile /nix/var/nix/profiles/system --set OLD_STORE_PATH`.

Build command assigned once: `nix develop -c confctl build -y
org.vpsadminos/int.gh-runner6`, exact org feature cwd. Initial watcher message
was opaque/unreadable and no command launched; corrected followup then launched
one build. Parent inspected process identity before fallback, finding active
parent390813/nixdevelop390817, so no duplicate fallback was executed. Original
fresh watcher owns its run/log [runner6-build.log](runner6-build.log).
Selected package blh64kq…dev-workspace, installed gpt-6-luna/low/full-access policy.

For lead's one dry-activate use a PTY (`exec_command tty=true`) from exact feature
cwd with prepared merge-org.env, then a separate switch after inspecting output.
Current confctl supports no dedicated retain-log deploy option: TTY LogView is
the existing way to show remote output; successful non-TTY logs are removed as
already established during runner5. No second dry activation requested.

Single build passed exit0 in78 seconds, generation `2026-12-07--11-47-17`;
watcher command session21160 finished and no owned work remains. The delayed
corrected assignment was the only actual build launch; no fallback build ran.
No unexpected kernel compilation reported. Runner6 artifacts:

- drv `/nix/store/yzfhlh5468ad4q912bmgvzabyj5dmzbk-nixos-system-gh-runner6-26.05.20261204.64ac961.drv`;
- system `/nix/store/3ih0v2kdfhzxx241mls8jl0hw0svb3a5-nixos-system-gh-runner6-26.05.20261204.64ac961`;
- auto rollback `/nix/store/qd7nrf1yx0j8b4xgkw395bd8djrdbg61-auto-rollback.rb`.

Generation actual input symlinks match the effective receipt (nixpkgs64ac961,
vpsadminos281e8cf0). Descriptive inputs_info retains the same old nested-tool
revision discrepancy already recorded for runner5; no metadata/source fix.

Copy command launched once in exact feature cwd using visible active-parent
monitor fallback after the unreliable fresh instruction transport. No copy
watcher or uncertain prior copy existed:

```sh
nix develop -c confctl deploy --copy-only --generation 2026-12-07--11-47-17 -y org.vpsadminos/int.gh-runner6 switch
```

Copy log [runner6-copy.log](runner6-copy.log); **exit0**, all150 paths copied,
including exact3ih0v2… system at150/150. Parent command session36705 terminal;
build watcher session21160 terminal. All owner command effects settled, no
duplicate build/copy or activation. Lead can fresh-claim/verify this selector,
run one TTY dry-activate, inspect its normal output and then separate switch:

```sh
confctl deploy --generation 2026-12-07--11-47-17 -y org.vpsadminos/int.gh-runner6 dry-activate
confctl deploy --generation 2026-12-07--11-47-17 -y org.vpsadminos/int.gh-runner6 switch
```

Rollback: under held claim run the exact old xw6fjs… system's
`bin/switch-to-configuration switch` and restore `/nix/var/nix/profiles/system`
via `nix-env --profile /nix/var/nix/profiles/system --set` with the full old
store path recorded above. Do not copy/create token or registration state.
Preflight is unblocked; post-switch path equality, connected/listening runner,
restricted labels and metadata remain for lead-owned activation/verification.

## Runner6 post-switch verification — 2026-12-07

Lead reported exact verified machine claim
`ed7c8e8d-8030-43d2-8e15-03f2f4133a58`, one PTY dry-activate0 followed by
one switch0 on generation2026-12-07--11-47-17, confirmed auto rollback/profile
update and health SystemState=running1/1. Switch log in org feature checkout:
`.confctl/logs/2026-12-07--11-53-21-confctl-deploy.log`. Lead tool sessions
29218/91950 terminal before owner reads. No second activation or owner mutation.

Bounded SSH at **2026-12-07T10:54:26Z** verifies both `/run/current-system`
and `/nix/var/nix/profiles/system` equal the built/copied expected path:

```text
/nix/store/3ih0v2kdfhzxx241mls8jl0hw0svb3a5-nixos-system-gh-runner6-26.05.20261204.64ac961
```

Runner active/running, Result=success, MainPID/ExecMainPID1304,
NRestarts0 since11:53:36 CET. All four prestart commands exited0; listener
process runs github-runner:github-runner. Sanitized journal since this activation:

```text
10:53:32 UTC Configuring GitHub Actions Runner
10:53:35 UTC Connected to GitHub
10:53:36 UTC Started GitHub Actions runner
10:53:39 UTC Connected to GitHub
10:53:39 UTC Listening for Jobs
```

No namespace failure or restart in the new bounded journal. Original token and
new cached `.current-token` are regular root:root0600 files; parent directory
root:root0700. No permission drift or repair needed. `/dev/kvm` is root:kvm0666,
and `runuser -u github-runner` confirms read/write access. Installed exact-system
configure script's bounded non-secret argument metadata confirms
`--labels amd-livepatch`, `--no-default-labels`,
`--name gh-runner6.int.vpsadminos.org`, `--runnergroup 'vpsAdminOS runners'`.
No token/credential contents, API, workflow/job or monitoring query.

Result reported promptly to lead before this record. All owner read commands
terminal; no uncertain effects. Lead owns acceptance, fresh complete remote
lineage proof and prompt release of exact claim58. Actual executed job remains
untested; no monitoring runtime claim is made. Historical runner5 receipts below
do not apply to runner6 or its claim.

Lead accepted this verification and supplied fresh integrated-lineage proof:
org remote master exactly `1394157498b94f49a32958fa70c996ca87ef5143`; site remote
master advanced to `4596d6edf82b07ebbb6f84fbbdbbb79d25b1718a`, with fresh fetch
and merge-base establishing the reviewed inventory/DNS head
`f43022f6dd5045c2843fce53e618d2203c0cc926` is its ancestor. Complete deployed
org source and recorded locked/effective inputs are integrated; no equivalence
or rewritten-history claim is needed. Lead inspected exact held claim58,
released it and verified authoritative state `released` at
**2026-12-07T10:54:59Z**. No command remains uncertain. Later deployment requires
fresh ownership; no session lifecycle/cleanup was requested or performed.

## Historical runner5 lead activation

Held machine claim `ed7c8e8d-8030-43d2-8e15-03f2f4133a55` for exact registered
org selector; `verify-machine` returned the matching identity at source
`bb4927effc203991822e6672238f004ccddae578`. No repository ownership bundled.

Lead ran the two prepared confctl commands separately on exact generation
`2026-12-06--12-10-57`. Dry activation exited0. Bounded owner inspection established
that confctl suppresses non-TTY remote output and unlinks successful logs; no
second dryactivation was needed. Focused old/new settings proof and reviewed
source show the intended unit privilege prefix/stateVersion changes with no
concrete unrelated activation concern.

Actual switch exited0. Log retained by health checking:
`.confctl/logs/2026-12-06--12-17-43-confctl-deploy.log` in the feature checkout.
Result: `systemd: SystemState=running`, `1 checks passed, 0 failed`. The command
and all owned tool sessions completed. Claim stays held pending focused live
runner/system/profile verification and fresh integrated-lineage proof.

## Historical runner5 integrated lineage and machine release

Lead accepted focused post-switch evidence and exact-path credential-permission
repair; all commands completed with no uncertain effects. Final expected system
and profile are the exact zq8vca4l98idjsvfzrnpnvpik5yhxzs2 path above. Complete
deployed source is bb4927e with unchanged locked/effective inputs above. This
head descends from initial merged runner addition6b94c05; no nonancestor
equivalence claim is needed.

Fresh SSH remote ref proof immediately before release:

- org `refs/heads/master = bb4927effc203991822e6672238f004ccddae578`;
- site `refs/heads/master = bd2ddc98cc6062386b37f3b5dcc2e3684b72540e`.

Authoritative exact machineclaim55 status was inspected while held and owner
matched this session. Deployment, permission effects, connected/listening state
and complete integrated lineage were settled. Lead released
`ed7c8e8d-8030-43d2-8e15-03f2f4133a55`, then authoritative status verified
`released` at2026-12-06T11:21:09Z. Later deployment requires fresh ownership.
No session lifecycle action/cleanup was requested or performed.

No actual job was dispatched. Earlier authenticated Prometheus queries returned
no runner series on mon1/mon2. Monitoring deployment/scrape confirmation remains
operator follow-up outside this gh-runner5-only activation. No absent-metrics
observation is presented as monitoring health.
