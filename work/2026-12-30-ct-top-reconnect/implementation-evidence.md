# Interactive ct top recovery — implementation review material

> **Current handoff — 2026-12-30:** See `footer-fix-review-packet.md` for the
> frozen, independently reviewed final series: staging base
> `18f5906b53e9fd0db0b08e2e8daf6140ff592972`, reconnect commit
> `1f6b41a6e66dff07a1723ac282d569858aaee6b0`, focused footer fix/head
> `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`. The final-head suite passes
> 315 examples/0 failures; independent affected-lane review has zero findings.
> The clean Git source/input attestation and separate preparation/launch proposals
> are in that packet. Neither proposal has been executed or registered by this
> owner. Final publication, realized client/helper checks and one real whole-parent
> VM result are still outstanding; no current-target-readiness claim.
>
> Everything below is retained historical evidence at its stated revision. Old
> heads, publication receipts, launch proposals and blocked states do **not**
> describe the current handoff or authorize an operation.

## Exact handoff

- Owner: `implementer0`; lead accepted retained diagnosis of the **42ab63a61** fixture socket-startup race and released only the two-line correction. Development snapshot **1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6** is consolidated/published with affected checks passing. Complete frozen packet below awaits lead acceptance. Source/index parked; **no realization/VM/cleanup or current-target-readiness claim**.
- Repository/worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-30-ct-top-reconnect/vpsadminos`.
- Branch: `2026-12-30-ct-top-reconnect`.
- Explicit assigned frozen base: `f5686f310b1f58af0f0ca6e2d9377489cd35fd25`. Fresh fetch/remote observations show staging advanced to **18f5906b53e9fd0db0b08e2e8daf6140ff592972** (`os: update packaged gem dependencies`); this branch does **not** include it. Lead explicitly authorized development-snapshot publication over the frozen base and deferred staging refresh until current-target readiness. No equivalence/refreshed-check claim.
- Head: `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`.
- The registered worktree has that exact HEAD and no staged/unstaged/untracked project changes. Full-range revision/inventory and two-line delta evidence: [socket-poll-fix-revision-evidence.log](socket-poll-fix-revision-evidence.log), [socket-poll-fix.delta.patch](socket-poll-fix.delta.patch).
- Exact frozen-base/head portal comparison captured successfully **once** in the lead-reserved slot: [socket-poll-fix-comparison-capture.log](socket-poll-fix-comparison-capture.log). No native refusal/lock manipulation/retry; slot released and acknowledged by lead.
- Feature branch published over SSH; fresh `ls-remote` equality proves `refs/heads/2026-12-30-ct-top-reconnect` equals the head above and staging remains the advanced head above. See [socket-poll-fix-publication-frozen-base.log](socket-poll-fix-publication-frozen-base.log). Normal hook-enabled amendment and exact **42ab63a61b0f662272d943048674f88719d3af6d** predecessor lease; no rebase/gem/pin change. Initial fresh-base guard stopped before pushing; its receipt remains [socket-poll-fix-publication.log](socket-poll-fix-publication.log), followed by lead's explicit frozen-base decision.
- No default-branch merge, deployment, host-daemon operation, local kernel build, or state migration performed or authorized.
- Earlier member task calls failed (`current task session is unavailable`); lead reports the service available. This is a retained member-context limitation, not global unavailability or permission to take over access. Completion/acceptance reporting uses the required team channel.

## Implementation and invariants

Approved contract: [design.md](design.md). No consequential design deviations. Architect clarified and accepted versioned local invalidation and proof-failure handling on 2026-12-30.

- `InteractiveModel` alone retains trusted inventory and runtime proof tuples. Local acquisition never opens a daemon connection. JSON still uses `PartialModel`, including its fail-closed monitoring path.
- One `Recovery` worker owns/retires both top-local `RecoveryClient` sockets. Connection/greeting/RPC/event reads have 0.5-second monotonic transport bounds; retry delays are 1, 2, then 5 seconds capped, reset only after successful handoff. Closing a client interrupts blocked socket I/O.
- Readiness requires explicit `self_status.initialized == true`. Command and newly acknowledged event socket must share PID/start-tick identity. Stable required inventory surrounds acquisition; relevant events invalidate rather than mutate the catalog. Periodic health/inventory polls do not advance measurements when unchanged.
- Catalog, coverage and first frame publish together after channel, readiness, inventory, invalidation and model-generation checks. No publication lock covers network I/O, collector replacement or joining.
- Only active pools authorize roster reconciliation. Missing/importing/unready pools remain pending on later local sweeps, without expiry. An absent but locally proven running CT in an active pool remains unconfirmed and non-actionable; a proven ended absence can be pruned.
- Cached identity includes start ticks, PID namespace device/inode and load namespace. Transient invalid/unreadable proofs mask data and deny actions rather than establish deletion. A proven namespace change/exit hides the old run until reconciliation. Local invalidations are versioned; only successful publication covering that version acknowledges them.
- Action checks compare against installed proofs, not a concurrent sampling candidate, and retain the existing action-time catalog/snapshot/namespace checks. A deterministic test reproduced the candidate-context race before the fix and passes after it: [action-race-before.log](action-race-before.log), [action-race-after.log](action-race-after.log).
- Unconfirmed rows suppress network/ZFS attribution and actions. Incomplete inventory suppresses state counts, host-minus-containers residuals and aggregate ZFS bookkeeping. Locally proven gauges and node totals remain available; CPU baselines reset on uncertain gaps, connection/run/source changes and resets.
- Recovery status refreshes independently of the measurement clock and explicit pause. All three node loads stay in the normal title; status uses remaining title cells or the existing blank spacer. Explicit pause still freezes displayed metrics as before.

## Changed scope (19 files)

Source:

- `osctl/lib/osctl/cli/top/interactive_model.rb` (new)
- `osctl/lib/osctl/cli/top/recovery.rb` (new)
- `osctl/lib/osctl/cli/top/recovery_client.rb` (new)
- `osctl/lib/osctl/cli/top/main.rb`
- `osctl/lib/osctl/cli/top/model.rb`
- `osctl/lib/osctl/cli/top/run_identity.rb`
- `osctl/lib/osctl/cli/top/tui.rb`
- `osctl/lib/osctl/cli/top/tui/main.rb`
- `osctl/lib/osctl/cli/top/tui/model_thread.rb`

Specs:

- `osctl/spec/osctl/cli/top/interactive_model_spec.rb` (new)
- `osctl/spec/osctl/cli/top/recovery_client_spec.rb` (new)
- `osctl/spec/osctl/cli/top/recovery_spec.rb` (new)
- `osctl/spec/osctl/cli/top/main_spec.rb`
- `osctl/spec/osctl/cli/top/model_thread_spec.rb`
- `osctl/spec/osctl/cli/top/tui/main_spec.rb`
- `osctl/spec/osctl/cli/top/tui_spec.rb`

Reusable integration test and existing user documentation:

- `tests/suite/osctld/restart.nix`
- `docs/containers/administration.md`
- `osctl/man/man8/osctl.8.md`

No daemon or general-purpose client changes. Full diff: 1671 insertions, 57 deletions.

## Inherited checks on accepted predecessor 17477308

[review-fixes-final-quick-check.log](review-fixes-final-quick-check.log) starts with exact tested HEAD `17477308cbf95265725bc7b27f7a21acde57694c`, not the current fixture-only successor. These checks ran serially in the repository rspec development shell:

```sh
export PATH=/home/aither/.nix-profile/bin:$PATH
nix develop .#rspec --command sh -ec '
  printf "HEAD="; git rev-parse HEAD
  bundle exec rubocop osctl/lib/osctl/cli/top osctl/spec/osctl/cli/top
  export BUNDLE_GEMFILE="$PWD/osctl/Gemfile"
  cd osctl
  bundle exec rspec
'
```

Results:

- Full osctl suite: **314 examples, 0 failures**, randomized seed **4247**, 6.45 seconds.
- RuboCop: **37 files inspected, no offenses**.
- Targeted rendering/recovery checks: **38 examples, 0 failures**, seed **62925**; three affected Ruby files lint clean. [review-fixes-targeted.log](review-fixes-targeted.log).
- `git diff <base>..<head> --check`: success; project worktree clean.
- Amendment used normal Overcommit hooks: Nixfmt, KernelEntryCorrectness, RuboCop and commit-message hooks all pass without warnings. [review-fixes-commit.log](review-fixes-commit.log).
- `dev-session worktree check-task-refs <worktree> <base> <head>`: no task references. [review-fixes-task-ref-check.log](review-fixes-task-ref-check.log).
- Fresh fetch confirms unchanged `origin/staging` base. Comparison was refreshed and remote feature-ref equality verified after lease-protected publication.

For the earlier F1/F2 remediation at `17477308`, integration-source evidence was inherited from reviewed head `49a7b07abd3d7d229e00fda165c5616a8c5bb557`: Nixfmt success, extracted PTY helper/testScript each **Syntax OK**, and import/config evaluation below. F1/F2 did not change `tests/suite/osctld/restart.nix`, its extracts, dependency inputs or runner. The earlier helper correction changed guest closure membership; each subsequent fixture-only correction has separate affected checks below. [final-quick-check.log](final-quick-check.log) retains the earlier exact-head checks (309 examples, 0 failures at that head).

```sh
nix eval --impure --json --expr '
let f=builtins.getFlake(toString ./.);
    t=import ./tests/suite/osctld/restart.nix {pkgs=f.inputs.nixpkgs.outPath;};
