# VM failures: retained diagnosis and caused correction

The first-attempt sections below are historical at `17477308`; the corrected
short-state result and current fixture-only successor follow at the end. Do not
execute the historical command against the new head.

Date: 2026-12-30. Owner: implementer0. Source/index remain parked at
`17477308cbf95265725bc7b27f7a21acde57694c` (accepted feature head, unchanged).
Base/history/migration inventory remains the original one-commit package; this
follow-up changes only external evidence/check preparation, not project files.

## Result and exact cause

- Lead-owned monitor `786e932f-8482-4864-946e-a3fbeb18928b`, runtime-local service
  `f2de3773-f735-532a-bb4e-b356d2b3daeb`, returned exit 1 / 585310 ms.
- Failed attempt: `vm-osctld-restart.ZHtNwMEm` in this initiative directory.
  Whole parent `osctld/restart`: unexpected_failure after 566.23 seconds.
- `state/os-test-osctld__restart-b891f158/test-runner.log:70353-70385` shows
  `ensure_ready -> machine.start -> shell_instances.each(&:prepare)` failing in
  the tested `OsVm::Shell#prepare`, `shell.rb:52`, at `UNIXServer.new`.
- Actual first socket:
  `/home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart.ZHtNwMEm/state/socks/ac42ba44129c400a-shell.sock`
  is **136 bytes**, rejected by Ruby's 108-byte Unix socket limit.
- The script failed in 0.02 seconds, before QEMU/virtiofs spawn, guest boot,
  terminal client creation, or feature assertions. Machine log records start and
  rollback kill at elapsed 0.0 seconds, `SIGNAL: NONE`; no boot-launch receipt.
  This is a host launch-layout failure, NOT a failing ct-top assertion or a pass.
- Most parent time was dependency preparation, notably host-test QEMU 11.1.2.
  The build list/log shows Linux module packaging/shrinking, not a local build
  of the selected Linux kernel derivation. Kernel output is retained below.

## Immutable inputs and roots retained

All short names below denote exact `/nix/store/` paths.

| Item | Exact store basename / derivation |
| --- | --- |
| Captured source | `g897gf929lqp996fh4pcp04x2kv0xd2v-source` |
| Source wrapper | `bk7gd2cbwrnyyfmr9dqf92hiic8hcg4r-test-runner-repository-source` |
| Source wrapper drv | `xr0ndi04hgvby9v223d2lc6jbnl1cb5y-test-runner-repository-source.drv` |
| Runner | `3827ddd0z3z7nv10z8gabh4n8cq1r6vd-test-runner` |
| Runner drv | `1sgjzpxkljm6a99l56pm4c9a5s0r17x9-test-runner.drv` |
| Test configuration | `9qv18fhswl9ksrxjpwm6j0mxp9y3gf3c-os-test-osctld-restart.json` |
| Test configuration drv | `vy1xzdfcjgfslvl9707xa72xyplkni07-os-test-osctld-restart.json.drv` |
| Guest system | `637a1218az79vjhcl9dnyvhg9bkgkj38-vpsadminos-system-vpsadminos-26.11.git.1747730` |
| Guest system drv | `jqy96abb1p8j9zfciqaxgdjnwjm4sfml-vpsadminos-system-vpsadminos-26.11.git.1747730.drv` |
| Tested OsVm | `8h8cf9hxdranhq53j2bci4s1dxffrlhy-osvm` |
| Kernel | `yd8vr55i75d00qfjyaymy5niq9wjqf5x-linux-6.12.123` |
| Kernel drv | `6bbgx0fx1hkljwavq1k7m38pr8lnjszk-linux-6.12.123.drv` |
| QEMU | `fi1gf6rvjsy2pr4awk7hry63p7g0x71h-qemu-host-cpu-only-for-vm-tests-11.1.2` |
| QEMU drv | `56dxnk73k92bjynjfakddgq2hl40q003-qemu-host-cpu-only-for-vm-tests-11.1.2.drv` |

