# Final Check termination and equivalent local verification

Implementer0, 2026-11-30. Diagnosis/evidence package after accepted D1.
**Current status:** lead accepted [complete package verification under the
20-minute budget variant](#accepted-terminal-package-verification), combined with
the 12 retained nonpackage successes. Original default/remote CI outcomes remain
unchanged. D2 activation is lead-owned.
The initial diagnosis/recipe below remains historical. All application,
configuration and workspace pin sources are unchanged. D1 artifacts and recovery
remain accepted. Lead owns registration of the single proposed batch and any
later verification acceptance, machine claim or activation.

## Failure disposition

Exact final DW Check run `46453223532`, attempt 1, push head
`6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c`, concluded `failure`.
Existing evidence: [downloaded failed-step logs](verification/ci-46453223532-attempt1-failed.log),
unchanged `.github/workflows/check.yml`, and read-only GitHub job/check annotations.
No log download, CI rerun, check or build was repeated for diagnosis.

| Job | Terminal evidence |
| --- | --- |
| Essential application contracts `141969077418` | GitHub Actions runner `1000002980`, label `ubuntu-latest`; build step started `15:42:36Z`, exit 143 at `16:50:03.5668528Z` (log line 10655), job finished `16:50:06Z`. Last compiler progress is `codex-exec v0.172.0` at `16:48:36Z`. |
| Session creation smoke `141969078072` | GitHub Actions runner `1000002981`, label `ubuntu-latest`; build step started `15:41:38Z`, exit 143 at `16:35:44.3395344Z` (log line 22171), job finished `16:35:47Z`. Last compiler progress is `codex-exec v0.172.0` at `16:34:45Z`. |

Both check annotations repeat only “Process completed with exit code 143.”
That status conventionally represents SIGTERM termination; the sender and reason
are **unknown**. The jobs are recorded as `failure`, not `cancelled` or
`timed_out`; the workflow specifies no timeout override. There is no evidence
establishing OOM or a timeout. Lead confirms no additional runner-level sender
evidence is available and accepted this bounded gap; sender investigation stops
here. Earlier Cargo metadata messages explicitly say “skipping” (lines 4295 and
18689); compilation continued afterward. They are not the terminal cause.
No feature assertion failure was established by these termination records.

## Proven and unproven scope

The fast job successfully prepared `.#pi-sdk-source` (`15:41:38Z`–`15:41:52Z`)
and evaluated `nix flake check --no-build --print-build-logs`
(`15:41:52Z`–`15:42:36Z`) at this exact source/lock graph. Reuse those successful
stages. Creation's VM acceleration setup also succeeded. Some independent checks
logged successes, but neither the essential aggregate nor the creation VM test
completed successfully. The final required gate remains unproven.

The proposed batch is the unchanged workflow's 12 essential check attributes
plus its `session-creation` smoke attribute in one `nix build`. Nix reuses realised
outputs and common dependencies; no test selection, skip flag, timeout, fixture
assertion or expression is changed. The package's own existing verification
contract remains intact. Manual-only extended Ruby/archive/host workflows are
outside this push gate and are not added. This is not a new profile/default
package build or a CI change.

## Exact identities and local cache

The source checkout is clean at the full DW head above. Lock SHA256 is
`442dc0bf62d0cf38434381db614fd0ca63fe61c8ab5b5113339b23ae2c8c5125`.
The checked package's derivation uses exact source
`/nix/store/qx6i725nf13siprb7yxcjrj9x3pc4n34-source`.
Read-only identity queries instantiated existing expressions and substituted
immutable input sources; they ran no check or package builder.

| Direct input | Locked revision |
| --- | --- |
| nixpkgs | `a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4` |
| llm-agents | `91ff550fe42d4dd51dcf8b6bad87a0134fe7f314` |
| Pi | `a22b888a58fe55b668cc45b80749ec88d4eb4ddc` |
| CW | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` |

Full direct locked identities/hashes, required derivation/output paths and
pre-batch cache observations are retained in
[ci-final-required-identities.json](verification/ci-final-required-identities.json).
All 13 local derivation paths **exactly match paths in the supplied failed CI
build plan**. Each recorded output was cross-checked against its instantiated
derivation, not inferred from its name.

Crucially, the unchanged native dependency that remote runners were compiling is
`/nix/store/29n447kr59k2mdkw4vfnjynl7jd5fb7b-codex-0.172.0.drv`.
Its exact local output
`/nix/store/bmr5zhbl1ib4x9iyax7fcm6ar3zq4vi8-codex-0.172.0` is already valid
(`nix-store --check-validity`, no build). It is also the underlying native input
of the accepted `sjaz...` assembled runtime. The source pins remain Codex
`3d86e43b075adeba2193ec5c22ac92f55afd82e6`, source hash
`sha256-MDLBCNRb/1DNPZWegnF2yFDQU4IdSsgQcYOh0JV3EN8=` and cargo vendor hash
`sha256-baArx7G/DmmT+1k4ykHoBnVU73ta0F+Hai4hWBkHV/Q=`. Reusing that output
avoids repeating the remote cold native compilation on the identical graph.

| Required check | Exact derivation | Local output before batch |
| --- | --- | --- |
| `package` | `/nix/store/y8n2qq79dckkcwr8kq6w89rafmgynpcp-dev-workspace-0.2.0.drv` | Not realised |
| `ruby-essential-verification` | `/nix/store/d4jlch5jpahyxlbdd99zh0g6jg2068mx-dev-workspace-ruby-essential-verification.drv` | Not realised |
| `package-check-separation` | `/nix/store/nd28fzawidxvkq09nfa6c9lb3h0yhhgn-dev-workspace-package-check-separation.drv` | Not realised |
| `codex-package` | `/nix/store/xgyf7zdpjdd2dvvnldaqsabgppc09x5y-dev-workspace-codex-package.drv` | Already realised |
| `pi-worker` | `/nix/store/yr6ryjpc5d3zb1c7b3hiqplwimg1zmqw-dev-workspace-pi-worker-contract.drv` | Not realised |
| `pi-runtime-host-unit` | `/nix/store/d2mml346jbpi5ckhjbcv3pjr310h28gf-dev-workspace-pi-runtime-host-unit.drv` | Not realised |
| `pi-runtime-host-environment` | `/nix/store/kfj67b2pdk08zll9d98wgk3ray9dqbm4-dev-workspace-pi-runtime-host-environment.drv` | Not realised |
| `ruby-source-filter` | `/nix/store/6fm5gvpc08b7c7hgavm1a49djd03f5w4-dev-workspace-ruby-source-filter.drv` | Already realised |
| `host-module` | `/nix/store/5mqg18lbkzhkivw7a8p2zzplx4q9gpxd-dev-workspace-host-module-check.drv` | Already realised |
| `host-auth-benchmark` | `/nix/store/6s4q7pprwd9ijj0c4jqlmwza3hflasqa-dev-workspace-host-auth-benchmark.drv` | Already realised |
| `host-package-contract` | `/nix/store/byjkdzcfxp4d6qv35dpfym746wdc2vsh-dev-workspace-host-package-contract.drv` | Not realised |
| `generic-source` | `/nix/store/1x5y794mjhv8mp9j3s3nf345izpj2s53-dev-workspace-generic-source.drv` | Not realised |
| `session-creation` | `/nix/store/dvzafxasqgfipxxz03j85crk11c0lmrn-vm-test-run-dev-workspace-session-creation.drv` | Not realised |

The four already realised check outputs do not prove the remaining nine.
The batch requests all 13 targets so Nix can reuse only exact successful outputs.
It does not substitute D1's differently composed profile checks for this gate.

Local prerequisites observed: `x86_64-linux`, Nix sandbox enabled, system features
`benchmark`, `big-parallel`, `kvm`, `nixos-test`; `/dev/kvm` is a character device
readable/writable by this execution user. The normal Nix daemon/substituters and
existing test expressions provide dependencies and disposable VM state.
No live session or system/profile selection is used as test data.

## Single executable recipe for lead registration

Command (not run):

```sh
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-required.sh
```

Cwd:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
The [thin script](verification/ci-final-required.sh) checks the exact head,
clean source and frozen inputs, requires the warm native output and KVM access,
then runs this existing command once:

```sh
nix build --no-link --print-build-logs --json \
  .#checks.x86_64-linux.package \
  .#checks.x86_64-linux.ruby-essential-verification \
  .#checks.x86_64-linux.package-check-separation \
  .#checks.x86_64-linux.codex-package \
  .#checks.x86_64-linux.pi-worker \
  .#checks.x86_64-linux.pi-runtime-host-unit \
  .#checks.x86_64-linux.pi-runtime-host-environment \
  .#checks.x86_64-linux.ruby-source-filter \
  .#checks.x86_64-linux.host-module \
  .#checks.x86_64-linux.host-auth-benchmark \
  .#checks.x86_64-linux.host-package-contract \
  .#checks.x86_64-linux.generic-source \
  .#checks.x86_64-linux.session-creation
```

The script retains stderr/full script output through a joined `tee` pipeline in
`verification/ci-final-required.log`; `pipefail` preserves failure. Nix JSON stdout
is saved separately as `verification/ci-final-required-outputs.json`. The script
rechecks source/hash identity on success. No callback, new test harness, claim,
activation or background service is added.

Frozen manifest [ci-final-required-inputs.sha256](verification/ci-final-required-inputs.sha256)
binds source `flake.nix`, `flake.lock`, workflow, exact identity receipt and script.
Its SHA256 is
`ca4d1b17698e535608109d29b4c7e839a2c0cb60b8fecc5444acf303a12d4eee`.

Planning estimate: **15–30 minutes** with the exact native output already warm;
this is an estimate, not a measured duration for this final local batch. Other
dependencies may need ordinary substitution/building, and the creation VM must
actually finish. Lead registers one fresh verification utility under the monitor
skill. Escalate if still in dependency preparation at 15 minutes or if it exceeds
30 minutes; neither threshold authorizes killing or repeating the run.
Source/head/hash mismatch, missing warm native output or inaccessible KVM fails
preflight before the check command. A required check failure is terminal failure,
not permission to retry. Unexpected local kernel/native recompilation or uncertain
remaining effects are escalated with exact identities under the existing
verification policy; no blind costly retry.

Acceptance requires exit 0, all 13 returned derivation/output identities matching
the frozen receipt and unchanged source/input identity, plus reconciliation of
all operation effects. Until that successful receipt exists, the final gate stays
unproven. Lead may then accept these equivalent required checks with the recorded
remote termination gap; no remote CI success is fabricated.

No repository/pin/history/migration change, new build, test, CI mutation, machine
claim or activation was performed by this diagnosis package. All D1 artifact and
recovery references remain in [rollout.md](rollout.md). Stable session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-worker-monitor-visibility/


## Completed local batch: aggregate package timeout and retained successes

Operation `56ca7b75-cf28-439a-886b-8aa33138023c`, command session `37797`,
completed exit 1 with all effects joined, per lead. Nix emitted no aggregate
output JSON because one requested build failed. The completed
[log](verification/ci-final-required.log) and new
[partial-success/timing receipt](verification/ci-final-partial-successes.json)
preserve individual results; original frozen identity/input files are unchanged.

**Diagnosis accepted by lead:** the web package exhausted Go's whole-package
600-second budget. `nix/workspace-portal.nix` still invokes
`go test -json ./...`, without a timeout override. The check command,
`turnretry/migration.go` and `web/turn_retry_idle_test.go` are unchanged from
base `857b16b7`; only the generated vendor hash differs in the package file.

- Web started `17:06:08.019477885Z`; panic was recorded at `17:16:08.089...Z`;
  package output reported 600.083 seconds (terminal JSON elapsed 600.084).
- 800 top-level tests completed: 779 passed, 21 declared skips, summed elapsed
  599.55 seconds. No parallel pause/continue events or prior web assertion
  failures appeared. The final seconds continued normal test progress.
- The migration parent began at `17:16:07.770151560Z`; its `empty` subtest
  passed in 0.27 seconds and `legacy` began at `17:16:08.040999202Z`.
  It was about 48 ms old at the alarm. The fsync stack is normal
  `PRAGMA synchronous=FULL` schema creation in fixture initialization,
  before the legacy-specific body, not evidence of a long migration hang.
- Existing slow cases include 120-recipient settlement scale (44.62 seconds)
  and the explicit 29–32-second naming-queue timeout contract (30.01 seconds).
  Creation smoke ran concurrently for 525.12 seconds, completing both Codex/Pi
  backends near `17:14:38.62Z`; other Go packages also overlapped
  (workspacecodex 330.485 seconds; command package 409.991 seconds).
  Contention is plausible, not proven. No M3-specific regression is implicated;
  no M3 audit or baseline run was added.

### Exact successful-output inventory and later availability

At `2026-11-30T17:18:31.291Z`, the post-terminal store-validity query observed
all 12 nonpackage outputs valid: four preexisting and eight newly realised.
At `17:22:35.318Z`, five disposable outputs were no longer valid paths, leaving
seven available. Timestamps come from implementer0's own recorded tool outputs.
The earlier successful observation and complete execution log remain evidence;
absence later neither fabricates failure nor warrants rerunning those checks.
Store retirement was not investigated. Warm native `bmr5zh...` and D1's retained
profile `xh9kk...` / system `ggmn...` were still present on the bounded follow-up
read; no retention, root or recovery action was taken for them.

| Target | Accepted evidence | Available at later observation | Exact output |
| --- | --- | --- | --- |
| `package` | failed whole-package timeout; no output | No | `/nix/store/73g361iil4jvzyqrxzizqqwbyx8rpm0v-dev-workspace-0.2.0` |
| `ruby-essential-verification` | newly realised successful output | No | `/nix/store/3lv4gl4bnhl30sx46fb0pxqsxjld1ppr-dev-workspace-ruby-essential-verification` |
| `package-check-separation` | newly realised successful output | Yes | `/nix/store/4j4w3f55rkbxwz88294v8k4jb6m2wjhc-dev-workspace-package-check-separation` |
| `codex-package` | reused successful output | Yes | `/nix/store/qcdnz38sckz4jfg4d9llmjbscwj1y4qf-dev-workspace-codex-package` |
| `pi-worker` | newly realised successful output | Yes | `/nix/store/rlq3m0sqnkzcdkjb0jdy6c75vxsy983s-dev-workspace-pi-worker-contract` |
| `pi-runtime-host-unit` | newly realised successful output | No | `/nix/store/xj4shm70p49fbzlpqfcxnmi3rjjlf28m-dev-workspace-pi-runtime-host-unit` |
| `pi-runtime-host-environment` | newly realised successful output | No | `/nix/store/gac44hzm08k4ssbp92ydnw8ycgzr7p97-dev-workspace-pi-runtime-host-environment` |
| `ruby-source-filter` | reused successful output | Yes | `/nix/store/bczcga7yl3ckrzkp7f04q9yzkjhxqzs2-dev-workspace-ruby-source-filter` |
| `host-module` | reused successful output | Yes | `/nix/store/s0cqfdy1r0ppvp0gbn8zkmkqgs4vg1ci-dev-workspace-host-module-check` |
| `host-auth-benchmark` | reused successful output | Yes | `/nix/store/klfnn652hyscn6ffpbgxfzgax57k37n0-dev-workspace-host-auth-benchmark` |
| `host-package-contract` | newly realised successful output | No | `/nix/store/ivw8g1gdbwcccr6j623q4ykzjfcalg30-dev-workspace-host-package-contract` |
| `generic-source` | newly realised successful output | Yes | `/nix/store/glg5sir84wll6sfdx15fi721358km2iz-dev-workspace-generic-source` |
| `session-creation` | newly realised successful output | No | `/nix/store/xihwczn0f78fj23rrn9afn4j7mnpw0ic-vm-test-run-dev-workspace-session-creation` |

Full exact derivation mappings, before/after observations and compact timing
facts are in the linked JSON. Only `package` remains unproven, including remaining
Go cases and post-Go browser/JS commands; partial Go progress is not package success.

### Frozen package-only follow-up (prepared, not run)

Lead accepted one affected retry with unchanged source, derivation, default
timeout and assertions. It requests only `.#checks.x86_64-linux.package`;
no other required target/VM is repeated. Exact command:

```sh
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-package-only.sh
```

Cwd remains the DW worktree above. Its sole check command is:

```sh
nix build --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/result-ci-final-package --print-build-logs --json .#checks.x86_64-linux.package
```

The ignored out-link is explicitly lead-authorized to retain the new acceptance
output. It changes root retention only. Expected identities remain:

- Source `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` and the original lock graph.
- Derivation `/nix/store/y8n2qq79dckkcwr8kq6w89rafmgynpcp-dev-workspace-0.2.0.drv`.
- Output `/nix/store/73g361iil4jvzyqrxzizqqwbyx8rpm0v-dev-workspace-0.2.0`.

The wrapper checks clean source/head, frozen inputs and warm native output;
a joined tee/pipefail pipeline preserves failure. It writes
`verification/ci-final-package-only.log` and separate
`verification/ci-final-package-only-outputs.json`, verifies the exact retained
output and rechecks source/input identity. Frozen manifest
`verification/ci-final-package-only-inputs.sha256` binds source flake/lock/workflow,
original identity receipt, new partial-success receipt and wrapper. Its SHA256:
`d8dd8324c44f0f00c58971d34ff1112b4468ef9360a00d11729b60b04f2aaa29`.

Planning estimate: **10–15 minutes** with warm dependencies and all Go/post-Go
contracts. Removing concurrent required VM work may help but is not guaranteed
to clear the 600-second suite budget. No timeout is increased. Lead registers
one monitor. If this package-only attempt again exhausts the aggregate budget,
retain completed evidence and stop to reassess the measured suite budget; no
third unchanged retry. Assertion failures return to their owner. No product
audit, source edit, profile build, claim or activation is included. No follow-up
check has been launched by this diagnosis package.


## Second timeout: measured budget proposal (not executed)

Operation `cd23fa35-a549-4d20-8302-cc65caa50a16`, command session `19912`,
completed exit 1 with all effects joined, per lead. The exact package-only
attempt also reached the unchanged Go 600-second package alarm. Its completed
[log](verification/ci-final-package-only.log) and the earlier batch log remain
unchanged. The new [two-run timing summary](verification/ci-final-two-timeout-timings.json)
records their hashes and measured comparison. No third unchanged run is proposed.

| Web package coverage | First batch | Package-only attempt |
| --- | --- | --- |
| Completed top-level cases | 800 (779 pass, 21 declared skips) | 775 (754 pass, 21 declared skips) |
| Sum of completed top-level elapsed times | 599.55 s | 597.22 s |
| Still uncompleted / not started | 19 / 18 | 44 / 43 |
| Terminal package elapsed | 600.084 s | 600.088 s (text output 600.087 s) |
| Interrupted case | Migration fixture, legacy child about 48 ms old | Oversized tracking output, parent about 2 s / child about 1 s |

The alarm's test table contains 819 top-level cases (`0x333`). Across both runs,
800 distinct cases completed; the second run adds no completed coverage beyond
the first prefix. All other Go packages passed in both attempts. Post-Go
browser/JavaScript commands remain unexecuted. The 12 accepted nonpackage
required successes are reused, including creation; retired disposable outputs
do not change those accepted results.

The 775 common cases took 538.30 seconds in the first run and 597.22 seconds in
the second. The next 25 cases already measured in the first run consumed another
61.25 seconds. Combining the second prefix with that observed suffix gives
658.47 seconds, **before** the remaining 19 cases. This is a cross-run planning
estimate, not a fabricated completed-run duration. The first run's final
120-recipient scale contract alone took 44.62 seconds; it was not reached by the
second run. The explicit naming-queue 29–32-second assertion passed in 30.01
seconds in both runs.

Both failures are aggregate-budget exhaustion while cases progress, with no
single long-stalled current test or prior assertion failure. Running only the
package did not clear the budget and was slower for the common prefix; removing
the required VM was not a sufficient remedy. Historical evidence cannot assign
the slowdown to a specific resource. No M3-specific cause is implicated, so no
M3 audit, source investigation or new baseline run is warranted.

### One proposed bounded verification strategy

Use the existing Go `GOFLAGS` mechanism with `-timeout=20m`, appended only in the
original derivation's `preCheck`, through standard Nix `overrideAttrs`. The
repository exposes no timeout parameter, and its custom `checkPhase` invokes
`go test -json ./...` directly rather than interpolating `checkFlags`. The
supported Go flag avoids replacing that command or editing test source.

Support was read from the exact packaged Go 1.26.6 source:
`cmd/go/internal/help/helpdoc.go:542` documents command-applicable `GOFLAGS`,
`cmd/go/internal/test/test.go:345` documents the ten-minute default and bounded
`-timeout`, and `cmd/go/internal/base/goflags.go` ignores known flags for commands
that do not use them. Existing vendor/trimpath flags are preserved. No command
was run with this proposed setting.

[Proposed expression](verification/ci-final-package-budget20m-proposal.nix)
is a small, uninstantiated standard override. It locks the Git flake at the exact
final source and asserts the original package derivation before overriding:

```nix
let
  source = builtins.getFlake "git+file:///home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace?rev=6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c";
  original = source.checks.x86_64-linux.package;
in
assert original.drvPath == "/nix/store/y8n2qq79dckkcwr8kq6w89rafmgynpcp-dev-workspace-0.2.0.drv";
original.overrideAttrs (old: {
  preCheck = (old.preCheck or "") + ''
    export GOFLAGS="''${GOFLAGS:-} -timeout=20m"
  '';
})
```

After lead accepts the proposal and captures the new derived identity, the exact
single-target execution command is:

```sh
nix build --file /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-package-budget20m-proposal.nix --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/result-ci-final-package-budget20m --print-build-logs --json
```

Cwd remains the registered DW worktree. No other target is requested. The
source/head/lock/native/CW/Pi graph remains as recorded above, including exact
source `qx6i725n...` and lock SHA256 `442dc0bf...c5125`. The override introduces
no dependency reference; preparation must confirm equal input derivations/source
and a one-hook delta. It is intentionally **a different verification derivation
and output**, whose identifiers must be captured before execution and bound in
the new monitor inputs. It is not evidence that original `y8n2qq79...` /
`73g361ii...` succeeded. The ignored out-link retains the new verification output;
it is not a deployment profile and must not replace D1's accepted artifacts.

The change raises Go's per-package outer alarm, including `t.Deadline()`, from
10 to 20 minutes for this verification run. It does not change test selection,
subtests, assertions, declared skips, explicit service/request timeouts, hooks,
post-Go browser/JS commands or build dependencies. Existing Pi retry helpers
still cap individual waits at five minutes and reserve 30 seconds below the
outer deadline. The fixture compilation helper inherits the longer package
outer deadline; its execution assertions remain unchanged. All tests and
post-Go commands must complete successfully; no alarm is disabled.

Planning estimate: **12–18 minutes end to end** with warm dependencies, with
20 minutes as the Go per-package ceiling rather than a wall-clock guarantee.
The observed prefix/suffix supports more than ten minutes; the selected ceiling
gives finite room for the unmeasured tail and observed variation. At 18 minutes,
report actual progress if still running. If the finite alarm fires again or a
new assertion fails, stop at completed evidence and reassess; do not repeat
unchanged or increase it again automatically. Lead owns one fresh monitor and
its cancellation/effect boundaries.

### Acceptance and policy implications

This proposal changes temporary verification budget metadata only. No repository
source/check policy, workflow, pin, history or D1 output has been edited. Lead
must explicitly accept and record the budget variant as equivalent assertion
coverage, along with its new identity and matching dependency graph; normal
final-head source/review gates remain in force. Routine evidence/command
preparation is not an independent review pass. A reviewer must receive any
consequential verification-boundary decision required by the lead's review policy.

The unchanged default package/remote CI policy still has the inadequate ten-minute
budget. Making that default durable would require a separately authorized
source/check-policy change and affected review/identity/pin consequences; it is
not silently included here. If literal success of the original default
check derivation is required, this temporary override cannot supply it.
All 12 other accepted required checks are reused without reruns.

The proposal is sufficient; investigation stops here. No timeout setting was
applied, no new derivation instantiated, no check/build launched, and no source,
pin, claim, activation or lifecycle action occurred.


## Accepted 20-minute override: exact preparation receipt (not built)

Lead accepted the measured temporary `GOFLAGS` budget choice as routine,
assertion-equivalent verification; no durable check-policy/product change or
extra independent review is required. Implementer0 evaluated/instantiated the
unchanged proposal only, without building or launching checks. Evaluation
completed successfully using `nix eval --offline --json --file ... --apply ...`;
only the existing nixpkgs `system`/`stdenv.hostPlatform.system` evaluation warning
appeared. The retained proposal is unchanged, including its historical comment.

| Identity | Original default check | Accepted budget variant |
| --- | --- | --- |
| Derivation | `/nix/store/y8n2qq79dckkcwr8kq6w89rafmgynpcp-dev-workspace-0.2.0.drv` | `/nix/store/xg2zbv1kp8i5n30gy7lj7wgkcfkhff24-dev-workspace-0.2.0.drv` |
| Output | `/nix/store/73g361iil4jvzyqrxzizqqwbyx8rpm0v-dev-workspace-0.2.0` | `/nix/store/bl2f9hkrhi97ava4zj4v8vaxz8acrc0p-dev-workspace-0.2.0` |
| Source | `/nix/store/qx6i725nf13siprb7yxcjrj9x3pc4n34-source` | Same |
| Source head | `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` | Same |

The [evaluation identity](verification/ci-final-package-budget20m-identities-eval.json),
[full two-derivation receipt](verification/ci-final-package-budget20m-derivations.json)
and [comparison](verification/ci-final-package-budget20m-comparison.json) establish:

- All **28 input derivations** and **four source inputs** are exactly equal,
  including input selections/outputs, source path, builder, arguments and system.
- `checkPhase` and all environment fields except `preCheck`/`out` are exactly equal.
  Existing `GOFLAGS` stays `-mod=vendor -trimpath` in both derivations.
- The only behavior delta is the exact `preCheck` append
  `export GOFLAGS="${GOFLAGS:-} -timeout=20m"` followed by a newline. Original
  `NODE_PATH` setup is preserved; the full check phase/commands/assertions remain.
- At top level only `env` and `outputs` differ. `env.out` and `outputs.out.path`
  account for the new output identity; they are not another behavior override.
  The new verification output is not realised. Warm native output
  `/nix/store/bmr5zhbl1ib4x9iyax7fcm6ar3zq4vi8-codex-0.172.0` remains valid.

The source checkout/index is clean at the exact head; lock SHA256 remains
`442dc0bf62d0cf38434381db614fd0ca63fe61c8ab5b5113339b23ae2c8c5125`.
Original proposal SHA256 remains
`abe0d2fabc089e4e454328a3ac03cb517a79cb023ade857524e810f5dbd5e1e5`.
No prior log, manifest, identity receipt, source/pin/history or D1 artifact changed.

### Sole frozen monitor recipe

Exact argv:

```json
["bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-package-budget20m.sh"]
```

Cwd:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
The [thin wrapper](verification/ci-final-package-budget20m.sh) uses the existing
joined tee/pipefail convention. It verifies frozen hashes, exact original head,
clean source and warm native output; then builds **only this accepted variant**.
The expression independently guards the original derivation and locked Git head.
Successful completion verifies the exact new output root and unchanged
source/hash identity. It requests none of the 12 other accepted checks.

Artifacts planned for the one operation:

- Complete combined wrapper/build log: `verification/ci-final-package-budget20m.log`.
- Full Nix JSON stdout: `verification/ci-final-package-budget20m-outputs.json`.
- Ignored retained root: `verification/result-ci-final-package-budget20m`, expected
  to select the exact `bl2f9hkr...` output above.

Frozen manifest `verification/ci-final-package-budget20m-inputs.sha256` binds nine
files: source flake/lock/workflow, original proposal, new evaluation/full-derivation/
comparison receipts, original required identities and wrapper. Its SHA256 is
`643c23b21ec00ea1c159da39b5967ae07ebebcefd559ce0304f164495bbbeb27`.
The wrapper preserves Nix failure status and starts no observer itself. No build
or check was launched during preparation; no parallel observer is assigned.

Planning estimate remains **12–18 minutes**. Lead's sole fresh monitor reports
progress at 18 minutes if still active. The **20-minute Go per-package alarm
stays enabled**; it is not an overall operation deadline. Any alarm or assertion
failure ends at completed evidence, with no automatic repeat/increase. Native
warmth or source/input preflight failure returns before building. Existing
unexpected-kernel/native-build and uncertain-effects escalation rules apply.

Lead owns registration and final acceptance, combining this variant's successful
coverage with the 12 retained nonpackage successes. Original `y8n2...`/`73g...`
remains distinct and unproven; do not relabel it as passed. D1 deployment outputs
are unchanged, and this root is verification evidence only. Preparation is
complete, all effects are settled, findings ownership retained and capacity
returned. No claim, activation, push, merge or session lifecycle action occurred.


## Accepted terminal package verification

Lead accepted operation `ba0a029d-18d9-471e-a77d-84ff274ae7a7`, command session
`61188`, **exit 0**, all effects joined; monitor-reported elapsed 750,000 ms
(12 minutes 30 seconds). No command was rerun for closeout.

The [completed log](verification/ci-final-package-budget20m.log),
[outputs JSON](verification/ci-final-package-budget20m-outputs.json) and retained
`verification/result-ci-final-package-budget20m` agree on variant derivation
`/nix/store/xg2zbv1kp8i5n30gy7lj7wgkcfkhff24-dev-workspace-0.2.0.drv` and output
`/nix/store/bl2f9hkrhi97ava4zj4v8vaxz8acrc0p-dev-workspace-0.2.0`.
The wrapper's final success marker follows the exact-root and frozen-source/hash
guards. Input manifest remains `643c23b21ec00ea1c159da39b5967ae07ebebcefd559ce0304f164495bbbeb27`;
source remains `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c`.

Complete Go verification reported 23 package passes and two packages without
tests. Web passed at `2026-11-30T18:10:39.482659017Z`, elapsed **608.010 s**,
with all 819 top-level cases completed: 798 passed and 21 declared skips.
All six post-Go Node suites completed successfully: creation 29, read cycle 38,
attention 75, coordination 14, resources 2 and providers 23 (181 passes,
zero failures/skips). The remaining JS syntax checks also completed; the log
records `checkPhase completed in 10 minutes 59 seconds`, then successful
install/fixup and wrapper completion. Phase/test durations are distinct from the
monitor's reported overall duration.

This is complete assertion-equivalent package verification under the accepted
finite 20-minute Go budget, combined by lead with the **12 previously accepted
nonpackage required successes**. All source, dependencies, tests and post-Go
commands retain the recorded scope. Original default `y8n2...` / `73g...` and
remote Check `46453223532` remain honestly failed/unproven; neither is relabeled.
D1 artifacts and all original logs/manifests remain unchanged. D2 activation and
its records are lead-owned; closeout performs no checks, builds, polls, Git/index,
claim, activation or lifecycle actions.

Reusable lesson: [Go package test budgets](../../notes/dev-workspace/2026-11-30-go-package-test-budget.md).

## V2 final-head preparation and terminal receipt at 09435b13

Implementer1, after acceptance and independent review of M4/S1 and A2.
This preparation reuses the accepted temporary 20-minute Go budget above for
exact clean DW head `09435b1301b956aa0965f4145083ce29f7ec554c`. No check or
builder was launched. The 12 retained nonpackage successes remain accepted and
are not requested again; there is no VM, creation, profile or deployment target.
Prior receipts and their original source/default/variant outcomes are unchanged.

Offline evaluation and `nix derivation show` instantiated these identities:

| Identity | Final-head default package check | Final-head accepted budget variant |
| --- | --- | --- |
| Derivation | `/nix/store/sf050hrg9lhzwqr0i06zvc1wkr9qq5yn-dev-workspace-0.2.0.drv` | `/nix/store/2sbwff13pgpxx3qajs3wps96i5x883m6-dev-workspace-0.2.0.drv` |
| Output | `/nix/store/6qqmqpsfk3gzizm2g98vsdcp58fnzb0n-dev-workspace-0.2.0` | `/nix/store/mfgmn77sqirz4h6igg5d5inyzby86p2y-dev-workspace-0.2.0` |
| Immutable source | `/nix/store/r8xzgfiiazbrw84fy02fdszxj1vsx3zn-source` | Same |

Neither new output was realised during preparation. The prior successful
`6249cc4b` variant remains the separate `xg2zbv1k...` derivation / `bl2f9hkr...`
output above; neither its success nor the future V2 result is literal success of
either default package check or remote CI.

The new [full two-derivation receipt](verification/ci-final-package-budget20m-09435b13-derivations.json)
and [strict comparison](verification/ci-final-package-budget20m-09435b13-comparison.json)
prove exact source equality, all 28 input derivations and four source inputs
equal, and identical builder/arguments/system/checkPhase. Only top-level `env`
and `outputs` differ; only environment `preCheck` and `out` differ. The exact
behavior delta remains `export GOFLAGS="${GOFLAGS:-} -timeout=20m"` plus a newline
appended to the original hook. Existing `GOFLAGS=-mod=vendor -trimpath` and
`NODE_PATH` setup are preserved. Check-phase SHA256 remains
`1e35cac6f84ed333984e4d48e3c8e1c12da6d3e25d1a876a3c051ad8f8c449eb`.
All assertions, skips, explicit request budgets and post-Go commands remain.
The comparison reads the installed Nix JSON's `inputs.drvs`/`inputs.srcs` fields;
an initial parser field-name error was corrected without reevaluating or building.

The [thin expression](verification/ci-final-package-budget20m-09435b13.nix)
locks the exact Git revision and asserts the final-head default derivation
before the standard override. The [thin wrapper](verification/ci-final-package-budget20m-09435b13.sh)
adapts the accepted joined `tee`/`pipefail` recipe only: frozen hashes, exact
clean head/index, warm native proof, one variant target, exact retained root and
post-success frozen-source guards. It starts no observer. Its parsed syntax
passed (`bash -n`); the wrapper itself was not executed.

Exact future argv:

```json
["bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-package-budget20m-09435b13.sh"]
```

Cwd:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
Input identity: exact head above and nine-file frozen manifest
`verification/ci-final-package-budget20m-09435b13-inputs.sha256`, SHA256
`c0124dec8efc1a687288fc8b09e8a37e1f3b97dd7c475e903957353aa4cd70fb`.
Wrapper SHA256 is
`b39a9118543d42fe84dd6fcacdc8384607754d435aa8a0fa3b6a3a0c0c7d43e7`.
Lock SHA256 remains `442dc0bf62d0cf38434381db614fd0ca63fe61c8ab5b5113339b23ae2c8c5125`.
New and original frozen manifests passed their hash guards. Warm native output
`/nix/store/bmr5zhbl1ib4x9iyax7fcm6ar3zq4vi8-codex-0.172.0` passed
`nix-store --check-validity`; no native compilation was launched.

The sole future build argv inside the wrapper is:

```sh
nix build --file /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-package-budget20m-09435b13.nix --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/result-ci-final-package-budget20m-09435b13 --print-build-logs --json
```

Planned new artifacts are the joined `.log`, Nix `-outputs.json` and retained
`result-ci-final-package-budget20m-09435b13` root, all under ignored
`verification/` with this final-head prefix. The root must select exactly the
`mfgmn77...` output above. None exists yet; old logs/JSON/roots remain untouched.

Estimate: 12–18 minutes, retaining the finite 20-minute Go per-package alarm.
Lead's single monitor reports actual progress at 18 minutes if still active;
this is not an overall kill deadline. Any alarm/assertion failure stops at
completed evidence for bounded diagnosis, with no automatic retry/increase.
Unexpected native/kernel preparation or uncertain effects retain the existing
escalation rules. Lead launches only after the A2-B browser frees the utility
slot. Preparation is complete, source unchanged, no observer/claim/activation
launched, and capacity returned. Review-packet, state and rollout were untouched.

### Accepted V2 terminal receipt

Lead accepted native operation `ec5f5ee9-230c-4bfd-a782-a1d5c7e37046`, command
session `93589`, **exit 0**, all effects joined and native launch terminated.
Reported overall elapsed was 750,000 ms (12 minutes 30 seconds); the completed
log separately records `checkPhase completed in 11 minutes 39 seconds`.
No command, check or observation was repeated for this closeout.

The completed [V2 log](verification/ci-final-package-budget20m-09435b13.log),
[Nix output JSON](verification/ci-final-package-budget20m-09435b13-outputs.json)
and final frozen-input/root guard marker agree on exact final source
`09435b1301b956aa0965f4145083ce29f7ec554c`, variant derivation
`/nix/store/2sbwff13pgpxx3qajs3wps96i5x883m6-dev-workspace-0.2.0.drv` and output
`/nix/store/mfgmn77sqirz4h6igg5d5inyzby86p2y-dev-workspace-0.2.0`.
Lead resolved the watcher's work-directory-relative artifact report using the
exact absolute tracking paths and verified the retained result link and manifest;
there is no artifact gap and no storage investigation was added.

Complete Go verification reported 23 package passes and two packages without
tests. Web completed all 819 top-level cases: 798 passed, 21 declared skips,
elapsed 651.414 seconds. The six post-Go Node suites reported 29, 38, 75, 14,
2 and 23 passes (181 total), with zero failures, cancellations or skips.
Remaining JavaScript syntax checks, install/fixup and the wrapper's final guards
also completed successfully.

This is accepted complete package verification for the final-head **20-minute
budget variant**, combined with the 12 retained nonpackage successes. It does
not assert success of final-head default `sf050hrg...` / `6qqmqps...` or change
the distinct prior-source `6249cc4b` default/variant/remote outcomes. Original
receipts, source, inputs and assertions remain unchanged. Only this V2 receipt
was appended; no state, rollout, review-packet, source, manifest or index edits,
poll/build/rerun, claim or activation occurred. Capacity returned and V2 findings
ownership retained; D3 execution remains exclusively lead/its assigned monitor.

## CI 46501084605 attempt 1: creation runner shutdown

Implementer1, bounded completed-failure evidence package after accepted D4.
Exact source is `09435b1301b956aa0965f4145083ce29f7ec554c`, workflow `354263807`,
[run 46501084605, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/46501084605/attempts/1).
Completed metadata reports overall `failure`: Essential application contracts
job `142138970483` succeeded; Session creation smoke job `142138970933` failed.
The manual extended jobs were skipped. These are job-level conclusions, not a
new local derivation receipt.

The failed step requested only
`nix build --no-link --print-build-logs .#checks.x86_64-linux.session-creation`
(log lines 580–581), with planned VM derivation
`/nix/store/bs73qhywi6h5fkqd09a821mn9jxxrfx9-vm-test-run-dev-workspace-session-creation.drv`
at line 795. Its step ran from `19:58:58Z` to `21:18:24Z`.
The completed [failed-job log](verification/ci-46501084605-attempt1-job142138970933.log)
is 1,339,270 bytes / 12,082 lines, SHA256
`e2600ddc11ab248d7f015f94d5a636d925000eaa23c5c6579433b9c742999272`.
[Run/job metadata](verification/ci-46501084605-attempt1-jobs.json) is retained
separately. No unrelated successful-job logs or artifacts were downloaded.

The actual terminal cause is **runner shutdown interruption during the cold
native Codex dependency build**. Line 9341 starts
`/nix/store/29n447kr59k2mdkw4vfnjynl7jd5fb7b-codex-0.172.0.drv` at
`20:01:08.642Z`; last progress is compiling `codex-exec v0.172.0` at
`21:13:29.987Z` (line 12079). At `21:18:24.167Z`, line 12080 explicitly says
“The runner has received a shutdown signal. This can happen when the runner
service is stopped, or a manually started runner is canceled.” Line 12081 then
reports exit code 143. The originating actor/service reason is unknown; the
generic explanatory text does not prove a manual cancellation or OOM.

There is no Go 600-second alarm, VM test-start record or application/VM assertion
traceback in this completed log. This is not the earlier whole-Go-package budget
failure and provides no source regression to repair. Creation smoke remains
unproven by this remote attempt; overall remote CI is not relabeled successful.
The exact accepted V2 final-head `2sbwff13...` / `mfgmn77...` 20-minute package
result above remains valid, distinct from default and earlier-source outcomes.

For upcoming A3 verification, preserve V2's completed package coverage and the
accepted unaffected successes within their recorded scope. A3's changed final
head still needs its own affected checks; this runner interruption does not
justify changing check policy, increasing timeouts or rerunning all 12 unrelated
targets. The missing remote creation result is a separate target decision for
lead against A3's actual scope and final verification requirements. No repeated
Activity/Timing investigation or infrastructure/sender investigation was added.

The repository-Nix `gh` metadata read completed in command session `28435`.
Fresh utility launch control was unavailable, so the monitor-skill parent
fallback retained the log-read handles. Initial read `60286` exited 1 because
`gh` refused terminal escape sequences before writing output; the indicated
`--allow-escape-sequences` flag was then used only for the redirected raw log,
read `98640`, exit 0. Displayed excerpts were sanitized. This was a corrected
completed-log read, not a CI rerun. All read commands are terminal. Only this
appendix and ignored raw evidence changed; no source/check-policy/dependency,
observer/poll/build/rerun/claim/activation occurred. Capacity returned, with
verification findings ownership retained.

## V3 A3-head preparation at 2697283a (not executed)

Implementer1, after A3 focused green and independent no-findings review.
Exact clean source is `2697283aa8ff4989d8463b671d8136106a2c19ea` (parent
`09435b13`). Only evaluation/instantiation and thin recipe preparation occurred;
no builder/check/observer/claim/activation was launched. Prior artifacts remain
unchanged. New ignored artifacts use `ci-final-package-budget20m-2697283a`.

| Identity | New default package check | Accepted finite-budget variant |
| --- | --- | --- |
| Derivation | `/nix/store/bw1ik9r8calwmig2bj1m1vyf6xky4y0s-dev-workspace-0.2.0.drv` | `/nix/store/y6kmvvhw42s97x9y355zhikdvwwicdcv-dev-workspace-0.2.0.drv` |
| Output | `/nix/store/zhrnk9pmp2ji9c375d5b7xyhcmqxy5ii-dev-workspace-0.2.0` | `/nix/store/wl8i12w44jxklm9j69l81djhzfq7x5x5-dev-workspace-0.2.0` |
| Immutable source | `/nix/store/p58b5kkh0451nwr6k9kccyy81ds85iyn-source` | Same |

Both outputs were unrealised at preparation. The
[full derivations](verification/ci-final-package-budget20m-2697283a-derivations.json)
and [strict comparison](verification/ci-final-package-budget20m-2697283a-comparison.json)
establish equality **against this new default**: all 28 input derivations and
four source inputs, source, builder/arguments/system, complete `checkPhase` and
every environment field except `preCheck`/`out`. Only top-level `env`/`outputs`
differ. The exact hook append remains
`export GOFLAGS="${GOFLAGS:-} -timeout=20m"` plus a newline; original
`GOFLAGS=-mod=vendor -trimpath`, `NODE_PATH`, all current A3 assertions/skips,
explicit request budgets and post-Go checks remain. Check-phase SHA256 is
`1e35cac6f84ed333984e4d48e3c8e1c12da6d3e25d1a876a3c051ad8f8c449eb`.
This does not relabel V2's older source or either default check as a V3 success.

The [new expression](verification/ci-final-package-budget20m-2697283a.nix)
locks the exact Git head and asserts the new default derivation. The
[thin wrapper](verification/ci-final-package-budget20m-2697283a.sh) preserves
the accepted joined tee/pipefail log, separate Nix output JSON and retained root
convention. It guards exact clean head and frozen hashes before/after, requires
the already-warm native Codex output and verifies the exact new output root.
`bash -n` parsed only; the wrapper was not executed. Warm native
`/nix/store/bmr5zhbl1ib4x9iyax7fcm6ar3zq4vi8-codex-0.172.0` passed read-only
store validity. New and V2 frozen-manifest guards passed; no old file was changed.

Exact future argv:

```json
["bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/ci-final-package-budget20m-2697283a.sh"]
```

Cwd:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
Input identity is the exact head plus nine-file manifest
`verification/ci-final-package-budget20m-2697283a-inputs.sha256`, SHA256
`559d90c76079e12df130787f5d6e83664282c4369776ed6dfce3ed5df2937380`.
Wrapper SHA256:
`d92039d275b51a1409116ce0d591b267f39439c25dc5a766ff0071ae64d21c32`.
Lock SHA256 remains `442dc0bf62d0cf38434381db614fd0ca63fe61c8ab5b5113339b23ae2c8c5125`.

Its sole future build target is the new override expression, with
`--out-link verification/result-ci-final-package-budget20m-2697283a`
(absolute tracking path in the wrapper), `--print-build-logs --json`.
Planned `.log`, `-outputs.json` and retained result root do not exist yet; the
root must resolve to `wl8i12w...` above. Estimate remains 12–18 minutes, active
progress reporting at 18 minutes, finite 20-minute Go per-package alarm and
stop-on-failure for bounded diagnosis. No automatic retry/increase is allowed.

A3's genuine new gate is complete package verification of its activity producer
and actual read-cycle changes at the new head, followed after deployment/app91
reload by the already-designed initial-load recovery observation. The accepted
focused A3 15 Activity tests/41 browser cases and independent review are retained;
they were not rerun here. Twelve prior nonpackage successes are reused only for
their unchanged scopes, not relabeled as realised outputs for this new source.
A3 changes no creation/lifecycle/dependency interface. The prior remote creation
runner shutdown remains an unproven attempt, not success; any exact-head creation
requirement is a separate lead decision, not a reason for all 12 unmodified
reruns or timeout-policy changes. No unrelated availability investigation was
reopened. Source/index/pins, rollout, state, review-packet and implementer2's
separate workspace-policy package were untouched. Preparation complete;
capacity returned and verification findings ownership retained.

## V3 exact nonpackage reuse assessment at 2697283a

Implementer2 evaluated/instantiated only the twelve previously requested
nonpackage targets at clean head
`2697283aa8ff4989d8463b671d8136106a2c19ea`, with offline, locked Nix evaluation
of that exact Git revision. No build, test, VM, watcher, source/pin mutation or
V3 package-monitor observation occurred. Corrected evaluation session **73726**
exited 0; initial session 27053 rejected a comma-separated Nix list before
evaluation and launched nothing. Existing source definitions/filters were read
only to bound check ownership.

The prior `ci-final-required-outputs.json` is empty because its aggregate build
failed. Successful target evidence comes from the exact mappings and recorded
store-validity observation in `ci-final-partial-successes.json`, not from that
empty file or the later interrupted remote creation attempt. The lock remains
SHA256 `442dc0bf62d0cf38434381db614fd0ca63fe61c8ab5b5113339b23ae2c8c5125`.

**Seven exact derivation/output identities are unchanged** and can retain the
recorded successes: `ruby-essential-verification`, `package-check-separation`,
`codex-package`, `pi-runtime-host-environment`, `ruby-source-filter`,
`host-module`, and `host-auth-benchmark`. Their current direct derivation/source
input maps are retained with the comparison. Exact root identity binds their
immutable Nix inputs; this is stronger than an unchanged-scope assertion. Three
of these outputs are no longer locally present, which does not erase their
recorded earlier success or require an unmodified rerun.

**Five identities changed; none of their current outputs was present at this
assessment:**

| Target | Current derivation | Current output |
| --- | --- | --- |
| pi-worker | `lv5li0l30vd6a48n1fagr4hhix9gbvcw-dev-workspace-pi-worker-contract.drv` | `a9qalhfcn4rdskcz8qjr6kfm7axfwhhk-dev-workspace-pi-worker-contract` |
| pi-runtime-host-unit | `l7x5kj1iazrzzhm2c71nlq6ibn9np6da-dev-workspace-pi-runtime-host-unit.drv` | `pdvd5b086ayavfj9cgp200qy98b6cii8-dev-workspace-pi-runtime-host-unit` |
| host-package-contract | `l3cgwzz00vp40x8iv1gc0595a67z3wvp-dev-workspace-host-package-contract.drv` | `76wfdava153bmmflg63y49p8fkfiq7kk-dev-workspace-host-package-contract` |
| generic-source | `xp1c81f31nqacix6k2dicc8fcgwk5lv1-dev-workspace-generic-source.drv` | `43gnz0k4v8bari6cd3n9assrx07y2scw-dev-workspace-generic-source` |
| session-creation | `xi92bkavv743zkj5z720nh36d9ij357h-vm-test-run-dev-workspace-session-creation.drv` | `skn6pn3k7a1bklgim5v0li087yb0sqa6-vm-test-run-dev-workspace-session-creation` |

All table paths are under `/nix/store/`. The five prior changed root derivation
files are no longer retained locally; exact old paths, old successful outputs
and their success observation remain in the prior receipt. No full old/new
input-graph equivalence is claimed for these five. Current direct inputs are
retained in ignored `verification/v3-nonpackage-comparison.json`.

The 6249→2697283 delta touches seventeen portal/doc files, with no change to
`flake.nix`, `flake.lock`, `nix/`, `libexec/`, `test/` or `pi-runtime/`.
Ruby's explicit source filter excludes the changed portal/doc files, explaining
its equal identity. Pi worker contracts and Pi host-unit tests refer to the full
source root but exercise unchanged Pi production/test and host-wrapper files;
their earlier **scoped contract coverage** remains useful, while it cannot be
relabeled a pass of their newly named Nix results. Generic-source scans the
current tree. Host-package-contract consumes the newly packaged runtime.
Creation smoke consumes that runtime and its shipped browser, so its changed
result still needs proof if closing the originally requested final target set.
The old local creation pass was 525.12s at its old exact identity. Remote runner
shutdown/exit143 is neither a pass nor current-source evidence.

The smallest recipe that closes all five changed-result gaps, without repeating
the seven equal targets or the separately owned package check, is:

```sh
nix build --no-link --print-build-logs --json \
  .#checks.x86_64-linux.pi-worker \
  .#checks.x86_64-linux.pi-runtime-host-unit \
  .#checks.x86_64-linux.host-package-contract \
  .#checks.x86_64-linux.generic-source \
  .#checks.x86_64-linux.session-creation
```

Use the exact clean 2697283a DW worktree. Lead chooses execution and can separate
the four non-VM targets from creation if useful; no automatic execution is
authorized by this assessment. Estimate: seconds to a few minutes for the four
non-VM targets after a warm current package closure, and roughly 10–15 minutes
for creation with warm native/package inputs, based on the older 525.12s local
run. These are planning estimates, not measured current durations, timeout
changes or a reason to duplicate the running V3 package operation. A long run
requires the ordinary monitor workflow. No broad twelve-target rerun or new
verification framework is needed. Assessment complete; capacity returned.

## V3 five-target execution recipe prepared, not launched

After the lead accepted the identity matrix and confirmed V3's package success,
implementer2 prepared only the five changed-target invocation. No package check,
seven equal target, VM/check builder or watcher was launched by this package.

Exact argv:

```json
["bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/v3-changed-five-2697283a.sh"]
```

Cwd is the clean DW worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`,
exact head `2697283aa8ff4989d8463b671d8136106a2c19ea`.
Script SHA256:
`47ebc95e704034faee63aa8ff1119d3f1a458804787105ff81bceaf89801349f`.
`bash -n` passed; the wrapper was not executed. It requests exactly the five
targets/outputs in the matrix above, with no check selection or assertion change.

The existing thin joined group/`tee` convention retains full stderr and wrapper
output in `verification/v3-changed-five-2697283a.log`, with Nix stdout separately
in `v3-changed-five-2697283a-outputs.json`. Both paths are absent and protected
against overwrite. `set -euo pipefail` preserves failure; clean exact head,
lock SHA256 and the existing comparison SHA256
`a7bfcf4e55c25982baa0080a8fc91aa2df0a65306a86d2bfbbb94d436f4dac73`
are guarded, and all five expected output paths are checked after success.
No new broad manifest or verification framework was added.

Read-only preparation verified the exact warm native output `bmr5zh...`, VM
kernel `q0l4jdiipfm38m9xd5gra3yv3b6mzm03-linux-6.18.49`, modules
`5x8s3iwbcgg2daiqcvfldkiyc8b3b22c-linux-6.18.49-modules`, and initrd
`kd1wh76i9ry41nd5d0m4a121qv5gnq2l-initrd-linux-6.18.49`. The wrapper guards
their store validity and `/dev/kvm` character/read/write access before building.
The fresh watcher brief must retain the 10–15 minute planning estimate, active
progress reporting at 15 minutes, and stop unexpected kernel/native compilation
for diagnosis. There is no automatic retry, new timeout or cold-native exception.
Lead owns the sole execution/monitor; D5 build follows serially. Source/pins and
current logs remain unchanged. Preparation complete; capacity returned.

## V3 completed verification receipts at 2697283a

Completed-artifact inspection found no contradiction for exact source
`2697283aa8ff4989d8463b671d8136106a2c19ea`. Five-target operation
`590df4c8` / command session **6335** exited **0**. Its completed
`verification/v3-changed-five-2697283a-outputs.json` matches all five
derivation/output pairs in the assessment table above. The corresponding log
records creation smoke completion for both `codex` and `pi`, VM script duration
**658.69s**, cleanup **0.72s**, and the final wrapper guard marker:

> Final-source 2697283a five changed nonpackage targets completed; package and seven exact-equal successes were not rerun.

The lead confirmed VM cleanup terminal and the native watcher launch terminated.
Overall duration remains **unverified**: the utility reported `1750000ms`, which
disagrees with the lead's approximate 22:09:47Z launch / 22:24Z terminal bounds.
That reported value is not a measured elapsed duration. No timing investigation
was performed.

Package operation `db88f539` / command session **90015** also exited **0**;
its native launch is terminated. Completed
`verification/ci-final-package-budget20m-2697283a-outputs.json` identifies
`/nix/store/y6kmvvhw42s97x9y355zhikdvwwicdcv-dev-workspace-0.2.0.drv`
and `/nix/store/wl8i12w44jxklm9j69l81djhzfq7x5x5-dev-workspace-0.2.0`;
root `verification/result-ci-final-package-budget20m-2697283a` resolves to that
output. The matching log records checkPhase completion in **11m13s**, completed
installation/fixup and the final guard marker:

> Final-head 2697283a 20-minute budget verification variant completed; default and prior-source outputs remain distinct.

This verifies the finite 20-minute Go-budget variant. It does not establish a
pass for default derivation
`/nix/store/bw1ik9r8calwmig2bj1m1vyf6xky4y0s-dev-workspace-0.2.0.drv`
or default output
`/nix/store/zhrnk9pmp2ji9c375d5b7xyhcmqxy5ii-dev-workspace-0.2.0`.
The seven exact-equal nonpackage successes retain their earlier identity-bound
receipts; these five current outputs close the changed-result gaps. Prior
failures, the empty aggregate outputs file, and remote creation shutdown/exit143
remain distinct from these successes.

Only this evidence appendix was added. No source, check, build, observer, poll,
rerun or D5 observation occurred during closeout. No state, rollout or review
packet was changed. Receipt package complete; capacity returned, with findings
ownership retained. Activation, integration and release remain lead-owned.

## CI 46521543203 attempt 1: Essential runner shutdown at A3 head

Completed metadata verifies repository `aither64/dev-workspace`, workflow
`354263807`, [run46521543203/attempt1](https://github.com/aither64/dev-workspace/actions/runs/46521543203/attempts/1),
exact source `2697283aa8ff4989d8463b671d8136106a2c19ea`, overall `failure`.
Only **Essential application contracts**, job `142211337842`, failed;
step **6**, **Build essential application contracts**, ran
`2026-11-30T21:55:21Z`–`22:59:11Z` on runner `1000002985` (`ubuntu-latest`).
Session creation smoke job `142211338362` succeeded; three extended jobs were
skipped. The successful creation conclusion comes from completed job metadata,
not a newly downloaded successful-job log.

The failed step is the existing twelve-target Nix invocation (raw lines782–794),
including default `checks.x86_64-linux.package`. Evaluation records its exact
default derivation `bw1ik9r8calwmig2bj1m1vyf6xky4y0s-dev-workspace-0.2.0.drv`
at line710. This is an interrupted aggregate build, not evidence that a specific
application assertion failed. The relevant completed-log anchors are:

| Raw line | UTC timestamp,2026-11-30 | Evidence |
| --- | --- | --- |
| 8624 | 21:57:44.3966245Z | Building `/nix/store/29n447kr59k2mdkw4vfnjynl7jd5fb7b-codex-0.172.0.drv`. |
| 11448 | 22:50:38.9016409Z | Last compiler progress: `Compiling codex-exec v0.172.0`. |
| 11449 | 22:59:11.2838712Z | `Process completed with exit code 143.` |
| 11450 | 22:59:11.2865294Z | `The runner has received a shutdown signal. This can happen when the runner service is stopped, or a manually started runner is canceled.` |

The defensible cause is **runner-shutdown interruption while the cold native
Codex dependency was compiling**. The actor/service or originating shutdown
reason is unknown; the generic message does not establish manual cancellation,
OOM or a configured job timeout. There is no package `checkPhase` start,
Go600s alarm, panic or failing application assertion in this log. Thus this
attempt does not demonstrate the default Go-budget failure, or a new source
defect requiring a patch.

The accepted exact-head V3 finite20m variant (`y6kmvvhw...drv` /
`wl8i12w...`), its completed five changed checks, and deployed D6 opening/reload
observation retain their documented scopes. They do not turn this remote
failure or the default package into a pass. Current remote creation smoke is
successful at the job-metadata level; the earlier run46501084605 creation
runner shutdown remains separately recorded and is not rewritten. No source,
dependency, timeout or check-policy change follows from this evidence. Any
requirement for another remote Essential result is a lead-owned execution
decision; no rerun or infrastructure investigation was started.

Retained raw evidence: `verification/ci-46521543203-attempt1-run.json`,
`-jobs.json`, and `-job142211337842.log`. The complete failed-job log is
1,303,154bytes / 11,451lines, SHA256
`1056884a034b95e19d2c30d1053c7474458b6ed2c3f31cfc26b41fa99dccd24f`;
excerpts above have terminal control sequences removed. Metadata read session
`58309` exited0. A fresh installed-policy Luna/low utility downloaded only that
job log once, session `19412`, exit0 (~1.2s), with empty
`ci-46521543203-attempt1-download.stderr`. Utility package was selected p84,
catalog `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`,
native utility `dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46`,
`full_access`/approval-never. All operation-owned commands and the utility are
terminal; no work remains running. Only this appendix and ignored evidence
changed. No observer, poll, check/build/rerun, source/pin/index edit, live browser,
deployment or claim action occurred. Capacity returned; findings retained.

## Selected extension feature CI passed at 39470c64

Runtime operation `1d210cc7-0514-4eb6-84f4-d2dc56838e94` observed
completed success for vpsfreecz/dev-workspace workflow355130097, run46612940217,
attempt1, exact39470c642bace7a09d25194aea30100575c5efe2 at09:25:15Z on
2026-12-01. The bounded read is joined and terminal report delivered.
[Exact attempt](https://github.com/vpsfreecz/dev-workspace/actions/runs/46612940217/attempts/1).
No logs, rerun or additional verification were needed for this successful result.
Master run46613225662 remains under its existing runtime observer; its separate
result is not inferred from this success. Prior generic runtime runner-shutdown
evidence and default-package limits remain unchanged.

## Selected extension master CI passed; follow-up complete

Runtime operation `8754dc21-0e91-498b-a8c0-6566a0c52d60` confirmed
completed success for vpsfreecz/dev-workspace workflow355130097, master
run46613225662, attempt1, exact39470c642bace7a09d25194aea30100575c5efe2.
The bounded read is joined and terminal report delivered.
[Exact attempt](https://github.com/vpsfreecz/dev-workspace/actions/runs/46613225662/attempts/1).
Together with feature run46612940217 success, this closes the final extension
CI follow-up. No rerun, additional logs or checks were needed. All five final
feature heads are integrated; deployment verification and aitherdev release
remain complete. Prior generic runtime runner-interruption results keep their
recorded failed status and scoped local-verification distinction.