in {inherit(t.config) name schedulingCost tags;}'
```

Result: `{"name":"osctld-restart","schedulingCost":10,"tags":["ci"]}` ([test-metadata.json](test-metadata.json)). Expanded whole-parent runtime is unknown, so schedulingCost follows the required unknown-test band (5 → 10); refine only with completed whole-parent CI evidence.

Earlier parallel `nix develop` invocations raced the shell hook's local Bundler installation and emitted a transient ENOENT diagnostic, although the check commands passed. Final exact-head checks and commit ran serially and contain no such setup failure. No shared tool/runtime changes were made.

## Coverage and limits

- Model specs exercise retained local gauges/rates, partial aggregate masking, PID/namespace changes, missing/importing and independently active pools, active-pool absence retention/end pruning, stale generation and failed candidate handoff, collector source resets, CPU resets, action-time identity checks and concurrent candidate/action proof isolation.
- Recovery specs exercise explicit readiness, bad acknowledgement, different daemon peer, required inventory validation/duplicates/stability, optional-source rejection versus transport loss, relevant event invalidation, event during first acquisition, stable-poll no-sample behavior, local invalidation and retry timing/reset.
- RecoveryClient specs use socket pairs and a real UNIX listener for greeting/peer identity, deadline/EOF/partial data, optional rejection, and close interrupting a blocked read.
- TUI/model-thread specs cover compact/wide status placement, resize/removal, all three loads, paused status redraw and no extra measurement on status/mode projection.
- Full suite includes existing JSON/PartialModel/RunIdentity coverage. The VM's existing JSON exit/new-epoch assertions are preserved, not replaced.

**Outstanding:** successful whole-parent interactive recovery/PTY proof; the separate opt-in `LIBOSCTL_PID_NAMESPACE_TESTS=1` finite namespace-process checks were not enabled in the normal suite. Earlier guest attempts exposed the missing helper, confirmed/unconfirmed-label predicate, and unsupported `osctl -j self status` fixture assumptions. The latest actual VM-tested successor **42ab63a61** uses the correct socket RPC, but its first no-pools readiness poll connected before the socket existed and aborted on `Errno::ENOENT` rather than retrying. It reached the corrected probe, not the greeting/RPC/initialized result. Lead accepted a fixture polling/readiness race, not an established product defect. Initial confirmed and offline marked rows/all three loads pass; pause input was submitted but pause behavior itself was not proved. Initialized daemon without pools, pending/>rate retention, delayed import, wide/compact resize, abrupt interactive recovery, final same-PID/initPID and disconnected-quit assertions remain unestablished. Seven other examples including JSON passed. The two-line correction is now implemented/consolidated in **1007a7dfd** and passes actual packaged-wait/exact-rendered absent/refused/false/error/true/close local checks, **not a new VM run**. Original diagnosis/proposal below is historical; the final frozen-packet section supersedes its parked/proposal-only disposition. Current-target readiness additionally requires fresh upstream/full-patch/history/migration and inputs/evidence assessment, applicable final-head quick checks and independent-review policy. Syntax/config/local protocol checks do not prove later VM behaviors.

First launch without a previously known roster remains outside the minimum restart-survival scope. No manual screen or production usability claim is made. Readiness-unknown old daemons remain unverified and instruct relaunch after verifying imports rather than guessing readiness.

## Documentation and history/migration provenance

The existing container administration section and osctl man page now explain automatic interactive recovery, retained/unconfirmed data, unavailable attribution, pool readiness, visible loads (updating unless explicitly paused), manual relaunch for unknown readiness, and unchanged JSON exit/relaunch/new-epoch behavior. The lead completed its user-facing prose pass before commit; technical owner applied it, preserving the explicit-pause qualification. No new standalone product document was needed.

The **entire** explicit frozen-base-to-head series contains one logical commit (`1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`). Unpublished draft `213839a56` was amended to fold the caused concurrency fix into that owner. Published draft `745283b22425c82502b82896d6df11a229d6efd4` was then amended to add a direct compact/wide renderer assertion (all three loads and clearing old notices) and finish commit-message wrapping; the application patch did not change in that second amendment. Reviewer0 independently assessed the complete resulting `49a7b07abd3d7d229e00fda165c5616a8c5bb557` range in DEV-4, including full-history/migration/docs-placement conclusions. Under lead's explicit exclusive app/index release, that reviewed head was amended solely for accepted F1/F2 presentation/tests and exact marker wording, producing accepted `17477308cbf95265725bc7b27f7a21acde57694c`. The missing guest-only helper dependency caused a three-line `restart.nix` correction, consolidated into `82bd8c09`. The subsequent retained retry-frame false negative caused ONLY one unconfirmed label and four predicate substitutions, consolidated into `a2d612e93c9accd623fd7b15b65fa973af24db97`. The unsupported readiness CLI caused ONLY the single existing readiness-probe replacement, consolidated into `42ab63a61`. Its socket-startup race then caused ONLY the two polling/status lines, consolidated into `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`. Exact predecessor leases protected each publication. Superseded drafts are not part of final history; no fixup/WIP/residual compatibility path or intermediate dependency/pin update remains. No migrations, schemas, daemon protocol, persisted data/cache, dependency/channel pins or generated package metadata changed. No intermediate feature revision was merged, deployed, released or externally consumed by this package (publication alone is not evidence of such consumption). Lead direct narrow acceptance of the frozen development packet remains next; no unchanged full suite/reviewer rerun was released for this two-line fix. Before current-target readiness, fresh full upstream/patch/history/migrations and inputs/evidence assessment, applicable final-head quick checks and independent-review policy remain required.

## Accepted review findings — narrow remediation

Reviewer0 completed all four mandatory final-review lanes on the preceding `49a7b07abd3d7d229e00fda165c5616a8c5bb557` head; durable consolidated report is DEV-4. Lead accepted both Important findings and released these exact fixes. Lead subsequently accepted the exact narrow successor delta by direct patch/tests/docs inspection and exact-head 314/0 plus clean 37-file lint receipts. No new boundary/design was found and no redundant review rerun was requested. This accepts the remediation, not unrun VM integration or default-branch integration/deployment.

Exact old→new range: `49a7b07abd3d7d229e00fda165c5616a8c5bb557..17477308cbf95265725bc7b27f7a21acde57694c`. Five existing files, **107 insertions / 14 deletions**; [review-fixes.delta.patch](review-fixes.delta.patch) is the complete precise delta. Only TUI presentation, two spec files and lead-approved marker wording in the two existing user docs changed. No transport/model/identity/daemon/JSON/runner/integration mechanism changed.

- **F1:** `connection_notice` retains the normalized state alongside its monotonic retry countdown, with `verify imports, relaunch` for existing `readiness unknown` / `pool readiness unknown` states. Existing spare-title/spacer placement and all three loads are unchanged. Recovery specs produce each state with `retry_at` from genuinely absent `initialized` / pool `state` fields; renderer specs assert reason, countdown and guidance at widths 75/140 without overlap or lost loads.
- **F2:** existing `row[:unconfirmed]` now adds `?` inside the existing 14-cell ID field. Existing header rows explain `? unconfirmed` in compact and wide layouts; no column, row or control is added. Confirmed ID formatting is unchanged; long uncertain IDs reserve one cell for the marker. Rendering tests mix confirmed, retained and pending-pool rows beside a pending-pool notice, assert 75→140→75 width/paging/selection/highlight stability, and clear the marker when the same row is rediscovered. The model's existing rediscovery/flag-clearing tests also pass in the full suite. Guide/man use lead's exact approved explanatory sentences, not deletion of required visibility claims.

Targeted rendered proof (Curses-call capture assertions, **not real PTY screenshots**):

```text
width 75 and 140, all node loads: 1.23, 4.56, 7.89
osctld: readiness unknown; retry 3s; verify imports, relaunch
osctld: pool readiness unknown; retry 3s; verify imports, relaunch
next redraw: retry 2s, same normalized reason/guidance

existing ID header: Container ID / ? unconfirmed
confirmed ID cells:  |confirmed     |  (14 cells)
retained ID cells:   |?abcdefghijk..|  (14 cells)
pending ID cells:    |?pending      |  (14 cells)
rediscovered ID:     |abcdefghijkl..|  (14 cells, same pool/id selection)
```

The first pre-fix run reproduced three missing-rendering failures; two added recovery cases also had missing cleanup stubs in the test fixture. The fixture-only cleanup stub was repaired, and all 38 focused cases pass after the presentation fixes. [review-fixes-before.log](review-fixes-before.log) is preserved without disguising those initial fixture failures. Final full suite adds five regression examples over the reviewed head (309→314).

## Historical initial isolated VM preparation — superseded, do not execute

Independent final review and lead direct acceptance of F1/F2 remediation are complete. Source/index are parked at the accepted successor head above. The following is preparation only: **do not launch separately; lead alone registers the long check**. Any further source change requires a refreshed affected review/check handoff first.

### Input and exact command

Run only the existing whole parent `osctld/restart`, not the complete suite and not a new fixture. This preserves existing graceful/abrupt client, JSON exit/new-epoch and active-operation assertions alongside the new interactive scenario. Its registration is `tests/all-tests.nix`; no alternative test configuration, dependency override, kernel override or increased timeout is proposed. The default script attempt count is one.

Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-30-ct-top-reconnect/vpsadminos`. Tested input must be clean accepted HEAD `17477308cbf95265725bc7b27f7a21acde57694c`, its committed `flake.lock`, and the runner's captured immutable repository source. At launch, inspect identity, available KVM/resource capacity and any already-running equivalent attempt before starting; do not duplicate an existing run. Preserve the runner's actual source identity and Nix derivation/output receipts with the result, rather than treating a branch label as proof.

Prepared shell body (not run):

```sh
set -eu
export PATH=/home/aither/.nix-profile/bin:$PATH
export GIT_CONFIG_GLOBAL=/home/aither/.gitconfig
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-30-ct-top-reconnect/vpsadminos
expected=17477308cbf95265725bc7b27f7a21acde57694c
test "$(git rev-parse HEAD)" = "$expected"
test -z "$(git status --porcelain)"
attempt=$(mktemp -d /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart.XXXXXXXX)
printf 'Attempt directory: %s\n' "$attempt"
mkdir "$attempt/gcroots"
nix build --out-link "$attempt/gcroots/test-runner" .#test-runner \
  >"$attempt/runner-build.log" 2>&1
runner=$(readlink -f "$attempt/gcroots/test-runner")
printf '%s\n' "$runner" >"$attempt/runner-output.txt"
nix-store --query --roots "$runner" >"$attempt/runner-roots.txt"
export TEST_RUNNER_REPO_ROOT="$PWD"
export TEST_RUNNER_REPO_REV="$expected"
exec "$attempt/gcroots/test-runner/bin/test-runner" test \
  --jobs 1 --state-dir "$attempt/state" --no-destructive \
  --timeout 900 --stop-on-failure --verbose 'osctld/restart' \
  >"$attempt/driver.log" 2>&1
```

This uses the prebuilt runner output as recommended for unchanged `test-runner`/`osvm` sources, with the same repository environment as `test-runner.sh`, but an attempt-owned registered root rather than replacing the wrapper's shared `result/test-runner` link. The runner roots its immutable source and evaluated test outputs during execution. Before relying on outputs after exit, retain and verify any additional required roots under this attempt; record actual output/root identities, not just derivation paths.

`--state-dir` isolates disks/logs/sockets from other attempts; `--jobs 1` bounds the parent concurrency. A new absent state directory needs no `--fresh`. `--no-destructive` deliberately preserves the guest disk for failure diagnosis. `--timeout 900` retains the established default machine-command bound; it is **not** a whole-test deadline. `--stop-on-failure` stops subsequent parent scheduling, not individual RSpec examples. There is no automatic/manual retry added here.

### Acceptance evidence, risk, duration and stopping

