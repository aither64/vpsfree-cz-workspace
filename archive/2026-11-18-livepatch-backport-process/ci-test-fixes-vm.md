# Focused VM verification of the staging test fixes

Result: **failed; not ready for publication preparation**. The Prometheus
selector passed. The watchdog selector failed in its backpressure example;
the lean-guard budget/cleanup case and dependent dispatch case passed.
No retry, source edit, push, merge, batch refresh or additional selector was
performed. Root owns the next diagnosis/scope decision.

## Source, owner and admission

- Verified session: `2026-11-18-livepatch-backport-process`; implementer1 retained
  implementation purpose and workspace-write access were checked.
- Reviewed/tested head: `ed342c5cb4df8e087c3de2665bc866303e8630a3`.
- Tree: `763f91cd5733e81dd8b471f72c48fa1461e9214c`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-ci-test-fixes`.
  Git status was clean before and after verification; head/tree unchanged.
- Normal stable CI configuration: `VPSADMINOS_CONFIG=` plus
  `tests/test-configs/ci.nix`, tag `ci`.
- Fresh short batch root: `/tmp/lpvm.a8pelm`; separate fresh `p` and `r` states.
- Preflight had about 56 GiB available RAM, 35 GiB available shared memory,
  50 GiB available disk, 64 available CPUs and usable KVM. One unrelated
  pre-existing QEMU was preserved. Runner resource admission/prebuild receipts
  are in each console log; no custom capacity overrides were used.

The single fresh native-only watcher was
`/root/implementer1/vm_test_watcher`, launched with fresh context,
`gpt-6-luna`/`low`. The selected installed package was
`/nix/store/fk7yl24hc06qs5rh82x81nmbdqh4i25c-dev-workspace-0.2.0`, schema-6
catalog digest `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`.
Its utility was `dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46`, with
`danger-full-access`/`never`, outside the retained team roster. This was the
monitor skill's member-owned native fallback; no runtime operation was created.
The watcher owned command launch, complete logs and polling. Both prebuilds
completed without an unexpected core Linux kernel build; the watchdog
prebuild's `linux-6.12.119-modules.drv` was a modules artifact.

## Exact commands and outcomes

Each selector was first checked using:

```sh
env VPSADMINOS_CONFIG= ./test-runner.sh ls --test-config tests/test-configs/ci.nix -t ci -- 'prometheus/exporters#kernel_protection'
env VPSADMINOS_CONFIG= ./test-runner.sh ls --test-config tests/test-configs/ci.nix -t ci -- 'rtnl-watchdog'
```

Each listing exited zero and emitted exactly its requested selector. The
second listing/test followed the first test's successful terminal result and
closure. The VM commands were:

```sh
env VPSADMINOS_CONFIG= ./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir /tmp/lpvm.a8pelm/p --jobs 1 --prebuild --stop-on-failure --fresh -t ci -- 'prometheus/exporters#kernel_protection'
env VPSADMINOS_CONFIG= ./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir /tmp/lpvm.a8pelm/r --jobs 1 --prebuild --stop-on-failure --fresh -t ci -- 'rtnl-watchdog'
```

| Selector | Command interval, Europe/Amsterdam | Command duration | Runner duration | Terminal result |
| --- | --- | --- | --- | --- |
| `prometheus/exporters#kernel_protection` | 2026-11-28 18:47:51–18:55:44 | 473 s | 283.71 s; script 277.64 s | exit 0, `expected_success`; all four examples passed |
| `rtnl-watchdog` | 2026-11-28 18:56:23–19:03:20 | 417 s | 343.07 s | exit 1, `unexpected_failure`; eight of nine examples passed |

Exact argv/cwd/head/tree/start/end/exit receipts are
`/tmp/lpvm.a8pelm/{p,r}.receipt.json`; listing receipts/logs are beside them.
Selection manifests are:

- `p/prebuild-20261128-1920486-rv4vdh/selection.json`, one test ID
  `fc219c77a2921cabdbdd75ca9ec23471681235307164417f69cf928131f43815`.
- `r/prebuild-20261128-1986833-wj0oou/selection.json`, one test ID
  `23b32eea9710b3aa3d9ecc553696fb595bbb0222fac4dc9d7cd04a932429c727`.

Both generated VM configurations used kernel
`/nix/store/vpsm82445hs0kq75j6c6pjn4iqwilgbk-linux-6.12.119/bzImage`.
The actual generated scripts match the reviewed source: Prometheus script
SHA256 `255fddc048fb70ab06f4acb562355d0eeb2c299ac353946f0357b5ec873a0a69`;
watchdog script SHA256
`9b5fd71dbf8210bdec5106865f49b37a0d5b347c1347426660bb3abdace95437`.

## Acceptance evidence and first failure