- Existing attempt `gcroots/test-runner` pins the exact runner.
- Existing state `config.json` is a registered root for the exact config and
  guest closure (including kernel, initrd, squashfs, QEMU and virtiofsd).
- The invocation-owned temporary source root was normally removed on exit.
  Diagnosis explicitly rooted the already-valid source wrapper at
  `gcroots/repository-source`; it transitively pins the captured source. No build
  was performed by this root registration.
- `evidence/store-roots.log`, `derivations.json`, `kernel-derivation.json`,
  `path-info.json` (NAR hashes/sizes), `test-config.json` and
  `config-requisites.txt` retain identity, derivation, output and root receipts.

### Important source qualification

Private-index verification proves captured **tracked content and executable modes
match the exact accepted commit**. It does NOT prove a pristine commit-only input:
this path snapshot also contains ignored local spec-environment artifacts:
`.gems/`, root and `osctl/Gemfile.lock`, `libosctl/ext/libosctl/Makefile`,
`native.o`, and both local `native.so` copies. Under RepositorySource semantics
this snapshot is dirty=true. `.git` is intentionally excluded from extra-file
classification. No artifacts were silently removed or changed.

`evidence/source-identity.log` records both the successful tracked comparison and
this qualification; `source-extra-paths.txt` records the seven extra paths.
The initial no-extras assertion failed and was corrected to
this qualified identity, not relabeled a clean snapshot. A subsequent IFD-disabled
Nix evaluation proves current worktree flake outPath still equals that exact
captured source. `flake.lock` SHA256:
`14c340137113c59143af6dd0e223699a32268a255b0a543185a5d299e7ed3c66`.

## Quiescence and artifacts

- Lead's terminal report accounts for the original parent/monitor operation.
  No independent monitor query, watcher, poller or duplicate attempt was started.
- At 12:24:35Z and again **12:33:48Z**, all-visible executable-aware process
  inspection found no QEMU/osvm/test-runner/virtiofsd/nix-build runtime. No attempt
  sockets, socket listeners, mounts or held locks were found. No unrelated
  process/service/mount was stopped or altered.
- All implementer-owned command handles have completed; pinned-command list is
  empty. The non-VM socket probe removed its own directory, sockets and logs.
- Failed `machine-sda.img` is a sparse 10737418240-byte file with **0 allocated
  blocks**. Guest never started: no guest containers/ZFS/service cleanup is due.
- Retain now: original driver/build/raw runner/machine/shell logs, result,
  config root, runner/source roots and compact `evidence/` (~528 KiB). Raw runner
  log is ~5.3 MiB. `evidence/SHA256SUMS` records retained log/receipt hashes.
- Releasable after lead accepts the evidence: failed sparse disk, unheld `.lock`,
  and private audit index. Do not remove the old state/config root or Nix roots
  while needed to retain exact failed inputs. Once a corrected attempt pins the
  same inputs and evidence consumers finish, implementer0 can release redundant
  old roots/state with explicit quiescence. Nothing from this failed attempt has
  been deleted during diagnosis.

## Corrected command and bounded validation

Only the runtime state location changes: a private canonical
`mktemp -d /tmp/cttop.XXXXXXXX` directory, supplied DIRECTLY as `--state-dir`.
Long initiative directories remain suitable for logs and GC roots. An attempt
`state` navigation symlink points to the short directory but is NOT passed to the
runner. `/tmp` is disk-backed `/dev/vda1`, not tmpfs; 228288 MiB free at 12:33:48Z.

`vm-socket-path-check.rb` uses the exact tested OsVm classes without constructing
or starting a VM. It reproduces the 136-byte rejection, then successfully binds
all three actual `Shell#prepare` sockets at **53/54/54 bytes** and the default
`vmSharedDir` socket at **62 bytes**. It closes/unlinks every probe and removes
its own directory. Raw result: `evidence/socket-path-check.log`.