- One isolated QEMU guest with a disposable 10G tank disk; check actual evaluated CPU/RAM/shared-memory requirements and available `/dev/kvm` access before launch. Guest service restarts, SIGKILL, ZFS autoimport-property changes and CT creation/deletion must stay inside that guest. No host osctld/ZFS/service operation, deployment or merge is part of the command. Image/cache downloads and Nix store growth are expected resource effects.
- The new scenario owns one PTY (`TERM=xterm`, 75x12 → 140x24 → 75x12), one Alpine CT and the same top/init PIDs. It exercises graceful down, status during pause, initialized daemon with no pools, more than one 10-second sampling interval of retention, delayed import, abrupt runit-held death, recovery, then disconnected quit. Every captured frame requires all three loads. Status/frame waits are 30 seconds; readiness waits are 60 seconds; CT-running waits are 120 seconds; the PTY helper command is bounded at 240 seconds and quit at three seconds (outer job wait five seconds). These are existing committed bounds, not proposed increases.
- Runtime is unmeasured after expansion; schedulingCost 10 explicitly includes unknown runtime. Allow a provisional 15–30-minute warm-cache planning window plus unknown image preparation/substitution time. Reassess phase/progress at 15 minutes; this is not a timeout or grounds to kill a quiet healthy check. Resource contention is a wait, not a failed test.
- Lead will register this exact command/cwd/revision/input through its declared `host_monitor_operation`, with a fresh watcher/runtime evidence under the monitor skill. Do not separately start a VM, watcher, duplicate poller or fallback monitor. The watcher executes/observes only; `implementer0` interprets failures and owns fixes. Include log locations and the interruption scope below; no registration or watcher has been started by this preparation.
- Stop before launch on an unaccepted review, changed/dirty source, wrong/expanded test selection or conflicting existing attempt. An unexpected **local Linux kernel build** is an explicit interruption/escalation condition: stop only this owned command, preserve its log/derivation and investigate the cache miss before any retry. No kernel changes are in scope. Guest kernel failure, failed assertion, command timeout, missing prerequisites or resource failure is failed/incomplete evidence as appropriate, not permission to increase timeouts or rerun blindly. Quiet output alone is not a stop condition.
- A successful result requires authoritative driver exit zero and the whole selected parent's result, not a single recovery message. Preserve `driver.log`, per-parent `test-runner.log`, `test-result.txt`, machine/console diagnostics, elapsed whole-parent time, actual tested-source identity and Nix receipts. On failure, retain raw PTY `.raw`/`.screen`/job logs from guest `/tmp/osctld-restart-jobs/` if accessible through the existing runner diagnostics; absence of those artifacts must be reported, not invented. Account for all owned processes/tool handles and guest shutdown before reporting completion.
- The attempt directory, disk and roots belong to this session/check. Retain them only for active diagnosis or necessary evidence consumers; after preserving compact results and proving command/guest/mount quiescence, release unneeded owned disks/roots. Do not remove shared paths or rely on session archive for routine cleanup.

### Read-only launch preflight snapshot

Actual evaluated requirements are now recorded in [vm-resource-evaluation.json](vm-resource-evaluation.json): one `machine`, **4 vCPUs** (4 cores × 1 thread × 1 socket), **8,192 MiB RAM**, aggregate/max-machine RAM **8,192 MiB**, runner **8,192 MiB shared-memory reservation**, and one configured **10G** file disk. Parent has one `default` script, `testScriptJobs = 1`, `attempts = 1`, schedulingCost 10, system `x86_64-linux`. These are evaluated requirements, not guessed defaults or a claim about peak preparation/QEMU overhead.

Evaluation used `nix eval --impure --json --option allow-import-from-derivation false` on this clean exact head. It projected `testsMetaOne` for `osctld/restart` through the runner's `test-runner/nix/evaluate-tests.nix` and direct per-machine configuration from the selected suite using the committed flake's nixpkgs/testFramework, empty test arguments/config, no configuration/environment overrides. `resourcesMatchDirectConfiguration = true`; stderr is empty. No build, realization, VM or watcher was started. An initial projection requested absent optional `bootMode`; it failed without building, was corrected to only actual required fields, and its diagnostic is retained as `vm-resource-evaluation-first.stderr`.

Fresh [vm-launch-preflight.log](vm-launch-preflight.log) at **2026-12-30T12:07:54Z** reports **64 CPUs**, **96,537 MiB RAM total / 70,359 MiB available**, shared-memory available **50,613,456,896 bytes** (48,269 MiB displayed in `df -m`), workspace/Nix-store disk available **243,314,356,224 bytes**. At **12:09:17Z**, `/dev/kvm` was successfully opened read/write and closed without ioctl/VM creation; actual guest boot remains untested. At **12:09:38Z**, executable-aware all-visible-process inspection found no QEMU/osvm/test-runner runtime process. No session `vm-osctld-restart.*` attempt directory or inherited `VPSADMINOS_CONFIG`/`TEST_RUNNER_` override was present. A broader earlier process grep matched its own probe shell/grep only; the executable-aware refresh avoids those false positives. Source/index remain clean at the accepted successor; all owned evaluation/probe command handles are collected.

Remaining lead launch checks: live host-monitor registry/queued-operation conflict check (not exposed to implementer), then-current capacity, and immutable source/derivation/output receipts from actual preparation. Recheck volatile observations immediately at registration/launch. Effects and isolation bounds remain those above: one disposable guest/disk, attempt-owned roots/state/logs, no host daemon/ZFS change, no extra retry or enlarged timeout.

## Historical corrected short-state result and caused fixture correction

Both failures and retained evidence are detailed in [vm-failure-analysis.md](vm-failure-analysis.md). The first attempt failed before guest startup on the 136-byte socket path. Lead then executed the accepted short-state script exactly once: operation `c422ad62-2831-4fdb-b31b-a0a85af41db5`, attempt `vm-osctld-restart.iDMoZonc`, exit 1 / 574811 ms at 12:47:45Z. Whole parent: 564.17 seconds; 7/8 examples passed, JSON example passed 25.15 seconds, interactive example failed 2.49 seconds. The guest Ruby process could not open `a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb`; the helper was not in the booted guest closure. This is a fixture packaging failure, not an observed ct-top product assertion failure. PTY spawn, ct-top launch and interactive assertions were never reached.

Lead-owned host-only retention operation `06541065-2fca-414d-9265-c88a6a2fc312` passed exit 0 / 5204 ms. Its complete regular-file copy, hashes/config/accounting/boot receipts are in `vm-osctld-restart.iDMoZonc/terminal-retained/`. All 22 checksum entries pass; actual config equals expected bytes/path, SHA256 `4dfcd32c7e16a09f9f8a77bdc0ca20d2dc5fd21b658277cd955ed94b703d907d`. There are no exported or embedded raw/screen/pid/input artifacts; only an empty `.ready` section exists. This missing-artifact qualification is retained, not replaced with synthetic PTY proof. Original raw state/disk/roots remain retained pending acceptance; no cleanup was performed.

Latest precise delta: [fixture-fix.delta.patch](fixture-fix.delta.patch), `17477308..82bd8c09`: only three added lines, `machine.modules = [ { system.extraDependencies = [ topTerminal ]; } ];`. Existing tank import, shells, helper, all assertions, resources, schedulingCost and timeouts are unchanged. No product, runner or tooling change. [fixture-fix-commit.log](fixture-fix-commit.log) records all normal precommit/message hooks passing. [fixture-fix-quick-check.log](fixture-fix-quick-check.log) records Nixfmt, evaluated default-script/helper Ruby syntax and diff checks. The extracted default script SHA256 remains `1e930f441f5318b0710ed0bead0f4c080c0790df5e543bdb13f220655a5355a3`; helper remains `d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af`. Unchanged application/spec checks are inherited from their actual predecessor input above, not relabeled a successor or VM pass.

### Exact evaluated input and failed-interface gate

[fixture-fix-source-identity.log](fixture-fix-source-identity.log) proves frozen `/nix/store/mrc02arrd20x0d0vkfqk8lxicsfqfrrq-source` tracked bytes and executable modes equal `82bd8c09`. It retains the same seven ignored spec-environment extras as the prior snapshot, so RepositorySource identity is **dirty=true**, not pristine commit-only. Lock hash remains `14c340137113c59143af6dd0e223699a32268a255b0a543185a5d299e7ed3c66`. The path flake has no `rev`; do not infer one. Evaluation used verified RepositorySource-equivalent sourceInfo explicitly recorded in `fixture-fix-source-info.json`, the frozen source, empty test/config arguments, pinned nixpkgs and the actual framework source-version module, with IFD disabled. An earlier unlabelled exploratory projection is retained separately and is NOT the proposed guest input.

[fixture-fix-preflight.json](fixture-fix-preflight.json), `fixture-fix-preflight.nix`, `fixture-fix-preflight-check.log` and `fixture-fix-guest-derivation.json` bind:

- Config output `/nix/store/3w2mjca9jglqzvhjykvi427g36biad93-os-test-osctld-restart.json`, drv `/nix/store/mzq5alfj42s8k8sfc9cxiz327alzmca6-os-test-osctld-restart.json.drv`.
- Guest output `/nix/store/sa4yzra9ngcvs3mmrq5hcgz5hjyw9jbz-vpsadminos-system-vpsadminos-26.11.git.82bd8c0`, drv `/nix/store/34lqnc3068x4h600wn9w5a447qj3za1v-vpsadminos-system-vpsadminos-26.11.git.82bd8c0.drv`.
- Squashfs output `/nix/store/9i994sy52ri4kgp9xfkk90k1gslrj999-squashfs.img`, drv `/nix/store/p0kwx38j5iwc3m8rf9s4n0r8ggh1pscn-squashfs.img.drv`.
- Exact guest derivation `extraDependencies` and direct helper derivation input both include the unchanged helper. Test-script bytes, all parent/machine resource fields, shells, kernel, initrd, QEMU and virtiofsd equal the actual failed config. No build was started by the evaluation.

**Explicit gap:** this new guest/config/squashfs is evaluated, NOT realized. Before any VM, the registered batch below must realize and root those exact outputs, reject unexpected kernel compilation, compare realized config identities to these receipts, and require `nix-store --query --requisites "$guest"` to include `/nix/store/a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb`, then require the same helper to be readable with its exact SHA256. Runtime membership plus read/hash is the required failed-interface gate; host existence alone was insufficient. The batch embeds this gate and records its result before boot, without optional tool or test-interface expansion. Initial local inspection errors (absent `testScript`/flake `rev`, Nix derivation JSON v4 shape, and publication outside the development shell) were corrected without bypass; their diagnostics remain separately retained.

### Single guarded changed-input realization → required gate → parent batch

At that handoff, the guard-corrected batch was **NOT EXECUTED**, for lead acceptance and one registration only. It has since run as `fefccca5-9502-471d-ae72-3905c2518a2c`; its terminal evidence and the next predicate-only correction are recorded below. The first registered version stopped at an unnecessary pre-realization guard; see the correction below. Do not execute this superseded script again.

```sh
/bin/sh /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart-fixture-fixed.sh
```

SHA256: `258103fe0bf172d5cc57f3855c41006b72c5c2b62602885527bfc5d2c75bd555`.
Canonical cwd is the registered worktree above; required host mount namespace is `mnt:[4026531832]`.

