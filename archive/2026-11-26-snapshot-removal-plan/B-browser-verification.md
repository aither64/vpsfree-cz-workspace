# PHP browser verification at 830242d

Owner: implementer1. One authorized run; do not relaunch to recover monitoring.
Current result: failed, terminal exit 1. Local VM slot returned after native
effects were verified settled. No retry or source repair performed.

- Exact clean source: `830242d322cb8762d7cd152150ab37c79ec82de6`.
- Command: `./test-runner.sh test --state-dir /tmp/vpa-b-bvpymx63 'webui#storage-backup-export'`.
- CWD: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-snapshot-removal-plan/vpsadmin`.
- Unified exec session: `95007`; receipt parent PID `2661343`, runner PID `2663914`.
- Launch: 2026-11-27 approximately 10:50 UTC. Fresh admission: 73074 MiB
  available RAM, 48268 MiB available shm, 64 CPUs; requirements 24576 MiB RAM
  and shm, 16 CPUs, 3 VMs; default 8192 MiB RAM/shm reserves fit. No oversized
  fallback. E had released its prior local guests before launch.
- Observer: explicit minimal parent fallback under monitor skill; named native
  utility could not verify this session earlier. No duplicate watcher/run.
- Receipt/input graph: `B-browser-830-receipt.json`; actual wrapped runner and
  RepositorySource: `B-browser-830-runtime-inputs.json`; complete generated
  machine configuration/store paths: `B-browser-830-derived-config.json`.
- Parent log: `B-browser-830.log`.
- Runner/guest logs: `/tmp/vpa-b-bvpymx63/os-test-webui-fd1a3b33/`.
- Config: `/nix/store/620ifi6x6prkvyy2p3441yd3dypds93q-os-test-vpsadmin-webui.json`.
- Actual repository source: `/nix/store/rz923baa344l492yijwqph66l2fqcd1c-source`.
- Initial clean flake source: `/nix/store/8sdxaf73pbdy6zc65mrwb5ka5f15dhb9-source`.
- Runner wrapper: `/nix/store/5i0knn6xcgj3j9x989rmxp0nf8r30d84-test-runner`;
  Ruby implementation: `/nix/store/33m7zqaxlkby67k1ppvq06q8vm6m3wlr-test-runner`.

Preparation completed with no unexpected local kernel build. Services booted;
initial API 503 responses resolved during ordinary readiness wait. Node1
registration/refresh and storage fixture setup succeeded. Actual Playwright
example began at 11:04:09 UTC (12:04:09 local). Guest Playwright command has
1800-second bound; this does not bound the entire preparation/fixture run.
Command output is captured until return, so no per-browser-test result yet.

Coverage intended: existing PHP storage/member/admin behavior plus new removal
preview, full inventory, first acknowledgement/Continue, distinct final unchecked
confirmation and Back in EN/CS at 1280x720 and 390x844. New flow never submits final
deletion on shared fixtures. No source/guest edits, extra server, production access,
push, retry, or second local runner performed.

## Terminal result and first cause

Runner terminal at 11:14:24 UTC, exit 1; total 1442.85 seconds. The Playwright
example ran 569.33 seconds, script including fixture setup 1151.48 seconds.
Two tests passed, one failed and one did not run. The new removal test was skipped
by the serial suite, so its EN/CS desktop/mobile flow remains unverified.

The first failure is the existing administrator cleanup localization test at
`tests/playwright/webui/specs/storage-backup-export.spec.cjs:415`. Its final
locale is Czech, but the shared `logout()` helper at `lib/pages/auth.cjs:57`
expects `/Logout \(test-admin\)/`; the actual control is
`Odhlásit (test-admin) ⯆`. The helper also expects English `Log in` afterward.
This is an exact browser-harness locale assumption, not evidence of failed
preview/removal behavior. The new removal test ends in Czech too, so its teardown
has the same latent mismatch. No application change is indicated by this evidence.

Full first-failure context is in the retained test-runner and services-shell
logs. The runner printed screenshot/trace paths inside the guest result directory
`/tmp/vpsadmin-webui-playwright-results-storage-backup-export/`; ordinary native
cleanup removed guest disks, so those binary guest artifacts are not retained
on the host. Textual error context was dumped into the host test-runner log.

## Native effects and resource return

`B-browser-830-native-terminal.json` records the terminal audit at 11:15:55 UTC:
parent/runner/evaluator and recorded services/node1 QEMU PIDs all absent, no
state-owned qemu/virtiofs/ruby/nix-build processes, no socket paths, and state
`.lock` acquired nonblocking and released. Node2 was prepared but not started.
Shared memory availability returned to 48268 MiB; RAM availability 73149 MiB.
No pending unified exec cell or shell operation remains. Source stayed clean at
the exact tested head. The lead was sent terminal evidence and the local slot
was explicitly returned. This does not close or stop the development session.

## Narrow source correction after the failed run

Lead-authorized correction committed as
`d5c30654e8f0b89a602f730cbce41d3a2e4f155a`, parent the exact tested
`830242d322cb8762d7cd152150ab37c79ec82de6`. Only
`tests/playwright/webui/lib/pages/auth.cjs` changed: four existing expectations
accept the exact supported English/Czech labels (`Logout`/`Odhlásit`,
`Log in`/`Přihlásit se`). Form selectors, account identity assertions,
authentication steps, roles, timeouts and browser coverage remain unchanged.
The related post-login label assumption was corrected because User.language
persists after logout. Product source and E scenario/API/exporter/flake inputs
are byte-unchanged relative to the failed run.

Node syntax and whitespace checks passed. A focused local check used the actual
pinned Chromium and shared logout helper against rendered controls in four
English/Czech administrator/member cases, with an actual click and post-logout
login control assertion. All passed with zero navigation/network/server. This
proves the localized helper/locator boundary, not full OAuth or VM behavior.
Command:

```sh
nix shell --inputs-from . nixpkgs#nodejs --command env NODE_PATH=/nix/store/b9k6zylakghq15c2363q8vyf4vfxqb4c-vpsadmin-webui-playwright-node-modules/lib/node_modules node /tmp/B-auth-locale-smoke.cjs /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-snapshot-removal-plan/vpsadmin
```

The initial temporary synthetic-redirect harness failed before the helper
boundary; it was replaced with the smaller no-navigation check above. No product
or environment repair was made for that smoke fixture.

Normal hooked commit via `nix develop .#vpsadmin --command git commit -F
/tmp/B-auth-locale-commit-message.txt` exited 0. Required precommit hooks passed;
commit-message hooks passed with advisory width warnings (repository <=80-column
rule preserved). Log: `/tmp/B-auth-locale-commit.log`. Clean worktree/index verified,
index window explicitly returned. No browser/VM retry launched. Lead targeted
step-9 inspection and later explicit rerun release remain prerequisites; E's next
local storage run is scheduled before B's browser rerun.

## Authorized browser run at fb1a387

Lead released one whole-script run after E's native resource return. Exact clean
source: `fb1a387147397654addfa6a1d4369eb6ee56e14f`. The accepted bilingual auth
correction is in ancestor `d5c30654e8f0b89a602f730cbce41d3a2e4f155a`; fb1 adds only
covered-endpoint YAML. Earlier 830 failure evidence above is retained unchanged.

Command: `./test-runner.sh test --state-dir /tmp/vpa-b-_1v3vv7y 'webui#storage-backup-export'`.
Unified exec session `54126`, parent PID `3380378`, runner PID `3380388`. Started
2026-11-27T12:25:52 UTC. Fresh launch capacity: 71544 MiB RAM, 48268 MiB shm,
64 affinity CPUs; metadata requires 24576 MiB RAM/shm, 16 CPUs and 3 VMs. Both
8192 MiB reserves fit. No overrides, competing local VM or oversized fallback.

Current observation uses the explicit parent fallback: current installed package
`/nix/store/6j7rpx2j176blr46602kzzpb8ycm1mwp-dev-workspace-0.2.0`, catalog
`4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`, specifies
Luna/low/full access/max1, but the available delegation tool cannot bind its
named native utility identity. No watcher or duplicate command was launched.

Evidence: `B-browser-fb1-{receipt,flake,metadata,runtime-inputs,derived-config,native-checkpoints}.json`
and `B-browser-fb1.log`; native logs in `/tmp/vpa-b-_1v3vv7y/os-test-webui-fd1a3b33/`.
Actual RepositorySource: `/nix/store/rf3lwpjabf5q1cpm1850lmkfpn4mwfiz-source`,
verified matching source hashes. Generated configuration:
`/nix/store/nkd970a85dw29afqb6ahb6fh6zjfpfgj-os-test-vpsadmin-webui.json`.
Full flake graph and derived machine paths are retained, without relabeling old
84/830 receipts. Preparation completed; services/node fixtures are in progress.
No terminal browser or product outcome yet. The 1800-second guest browser bound
is unchanged and is not a whole-run timeout.

### fb1 terminal failure and native return

Terminal exit 1 at 2026-11-27T12:56:52 UTC: total 1859.65 seconds, native runner
1841.87 seconds, script 1220.87 seconds, browser example 589.88 seconds.
Playwright reports **3 passed / 1 failed**. The prior bilingual admin cleanup
case passes, proving the accepted auth label correction through the real VM.

The new removal case fails before preview at `storage.cjs:69`, called from
`storage-backup-export.spec.cjs:429`: `openDatasetEdit()` expects English
`Edit dataset`, while the actual persisted-Czech page is `Upravit dataset
webui-storage-manual-create`. The preceding bilingual test ends in Czech; the
new test opens the dataset before its locale switch. No removal product failure
or successful new-flow coverage is established. Source/options form displayed
correctly in Czech in the error context. No final removal was submitted.

First failure and full textual page context: `B-browser-fb1-first-failure.log`.
The guest reported `test-failed-1.png` and `trace.zip`; these binary guest paths
were not copied before ordinary native cleanup removed guest disks. Original
native logs remain under the recorded state directory; the 830 failure and logs
remain separate.

Native return audited at 12:57:18 UTC in `B-browser-fb1-native-terminal.json`:
all eleven known parent/runner/evaluator/QEMU/virtiofs/image-builder PIDs absent;
no matching native process, active Unix socket or state socket path; run lock
acquired nonblocking and released. No observed state FD. FD inspection of 733
unrelated privileged process directories was unavailable; read-only sudo
refused because a password is required. Every known operation process ended.
Available RAM 76726 MiB/shm 48268 MiB. Exact source remains clean fb1.
Local VM slot explicitly returned to lead. No source edit, retry, new VM,
production operation or lifecycle action. Related helper diagnosis follows
read-only; source mutations are held for E's immutable-input boundary.

### Committed locale and host-artifact correction

Lead accepted the coherent three-path correction after the related-call-path
audit. Parent fb1 -> `6dd2e06b51ee54ee57e9e115e849717a6223094e`; exact receipt:
[B-locale-artifact-fix-receipt.json](B-locale-artifact-fix-receipt.json). The audit
covered the new test, fixture shape, auth, dataset navigation, form selection and
submission, actual PHP gettext and compiled Czech labels. Only the dataset edit
heading was still English-only, including the CS-to-next-viewport transition.

Changed source: shared storage helper accepts actual EN/CS headings; existing
removal case uses testInfo.outputPath for twelve full-page options/review/final
unchecked PNGs; only its outer Ruby example archives the complete result directory
with declared gnutar and public services.pull_file, then copies outside shared-dir
before native cleanup. Host target: `<fresh-state>/os-test-webui-fd1a3b33/`
`webui-storage-backup-export-artifacts.tar`. Export errors preserve an original
browser failure, and fail an otherwise successful test. No product copy or flow,
roles, assertion, timeout, serial setup or four-case coverage was changed.

Quick batch passed: actual PHP-rendered EN/CS forms and actual shared helpers in
pinned Chromium, eight incoming/target-language and viewport combinations,
including options/defaults, inventory, acknowledgement, digest, final unchecked
confirmation and Back; public Machine#pull_file/SharedDir local-filesystem boundary
four success/failure combinations including complete archive retention and original
exception precedence. JS syntax, Nix parse/format, embedded Ruby syntax and
whitespace passed. These are local locator/form and transfer-boundary checks,
not VM, live session-state, backend or visual acceptance.

All required ordinary hooks passed; commit command session40366 terminal0. Clean
index/worktree and exact API/PHP/runtime/exporter/E-storage/flake-lock source
object equality to fb1 recorded. No migrations or history rewrite; no push,
release, deployment, external use, new VM or lifecycle action. Index/window
returned. Lead owns final narrow inspection and resource scheduling. E owns the
next storage VM slot. Actual exact-final-head removal browser matrix plus visual
inspection of all twelve host originals remains pending.

### Final 6dd browser admission hold

Lead released one unchanged whole browser script at clean exact
`6dd2e06b51ee54ee57e9e115e849717a6223094e`, subject to conservative fresh admission.
The first sample had RAM 60657 MiB and shm 33256 MiB. Each must be at least
43008 MiB; shm is 9752 MiB short. Another native runner/guests were visible.
No B command, fresh state directory or guest was launched, no fallback/override
was used and no foreign process was touched. This is a resource wait, not a
failed check. Receipt: `B-browser-6dd-admission.json`; lead notified.

### Exact 6dd failed CI attempt: removal browser did not launch

Inspected terminal CI [46005078324 attempt 1](https://github.com/vpsfreecz/vpsadmin/actions/runs/46005078324/attempts/1),
workflow 228803702, job 140526096243, runner gh-runner3, exact
`6dd2e06b51ee54ee57e9e115e849717a6223094e`. Downloaded normal artifact
15230948768 (`vpsadmin-test-logs-46005078324`), 861 log/text members. Raw metadata,
job log, ZIP, extracted logs, hashes and declared-lock/native-input limitations
are in `.ci-b-46005078324/diagnosis.json` and its sibling files. No tar/PNG
members exist. The older A applicability snapshot is retained unchanged.

Per-script native evidence, rather than aggregate status, establishes four
WebUI scripts succeeded: vps-user-ops, admin-cluster, incident-escalation and
support-pages. The next script, vps-admin-ops, reached its fifth case at
`specs/vps-admin-ops.spec.cjs:239` (admin replace). Its 1800-second command
timed out. Source node chain 89 / transaction 337 last starts
`osctl -j ct send state --clone --no-start --no-restart --no-consistent 40`.
Node osctld received `ct_send_state`; destination received `receive_incremental`.
No completion is shown, and chain 89 remains queued at progress 10 of 20.
The retained logs do not establish the underlying reason for the transfer stall.

Citations under extracted `os-test-webui-fd1a3b33/`: `test-runner.log:26935`
first command timeout and chain; `services-shell.log:4791` last Playwright
case progress and `:4801` protocol timeout; `node1-shell.log:1857` transaction
337 command and `:2650` osctld send state; `node2-shell.log:2186` destination
receive_incremental. This existing spec/helper, VPS API operations and node
send-state source are byte-identical to initiative baseline 99207a8; the receipt
records exact objects. This identifies an existing execution path, not a proven
baseline-versus-environment root cause. No snapshot-removal action was reached.

Fourteen later scripts fail the unchanged 900-second global idle precondition
on the same chain 89. For storage-backup-export, see `test-runner.log:27208`: the
example fails before Playwright, so all four browser cases and all four internal
locale/viewport removal paths are unrun. Its ensure-export correctly reports
missing result directory and preserves the original idle exception. No twelve
originals were created, and no successful host-archive export is reported.
`services-shell.log:266421` records the failed archive command. The declared
CI upload includes only log/text files, without tar or PNG export.

Captured native paths include config
`/nix/store/hqfws7xyjh5pn4vbgjrx8k414akw2mnm-os-test-vpsadmin-webui.json`,
Playwright suite `/nix/store/wmr1lfdmim41iw3p1qjn0llb8y2979vi-vpsadmin-webui-playwright-suite`,
pinned browser, runner/osvm and machine system/kernel paths. Full actual remote
RepositorySource NAR/config JSON/closure graph is absent from this log/text
artifact; the exact head's declared flake lock is saved separately. These are
not substituted for full actual-input proof. CI cleanup step succeeded; remote
native resources were not independently audited through a host interface.

Lead accepted this bounded diagnosis and assigned deeper transfer/intersection
analysis to implementer0 using the existing artifact. No B source/harness/timeout
change or CI rerun is justified by these logs. Smallest feature check remains
one unchanged whole storage-backup-export script with fresh isolated fixtures,
after safe admission and lead release, followed by inspection/display/linking of
all twelve host-original PNGs with exact head/run/hash manifest. Local browser
verification remains parked; no resource polling, VM, watcher, rerun, foreign
mutation or source change occurred during diagnosis. Prior 830/fb failures and
accepted separate five-example storage verification remain distinct.

### Bounded selected-script footprint proof

At exact 6dd, the selected storage-backup-export runtime starts only services and
node1: 8192 MiB each, 16384 MiB total guest RAM and shared-memory backing, plus
host overhead. This does not establish the preparation-inclusive maximum. Lead
accepted runtime-two / overall-unknown and retained declared three-machine
24576 MiB metadata, default reserves and the existing admission threshold. No
smaller total budget or launch waiver follows.

Source citations: `tests/suite/webui.nix:16` imports remote-common with
manageCluster false; `tests/suite/storage/remote-common.nix:3575` gates the common
three-machine before-suite hook on manageCluster. The applicable hook at
`webui.nix:609` calls preparation at `:497`, which explicitly starts services and
node1 and uses the default no-op component preparation at `:511`. Fixture seeding
at `:269` runs Ruby within services. The selected override at `:5099` calls only
storage runtime setup at `:285`, whose host commands target node1 and finish by
restarting nodectld there. The explicit node2 startup at `:105` belongs to
migration/admin-ops preparation, not the selected path. Browser and archive
operations use the existing guests.

`tests/machines/cluster/mk-cluster.nix:6` sets default node bootMemory8192,
applied at `:73`; services uses memorySize8192 at
`tests/configs/nixos/vpsadmin-services.nix:249`. Pinned OsVm machine.rb initializes
running=false around174, starts QEMU only in start223–310, and uses shared-dir
backing in /dev/shm through common QEMU arguments around1014. prepare_disks1260
only copies/truncates managed disk files.

Pinned test-runner TestEvaluator initialization49 builds complete test JSON
synchronously, then instantiates all configured machines around70; start_all142
is an explicit method not invoked by this script. TestConfig build32–36 invokes
public Nix building for complete JSON/dependency closure before initialization.
All three configured machine images can therefore remain preparation inputs. The
bounded read did not establish maximum concurrent Nix image-builder guest/RAM/
backing demand on cache misses. Overall maximum remains unknown. Architect owns
any further public preparation-boundary planning; B stops source expansion and
retains browser ownership without build/test/VM/capacity polling.