Prometheus artifacts are in
`/tmp/lpvm.a8pelm/p/os-test-prometheus__exporters-f3b2030a/`.
`test-runner.log` records all four successful examples. Its guest shell log
shows absent primary monitor configuration and unchanged `absent` digest,
livepatch declarations without primary samples, isolated fake required=1,
loaded=0, transition=0 and livepatch monitoring-success=1, successful namespace
separation, isolated launcher termination/state removal and final monitor
digest preservation. Native VM shutdown completed successfully.

Watchdog artifacts are in
`/tmp/lpvm.a8pelm/r/os-test-rtnl-watchdog-03a6edae/`. The first causal command
ran at 18:59:43 and exited one at 18:59:49 after 5.84 seconds:

```text
COMMAND: python3 /etc/rtnl-watchdog-test/fixture.py backpressure
STATUS: 1
File "/etc/rtnl-watchdog-test/fixture.py", line 370, in backpressure
  distress = until(lambda: (row if (row := read_state(watchdog.state)) and row['state'] == 'distressed' else None))
File "/etc/rtnl-watchdog-test/fixture.py", line 34, in until
  raise AssertionError('condition timed out')
AssertionError: condition timed out
```

This is example 5/9, `keeps fresh state and single-flight admissions with
undrained output`. No cause beyond this retained failure was investigated.
The existing default script continued its own examples 6–9; no external
retry/additional selector was launched. Example 7, lean guard, succeeded in
102.7 seconds; its guest command returned zero in 102.68 seconds. Its result
contains two measured cost windows, missing-guard exit 64, distinct old/new
identities, and the guarded restart/stop results. The unchanged source returns
that result only after its cleanup `finally`, and the passing Ruby example
also validated the final `lean_guard`/`returned` current-journal marker.
Example 9 dependent dispatch returned its scenario and passed in 82.74 seconds.
Those passing cases do not turn the complete selector's exit one into success.

## Teardown and evidence hashes

Both owned list sessions (55732 and 46825) and test sessions (38067 and 24271)
were joined. Native logs record Prometheus shutdown/exit/destroy by 18:55:44;
watchdog stop began 19:03:13, QEMU exited zero and destroy completed 19:03:20,
with no kill signal. No remaining process command line referenced the unique
batch root. The only remaining QEMU was PID 1865421, started before preflight
at 18:38:47 and left untouched. Closure receipt:
`/tmp/lpvm.a8pelm/closure.json`, SHA256
`0208fe010433998702f81b0c28a750fd54929e4f0c2547967a59f30379a1ab6f`.
There are no still-running owned operations or uncertain command effects.

All hashes below are SHA256. Paths are relative to `/tmp/lpvm.a8pelm`.

| Artifact | Hash |
| --- | --- |
| `p.console.log` | `036eb28846e81bb3c77b3e277359de3572c501c8faa2086d10ccfdc5014221e0` |
| `p/.../test-runner.log` | `8369267ecaef17d4775fdd2f0dd028cb4a180cab01200b613a780b22f02f1eec` |
| `p/.../test-result.txt` | `c4082f695341e9f5b5067470d12140c72c93b67460c2efe4ea1ddf0da874045e` |
| `p/prebuild-.../selection.json` | `cb4ea15a53829d1a3544f5ae1d7a82fd55ba9e7e5a96a15a5a98fbf00178e1ab` |
| `p/.../config.json` | `08568ccb62d9b7fa1cb184a6e7ad7dd039e9b2485d590db7b182b53b73bc9a5a` |
| `r.console.log` | `71c69ce1c2c2e3420e488be311e9ff1a6b740ea30143aebd0992f9f802810254` |
| `r/.../test-runner.log` | `e99bac0748109a08d873bda28a89d984b8f0c0e34a3542c092798abbc5a9d065` |
| `r/.../machine-shell.log` | `a237990884d7ed7c3894329735fd9c6dd28a1f470cb498a303a76b1a655e7ab5` |
| `r/.../test-result.txt` | `1cea175f0ffc0dc88366e5e19946b2e7bf4280ed4a52167048f271cc79df305c` |
| `r/prebuild-.../selection.json` | `ed050d1f3c5883ce01198ca196f5a1a6d65c66af1fda60630be49435b1d501d8` |
| `r/.../config.json` | `56f8888292c7e695db31fd3fec25625facb7e45858f112346a5765cba2e2896a` |

Generated configuration store paths:

- `/nix/store/1c91m2jxrqmvpfwx0l6sx3s3mgmg5ryb-os-test-prometheus-exporters.json`
- `/nix/store/9zikvj2g4k869k4j2h520fpyvd6wjj2q-os-test-rtnl-watchdog.json`

CI test-config SHA256:
`915be1cb40b8c99026341770d4937ebbe190d4fd8bb9e1608b99da9d2c4ab670`;
flake.lock SHA256:
`94f07358fff1c38dcaa0edac36f8d5eab63e92c009c20970c98d73d690ac1039`.
Raw artifacts remain retained locally. No session or utility lifecycle action
was performed.

Session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