- Guards exact clean HEAD, current immutable snapshot equality, absence of inherited config/source overrides, valid unchanged runner and selected cached kernel `out`; creates one new long attempt and directly supplied private `/tmp/cttop.XXXXXXXX` state with recorded mapping. No old state is reused, and no trap cleans any outcome.
- Fresh preparation and before-VM receipts require no visible VM/test runtime or unreadable process inspection, sufficient 4CPU/8192MiB available RAM/8192MiB shm and 10GiB disk space at state/store, private empty canonical state and successful KVM open/close only. Lead additionally owns the live monitor/queue conflict check, which this implementer cannot observe. A conflict is a wait/failure before boot, never permission to kill unrelated work.
- Roots unchanged runner/kernel outputs, realizes/root-pins new source wrapper `/nix/store/w0m4ggyb17a2wpv1iqc84gdb4dnax0w2-test-runner-repository-source` from drv `/nix/store/8p0sf310yv2v8z536rnckv7p6y9mcwvh-test-runner-repository-source.drv`, and checks its source target. `fixture-fix-runner-interface-preflight.log` proves the unchanged packaged runner's exact `testJson` interface produces the expected config derivation with recorded sourceInfo.
- Before realization, captures Nix dry-run and refuses a selected-kernel build. The current dry-run lists **16** new version/system/closure/squashfs/config derivations and no selected kernel; `fixture-fix-build-plan.log` is read-only planning evidence, not realization. The batch rechecks this at execution and pins the required kernel `out` before build. Unexpected actual local kernel compilation remains an immediate stop/escalation condition for the lead's operation owner; monitor `config-build.log`, not quiet output as a failure signal.
- Realizes/root-pins exact config and its guest/squashfs, then **must pass** actual runtime requisites membership, readable unchanged helper hash, exact guest/config identities, unchanged script SHA and all resource/attempt/job/cost/shell/kernel/initrd/QEMU checks. Captures expected config, helper/closure, output roots/derivers and NAR hash/size receipts. Any missing helper, input/bounds drift or failed guard exits before the sole final VM command.
- Rechecks source and host capacity/quiescence immediately before executing the unchanged whole parent once. Existing failure hooks alone collect `/tmp/osctld-restart-jobs/*` diagnostics/PTY sections; no guest relaunch, export command, fixture/tooling alteration or extra selector is added. Preserve driver/result/config/boot/console/shell/failure logs plus any hook-exported/raw PTY evidence. Absence of PTY exports remains explicit rather than reconstructed. Lead owns the registered execution/observation; implementer0 owns terminal diagnosis and retention/quiescence before later cleanup acceptance.
- `/bin/sh -n`, both embedded Ruby syntax checks, synthetic expected-interface/missing-helper/changed-bound checks and a set-e absent-membership-before-VM-marker check pass in `fixture-fix-batch-check.log`. These do not execute the batch or realize a guest. All temporary check fixtures were self-owned and removed; original artifacts remain untouched.
- Risk/duration/stop: Nix store growth/image realization plus one disposable guest/disk; no host daemon/ZFS change. Prior failed parent 564.17 seconds is measured; successful interactive path and new realization are unmeasured. Plan roughly 15–25 minutes with phase/progress reassessment at 15 minutes, not a larger timeout or quiet-output kill rule. Keep the 900-second per-command and all committed scenario bounds unchanged. Stop before VM on any guard failure or conflict; stop/escalate the owned operation for unexpected selected kernel compilation, failed prerequisite, assertion, guest kernel failure or timeout. No automatic retry or alternative check follows failure. Preserve state, roots and raw artifacts for accounting; cleanup only after terminal process/mount/socket/lock proof and explicit acceptance.

### Guard-only registration failure and minimal correction

- Lead operation `7d58ede2-42f8-4d4b-aa52-71d87391076b`, runtime-local service `f945be04-4a95-566e-9517-ecc7ee26f1c8`, returned exit 1 / 1744 ms, reported at 2026-12-30T13:19:03Z. Terminal log contains only `error: path '/nix/store/0qz5mfwyi9n0pwd156k5aj4nk4lvpiih-linux-6.12.123-dev' is not valid`. Initial cached-validity check failed before attempt creation, realization or VM. This is a guard-only failed registration, not a VM/product failure.
- Exact failed script is retained as `vm-osctld-restart-fixture-fixed.failed-dev-guard.sh`, SHA256 `6f473317343d492247d592362983b03d6af9abf254cfef8f598db001cb14dc97`. Requiring the unused `dev` output to be cached was an incorrect preparation assumption. Read-only signed configured-cache metadata confirms that exact output is substitutable (315998944-byte NAR), but no fetch is needed: while it remains locally invalid, fresh exact-config dry-run lists only the same 16 derivations, no fetches or kernel build. See `fixture-fix-dev-cache-query.log`, `fixture-fix-guard-diagnosis-eval.log` and `fixture-fix-guard-diagnosis-plan.log`. Re-evaluation reproduced the identical config derivation without realization.
- Lead accepted only deletion of `kernel_dev` variable, initial validity operand and root command, plus singular comment. `fixture-fix-dev-guard-correction-check.log` verifies `/bin/sh -n`, the exact accepted delta and unchanged realization/helper/VM/stop logic; source remains clean at `82bd8c09361788faf5423892229bfee0a27f1327`. Required kernel `out` validity/root, dry-run refusal and actual-local-kernel compilation stop are intact. No source/guest/runner changes, fetch, realization or batch execution occurred in this correction.

## Helper-present terminal result and accepted predicate-only correction

See the final section of [vm-failure-analysis.md](vm-failure-analysis.md) for precise receipt/source/log references. Sole lead operation `fefccca5-9502-471d-ae72-3905c2518a2c`, attempt `vm-osctld-restart.iwo9m2Ff` / short state `/tmp/cttop.N6sPEwZQ`, failed exit 1 / 608371 ms at **2026-12-30T13:36:39Z**. Realized helper membership/read/hash gate passed before boot; no local kernel build occurred. Whole parent 545.02 seconds, default script 492.77 seconds, 7/8 examples passed; JSON passed 24.23 seconds, interactive failed 37.35 seconds. Host-only retention `c15735bc-3969-4994-998e-6b558f4a1850` passed exit 0 / 7182 ms at **13:37:12Z**. All 31 retained hashes pass, manifest complete/missing-empty; actual/expected config path and bytes match SHA256 `ec568fee9267e3caa0f888c2431d0ea6e0f64c42e80cd4d1fef2b6c805c121ac`. Complete accounting/quiescence and boot receipts retained; no old state/disk/roots cleaned.

First failure: second `wait_tui_screen`, immediately after graceful stop (`restart.nix:594` at tested `82bd8c09`). Confirmed `testct-3809-..` changes deliberately to unconfirmed `?testct-3809..` within the existing fourteen-cell ID column. The old substring predicate rejects every correctly marked row. Lead accepted this fixture false-negative classification after targeted renderer/predicate inspection. Raw/screen/pid/input are embedded in failure diagnostics; `.ready` is present and empty, no standalone PTY exports or `.screen.tmp` section. Retained retry screens prove marked rows/all three loads, not the unrun later phases listed above.

Exact successor delta [label-fix.delta.patch](label-fix.delta.patch), **`82bd8c09361788faf5423892229bfee0a27f1327..a2d612e93c9accd623fd7b15b65fa973af24db97`**: only `tests/suite/osctld/restart.nix`, **5 insertions / 4 deletions**. Adds `unconfirmed_label` with the renderer's 11-character uncertain-ID limit and changes four graceful/abrupt retry or pending-row checks to that label. Confirmed recovery checks, all-three-load gate, status text, row/PID/initPID/quit assertions, helper, bounds/resources/cost are unchanged. No product/helper/runner/kernel/design change. Normal hooks passed without bypass; caused fix amended into the same logical owner and published with exact predecessor lease. The whole base-to-head series remains one commit, 19 files +1657/-57; no migrations, pins, compatibility path, merge or deployment.

Affected checks: [label-fix-quick-check.log](label-fix-quick-check.log), executable check [label-fix-check.rb](label-fix-check.rb), [label-fix-commit.log](label-fix-commit.log):

- Exact-delta byte comparison: one label plus four substitutions ONLY; every other test source byte unchanged.
- Nixfmt, evaluated default-script Ruby syntax, unchanged helper syntax and diff check pass.
- Read-only replay: **34** sampled retained frames, **29** retry frames; old predicate **0** matches, corrected predicate **29** matches with the same all-three-load gate.
- Actual renderer comparison at lengths **11/12/13** and captured long CT ID passes for both labels, all within fourteen cells. Samples: 11 `abcdefghijk` / `?abcdefghijk`; 12 `abcdefghijkl` / `?abcdefghijk..`; 13 `abcdefghijkl..` / `?abcdefghijk..`; captured `testct-3809-..` / `?testct-3809..`.
- Unchanged `main_spec` and full application suite were not rerun; inherit only their actual accepted predecessor receipts above. No new real PTY/VM proof claimed.

### Historical predicate-only evaluated input/config/closure packet

[label-fix-source-identity.log](label-fix-source-identity.log) proves frozen `/nix/store/j71cg1i4p2y6fmr65qwzj9isr84v19wz-source` tracked bytes/executable modes equal current HEAD. Same seven ignored spec-environment extras remain, so sourceInfo is **dirty=true**, not pristine commit-only. Committed lock SHA256 remains `14c340137113c59143af6dd0e223699a32268a255b0a543185a5d299e7ed3c66`. Exact sourceInfo in `label-fix-source-info.json`:

```json
{"sourcePath":"/nix/store/j71cg1i4p2y6fmr65qwzj9isr84v19wz-source","revision":"a2d612e93c9accd623fd7b15b65fa973af24db97","shortRev":"a2d612e","dirty":true}
```

`label-fix-preflight.nix/json/stderr`, `label-fix-preflight-check.rb/log` and `label-fix-guest-derivation.json/stderr` bind the following (IFD disabled, frozen source, pinned inputs, empty test/config arguments, verified RepositorySource-equivalent sourceInfo; path flake alone has no revision):

| Input/output | Exact identity |
| --- | --- |
| Unchanged executable runner | `/nix/store/3827ddd0z3z7nv10z8gabh4n8cq1r6vd-test-runner` |
| Actual runner evaluation package | `/nix/store/9ks2gmyy84by533x75arbx3sdmias89p-test-runner` |
| Source wrapper output | `/nix/store/j9550si1gqb8m2c9bdhpihp2gzf63f5m-test-runner-repository-source` |
| Source wrapper drv | `/nix/store/zk1xi0k7fik709l4q7glxndv62ilkqjz-test-runner-repository-source.drv` |
| Config output | `/nix/store/mrid6i9zj5xk7vhfhlijrm2ngiv4x8k0-os-test-osctld-restart.json` |
| Config drv | `/nix/store/iw8dm5k487r95fnvgmi5qmlhlxav54dm-os-test-osctld-restart.json.drv` |
| Guest output | `/nix/store/36l5dm2ihsx2xmsg2gsndc4n0n45x300-vpsadminos-system-vpsadminos-26.11.git.a2d612e` |
| Guest drv | `/nix/store/c6v5w52a95si5xnnvrgsq291niz6mrkw-vpsadminos-system-vpsadminos-26.11.git.a2d612e.drv` |
| Squashfs output | `/nix/store/ks21asbszfcwhkzl60ifklhx3vyb4sh5-squashfs.img` |
| Squashfs drv | `/nix/store/lgahyqfm7pid8lys3p9rni019zhr22mm-squashfs.img.drv` |
| Unchanged helper | `/nix/store/a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb` |
| Unchanged selected kernel output | `/nix/store/yd8vr55i75d00qfjyaymy5niq9wjqf5x-linux-6.12.123` |
| Unchanged kernel drv | `/nix/store/6bbgx0fx1hkljwavq1k7m38pr8lnjszk-linux-6.12.123.drv` |