Prepared, **NOT EXECUTED**:

```sh
/bin/sh /home/aither/workspace/ai/vpsfree.cz/work/2026-12-30-ct-top-reconnect/vm-osctld-restart-short-state.sh
```

Script SHA256:
`2502d2be87ecbc7a50ac9ba2df8bd33118b8471b9b304cb613af65ceda9d5249`.
`/bin/sh -n` passes; receipt: `evidence/corrected-command-check.log`.
The script is the exact proposed command for lead inspection/one registration,
not a replacement runner/tool refactor. It:

1. Guards exact accepted HEAD, clean Git source/index, no VPSADMINOS_CONFIG
   override, and current flake outPath equality to the retained failed input.
   A changed snapshot FAILS before creating an attempt; do not silently substitute
   a newly cleaned input.
2. Reuses the exact valid runner; creates new attempt-owned roots for that runner,
   the same source wrapper and expected config. Does not rebuild the runner.
3. Records long attempt/short state mapping and immutable identities, retaining
   them on every outcome. No cleanup trap can remove possibly live resources.
4. Executes the SAME whole parent with unchanged flags/resources/inputs:
   `test --jobs 1 --state-dir "$short" --no-destructive --timeout 900
   --stop-on-failure --verbose 'osctld/restart'`.
   One guest, 4 vCPU, 8192 MiB RAM/shm, 10G disposable disk, attempts=1,
   default script only, testScriptJobs=1, cost=10. No new retry, timeout increase,
   test/assertion changes or host daemon/ZFS operation.

### Cleanup ownership for proposed corrected attempt

Lead owns single monitor registration and active-parent observation. Implementer0
owns terminal diagnosis/accounting and artifact disposition after lead acceptance.
Keep the short directory intact until the parent and all guest/tool processes are
terminal, mount/socket/lock checks are quiescent, and required logs/PTY/boot/config
receipts have been retained in the long attempt directory. Verify actual config
matches the expected config; if not, preserve it and escalate changed input rather
than claim equivalent proof. The long attempt config root must remain valid before
releasing short state. Then release only that recorded, private short tree and
unneeded attempt-owned disk/roots; remove the navigation link only after retention.
No automatic trap, broad /tmp cleanup, guest kill, retry or watcher is proposed.

## Handoff / remaining gap

No application or test-source fix is indicated: the guest/feature was not reached.
The inherited exact-head 314/0 specs and lint receipts stand; they were not rerun
for this state-path-only correction. Real whole-parent VM/PTY proof and opt-in
finite namespace checks remain gaps. No history, migrations, protocol, schema,
pins, merge or deployment changed. Next dependency: lead accepts this failure
packet/input qualification and corrected command, then alone registers one
corrected isolated attempt. Implementer0 retains diagnosis and caused-fix ownership.

## Corrected short-state attempt: retained actual cause

- Lead operation `c422ad62-2831-4fdb-b31b-a0a85af41db5`, service
  `workspace-session-672317f8-1b0e-5bad-826e-35064cd2d90f.service`, attempt
  `vm-osctld-restart.iDMoZonc`, host state `/tmp/cttop.CYIH4NHH`, returned
  exit 1 / 574811 ms at **2026-12-30T12:47:45Z**. Whole parent 564.17 seconds,
  default script 530.97 seconds. Seven of eight examples passed; JSON restart
  example passed 25.15 seconds, interactive example failed 2.49 seconds.
- Lead-owned host-only retention `06541065-2fca-414d-9265-c88a6a2fc312`
  passed exit 0 / 5204 ms at 12:51:13Z. Complete selected regular-file evidence
  is shared under `vm-osctld-restart.iDMoZonc/terminal-retained/`. All 22
  SHA256SUMS entries pass. No disk/socket bytes were copied or state removed.
