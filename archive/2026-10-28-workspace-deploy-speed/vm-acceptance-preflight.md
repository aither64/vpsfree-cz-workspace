# Production VM acceptance preflight — b82c0ebb

**Final guard: source advanced; do not execute from the current checkout.**
After the successful b82 evaluation, HEAD became
`42f1711f9720b6f223155c9b6b02ee905ec31663`, tree
`c7991e19163d8cc9555002cf6ed5f9d296792734`. The ordinary diff from b82 changes
only the native integration fixture (+8/-1); VM/lock bytes are unchanged, but
whole-source/derivation identity cannot be assumed equal. No second evaluation
was attempted. The lead must assess that new source/native disposition and bind
an exact current derivation before VM release. The receipt below remains scoped
to b82; it is not current-head acceptance or a reason to revert the checkout.

Prepared read-only by implementer1 on 2026-10-29. **Execution is held.** The lead
must assess the sole owner0 native batch and release the VM separately. No VM,
package realization, build, test, watcher, deployment, integration, reservation or
lifecycle action was started by this preflight. The native batch/logs were not
polled. Session/env and retained Sol/xhigh/workspace_write match the binding.

## Frozen source and review

Runtime HEAD `b82c0ebb0eabfa40894094a887ecc1d9cf3eef94`, tree
`2dedcd6a8c923af85d7c5c30e41cae940c3a1020`; index/worktree clean before and after
the evaluation. Client lock selects `b7940de051e56a2d98f109bc8149544312bc21ba`,
`sha256-m6ZPmnXvZ4mpGi8cgMRWPYpekPKhKwndN2JuXjR9frk=`. No input changed.
Root nixpkgs is `a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4`; llm-agents is
`ea188d2f072e0ec8d5b71245e228803672801a22` (its nixpkgs is
`f20cd90e28fe0403873f473b29e42662cd86e8c4`). The complete graph remains in the
frozen flake.lock, SHA256
`71ebf471a1566cc1fd3f71633e4b08a931464653eff31740b6e8a78473bac579`.

Read [original material review](observer-revision-review-report.md),
[private projection review](terminal-effects-review-report.md),
[native fixture final review](native-terminal-sleep-review-report.md), current
state and accepted design. All four original Important findings are corrected;
the lead inspected the narrow remedies, and subsequent assigned reviews report
no new findings. This does not establish native or VM acceptance. The accepted
final-flush rule permits ordinary admitted-target activation after exact typed
normal close/continuous owner and successful source exit, with no finish flag or
resume obligation until passive destination VerifyFinished. Abnormal owner loss
remains suppressed and recovery-owned; sourceRecovered never waives exit proof.

VM blob `da2574e50941bb54bf3a30e539413f7579e2d837` is byte-identical to the VM
file at 7d91fd45: suppressed actors require finish publication, durable
suppression/no obligation/no dispatch, and independent completed-source/tool
checkpoint history; positive continuation actors still require Finished.

| Frozen fixture | SHA256 |
| --- | --- |
| nix/tests/workspace-maintenance.nix | aca3ce468ca20bbf8dc43adb8414918bd5221d2179fb00768cb297a23bbc9825 |
| test/maintenance_model.py | fcf803f8093e86e475149956f9775d48c65a8c7d3579876204ac42097e3678cc |
| test/maintenance_transport.py | 4ecd8153b796d04ece98e47e280d28da9af4834a928e945bf6079ddc5e478d96 |

## Exact final-source evaluation

The ONE allowed evaluation passed, exit0/23.698s, with offline resolution and
`allow-import-from-derivation=false`:

```sh
timeout --signal=TERM --kill-after=5s 60s nix eval --offline \
  --option allow-import-from-derivation false --raw \
  '.#checks.x86_64-linux.workspace-maintenance.drvPath'
```

- Whole-source store input: `/nix/store/hrcrzqyiyq21vc06w621ix73vbgxlwgj-source`.
  Its lock/VM/model/transport hashes match the frozen checkout above.
- Check: `/nix/store/a2jnzsfqlapp83px86v59pil3f3a00qx-vm-test-run-dev-workspace-workspace-maintenance.drv`.
- Result: `/nix/store/mzxrdi8q26p1rl2n24nar1y9j2gsfmrr-vm-test-run-dev-workspace-workspace-maintenance` (absent).
- Driver: `/nix/store/dici8fkq6di2qd06wh8wkp3z803z6gpl-nixos-test-driver-dev-workspace-workspace-maintenance.drv`;
  output `/nix/store/cym620v8i7jibmp36shkbcccl7abfwxz-nixos-test-driver-dev-workspace-workspace-maintenance` (absent).
- Evidence: `/tmp/workspace-maintenance-vm-preflight-b82.drv`,
  `-b82-eval.log`, `-b82-derivation.json`, `-b82-driver.json` and
  `-b82-packages.json` under the same `/tmp/workspace-maintenance-vm-preflight`
  prefix. Nix2.34 metadata uses the versioned `derivations` envelope.

All three package outputs are absent locally. Read-only derivation metadata binds
A/B to the same fixture launcher input and C to its distinct delegating launcher:

| Package | Derivation | Output |
| --- | --- | --- |
| A | igj85ib5cgdcvq6y641j58wlzwk0i830-dev-workspace-0.2.0-maintenance-a.drv | 58q00prhjc2fk0z1ys1whyciwbbv173z-dev-workspace-0.2.0-maintenance-a |
| B | yjvbba77pm443ff82d56mnxk6b8yl1b5-dev-workspace-0.2.0-maintenance-b.drv | q9w83mqy81rbwg83mgbd5qnif6hvnswl-dev-workspace-0.2.0-maintenance-b |
| C | aazncqy64nwhg8220xyqq1sjzpnkhk3h-dev-workspace-0.2.0-maintenance-c.drv | 6137js1l15dkbiawiyh7lw5lh6crhp1w-dev-workspace-0.2.0-maintenance-c |

All table store names are under `/nix/store/`. This is derivation identity, not
realized closure or execution proof. Historical ia1f5yf2/njvhs91r and other
source-only evaluations include older or dirty source/pins and are not final
closure acceptance. No successful old VM result is reused. The b82 source includes
the reviewed native-sleep fixture, while the VM's model inputs remain unchanged;
a future VM pass would not establish native webSearch wire equivalence.

## Read-only prerequisites and limits

`/dev/kvm` exists as a character device, readable/writable by uid1000; hardware
virtualization flags are present. No device open/ioctl or guest was attempted.
Nix reports x86_64-linux, `kvm nixos-test` features and trusted daemon2.34.9. Guest
resources are 6144MiB RAM, four vCPUs and a 16384MiB disk. At sampling, the host has
~52.9GiB MemAvailable, 64 logical CPUs and 88GiB filesystem free (91% used); `/tmp`
and `/nix/store` share that filesystem. Guest disk fits on paper; build/download
headroom is not established. Recheck pressure before the separately released run.

Configured host caches are cache.vpsadminos.org, cache.nixos.org and
cache.numtide.com. Offline evaluation proves evaluation inputs are locally
available. It does not prove remote NAR availability or every build dependency's
local presence; no fetch, NAR download, substitute query, dry-run or realization
was performed. A/B/C and the driver need realization after release. Guest
substituters are empty; additionalPaths supplies the package/source/drv inputs.
Do not infer that missing output paths are a test failure or invent a cache fix.

## Future execution contract — not released

From the exact clean runtime worktree, the existing flake export at flake.nix:121
and maintenance CI job at .github/workflows/check.yml:74 use:

```sh
nix build --no-link --print-build-logs .#checks.x86_64-linux.workspace-maintenance
```

The evaluated check requires `kvm nixos-test`. Recheck exact head/tree/cleanliness
at release; a source/input change needs a fresh receipt, not an assumed match.
No repository/machine claim or host profile switch is part of this test.

After native PASS plus lead assessment/release, launch ONE fresh operation-only
Luna/low watcher under dev-session-monitor, no reused native utility. Retained
catalog digest `495ef6620926420612ee4988e69d03a4e975e41734a1a5e3208db65fcd731db7`
selects gpt-6-luna/low and utility
`dw_af6ea530112c2a5e816254d08d217be90f4f5c713a51db96`; matching immutable TOML is
`/nix/store/7wqvb8wdy58x94nh24k0kqnagqldfhvi-dev-workspace-0.2.0/share/dev-workspace/agent-teams/utilities/verification_watcher-low.toml`.
Current roster reports effective full_access; launch explicitly
`--sandbox danger-full-access --ask-for-approval never` and verify actual policy
and both session environment variables. Reconfirm current installed policy via
the authorized session API at release; this preflight did not access the live
profile. No watcher is launched now and owner0's native batch remains sole-owned.

The released watcher owns the attached command/tool handle, complete combined
`/tmp/workspace-maintenance-vm-b82.log`, actual exit status/elapsed time, exact drv
and result artifacts. Preserve pipeline exit status if tee is used. Parent does
not duplicate log polling. No retries, edits, diagnosis, extra tests, nested
agents, deployment or acceptance decisions belong to the watcher. Report missing
tools/capacity once and use the skill's visible parent fallback, without changing
models. Earlier CLI watcher identity/quoting failures remain in historical
receipts; they are not a reason to skip the future live launch-policy check.

Warm realized VM execution is an unmeasured 10–20min planning estimate; allow
20–40min including build/substitution, with cold-cache cost unknown. Report phase
and unexpected delay rather than imposing an invented force deadline. Fixture
waits are normally120s, the failed-startup settlement180s; upstream driver default
globalTimeout is3600s. Those test-failure/guest-cleanup limits do not become live
maintenance force deadlines. Finish on actual command exit plus all ordered
subtest results. Stop/escalate on first diagnosed failure, unexpected local kernel
build, KVM refusal, disk exhaustion or any live-host effect. Release must specify
cancellation of that exact owned run; silence alone authorizes no kill. Do not
blindly rerun or add environment scaffolding.

All switch/profile/systemd/worker/portal/native/tmux actions and guest-only
barriers/signals run inside the disposable NixOS guest under developer uid1000,
private `/home/developer/workspace`, private user state and loopback synthetic
provider/token. They use real shipped controls, not mocked readiness/decisions.
The real host workspace, selected profile, sockets, systemd and lifecycle are
outside this boundary. Preserve cold/held work, selective continuation, normal
close/destination proof, post-HUP suppression/source recovery, consumed startup
replacement and terminal restoration assertions. Result must retain copied
maintenance-evidence/operations/inputs/derivation metadata and synthetic provider
evidence. Native driver/QEMU cleanup must account for only the exact owned guest;
no broad process matching, host service control or session cleanup is authorized.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