Evaluated test-script SHA256 is now `18705f4ab4fe3a36a77b7e8f1f5fcea52d548ac059c8269a96498a965b4845f0`. Check proves the rendered script differs from retained actual config ONLY by the accepted label/four predicates. Helper SHA256 remains `d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af`. Exact evaluated guest extraDependencies/direct derivation input includes that helper. All parent/machine resource fields, shells, kernel/initrd/QEMU/virtiofs and scheduling bounds match the latest actual config. The unchanged packaged runner's exact `testJson` interface produces the same config drv (`label-fix-runner-interface-preflight.log`); its standard no-add-root warning is retained. Derivations were evaluated, not realized/rooted by this follow-up.

**GAP:** changed config/guest/squashfs/source-wrapper are evaluated, **NOT realized**. Actual new config bytes/hash, new runtime helper membership/read/hash and real boot/PTY proof must come from the accepted registered batch. Dry-run `label-fix-build-plan.log` lists **14** version/userspace/system/closure/squashfs/config derivations, no fetch or selected kernel build; this is planning evidence only.

### Historical predicate-only prepared batch — subsequently executed

```sh
/bin/sh /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart-label-fixed.sh
```

SHA256 **`5e78099f4e5b069e4992a29e4c65de519481207deec8d7bcba0e81c9e8c0aea0`**. Canonical cwd is the registered worktree above; required runtime-local mount namespace remains `mnt:[4026531832]`. `label-fix-batch-check.log` verifies the accepted preceding script's hash, reversible identity/hash-only adaptation, `/bin/sh -n` and both embedded Ruby syntax checks. No optional hardening, tool/interface expansion or synthetic batch/VM execution. Original accepted/executed scripts/evidence remain intact.

Only expected HEAD/source/sourceInfo/wrapper/config/guest/squashfs/test-script-hash constants changed. All guards remain byte-identical otherwise: clean HEAD/current snapshot/no inherited overrides, cached runner and kernel **out-only**, fresh host namespace/capacity/KVM/quiescence, short private empty state, no cleanup trap, cached output rooting, config dry-run selected-kernel refusal, exact source/config identities, REQUIRED realized helper requisites/read/hash gate and actual bounds comparison before sole parent. Recheck source/host preflight immediately before final VM command. Lead alone checks its monitor registry/conflicts, accepts/hash-registers this script once and observes actual build/terminal. Unexpected local kernel compilation remains an immediate stop/escalation condition, never a fallback or retry authorization.

## Current next dependency / ownership

Source/index are parked clean at published `42ab63a61b0f662272d943048674f88719d3af6d`; lead direct narrow acceptance of exact successor/delta/checks/input packet/script hash in the final section is next. **No new realization, VM launch, prior-attempt cleanup, watcher/poller, retry, merge or deployment occurred in this readiness-probe follow-up.** After acceptance lead alone registers one new realization → required helper gate → whole-parent batch, preserving every outcome and original failed evidence.

Shortest supported meaningful run remains the existing whole parent: `test --jobs 1 --state-dir /tmp/cttop.XXXXXXXX --no-destructive --timeout 900 --stop-on-failure --verbose 'osctld/restart'`. No per-RSpec-example selector is supported. One default/eight examples, attempts=1, scriptJobs=1, cost=10, one guest 4vCPU/8192MiB RAM+shm/10G disk, proven 53–62-byte socket layout. Latest measured parent 545.02 seconds excludes new realization and the still-unrun later interactive phases; plan roughly 15–25 minutes with progress reassessment at 15, not a larger timeout or quiet-output kill. The 900-second bound is per machine command, not global; all helper/frame/readiness/CT/quit bounds remain unchanged. Stop before VM on any guard/conflict/input/missing-helper/bounds failure; no automatic retry after any failure. Lead owns acceptance/registration/observation; implementer0 retains terminal diagnosis, caused fixes, actual-source/config/boot/PTY receipts and quiescence/artifact disposition after explicit evidence/cleanup acceptance.

## Predicate-corrected run / terminal-capture preparation (historical)

The preceding evaluated/not-realized/preparation-only status describes the
13:59 handoff, not the current runtime. Lead accepted exact `a2d612e` and the
identity-only guarded batch, then registered it ONCE as
`70bfc490-6652-4c8f-b45a-4cb7db7bfa77`, runtime-local service
`workspace-session-1b5c1f0e-ada1-5839-babd-b900f3013667.service`.
Lead reports actual attempt `vm-osctld-restart.a7fDUdiW`, short state
`/tmp/cttop.LfQByKR7`, and required realized helper/config gate passed before
the sole parent began **2026-12-30T14:01:49Z**, with no kernel compilation.
Reported realized config SHA256:
`50e5fc4be64f841ba3fc98dd344c71a187b660f8b72b57e160f7be5ac1f5904d`.
These were lead runtime receipts at the 14:04 handoff; the terminal/capture result is now verified in the final section below.

Lead's `/proc` proof binds that exact unit to runner PID 1769132/start ticks
524125016 and worker PID 1777817/start ticks 524130527, both in
`mnt:[4026531832]`. Lead's native shell is in `mnt:[4026533737]`; its inability
to see runtime `/tmp` is NOT evidence that state is missing. No independent
live check/poller or namespace entry was performed by implementer0.

Historical preparation, subsequently executed by the lead AFTER authoritative terminal:

```sh
/nix/store/89f8qq1lx73mbjc1iig9xxxzwdb62wmp-ruby-3.4.13/bin/ruby /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-retain-label-terminal.rb
```

SHA256 `2ef4eafb9c4ece9c5799eec2fac2ebad905e98e01642bae2d76ec677f06869fe`.
`label-fix-terminal-capture-check.log` verifies original accepted capture hash,
exactly five mapping substitutions (attempt/state/verified service/source-wrapper/
config), reversible exact delta, byte-identity from `STATE_FILES` onward and
Ruby syntax. Test directory remains `os-test-osctld__restart-b891f158` (expected;
execution fails closed if absent), runtime-local mount guard unchanged, as are
all allowlists/copy/accounting/quiescence/lock/config checks. No optional hardening
or repeated synthetic checks. Prior captures/evidence remain intact. At that
preparation handoff source/index remained parked and capture was unexecuted;
the subsequent registered result and exact retained diagnosis follow below.

## Predicate-corrected terminal result and single readiness-probe correction

Lead operation `70bfc490-6652-4c8f-b45a-4cb7db7bfa77` failed exit 1 / 638004 ms at **2026-12-30T14:11:35Z**. This operation duration includes preparation/realization; retained default-script duration is **546.7 seconds**, not interactive duration. Seven of eight examples passed, including JSON restart/new epoch **25.5 seconds**; interactive failed **9.22 seconds**. Lead-owned terminal capture `6fd04082-f026-4a05-bf39-dd89969db11f` passed exit 0 / 7234 ms at **14:12:05Z**. Released retained-only diagnosis independently checked all **31** retained hashes, complete manifest (28 copied, missing=[]), exact actual/expected config path and bytes SHA256 `50e5fc4be64f841ba3fc98dd344c71a187b660f8b72b57e160f7be5ac1f5904d`, runtime helper gate/boot receipt, and accounting at **14:11:55Z**: runtime namespace `mnt:[4026531832]`, all visible PIDs, unreadable-foreign 0, blockers/mounts/sockets empty, exclusive copy lock. No hidden-process claim or prior-attempt cleanup.

Exact first new failure in `vm-osctld-restart.a7fDUdiW/terminal-retained/state/test-runner.log:23–24`: unsupported **`osctl -j self status`**, exit **64**, `Unknown command 'self'`. `machine-shell.log:1135–1141` records the same command/result. At predecessor `restart.nix:600–601` / evaluated script line 505, `machine.osctl_json('self status')` is incorrectly treated as generic RPC, but `osvm/lib/osvm/vpsadminos_machine.rb:9–11` prefixes `osctl -j`. Only internal `self_status` exists (`osctld/lib/osctld/commands/self/status.rb:5–12`); there is no CLI `self` group. Existing `event_monitor_job` already exercises stdlib socket greeting/request/envelope protocol. The wait helper does not rescue command failures, so this aborted rather than polling for 60 seconds. Lead accepted fixture API/CLI mismatch, not a product failure, and released only this probe.

Actual PTY evidence now proves initial confirmed row/all three loads, graceful stop, and the corrected marked retry-row/all-three-load predicate. Top PID **3852** was recorded; input **1:p** submitted, property inactive and daemon start succeeded. Pause behavior and initialized/no-pools fence were **not established**. Pending paused/>rate/unpaused retention, delayed import/reconfirmed recovery, wide/compact resize, abrupt interactive recovery, final same-top-PID/initPID and disconnected-quit assertions remain unrun. Ensure's **2:q** and later after-context `pool already imported` cleanup response do not prove any skipped phase. Other seven passing examples are not substitutes.

### Exact delta, affected checks and bounded remaining assumptions

`a2d612e93c9accd623fd7b15b65fa973af24db97..42ab63a61b0f662272d943048674f88719d3af6d`: ONLY `tests/suite/osctld/restart.nix`, **15 insertions / 1 deletion**, full precise [readiness-fix.delta.patch](readiness-fix.delta.patch). The same named **60-second** wait now runs inline guest Ruby with stdlib JSON/UNIXSocket to existing `self_status` RPC: consumes greeting, sends exact `{cmd: :self_status, opts: {}}`, accepts only successful hash response with **initialized == true**, closes socket through block ownership, prints/parses a Boolean. Initialized=false and error envelope return false/poll, not false success or early command failure. All other source bytes, later assertions/resources/timeouts/cost/helper, product/runner/kernel/pins remain unchanged.

[readiness-fix-quick-check.log](readiness-fix-quick-check.log), executable local [readiness-fix-check.rb](readiness-fix-check.rb), [readiness-fix-assumption-accounting.log](readiness-fix-assumption-accounting.log), [readiness-fix-commit.log](readiness-fix-commit.log):

- Nixfmt, evaluated default-script Ruby syntax, exact source/rendered one-block-only comparisons, full-range diff check pass.
- **Direct real local UNIXSocket transcript on the exact rendered probe**, not a mocked socket implementation. Only existing OSCTLD_SOCKET constant is bound to the harness-owned temporary listener. Greeting is consumed before response; each request equals `{"cmd":"self_status","opts":{}}`; initialized=false, error envelope, initialized=true produce host wait results **[false, false, true]** / stdout **false,false,true** with no command failure. Server sees client EOF/close on all three polls. Exact rendered heredoc shell syntax also passes. Harness child processes/sockets collected; only harness-owned temporary directory removed, not VM state.
- Bounded remaining-fixture assumption accounting finds the unsupported CLI assumption exactly once in predecessor and absent in successor. Later `pool ls`/explicit `pool import tank` have existing CLI actions; CT `show` exposes already-exercised `init_pid`; `active=no` is skipped by existing automatic pool import (`active != 'yes'`), with initialized set only after import/setup. `p`/`q` are existing TUI controls; `wide`/`compact` are helper resize commands, not invented CLI/API calls. No additional unsupported callsite found; declaration/source support does **not** establish later runtime success. No generic hardening or additional replacements.
- Normal pre-commit Nixfmt/RuboCop/KernelEntryCorrectness and commit-message hooks all pass without bypass. Caused fix consolidated into the same one logical 19-file commit (+1671/-57); exact predecessor lease, fresh base and remote equality, refreshed comparison and task-reference checks pass. No migrations/history residue/design deviation/new protocol or dependency change. Unchanged application suite not rerun; inherit only its actual accepted 17477308 receipts.