- `state/test-runner.log:21-23`: `job ct-top-terminal exited before becoming
  ready with 1: ruby: No such file or directory --
  /nix/store/a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb (LoadError)`.
  `state/machine-shell1.log:173-180` records that exact guest Ruby command and
  status 1 at 13:45:19 +0100. The helper never loaded: no `PTY.spawn`, interactive
  `osctl ct top` process, or interactive reconnect assertions were reached.
- Read-only requisites of actual booted guest `637a1218...1747730` exclude that
  helper, although it exists on the host. Full query is retained in
  `vm-corrected-guest-requisites.txt`. Host helper SHA256 is
  `d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af`.
  Root cause: interpolation into the host-side `testScript` did not install
  the helper into the guest closure. This is a TEST FIXTURE packaging failure,
  not observed product behavior or a product assertion failure.
- `state/machine-failure-diagnostics.log:4573` embeds only empty
  `/tmp/osctld-restart-jobs/ct-top-terminal.ready`. Raw/screen/screen.tmp/pid/input
  files were neither standalone exports nor embedded sections. Do not reconstruct
  PTY proof or infer any interactive success from the passing JSON example.
- Embedded JSON before/after records show epochs
  `6757a71c-9060-451e-bf4d-b8b3eab6bdc1` and
  `1897346f-a08a-4039-b1dc-04643c614035`, complete seq 2/3 for each. Both stderr
  sections record the expected lost-event-coverage/restart-sampler message.
- Actual config path/bytes equal expected, SHA256
  `4dfcd32c7e16a09f9f8a77bdc0ca20d2dc5fd21b658277cd955ed94b703d907d`.
  Boot receipt in `state/machine-log.log` identifies QEMU pid 1203142/start ticks
  523630947, actual guest/kernel/initrd/squashfs and 4vCPU/8192MiB. QEMU exited
  status 0 at **12:47:43Z**; later kill recorded SIGNAL NONE.
- `accounting.json` at 12:51:05Z confirms expected host namespace, no original
  service/state-referencing processes, unreadable-foreign count 0, no state mounts
  or socket listeners and successful exclusive nonblocking lock. Exact three
  runner/source/config roots remain. Sparse 10GiB disk has 146216 allocated
  512-byte blocks, unlike the zero-block first-attempt disk. Original disk,
  raw logs, roots and state are retained pending explicit acceptance/cleanup.

## Accepted narrow caused fixture correction

Lead accepted this classification and released only `restart.nix` packaging.
Predecessor `17477308cbf95265725bc7b27f7a21acde57694c` was amended with normal
hooks into **`82bd8c09361788faf5423892229bfee0a27f1327`**. The precise sole delta
is `fixture-fix.delta.patch`: three added machine-module lines declaring
`system.extraDependencies = [ topTerminal ]`. Tank configuration, shells,
helper/testScript bytes, all assertions, resources, timeouts and cost are intact.
No product/runner/tool change or migration. Entire branch remains one logical
commit on fresh `f5686f310b1f58af0f0ca6e2d9377489cd35fd25`, 19 files +1656/-57.
Exact predecessor-lease publication, remote equality, clean status, portal
comparison, task-reference scan and full-history receipts are retained in
`fixture-fix-*` logs. Nixfmt, evaluated script/helper syntax, diff checks and
all normal commit/message hooks pass. Prior 314/0 specs and 37-file lint stand
only at their actual accepted predecessor input; no repeated/full VM pass claim.

`fixture-fix-preflight.json` records exact frozen new source/config/guest/squashfs
and sourceInfo. Tracked bytes/modes match current head but the same seven ignored
spec-environment paths remain: dirty=true, not pristine commit-only. Explicit
RepositorySource-equivalent sourceInfo preserves the expected `26.11.git.82bd8c0`
version; the path flake alone has no revision. The exact evaluated guest
derivation includes the unchanged helper in `extraDependencies` and its direct
derivation inputs. Comparing actual failed config proves script/resource/kernel/
initrd/QEMU/shell fields unchanged. New guest is NOT yet realized; evaluated
dependency presence is not a realized runtime closure or successful PTY result.