### Accepted exact evaluated input/config/helper packet — prelaunch snapshot

Frozen source **`/nix/store/fjmagjpff8vgc2idr751wm5jbvp7lz8s-source`** tracked bytes/executable modes equal current HEAD. Same seven ignored spec-environment extras remain: `.gems/`, root/osctl Gemfile.lock, libosctl Makefile/native.o and two native.so paths. SourceInfo remains **dirty=true**, not pristine commit-only. `readiness-fix-source-identity-refreshed.log` uses the existing RepositorySource private-index refresh contract; the first unrefreshed-stat attempt is separately retained, not a content mismatch. Lock SHA256 remains `14c340137113c59143af6dd0e223699a32268a255b0a543185a5d299e7ed3c66`. `readiness-fix-source-info.json` binds full revision **42ab63a61b0f662272d943048674f88719d3af6d**, shortRev **42ab63a**, frozen path and dirty=true.

`readiness-fix-preflight.nix/json/stderr`, `readiness-fix-preflight-check.rb/log`, `readiness-fix-source-wrapper.json`, `readiness-fix-runner-interface-preflight.log` and `readiness-fix-guest-derivation.json/stderr` retain IFD-disabled evaluation, source identity and required interface/closure checks:

| Input/output | Exact identity |
| --- | --- |
| Unchanged executable runner | `/nix/store/3827ddd0z3z7nv10z8gabh4n8cq1r6vd-test-runner` |
| Actual runner evaluation package | `/nix/store/9ks2gmyy84by533x75arbx3sdmias89p-test-runner` |
| Source wrapper output | `/nix/store/582ppnszrp5j5dj5h7ziqfq2rvqa0kkr-test-runner-repository-source` |
| Source wrapper drv | `/nix/store/9k9m7gmfghmxm8p9iahvk0dgz0ms7bq7-test-runner-repository-source.drv` |
| Config output | `/nix/store/lkvfpngv0gx0ww2i1h5l0sfk45119riq-os-test-osctld-restart.json` |
| Config drv | `/nix/store/66dvdcr6mbj64n0z76r0w8bjy7sgbczw-os-test-osctld-restart.json.drv` |
| Guest output | `/nix/store/484gab9g40lvw7y0pqzyqs9jm1cnm4j1-vpsadminos-system-vpsadminos-26.11.git.42ab63a` |
| Guest drv | `/nix/store/38snaq0bmfv89q6h6i4phsaqwzh9kfky-vpsadminos-system-vpsadminos-26.11.git.42ab63a.drv` |
| Squashfs output | `/nix/store/p490yhii1p9z4q5rp4bjbz45l5z128vv-squashfs.img` |
| Squashfs drv | `/nix/store/myxqxr071a50fbjdh3ldhqzjywnbm5sv-squashfs.img.drv` |
| Unchanged helper | `/nix/store/a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb` |
| Unchanged kernel output | `/nix/store/yd8vr55i75d00qfjyaymy5niq9wjqf5x-linux-6.12.123` |
| Unchanged kernel drv | `/nix/store/6bbgx0fx1hkljwavq1k7m38pr8lnjszk-linux-6.12.123.drv` |

Rendered test script differs from the actual retained config's script only by the authorized probe; its SHA256 is **`fef1aa772c6a3558e8b2a7fd48353db8e536de2124a960968e20a939e1749001`**. Actual packaged runner `testJson` interface produces the same config drv. Helper SHA256 remains **`d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af`**; evaluated guest extraDependencies/direct input includes it. Every parent/machine resource, kernel/initrd/QEMU/virtiofs/shell/bound field matches retained actual config. Dry-run `readiness-fix-build-plan.log` lists **16 userspace/version/system/closure/config derivations**, no fetch or selected kernel compilation. These are evaluation/planning receipts only: changed config/guest/squashfs/wrapper are **NOT realized**, actual config bytes/hash/runtime helper gate/boot/PTY proof outstanding.

### Identity-only corrected batch/capture preparation — historical pre-registration snapshot

Lead-only proposed command, canonical cwd the registered worktree:

```sh
/bin/sh /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart-readiness-fixed.sh
```

Batch SHA256 **`fe9d92dbec80f1f6f17efbb262d0ff1ca3c6e59ffccbeef15dafaaf87be6ff20`**. `readiness-fix-batch-check.rb/log` verifies accepted predecessor batch SHA256, reversible identity/hash-only adaptation, `/bin/sh -n`, two embedded Ruby **Syntax OK**. All source/namespace/clean-head/override/cached kernel-out/host-resource/quiescence/dry-run/required realized helper/hash/config bounds/prelaunch recheck/sole parent guards are otherwise byte-identical. No runner/tool expansion, optional hardening, timeout or resource increase. Lead must accept/hash-register ONCE and retain every outcome; unexpected kernel build stops/escalates, never authorizes fallback/retry.

`vm-retain-readiness-terminal.template.rb` SHA256 **`1646858cb91609f5629fffe9d334ecb689c82d4cdae1c48a7817a2919e56ba7d`** is **NOT REGISTERABLE**. Only five identity literals differ from accepted capture 2ef4eafb…69fe: new wrapper/config outputs plus deliberately unassigned `PENDING_LEAD` attempt/state/service. It is syntax-checked only; every namespace/accounting/quiescence/lock/config/copy/allowlist byte is unchanged. After the accepted run yields exact lead-reported attempt/state/service, owner must map those three literals, recheck/hash, and obtain acceptance before lead alone registers capture **after authoritative terminal**. Never reuse the previous attempt identities or execute placeholders. Original failed artifacts/state/disks/roots remain retained. Source/index parked; next dependency is lead narrow acceptance of complete packet and sole changed-input registration, not a product redesign or premature readiness claim.

### Accepted successor registration and mapped terminal capture — historical preparation snapshot

Lead accepted the exact successor and narrow packet, inspected the sole-file delta/affected receipts and identity-only batch adaptation, and registered the exact batch once. Lead supplied operation **`9376ed27-5a73-4c94-8a3c-6e397b824c22`** and the runtime-local service ID below on **2026-12-30 at 14:40:35Z**. At that report wrapper realization was active; it did **not** establish realized-gate success or parent launch. No subsequent runtime/status polling or live guest inspection was performed by this owner.

Released mapping is now prepared separately as [vm-retain-readiness-terminal.rb](vm-retain-readiness-terminal.rb), leaving the accepted template unchanged:

| Literal | Lead-reported/mapped value |
| --- | --- |
| Attempt | `/home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart.WddR6kvx` |
| Short state | `/tmp/cttop.2CsQAklw` |
| Runtime-local service ID | `2810c517-fe1b-50c7-823d-c6262a36e106` |
| Full service unit | `workspace-session-2810c517-fe1b-50c7-823d-c6262a36e106.service` |

The full service literal uses the same runtime-local-ID-to-unit convention as the proven predecessor and is explicitly returned for lead acceptance. Expected wrapper/config remain `/nix/store/582ppnszrp5j5dj5h7ziqfq2rvqa0kkr-test-runner-repository-source` and `/nix/store/lkvfpngv0gx0ww2i1h5l0sfk45119riq-os-test-osctld-restart.json`.

[readiness-fix-capture-mapping-check.rb](readiness-fix-capture-mapping-check.rb), [readiness-fix-capture-mapping-check.log](readiness-fix-capture-mapping-check.log) and [readiness-fix-capture-mapping.json](readiness-fix-capture-mapping.json) prove: accepted template and proven prior hashes match; exactly **three** identity-literal lines differ from template and exactly **five** from proven prior; both mappings restore original bytes exactly; all namespace/accounting/quiescence/lock/config/copy/allowlist bytes are unchanged; no placeholder remains; Ruby **Syntax OK** only. The capture was never loaded/evaluated/executed.

Mapped capture SHA256: **`a68ddc34484f652f1bfe8a6431ca67e17c9258ec5889a80a568d5767dabbb1b8`**. Lead-only proposed command, canonical cwd the registered worktree:

```sh
/home/aither/.nix-profile/bin/ruby /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-retain-readiness-terminal.rb
```

This command requires **lead acceptance of exact mapping/hash and authoritative parent terminal before registration**. No capture registration/execution, parallel runner/watcher, retry, build, signal, service mutation, guest command or old-state cleanup performed here. Source/index remain parked. Owner retains current-package terminal receipts and any caused diagnosis/fixes; lead owns sole capture registration and integration readiness. Member task-service failure remains a member-context limitation; lead reports task service available, with no access takeover needed.

## Readiness-corrected run: socket-absence race — retained-only diagnosis

This section supersedes the earlier preparation-only/runtime-outstanding statements where actual receipts are now available. **No source/index change or correction has been made.** Tested/parked head remains **42ab63a61b0f662272d943048674f88719d3af6d**, base **f5686f310b1f58af0f0ca6e2d9377489cd35fd25**, one logical feature commit. History/migration inventory is unchanged; no design, public boundary, kernel/pin/helper/runner/resource change is proposed.

### Authoritative result and retained integrity

- Lead operation **9376ed27-5a73-4c94-8a3c-6e397b824c22**: terminal **failed exit 1 / 582082 ms at 2026-12-30T14:50:01Z**. This includes preparation/realization, not just test execution. [Retained driver](vm-osctld-restart.WddR6kvx/terminal-retained/attempt/driver.log):10,21 records parent launch **14:41:09Z** and whole-parent duration **528.78 seconds**. [Test runner](vm-osctld-restart.WddR6kvx/terminal-retained/state/test-runner.log):11,13,41 records JSON **25.46 seconds**, interactive **8.56 seconds**, default script **497.21 seconds**. **Seven of eight** examples passed; the sole failed example is interactive.
- Lead registered accepted capture **5c92d8c0-6a1e-4e31-b628-4ec67d15d679**, runtime-local **03da2599-5ca7-562b-88c1-e6c47f23216c**, once after authoritative terminal. Capture terminal **passed exit 0 / 7095 ms at 14:50:36Z**; retained-only diagnosis released at **14:52:22Z**.
- [readiness-terminal-retained-check-final.log](readiness-terminal-retained-check-final.log) independently verifies **all 31 SHA256SUMS entries**, all **28 copied manifest hashes/sizes**, **missing=[]**, **complete_copy=true**. Actual and expected config paths are exactly `/nix/store/lkvfpngv0gx0ww2i1h5l0sfk45119riq-os-test-osctld-restart.json`; all three retained config copies have SHA256 **aef3b0023227fdc67a1ab137cf6b1ebe0271cf9b90ca4ea8e76ae682d40134fe**. Tested source revision and rendered script SHA256 **fef1aa772c6a3558e8b2a7fd48353db8e536de2124a960968e20a939e1749001** match the accepted packet. The initial local integrity-check log is retained separately: it assumed the default-script JSON entry was a string rather than its actual `{labels,script,tags}` object; the final check reads `.script`. This was a checker shape error, not altered VM evidence.
- [Realized interface receipt](vm-osctld-restart.WddR6kvx/terminal-retained/attempt/realized-interface-preflight.log):1–3 confirms required actual guest/helper membership/read/hash and config gate; helper SHA256 **d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af**. [Before-VM receipt](vm-osctld-restart.WddR6kvx/terminal-retained/attempt/before-vm-host-preflight.log):2–5 records **14:41:05Z**, namespace **mnt:[4026531832]**. Manifest records a QEMU launch receipt in `state/machine-log.log`.
- [Retained accounting](vm-osctld-restart.WddR6kvx/terminal-retained/accounting.json):2–11 at **14:50:26Z**: all-visible-PID scope, unreadable-foreign **0**, blockers/mounts/sockets **[]**, namespace **mnt:[4026531832]**, exact state `/tmp/cttop.2CsQAklw` and service `workspace-session-2810c517-fe1b-50c7-823d-c6262a36e106.service`, exclusive copy lock. No global hidden-process claim. PTY raw/screen/pid/input are embedded diagnostics, **not standalone exports**; missing `.screen.tmp` does not prove it never existed. Failed state/disks/roots and earlier attempts remain preserved.

### Exact first failure; what the previous correction did and did not prove

First failure is [test-runner.log](vm-osctld-restart.WddR6kvx/terminal-retained/state/test-runner.log):23–38 and [machine-shell.log](vm-osctld-restart.WddR6kvx/terminal-retained/state/machine-shell.log):1090–1109: the inline Ruby readiness command exits **1** on **`Errno::ENOENT`**, `No such file or directory - connect(2) for /run/osctl/osctld.sock`. Its first `UNIXSocket.open` fails; **greeting, request, response and initialized predicate are not reached**. Frozen `tests/suite/osctld/restart.nix:600–616` corresponds to actual rendered lines **504–520**, with strict `machine.succeeds` at **505**, socket open **510**, and Boolean parse **519** (numbered excerpt in the final retained check).

The immediately preceding `sv -w 60 start osctld` returns exit **0**, `ok: run: osctld: (pid 3857) 0s`, at **14:47:32Z** (shell1081–1087). That is process-supervision success, not application socket readiness. The socket is still absent at **14:47:35Z** and exists at **14:47:36Z** (shell1157–1171). Retained daemon diagnostics explicitly log **Listening on control socket** at **14:47:35.537955Z** (`machine-failure-diagnostics.log:1650–1656`), several seconds after the failed poll. Source confirms bind occurs only after initial setup work, before pool imports (`osctld/lib/osctld/daemon.rb:120–155,202–214`), and initialized is set later, after pool/setup work (`:157–180`). No observed failure requires a product change.

The prior correction **removed the unsupported CLI and reached the intended Ruby/socket path**, with successful stdlib loading. It did **not** complete the RPC or readiness fence in this VM. Earlier daemon `self_status` entries at diagnostics1627–1647 precede the failed fixture poll and belong to the already-running interactive recovery traffic; they are not evidence that the fixture probe exchanged an RPC. Its previous local listener-first transcript establishes protocol handling only and omitted socket-absent startup. `machine.succeeds` raises `OsVm::CommandFailed` for nonzero status (actual packaged `osvm/lib/osvm/shell.rb:200–205`), while `wait_for_block` only retries false returns / RSpec expectation failures (actual packaged `test-runner/test_evaluator.rb:284–315`). Therefore the named **60-second** wait aborts on its first non-ready connection instead of polling. **Classification: fixture polling/readiness race; no product defect demonstrated.**

### Reached, passed and unrun phases

All shell references below are within the current retained attempt; guest log timestamps are +0100, with times above converted to UTC.

| Phase | Current retained evidence / boundary |
| --- | --- |
| CT setup and initial run identity | `machine-shell.log:955–961` records CT `testct-7179-top`, running, **init PID 3388**. Initial confirmed row/all three loads pass at1018–1024. Top **PID 3800** captured at1027–1033. |
| Graceful stop and retained offline row | Stop succeeds1036–1042; marked `?testct-7179..`, retry status and all three loads present1054–1060. The corrected confirmed/unconfirmed-label predicate passes. |
| Pause input / no-import startup setup | Only **input1:p submission** is proved1063–1069, not pause behavior. `active=no` succeeds1072–1076; daemon process start succeeds1081–1087. |
| Corrected readiness probe | Entered at1090, **fails first connect**1095–1109; no greeting/RPC/initialized result. No second poll occurs. |
| Initialized/no-pools and pending retention | **Unrun**: `pool ls == []`, paused pending row/all loads, retained init-PID liveness, eleven-second (>rate) hold, unpause and still-pending retained row (`restart.nix:617–624`). |
| Delayed import / resize / abrupt interactive recovery | **Unrun**: main-body `active=yes`, explicit import, reconfirmation, wide/compact resize, runit-once/SIGKILL, retry/recovery (`:626–640`). |
| Final continuity and disconnected quit | **Unrun**: same init PID, same live top PID, final daemon stop and explicit disconnected quit (`:641–647`). |
| Ensure/after-context handling only | **input2:q**1112–1117 and terminal helper exit0 (`machine-shell1.log:173–178`) are failure cleanup, not final disconnected-quit proof. Restore `active=yes`1121–1125; start1130–1136; cleanup import1139–1145 fails on the same absent socket; existing ready helper then sees socket appear and pool active1157–1181. Diagnostics1657–1684 show automatic import only after that restore. This does **not** prove initialized/no-pools or intended delayed import. |
| Other examples | All seven pass (`test-runner.log:4–19`), including JSON stream exit/new epoch25.46s. They do not substitute for skipped interactive phases. |

### Remaining shared fixture assumptions and minimal proposal — NOT IMPLEMENTED

1. **Process up, socket present, initialized, and owning pool imported are different fences.** The current failure is the unhandled gap from process-up to socket-connectable. Existing same-fixture `wait_osctld_ready` explicitly waits for service, socket and imported `tank` (`restart.nix:109–113`); it must **not** replace the new no-pools fence because that would wait for the intentionally absent pool. Socket existence alone must not replace `initialized == true` either: daemon accepts commands before import/setup finishes.
2. **The wait block must turn transient command failure into false.** The same fixture already uses `machine.execute` plus nonzero-status handling for screen polling (`:442–453`) and JSON-window polling (`:384–392`). The current protocol harness starts its listener before polling, so it never tested ENOENT/refused startup. Non-ready/error-envelope behavior remains locally checked but is not a VM initialized/no-pools result.
3. **Later assumptions remain source-supported, not runtime-proved.** Prior bounded accounting still identifies real `pool ls`/import/CT-show actions, `active=no` skipping automatic import, and helper/TUI `p`, `q`, `wide`, `compact` controls. This attempt does not reach empty pools, pause/unpause retention, resize or later restart assertions. Cleanup's restored-property autoimport cannot validate them. No additional CLI/API substitution or speculative fixture hardening is justified by this failure.

**Minimal proposed source change, only within the same named 60-second readiness wait:** use `status, output = machine.execute(<<~SH)` instead of strict `machine.succeeds`, and finish with **`status == 0 && JSON.parse(output) == true`**. Keep the guest RPC payload and every other source byte/assertion/resource/bound unchanged. Nonzero connection/startup failure then returns false and is retried by the existing wait; short-circuiting avoids parsing an exception trace. Only successful explicit initialized=true can pass. Persistent nonzero/false still fails at the existing wait deadline; no successful-readiness claim is weakened.

**Proposed affected checks after lead acceptance:** extend the exact-rendered local harness to poll a genuinely absent socket first and an existing-but-unlistened socket (ENOENT/ECONNREFUSED), checking nonzero status becomes false without JSON parsing; then use real greeting/request/close transcripts for initialized=false, error envelope and initialized=true. Preserve exact wait name/60, only-block source/rendered comparisons and original-byte restoration, Ruby/shell syntax, Nixfmt and normal commit hooks. No unchanged full application suite rerun is proposed. If released, consolidate the caused two-line fix into the logical owner with hooks, exact predecessor lease **42ab63a61**, then refresh exact source/config/script identities and identity-only packet for **lead acceptance before any new registration**. No automatic retry is authorized.

**Current disposition:** diagnosis/proposal only, source/index parked, no correction/commit/publication, live guest, runtime/process status query, build, watcher/runner, retry or cleanup performed by this owner. Next dependency is **lead acceptance/classification and narrow correction release**; owner retains the same package and any later caused fixes/terminal evidence.

## Socket-startup polling correction — frozen development packet (1007a7dfd)

### Release, exact delta and affected checks

Lead accepted the retained first-failure diagnosis and integrity on **2026-12-30**, then released ONLY `status, output = machine.execute` and `status == 0 && JSON.parse(output) == true` within the existing named **60-second** wait. No other source/assertion/RPC predicate/bound changes. Source/index are now parked; only this existing packet/evidence was completed after lead's 15:18:26Z message.

- Source: [socket-poll-fix.delta.patch](socket-poll-fix.delta.patch), **one file, +2/-2** from exact predecessor **42ab63a61b0f662272d943048674f88719d3af6d**. Full rendered delta: [socket-poll-fix-rendered.delta.patch](socket-poll-fix-rendered.delta.patch). Every byte outside these two lines is unchanged in both source and Nix-rendered script. Greeting, exact self_status request, successful-hash-response/initialized==true predicate and block-owned close remain intact.
- Executable local harness: [socket-poll-fix-check.rb](socket-poll-fix-check.rb), full transcript [socket-poll-fix-quick-check.log](socket-poll-fix-quick-check.log). It runs the **actual packaged wait helper** and exact rendered probe, with only the unrelated kernel-health hook a local no-op. No evaluator/runner/VM/guest object is instantiated.
- Five actual local polls: absent socket **ENOENT/status1**, existing-but-unlistened socket **ECONNREFUSED/status1**, initialized=false **status0/false**, error envelope **status0/false**, initialized=true **status0/true**. Wait results **[false,false,false,false,true]**. Non-JSON error output short-circuits before JSON parsing; the first four polls retry, only initialized=true succeeds. All three live listener exchanges consume a greeting, send exactly `{"cmd":"self_status","opts":{}}`, receive the intended envelope and close with server-observed EOF. Worker/child processes collected; only harness-owned temporary socket files removed, never prior VM state.
- Full rendered Ruby syntax, exact heredoc shell syntax, Nix parse, Nixfmt and full-range whitespace check pass. [socket-poll-fix-format-check.log](socket-poll-fix-format-check.log), [socket-poll-fix-revision-evidence.log](socket-poll-fix-revision-evidence.log). Normal hook-enabled commit transcript: [socket-poll-fix-commit-retry.log](socket-poll-fix-commit-retry.log): pre-commit Nixfmt/RuboCop/KernelEntryCorrectness and all commit-msg hooks pass. The initial attempt passed pre-commit then refused missing committer identity; [socket-poll-fix-commit.log](socket-poll-fix-commit.log) remains retained. Reusing established `GIT_CONFIG_GLOBAL=/home/aither/.gitconfig` corrected the environment; no identity/config mutation or hook bypass. Development-shell setup ran; no new source-wrapper/config/guest/squashfs or kernel realization.
- Same **one logical feature commit / 19 files (+1671/-57)**; no fixup/WIP/residual revision. This correction adds no migration/schema/persisted-data/protocol/pin/kernel/runner/product/helper change. Full history/inventory above and current full-range evidence remain explicit. No unchanged full suite/reviewer rerun; earlier accepted application receipts are inherited only for their actual heads, not relabeled as fresh1007 results. No design deviation.