Current next dependency: lead accepts the single guarded batch/input/hash and
alone registers new source/config/guest realization, required runtime helper
membership/read/hash gate BEFORE any VM, then the whole existing parent once.
No per-example CLI filter is supported, so one default/eight-example parent is
the shortest supported meaningful end-to-end rerun. Keep new short private
state, 4vCPU/8192MiB RAM+shm/10G disk, attempts/scriptJobs 1, cost 10, existing
900-second per-command and all scenario-specific bounds. Prior parent took
564.17 seconds; new realization and the as-yet-unreached interactive path add
uncertainty. Stop before VM on changed input/resources/conflict/missing helper;
unexpected selected kernel compilation is a stop/escalation condition, never a
reason for an automatic retry. Implementer0 retains diagnosis/fixes/terminal
artifact accounting; lead retains acceptance/registration. No new batch/VM,
cleanup, merge or deployment has been executed by this follow-up.

## Subsequent guard-only registration (no VM)

Lead operation `7d58ede2-42f8-4d4b-aa52-71d87391076b` stopped exit 1 / 1744 ms
at the initial cached-validity guard, before attempt creation or realization:
the unused kernel `dev` output was not locally valid. This is not a VM failure.
Read-only signed-cache metadata confirms substitution is available, but the
exact config dry-run requires neither that output nor any kernel build/fetch.
Lead accepted removing only its variable, validity operand and root command
plus singular comment. Required kernel `out` and all build/helper/VM stop rules
remain unchanged. Failed script is retained with original SHA256 `6f473317343d492247d592362983b03d6af9abf254cfef8f598db001cb14dc97`.
Corrected external script SHA256 is `258103fe0bf172d5cc57f3855c41006b72c5c2b62602885527bfc5d2c75bd555`;
shell syntax and exact accepted-delta comparison pass. Details/receipts are in
the existing `implementation-evidence.md` guard-only subsection. No fetch,
realization, source edit or execution performed; lead owns corrected registration.

## Helper-present attempt: first offline-frame predicate false negative

The preceding preparation-only/gap statements are historical. Lead executed the
guard-corrected batch once as `fefccca5-9502-471d-ae72-3905c2518a2c`, service
`workspace-session-9ecc1b53-9762-5275-bfd2-c04e1d08bd9f.service`, attempt
`vm-osctld-restart.iwo9m2Ff`, state `/tmp/cttop.N6sPEwZQ`. Required realized
helper membership/read/hash gate passed before the parent began. Authoritative
terminal result: exit 1 / 608371 ms at **2026-12-30T13:36:39Z**; whole parent
545.02 seconds, default script 492.77 seconds. Seven of eight examples passed;
JSON restart passed 24.23 seconds, interactive example failed 37.35 seconds.

Lead-owned host-only retention `c15735bc-3969-4994-998e-6b558f4a1850` passed
exit 0 / 7182 ms at **13:37:12Z**. `terminal-retained/` contains all 31 passing
SHA256SUMS entries; manifest `complete_copy=true`, `missing=[]`. Actual/expected
config path and bytes match, SHA256
`ec568fee9267e3caa0f888c2431d0ea6e0f64c42e80cd4d1fef2b6c805c121ac`.
Accounting records expected namespace `mnt:[4026531832]`, all-visible-PID
inspection, no unreadable foreign PIDs/blockers/mounts/socket listeners, and an
exclusive nonblocking lock. Boot/QEMU receipt is retained. Disk/socket bytes were
excluded intentionally; original state, disk and roots have not been cleaned.

Failure is the **second `wait_tui_screen`**, immediately after graceful stop
(`restart.nix:594` at tested head `82bd8c09`), not a later recovery assertion.
The prior confirmed frame includes `testct-3809-..`; after stop, retry frames
retain the CT as **`?testct-3809..`**. `main.rb:1151-1155` deliberately reserves
one of the existing fourteen ID cells for `?`, reducing the truncation limit
from 12 to 11. Existing renderer specs at `main_spec.rb:288-334` require this
at widths 75/140/75. The old confirmed-label substring cannot match that row.
This establishes a test-fixture false negative, not a product failure.

Raw/screen/pid/input are embedded in `state/machine-failure-diagnostics.log`
(sections 4713-4722); `.ready` is present and empty, with no standalone PTY
exports or `.screen.tmp` section. `machine-shell.log:1033` has the confirmed
row, PID at 1042 is 3876, graceful stop succeeds at 1045-1051, and 29 sampled
retry frames show the marked row with all three loads. The only recorded input
is `q` during failure cleanup (1325); it is not the final disconnected-quit
assertion. Pause, no-pool/pending retention, >rate retention, delayed import,
resize, abrupt death/recovery, final same-PID/initPID and disconnected-quit
assertions **were not reached**. Do not treat passing JSON or retained retry
screens as proof of those phases.

Lead accepted ONLY a renderer-correct `unconfirmed_label` plus four offline/
pending predicate substitutions. `label-fix.delta.patch` preserves every other
source byte: confirmed recovery labels, all-three-load gate, statuses, row
identity, PID/initPID, quit, helper and all bounds are unchanged. Caused fix is
consolidated with normal hooks in `a2d612e93c9accd623fd7b15b65fa973af24db97`.
`label-fix-quick-check.log` records Nixfmt and evaluated script/helper syntax;
replay of 34 retained frames has 29 retry frames, old predicate **0** matches,
new predicate **29** matches. Actual renderer comparisons pass at ID lengths
11/12/13 and the captured long CT ID. Unchanged application specs were not rerun.
Exact updated input/config/closure and prepared batch are in the existing
`implementation-evidence.md`; lead must accept/register that batch before any
new realization or VM. No source-product/helper/runner/kernel/resource changes,
extra live checks, cleanup, automatic retry, merge or deployment are authorized.

## Predicate-corrected attempt: readiness CLI/RPC mismatch and caused fix

The preceding preparation-only statements are historical. Lead registered the
accepted predicate successor `a2d612e93c9accd623fd7b15b65fa973af24db97` once as
`70bfc490-6652-4c8f-b45a-4cb7db7bfa77`, service
`workspace-session-1b5c1f0e-ada1-5839-babd-b900f3013667.service`, attempt
`vm-osctld-restart.a7fDUdiW`, short state `/tmp/cttop.LfQByKR7`. Realized
helper/config gate passed before sole parent began **2026-12-30T14:01:49Z**.
Authoritative operation result: failed exit 1 / 638004 ms at **14:11:35Z**;
this duration includes realization/preparation, not just parent execution.
Retained default script ran 546.7 seconds; seven of eight examples passed,
including JSON restart/new epoch 25.5 seconds; interactive failed 9.22 seconds.

Lead terminal retention `6fd04082-f026-4a05-bf39-dd89969db11f` passed exit 0 /
7234 ms at **14:12:05Z**. Released retained diagnosis checked all 31 hashes,
manifest copied28/missing[]/complete, actual+expected config path/bytes SHA256
`50e5fc4be64f841ba3fc98dd344c71a187b660f8b72b57e160f7be5ac1f5904d`, and
helper/boot receipts. Accounting **14:11:55Z**, namespace `mnt:[4026531832]`,
all-visible-PID scope, unreadable-foreign 0, blockers/mounts/sockets empty,
exclusive copy lock; no global hidden-process claim. No old state/disks/roots
were removed. PTY is embedded, not standalone exported.