### Actual packaged wait helper — path, source and retry behavior

Actual file **`/nix/store/9ks2gmyy84by533x75arbx3sdmias89p-test-runner/lib/test-runner/test_evaluator.rb:292–316`**, full-file SHA256 **`3f143ab63a6abfe37914fb4ce78d2ee58d392d6d9deb73c4a7e52fe35ff3b2dd`**. [socket-poll-fix-wait-for-block.txt](socket-poll-fix-wait-for-block.txt) includes one-based lines284–316 and comments. The local harness executes exactly this extracted method; it retries false returns/RSpec expectation failures, not OsVm::CommandFailed. This is the packaged location, not either absent guessed runner-relative path.

```ruby
    def wait_for_block(name:, timeout: @default_timeout)
      t1 = Time.now
      cur_timeout = timeout

      loop do
        raise_if_kernel_failed!

        ret =
          begin
            yield
          rescue RSpec::Expectations::ExpectationNotMetError
            false
          end
        raise_if_kernel_failed!
        return ret if ret

        cur_timeout = timeout - (Time.now - t1)

        if cur_timeout <= 0
          raise OsVm::TimeoutError, "Timeout occurred while waiting for #{name}"
        end

        sleep(1)
      end
    end
```

### Exact frozen source, actual runner interface and evaluated outputs

Tracked bytes/executable modes equal **1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6** under the existing refreshed-private-index snapshot contract; no shared-index mutation. Same seven ignored extras (`.gems/`, root/osctl Gemfile.lock, libosctl Makefile/native.o and two native.so paths) mean **dirty=true**, not pristine commit-only. Unchanged flake.lock SHA256 **14c340137113c59143af6dd0e223699a32268a255b0a543185a5d299e7ed3c66**. [socket-poll-fix-source-identity-refreshed.log](socket-poll-fix-source-identity-refreshed.log), [socket-poll-fix-source-info.json](socket-poll-fix-source-info.json).

| Input/output | Exact frozen identity |
| --- | --- |
| Frozen source | `/nix/store/h2bccmxyhx72dz080inv50l5alkg6jk3-source` |
| Full revision / sourceInfo | `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6; shortRev=1007a7d; dirty=true` |
| Unchanged executable runner | `/nix/store/3827ddd0z3z7nv10z8gabh4n8cq1r6vd-test-runner` |
| Actual packaged runner | `/nix/store/9ks2gmyy84by533x75arbx3sdmias89p-test-runner` |
| Source wrapper output | `/nix/store/1pc3qivkwgjznbib99gyi73p76sysn79-test-runner-repository-source` |
| Source wrapper drv | `/nix/store/xa5wy9d370glyxahnjr2g93vls59sax8-test-runner-repository-source.drv` |
| Config output | `/nix/store/r3dryl8fpway65vf03qh5b7b4mqnmdx6-os-test-osctld-restart.json` |
| Config drv | `/nix/store/7bibfpc1h3jisxyg4cp911w9nx7qxy6r-os-test-osctld-restart.json.drv` |
| Guest output | `/nix/store/xy6zbvcfw2v7095rl04zdbwn6qa2x34q-vpsadminos-system-vpsadminos-26.11.git.1007a7d` |
| Guest drv | `/nix/store/vm2s7bd9fw763j91nk9370kpaiv7aczx-vpsadminos-system-vpsadminos-26.11.git.1007a7d.drv` |
| Squashfs output | `/nix/store/cpmd2cl36ghq7xnb3cssn9rjk4c0v75z-squashfs.img` |
| Squashfs drv | `/nix/store/iyw9h7bya185kh8wy697ilx789q257j4-squashfs.img.drv` |
| Unchanged helper | `/nix/store/a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb` |
| Unchanged selected kernel output | `/nix/store/yd8vr55i75d00qfjyaymy5niq9wjqf5x-linux-6.12.123` |
| Unchanged selected kernel drv | `/nix/store/6bbgx0fx1hkljwavq1k7m38pr8lnjszk-linux-6.12.123.drv` |

`socket-poll-fix-preflight.nix/json/json.stderr`, `socket-poll-fix-source-wrapper.nix/json/json.stderr`, [socket-poll-fix-preparation.log](socket-poll-fix-preparation.log), [socket-poll-fix-preflight-check.log](socket-poll-fix-preflight-check.log), [socket-poll-fix-runner-interface-preflight.log](socket-poll-fix-runner-interface-preflight.log) and `socket-poll-fix-guest-derivation.json/stderr` retain IFD-disabled evaluation, frozen identity, actual packaged runner `testJson` equality and evaluated helper closure inputs. Wrapper evaluation uses the **actual packaged3827 runner's vxpk… nixpkgs path** and x86_64-linux, not an assumed ambient runner input.

Rendered script SHA256 **`2ea7346602899e7d863eb6233c65fe027a580da454c579ecef55f5976f8d761c`**; file [socket-poll-fix-test-script.rb](socket-poll-fix-test-script.rb). Helper SHA256 remains **`d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af`**; evaluated guest extraDependencies/direct derivation input includes it. Every parent/machine resource, kernel/initrd/QEMU/virtiofs/shell/bound field matches the actual retained42ab config. [socket-poll-fix-build-plan.log](socket-poll-fix-build-plan.log): **16 userspace/version/system/closure/squashfs/config derivations**, no fetch or selected-kernel build. Cached unchanged runner/kernel out+drv validity passed. These are **evaluation/planning receipts only**: new wrapper/config/guest/squashfs NOT realized; actual new config bytes/hash, runtime helper requisites/read/hash gate, boot and PTY proof remain outstanding.

### Full identity-only launcher/capture diffs, hashes and bounds

Prepared launcher: [vm-osctld-restart-socket-poll-fixed.sh](vm-osctld-restart-socket-poll-fixed.sh), SHA256 **`db3b6de6925aae17e51030286b57c4a7a0f105daf5de2480c2658bfac40a2917`**. Full unified delta [socket-poll-fix-launcher.delta.patch](socket-poll-fix-launcher.delta.patch), structured [socket-poll-fix-identity-map.json](socket-poll-fix-identity-map.json), reversible comparator [socket-poll-fix-batch-check.rb](socket-poll-fix-batch-check.rb) / [socket-poll-fix-batch-check.log](socket-poll-fix-batch-check.log). Predecessor launcher hash **fe9d92dbec80f1f6f17efbb262d0ff1ca3c6e59ffccbeef15dafaaf87be6ff20** verified. Only full HEAD/source/sourceInfo/wrapper/config/guest/squashfs and rendered-script-hash constants differ; reversing that mapping restores the entire predecessor byte-for-byte. `/bin/sh -n`, both embedded Ruby syntax checks and the sole parent-command count pass. No launcher execution.

Unchanged guards/bounds: canonical registered cwd; exact clean HEAD/current snapshot/no inherited source/config overrides; host namespace `mnt:[4026531832]`; cached runner/selected-kernel **out-only** gate and roots; short private empty canonical /tmp state; fresh visible-host quiescence/capacity/KVM gates; unchanged **4 CPU, 8192MiB guest/reservation/shm, 10G disk, 3 test shells + client/restart channels, attempts1/scriptJobs1/schedulingCost10**; config dry-run refuses selected-kernel compilation; exact config/guest/squashfs identities and required realized guest helper membership/read/SHA256 gate before boot; source and host preflight repeated before sole whole-parent command. That command retains **`--jobs 1`, `--no-destructive`, `--timeout 900`, `--stop-on-failure`, `--verbose osctld/restart`**, no alternate test/runner/tool/resource/timeout changes, no retry/cleanup trap. Host gates have **not** been run afresh by this owner; retained guards are future prerequisites, not current-host proof.

**For lead acceptance only, not a launch authorization:**

```sh
/bin/sh /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart-socket-poll-fixed.sh
```

Capture **TEMPLATE / NOT REGISTERABLE**: [vm-retain-socket-poll-terminal.template.rb](vm-retain-socket-poll-terminal.template.rb), SHA256 **`e697b411e0b01e9ed670f481878ee1b9fe4afc9a665eea547de39f731de5d84a`**. Full [socket-poll-fix-capture-template.delta.patch](socket-poll-fix-capture-template.delta.patch) changes exactly five identity literals from accepted/proven predecessor **a68ddc34484f652f1bfe8a6431ca67e17c9258ec5889a80a568d5767dabbb1b8**: wrapper/config plus **unassigned PENDING_LEAD attempt/state/service**. Complete namespace/accounting/quiescence/lock/config/copy/allowlist bytes otherwise identical; Ruby syntax only. Lead must later supply exact identities; owner maps/rechecks/hashes and returns for acceptance before lead alone registers capture **after authoritative parent terminal**. Never reuse WddR6kvx identities or execute placeholders. Prior attempts/state/disks/roots/receipts retained unchanged.

### Publication, advanced staging and acceptance dependency

Full head **1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6** is clean and published by exact **42ab63a61b0f662272d943048674f88719d3af6d** lease, with fresh remote feature equality. Exact comparison **f5686f310b1f58af0f0ca6e2d9377489cd35fd25..1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6** captured normally once; lead acknowledged success and slot release. [socket-poll-fix-publication-frozen-base.log](socket-poll-fix-publication-frozen-base.log), [socket-poll-fix-comparison-capture.log](socket-poll-fix-comparison-capture.log). Source/index remain parked.

Fresh staging observations at **15:12:06Z / 15:16:01Z on December 30, 2026** show **18f5906b53e9fd0db0b08e2e8daf6140ff592972** (packaged gem dependencies), not assigned frozenf568. Initial publication guard stopped before push; lead explicitly authorized the frozen development snapshot, no rebase/gem/pin changes. At **15:17:59Z**, lead accepted architect0's bounded changed-gem assessment and deferred staging refresh until **current-target readiness**; upstream overlay RSpec gems were assessed not to feed the exercised dedicated .#test-runner. This is a reported bounded acceptance, **not input equivalence or refreshed tests/review**. Before readiness: fresh full upstream/patch/history/migrations, applicable final-head quick checks, independent-review policy and refreshed inputs/evidence assessment remain required.

**Next dependency:** lead narrow acceptance of this exact complete two-line/affected-check/frozen-input/identity-only packet and a separate registration/launch decision. No new realization/VM/guest/runtime query/runner/watcher/retry/cleanup, full-suite/reviewer rerun or current-target-readiness claim by this owner. The prior42ab VM phase gaps remain unchanged: initialized/no-pools, pending/paused/>rate retention, delayed import/reconfirmation, resize, abrupt interactive recovery, final same-PIDs and disconnected quit are not established by this local fixture check. Owner retains this same package through any later accepted terminal diagnosis/follow-up, not a next-package queue.

**Packet integrity:** [socket-poll-fix-packet-files.sha256](socket-poll-fix-packet-files.sha256) binds the completed evidence/launcher/template files; [socket-poll-fix-packet-validation.log](socket-poll-fix-packet-validation.log) checks document links, exact hashes/deltas, frozen identities and retained-gap wording without executing a batch or guest.