**First new failure:** `state/test-runner.log:23–24`,
`machine-shell.log:1135–1141`: `osctl -j self status`, exit64,
`Unknown command 'self'`. Source at tested `restart.nix:600–601` / rendered505
calls `machine.osctl_json('self status')`. OSVM wrapper9–11 prepends `osctl -j`;
it is not generic RPC. Internal command `self_status` returns initialized in
`osctld/lib/osctld/commands/self/status.rb:5–12`, but CLI has no `self` group.
Wait helper only rescues expectation failures, so this command aborts instead
of polling. This is a fixture API/CLI mismatch, not an observed product defect.
Lead accepted that classification and released only the readiness probe.

Initial confirmed CT row/all three loads, top PID3852, graceful stop and the
corrected marked retry-row/all-three-load predicate now pass (shell1064–1100).
Input1:p was submitted, active=no and daemon start succeeded. Pause behavior,
initialized/no-pools, pending paused/>rate/unpaused retention, delayed import,
resize, abrupt interactive recovery, final same-PID/initPID and disconnected
quit remain unestablished. Ensure input2:q at1190 is NOT final disconnected
quit proof. Later cleanup's 'pool already imported' and other seven passing
examples do not establish any skipped interactive phase.

Exact caused successor **42ab63a61b0f662272d943048674f88719d3af6d** changes
ONLY restart.nix +15/-1: same named60s wait, inline stdlib JSON/UNIXSocket
greeting + existing self_status request + success/hash/initialized==true
envelope check, block-owned close, Boolean output/parse. Non-ready/error
response returns false/polls; every other source byte and bound is unchanged.
`readiness-fix-quick-check.log` proves Nixfmt/evaluated Ruby syntax, exact
source/rendered block-only delta and direct local real UNIXSocket transcript
on the exact rendered probe: initializedfalse,error,true -> false,false,true;
request shape/greeting consumption/close all pass. Harness-only resources
collected; no VM state touched. Bounded remaining CLI/API accounting finds no
other unsupported callsite, not proof of later behavior. Normal hooks,
consolidation, exact predecessor lease/remote/base/comparison/task checks pass.

Existing `implementation-evidence.md` final section contains precise delta,
unchanged helper/resource/kernel/runner fields, qualified frozen source,
evaluated config/closure identities, dry-run (16 derivations/no kernel fetch or
build) and identity-only NOT-EXECUTED batch/capture template. Changed outputs
are NOT realized; template has intentionally unassigned runtime identities.
No product/helper/protocol/pin/design/history-migration deviation, live guest,
VM, retry, watcher, prior cleanup, merge or deployment. Lead exact acceptance
and sole registration remain next; owner retains diagnosis/fixes/retention.

### Successor accepted; exact terminal mapping prepared

The preceding acceptance/registration dependency is now historical. Lead accepted
42ab63a61 and registered operation `9376ed27-5a73-4c94-8a3c-6e397b824c22` once,
then supplied attempt `vm-osctld-restart.WddR6kvx`, state `/tmp/cttop.2CsQAklw`
and service ID `2810c517-fe1b-50c7-823d-c6262a36e106`. At the supplied report
wrapper realization was active; no realized-gate/parent/terminal claim follows.

Mapped `vm-retain-readiness-terminal.rb` uses full service unit
`workspace-session-2810c517-fe1b-50c7-823d-c6262a36e106.service`, returned for
lead acceptance, with unchanged accepted wrapper/config. Its SHA256 is
`a68ddc34484f652f1bfe8a6431ca67e17c9258ec5889a80a568d5767dabbb1b8`.
`readiness-fix-capture-mapping-check.rb/log` and mapping JSON prove exactly
three template identity literals/five proven-prior identity literals changed,
reversible byte restoration, unchanged retention logic and syntax only. No
capture was loaded/evaluated/executed or runtime/status polling performed.
The final implementation-evidence subsection holds the exact command and
provenance. Next is lead exact mapping/hash acceptance, authoritative terminal,
then lead-only capture registration; owner retains terminal receipts/diagnosis.
