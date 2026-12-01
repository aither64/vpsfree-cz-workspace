# Prepared integration batch

Prepared by implementer0 after implementation acceptance. Not launched by the
implementer. Lead reports independent final review accepted without findings at
the exact source range below; lead owns this batch's launch and monitor.

- Script: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/integration-batch.sh`
- SHA256: `cf1313a89df1a1984649deb58f277dc6edd9d8babc7cbb88a7d2a134b80a9974`
- Mode: 0444, ignored and Git-untracked. Only syntax parsing was run:
  `bash -n` plus Python AST parsing of the embedded accounting code, both pass.
- Exact argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/integration-batch.sh"]`
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`
- Reviewed base: `31586a347d3d99ef75c0fc980b5a8633058f80c1`.
- Expected head: `52162b26b4508b68c94a142d08dccc91f0f48929`.
- Input identity: clean expected head, complete unchanged `flake.lock` SHA256
  `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858` and
  exact batch-script hash above. Full locked graph and source provenance are in
  [implementation-evidence.md](implementation-evidence.md).

The script refuses the wrong cwd/head, dirty project state or a changed lock
before allocating output directories, and rechecks between selectors. A stale
source needs a new explicit preparation; do not edit this receipt to imply an
old run tested a different head.

The six commands, in exact order, are:

```sh
./test-runner.sh test vps/public-key
./test-runner.sh test 'vps/user-data#script'
./test-runner.sh test 'vps/user-data#cloudinit-config'
./test-runner.sh test 'vps/user-data#cloudinit-script'
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh test vps/reinstall-with-user-data-and-keys
```

The batch stops at the first failed command and returns its exact exit code.
Runner-native behavior inside one command remains unchanged; in particular the
aggregate follows the runner's own example/script evaluation semantics. No
retry, timeout, reset or additional test flag is added. Successful commands
with logging/accounting failures stop the batch with exit 125 while retaining
the original command exit in results.

At runtime it prints a unique artifact directory beneath this session named
`integration-batch.XXXXXXXX`. It stores source/script/lock identity, batch PID,
planned selectors and per-command start/end UTC/runner/tee/accounting exits in
`results.tsv`. `active-selector.tsv` records the active selector and native
temporary path before launch, so interruption remains identifiable. Each numeric
command subdirectory keeps its exact command, full streamed stdout/stderr,
process-accounting output and native runner-state path.

Each command receives its own `TMPDIR=/tmp/os-test-vps-deployment-batch.XXXXXXXX`.
The runner uses its normal `$TMPDIR/os-test-runner` layout. This preserves its
native per-test directory IDs, machine/console/test-runner/result/attempt logs,
without later format runs truncating the earlier runs. No log/directory/session
cleanup is scheduled or performed by the wrapper; normal runner-managed disk
cleanup retains its existing behavior.

After each command exits, the wrapper reads native `*-log.log` QEMU launch
PID/start-time receipts, checks those identities in `/proc`, and checks for
helpers with the unique temporary path in their arguments or cwd. A remaining
or uncertain QEMU identity/path process blocks the next command. It records
evidence and does not kill anything or declare missing evidence settled.
Ordinary runner exit is expected to perform native VM/QEMU cleanup. The monitor
must still account for its own tool cells/sessions and any interrupted command;
an interruption can leave an active row without a result and requires an
incomplete report until its original effects are reconciled. The post-command
scanner does not certify Nix daemon internals or inaccessible other-user tasks.

One native lead monitor should launch the exact argv once, retain an outer log
such as `integration-monitor.log` here, and report the printed run directory and
all still-running/unknown effects. No arbitrary quiet-build/test timeout is
specified. Watch the streamed build output; stop and escalate an unexpected
local Linux kernel build under workspace policy, identifying the original
command and affected processes. Do not silently retry or launch a replacement.

Resource expectation: six sequential invocations, each two VMs, evaluated
16384 MiB RAM plus 16384 MiB shared memory, 12 vCPU, max single VM 8192 MiB;
node disk 20G. No concurrent batch commands. Public-key creates one guest;
script subset three; each cloud subset two; aggregate seven with three
reinstalls; combined regression one guest/reinstall. Cloud-init adds package
network installation and first-start work. Builds/images/VM boots remain
uncertain-duration costs. No NixOS rebuilds or production deployments.

## Prepared read-only completion observer

This helper is prepared only; implementer0 has not executed it or read the
original run's live logs during this preparation.

- Path: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/observe-original-batch.py`
- SHA256: `128d0120eca09b40e1a98cf9326ae931c431995660ea81304972bf84f6ea8bb0`
- Exact argv: `["python3", "-B", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/observe-original-batch.py"]`
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split`
- Input identity: original `integration-batch.uZSOqn2F`, PID 51080 / start ticks
  265880879, host boot ID `8f3d3e6c-c527-42bd-aad9-bd1ef3fd7c3d`, reviewed head,
  batch script hash and lock hash above, plus the exact six-selector plan.
- Mode 0444, ignored/untracked, 67 lines. Validation was Python AST syntax
  parsing only. `-B` disables bytecode writes.

It checks persisted batch/source/plan/input-hash receipts and the unchanged
batch-script bytes, verifies boot/start identity before pidfd attachment, then
rechecks start identity after attachment. It waits on that pidfd without a
quiet timeout or polling the test logs. If the target is already absent at
attachment, changed, or unattachable, the conservative result is INCOMPLETE;
it does not infer a pass from PID absence alone.

Only after observed termination does it reread identity receipts and read
results/active-selector/per-command state-path/accounting receipts. It prints
actual result rows, including every nonzero runner/evidence status. PASSED /
exit 0 requires all six expected selectors in order, all four codes zero for
every row, matching ended active receipt and complete native accounting text.
A recorded runner failure with matching completed evidence returns FAILED
with that actual runner exit and allows the intentionally unrun suffix.
Missing/mismatched receipts or nonzero evidence statuses return INCOMPLETE /
125 with actual rows retained in stdout when available. Existing receipt paths
are included; no tee, new log, resource file or test invocation is added.

The helper only opens files/pidfd, waits and writes stdout. It has no subprocess,
signal, test launch, cleanup, source/CI mutation or monitor API path. Duplicate
launches create independent harmless readers. Root decides whether a new
observation-only native operation can be registered under installed policy;
if refused while old effects are live, retain parent fallback without a private
bypass. The helper cannot resolve the old monitor fence, recover unavailable
opaque original tool-session exit receipts, or waive utility ownership proof.

## Focused diagnostic run preparation

After original recovery and the architect's bounded cloud-init diagnostic brief,
only one subsequent command is planned:
`./test-runner.sh test 'vps/user-data#cloudinit-config'`. It runs both existing
create/reinstall examples, with new worker-owned snapshots; the full six-command
batch and ended-PID observer are not reused.

`cloudinit-config-diagnostic.sh` is prepared but not launched. Its exact identity:

- Canonical script: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/cloudinit-config-diagnostic.sh`.
- SHA256: `08024fac07c6f72da048584f704c8c5f7f0948465e68dec4b52e1407df206184`.
- Exact argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/cloudinit-config-diagnostic.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Expected clean head: `cf7e04ac4ecf474c34657f2d0ba8386959380bdc`;
  unchanged lock SHA256 `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- Input identity also binds the final generated cloud-config script SHA256
  `8a75ab50b0faa13b1e2cb61a003faa8c3b2a381bf656a873c2ba8a4b5ad8ff57`
  and final machine JSON SHA256
  `3156bac9d1035c30d6337a1b2132a65a9a230435a06dfddda51f0493538d67b3`.
- Mode 0444, ignored/untracked; shell and embedded Python syntax parsing only.

It reuses the
existing result/temporary-root/native QEMU accounting shape for one selector.
Its fixed `cloudinit-diagnostic.lock` uses nonblocking flock, and a persistent
`cloudinit-diagnostic.launch` receipt created before the test invocation rejects
both concurrent and subsequent accidental duplicate launches. The lock/launch
receipt are runtime-only; neither has been created by preparation. The launch
row contains head, wrapper PID/start ticks, artifact root and native temporary
root. No marker is removed automatically. Before any test invocation it checks
clean exact head/lock and records input hashes; it rejects stale source.

Runtime output will identify session `cloudinit-diagnostic.XXXXXXXX` and fresh
`/tmp/os-test-vps-cloudinit-diagnostic.XXXXXXXX`. Results/active-selector/native
state/log/process accounting paths follow the earlier batch shape with only
command directory `1`. Runner failures retain their exact exit code; ancillary
evidence failures use 125 with actual codes retained. No existing run directory
is reused or cleaned by the wrapper. Resources remain two VMs, 16 GiB RAM +
16 GiB shared memory, 12 vCPU, max single VM 8 GiB and node 20G disk. New machine
closures may require builds; cloud-init still requires package-network access.
No arbitrary total timeout is added. Unexpected local kernel builds require
the existing project stop/escalation rather than a silent retry.

The wrapper will print the fresh native worker-log path. The watcher may report
first snapshot availability as raw `CLOUD_INIT_DIAGNOSTIC_BEGIN` / `END` / `ERROR`
lines, with their VPS/format/token/phase, from that existing log. It must not
diagnose, start another command, add an outer tee or assume END means functional
success; individual diagnostic command exits remain evidence. Root owns diagnosis
and affected-review/run release. Source/index stay fixed during finalize monitor
`f9b0c497baed422c8be62b4bb53ed941` (utility
`01a22dac-bc47-76f0-8b39-3fc0f5f2ec77`). This preparation starts no VMs/services.

At that preparation checkpoint, the finalize operation had passed and root
owned affected review and the single diagnostic launch. That diagnostic attempt
subsequently ran once, established the installer DNS failure, and was explicitly
interrupted/reconciled; its accepted evidence is in implementation-evidence.md.

## Previous fb456 focused preparation (unlaunched, obsolete)

This retained wrapper was prepared but never launched. It remains unchanged at
its recorded hash and is obsolete after the accepted history consolidation.
Its source guard is bound to `fb456ec655af1a4de360ff11fc2074b7c298a4da`.
Do not use it for the new head. The receipt below describes that historical
preparation; the current exact command follows in the next section.

- Exact argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/cloudinit-config-connectivity.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Immutable wrapper SHA256: `a179980b3d754778df7fd4a8c84e5d2074f9bf72c86fa6cd3baa4ff7eb8948d0`.
- Source head guard: `fb456ec655af1a4de360ff11fc2074b7c298a4da`, clean Git source/index; lock SHA256 `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- Locked vpsAdminOS: `e9d55bada43c888ae91139d549d156a0831817de`; exact final generated scripts/machine inputs: `connectivity-config-identity.json` and `/tmp/vps-deployment-connectivity-final-config.json`.
- Sole command: `./test-runner.sh test 'vps/user-data#cloudinit-config'`; both normal lifecycle examples remain selected, with no new selector/filter.

The wrapper reuses the established internal logging, command exits and native
QEMU/run-path accounting unchanged. Only fixed source/latch/artifact/TMP labels
and user-readable preparation labels differ from the prior wrapper. `bash -n`
passes. Concurrent launch is refused by `cloudinit-connectivity.lock`; later
launch is refused by the persistent `cloudinit-connectivity.launch`. Both paths
were absent at preparation. The launch receipt records exact source, wrapper
PID/start ticks and fresh artifact/TMP roots. No launch receipt, artifact run
directory or VM was created during preparation.

At runtime, artifacts use the fresh session prefix
`cloudinit-connectivity.XXXXXXXX` and native state uses fresh
`/tmp/os-test-vps-cloudinit-connectivity.XXXXXXXX/os-test-runner/`.
The wrapper prints the actual roots and native `test-runner.log` location.
Existing shape is preserved: `source-head`, `batch-pid`, `input-hashes.txt`,
`planned-selectors.txt`, `active-selector.tsv`, `results.tsv`, plus
`1/{command.sh,runner-state-path,command.log,process-accounting.log}`.
Native machine logs preserve QEMU PID/start identity and termination receipts.
The row retains actual runner, tee, accounting and accounting-tee exits; the
wrapper returns the runner's exact nonzero exit, or 125 for ancillary failure.
Pass requires runner/tee/accounting codes zero, terminal source command and
settled native effects. Interruption is separately classified; no assertion
verdict is inferred from stopping an attempt.

Expected reservation is two VMs, 16 GiB RAM, 16 GiB shared memory, 12 CPUs,
max single VM 8 GiB and a sparse 20G node disk plus services root disk. One
focused selector allocates two of four fixture IPs; its reinstall retains the
baseline address. Create, baseline create and reinstall each use the normal
cloud-init installer, with package-network access required before first start.
Duration remains long/variable with VM boots and package downloads. Existing
native effect/status/transport deadlines remain authoritative; no arbitrary
quiet or total timeout is added. Unexpected local kernel builds require the
established stop/escalation. This preparation claims no new-head VM pass and
does not launch the remaining selectors or publish a branch.

## Previous corrected993f attempt (interrupted before refresh)

This wrapper ran once as cloudinit-consolidated.J75hGHyO/NSPIM8Rs, then was
explicitly interrupted and fully reconciled before refreshing the baseline.
Neither payload example began; no lifecycle verdict is claimed. Its accepted
recovery and actual packaged provenance remain in runtime-reconciliation.md.
Do not use it again. The retained preparation below was bound to
`993f3fd39a52367c73d7c755df58667bc5031ada`, exact tree
`13790571ff551ad4f08fa2c50af9f09dfd47e50e` and binary patch equal to reviewed
fb456. Two-commit series, hooks and final input proofs are in
implementation-evidence.md and `consolidation-identity.json`. No source behavior
changed and no old VM pass is claimed for this head.

- Exact argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/cloudinit-config-consolidated.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Immutable wrapper SHA256: `9903eaa6077441e720bfc945e3f6d84f0211f822801853540ed5bc3a15a2bc06`.
- Exact clean source-head guard: `993f3fd39a52367c73d7c755df58667bc5031ada`.
- Lock guard SHA256: `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`; OS `e9d55bada43c888ae91139d549d156a0831817de`.
- Sole source command: `./test-runner.sh test 'vps/user-data#cloudinit-config'`, both unchanged normal create/reinstall examples.
- Actual config input: `/tmp/vps-deployment-consolidated-final-config.json`; canonical machine SHA256 `344bbeb432c6ac3598ef377cd1c7b3816fcf079fe91150490ec3a95a96da5dbf`.
- Selected script SHA256: `f824af74b2efdf44d6751c7654a34044f4b94198be70d5c36814c46f34913107`.

Fresh `cloudinit-consolidated.lock` and persistent
`cloudinit-consolidated.launch` are absent at preparation. They prevent
concurrent/repeated source launches; no latch is removed to authorize a retry.
The wrapper records source/PID/start ticks and actual roots in its launch
receipt. Fresh artifact prefix is session `cloudinit-consolidated.XXXXXXXX`;
fresh TMPDIR prefix is `/tmp/os-test-vps-cloudinit-consolidated.XXXXXXXX`.
No run directory/latch was created and `bash -n` passed during preparation.

Internal logging/exits/PID receipts/accounting are copied unchanged from the
established wrapper; only immutable head and fresh labels differ. Original
fb456 wrapper SHA `a179980b3d754778df7fd4a8c84e5d2074f9bf72c86fa6cd3baa4ff7eb8948d0`
is retained unchanged/unlaunched. Runtime prints actual artifact/native paths
and records `source-head`, `batch-pid`, `input-hashes.txt`, planned selectors,
active/results TSV and `1/{command.sh,runner-state-path,command.log,process-accounting.log}`.
Runner, tee, accounting and accounting-tee exits stay separate; runner failures
retain the actual exit and ancillary failure maps to 125. Success requires
actual terminal successful runner/evidence rows and settled QEMU/helpers.

Parent owns one direct launch after acceptance and a fresh resource check,
with active monitoring of that same command. No extra observer/registration,
outer logging, second source launch, CI or branch publication is prepared.
Expected reservation remains two VMs, 16 GiB RAM, 16 GiB shared memory, 12 CPUs,
max single VM 8 GiB and sparse 20G node disk plus services root disk. One selector
uses two of four fixture IPs; normal reinstall keeps its baseline allocation.
VM boots and three ordinary cloud installer operations require network access;
duration is long/variable. Existing 900-second effects, status and diagnostic
transport deadlines remain unchanged; no arbitrary quiet/total deadline.
Unexpected local kernel builds require the existing stop/escalation.

Acceptance still needs successful existing installer transaction receipts and
both real first-start lifecycle effects, including fresh reinstall evidence;
overall chain/Start success alone is insufficient. Preserve snapshot/audit
evidence if an actual failure occurs. Owner retains diagnosis/fixes, while
parent owns launch/observation and no additional run is implied.

## Current refreshed focused-run preparation

Prepared only, not launched. Reduced refresh50827 is terminal0, all required
quick/listing checks passed and final source-clean assertion passed. Narrow
general/history+risk-input review and fresh publication/ref proof must complete
before parent launches this command. No older VM pass is claimed; all six
refreshed runtime outcomes remain pending.

- Canonical argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/cloudinit-config-refreshed.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Immutable wrapper SHA256: `7c9ba85ae3c46d839d05e1a186eba5f24b6e3ec82da3eb3884c78aace5eb264d`.
- Exact source guard: clean `13863c874a5342ff361653d936fbdd18c186ece7` on accepted base `9b913695f58789a5d6cf1e10f2b587e101e696fc`.
- Lock guard SHA256: `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`; locked OS `e9d55bada43c888ae91139d549d156a0831817de`.
- Sole command: `./test-runner.sh test 'vps/user-data#cloudinit-config'`, unchanged normal create and independent-baseline reinstall examples.

Current source/package/test references are in `refresh-config-identity.json`;
user-data full config is `refresh-vps__user-data-config.json` and exported JSON
`/nix/store/nqamm1zp63kc32ihwx38lkhgrk41r4ga-os-test-vps-user-data.json`
(DRV j5w9jjaf83kc9n490f982gprl03cafw3). Selected script SHA256 remains
`f824af74b2efdf44d6751c7654a34044f4b94198be70d5c36814c46f34913107`.
Evaluated machine SHA is1633085de715a450cda2093d7b9015be560c33120a4dee34af47bf2e759eedfc;
future execution must record its ACTUAL packaged config rather than assuming
this preflight identity was used.

Fresh `cloudinit-refreshed.lock` and persistent `cloudinit-refreshed.launch`
were absent at preparation; `bash -n` passed. A concurrent/repeated launch is
refused. Runtime creates fresh session `cloudinit-refreshed.XXXXXXXX` and
`/tmp/os-test-vps-cloudinit-refreshed.XXXXXXXX`, recording exact head/wrapper
PID/start and actual roots. Existing internal command logs, native QEMU PID/
start receipts, active/results rows and process-accounting are unchanged.
Runner/tee/accounting/accounting-tee exits stay separate; runner failures retain
their real code and ancillary failures map to125. All prior wrappers/latches/
failure evidence remain retained, with no reset or reused run directory.

Expected reservation remains two VMs, 16GiB RAM, 16GiB shared memory, 12CPU,
max8GiB VM and sparse20G node disk plus services root. One selector allocates
two of four fixture IPs; normal reinstall retains its baseline configuration.
Boot/package-download time is long/variable; existing effect/status/diagnostic
deadlines are unchanged and no quiet/total timeout is added. Unexpected local
kernel builds require the existing stop/escalation. Parent owns exactly one
direct launch and observation, with no outer tee, extra observer or monitor
registration. Actual installer success and both first-start/fresh reinstall
effects are required; overall chain/Start alone remains insufficient.

## Remaining five serial checks — preparation only

No verification command ran; no latch, TMP directory, runner state or resource
reservation was created. This does not clear the execution gate: root must first
accept the current focused cloud-config SUCCESS and native cleanup/accounting,
then recheck source and resources. A focus failure/source fix can obsolete this
driver. No current focus logs, processes, resources or CI were read here.

- Canonical argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/remaining-vps-checks.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Immutable script SHA256: `93bb222479ad3832e79291f4e979e9eebfc3af32f7b9ed788f6fb9990d0f45a0`.
- Fixed guards before every invocation: clean head `13863c874a5342ff361653d936fbdd18c186ece7`, exact two-commit base `9b913695f58789a5d6cf1e10f2b587e101e696fc`, lock SHA256 `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- New driver flock/persistent latch: session `remaining-vps-checks.lock` / `remaining-vps-checks.launch`. No latch removal authorizes a retry.

Exactly these five commands execute serially, stopping at first nonzero:

```sh
./test-runner.sh test 'vps/public-key'
./test-runner.sh test 'vps/user-data#script'
./test-runner.sh test 'vps/user-data#cloudinit-script'
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh test 'vps/reinstall-with-user-data-and-keys'
```

The separate cloud-config command is excluded; its focused success would count
once toward the six required outcomes. The `#*` command deliberately runs the
single shared-VM/DB seven-example aggregate (script3/config2/cloud-script2),
including cloud-config as part of this distinct shared-state requirement.
No reset/reassignment occurs between aggregate scripts: existing sequential
runner behavior, reusable pool/address setup and owned-guest stop hooks remain.
Other invocations receive normal fresh runner state, not wrapper repairs.

Runtime creates one fresh session artifact root `remaining-vps-checks.XXXXXXXX`
with directories1–5, and a distinct `/tmp/os-test-vps-remaining-checks.XXXXXXXX`
for EACH selector. Native state is each TMPDIR's `os-test-runner`; the wrapper
prints its generic root so public-key and reinstall native IDs are not mistaken
for user-data. Existing source/input hashes, planned selectors, batch PID,
launch PID/start ticks, active selector, results TSV and per-selector command/
runner-state/log/accounting paths are retained. Native machine logs preserve
their actual QEMU launch/start/exit/destroy receipts and run IDs.

Logging and native process accounting are copied from the established wrapper.
Every row records actual runner/tee/accounting/accounting-tee exits and UTC
boundaries; runner failures return their exact exit, ancillary failure returns
125. Unfinished/later checks remain unrun, never inferred passes. No retry,
parallelism, timeout, new runner flag, pause broker, observer or framework was
added. `bash -n` passes; no source checks were repeated.

Reservation per invocation stays two VMs, 16GiB RAM plus16GiB shm, 12CPU,
max8GiB per VM and sparse20G node disk plus services root. These costs are
sequential, not multiplied by five concurrent reservations. Parent owns fresh
admission (including the existing runner reserve) and active observation;
native runner owns normal reservation/cleanup. Duration is long/variable with
five boot cycles, normal image/package inputs and cloud installs. Unexpected
local kernel builds require the existing stop/escalation; no resource override
or arbitrary quiet/total deadline is supplied.

Inputs remain the accepted/published138 source and current refs in
`refresh-config-identity.json`. Future evidence must bind each ACTUAL packaged
config, selected scripts and native outcomes; no older VM pass/preflight image
assumption is substituted. Root alone may launch this prepared command after
the focused gate. Owner retains fixed-snapshot/runtime diagnosis and fixes.


## Remaining-five closed outcome and proposed bootstrap correction

Driver `remaining-vps-checks.yrtD9WzZ` stopped at aggregate nonzero as designed;
parent61064 terminal1. Public-key, independent script3/3 and cloud-script2/2
have all four exits0. Focused cloud-config2/2 was already accepted separately.
Aggregate HOiz6o7t passed cloud-script2/2 and cloud-config2/2, then script suite
bootstrap failed on `api_server unlock_transaction_signing_key` with the
intended `already unlocked` response. Its three script examples never began;
no full aggregate pass. Final combined reinstall/key invocation was UNRUN.
Aggregate runner1/tee0/accounting0/accounting-tee0 and native destroy receipts
are retained; no blind retry or cleanup/latch deletion is proposed.

Bounded source/closed-log diagnosis and exact ranges are in
implementation-evidence.md#closed-aggregate-bootstrap-failure-diagnosis-2026-12-01.
Smallest correction is a local command-failure-only guard around the repeated
unlock, accepting only already-unlocked and preserving every other exception.
Use actual generated/pinned suite callbacks with shared-state failure injection
as the quick check before any new VM run. No source patch/check/run was made
under the diagnosis release. Lead accepts/releases correction and later checks;
owner retains implementation/fixes, current source138 remains frozen.


## Historical two-selector preparation (unlaunched, superseded)

This two-selector wrapper was prepared after the clean9eee review packet, but
was never launched. It is superseded by the settled six-selector plan below;
its file, hash and absent latches remain retained. Do not execute it.
Historical preparation:
No wrapper/test launched; no latch/runstate/TMP/resource created. Reviewer0
acceptance, fresh publication/ref proof and resource admission remain parent-
owned prerequisites. This wrapper does not certify reuse of independent138
passes or clear unexecuted new-head obligations.

- Canonical argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/aggregate-and-reinstall-checks.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Immutable SHA256: `4d70595cf7e570b2c5d79424ea272c6ca2b5a02f47a5528656f1fc575bed1ce3`.
- Before each invocation: cleanhead9eee57542aa7d916ecbc6101935bbc6b3a4821b5,
  exacttwo-commitbase9b913695f58789a5d6cf1e10f2b587e101e696fc,
  lock217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858.
- Fresh one-launch flock/persistent latch:
  `aggregate-reinstall-checks.lock` / `aggregate-reinstall-checks.launch`.

Exactly two serial commands, first nonzero stops with no retry:

```sh
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh test 'vps/reinstall-with-user-data-and-keys'
```

The first command exercises all7 shared-state examples (cloudscript2,
cloudconfig2, script3 in the prior observed order, with no fixed-order shortcut).
No VM/DB reset or address reassignment occurs between scripts. Second is the
preserved combined reinstall/key test, previously UNRUN. No additional selector,
flag, repair, timeout, parallelism, pause/control broker or observer was added.
Internal logging/exits/PID-start/native accounting are copied unchanged from
the established remaining-five driver; only selectors/head/fresh labels differ.
`bash -n` passes. All old wrappers/latches/configs/outcomes remain retained.

Fresh runtime artifact prefix is session `aggregate-reinstall-checks.XXXXXXXX`
with1/2 command directories; each selector gets a distinct
`/tmp/os-test-vps-aggregate-reinstall.XXXXXXXX/os-test-runner` root. Wrapper
records head/input hashes, batchPID, launchPID/startticks, plannedselectors,
active/results UTC rows, percommand log/runner-state/accounting, and printed
native roots. Native machine logs preserve actualQEMUlaunch/start/exit/destroy.
Four exit columns remain separate; runner failures return actualcode, ancillary
failures125. Later unrun work is never inferred pass. Original current-head
preflight config/source/json refs are in unlock-config-identity.json;
actual runtime packaged config and identities must be captured per invocation.

Resources perinvocation remain2VM/16GiBRAM+16GiBshm/12CPU/max8GiBVM,
sparse20Gnode+servicesroot, sequential reservations and fresh parentadmission.
Old aggregate3316.65s illustrates long boot/install/example cost, not a timeout.
Unexpected local kernel builds require existing stop/escalation; no resource
reduction/override or arbitrary quiet/total deadline. Parent owns one direct
launch/observation after gates. Newgenerated user-data bytes differold138 and
currentevaluatedmachine9f25... differsoldACTUAL4ccf...; neither comparison
allows blanket runtimepass reuse. Preserve old proofs and report exact future
inputs/results. Owner retains diagnosis/fixes; source/history stay fixed9eee.


## Final six selectors after unlock correction — preparation only

Read/accepted design section `Runtime completion after the shared unlock guard`.
Every independent user-data script changed, so all3separate selectors repeat.
No sufficient actual-current public-key input-equality proof is held; include
public-key instead of building new reuse evidence machinery. Aggregate/shared
callbacks do not replace separate invocations. Old138 passes remain genuine
old-input results only; the two-selector draft stays unlaunched/historical.

- Canonical argv: `["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/final-vps-checks.sh"]`.
- Canonical cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Immutable SHA256: `18b906a81637f7f2115d199ec8c7907105b2485ee94e8b4349ecf3c03d38a6ce`.
- Before EACH invocation: exactcleanhead9eee57542aa7d916ecbc6101935bbc6b3a4821b5,
  exacttwo-commitbase9b913695f58789a5d6cf1e10f2b587e101e696fc,
  lock217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858.
- Fresh one-launch flock/persistent latch: `final-vps-checks.lock` /
  `final-vps-checks.launch`, BOTH ABSENT at preparation.

Exactly six serial commands in settled order:

```sh
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh test 'vps/reinstall-with-user-data-and-keys'
./test-runner.sh test 'vps/user-data#script'
./test-runner.sh test 'vps/user-data#cloudinit-config'
./test-runner.sh test 'vps/user-data#cloudinit-script'
./test-runner.sh test 'vps/public-key'
```

Aggregate is ONE7example evaluator/VM+DB lifetime with sequential scripts;
no reset/reassignment/reordering workaround is introduced. Regression remains
unchanged and previously UNRUN. Independent selectors each get normal fresh
invocation state, expected3/2/2examples; public-key1. No source check, VM/run,
push/CI, resource reservation or observer was started during this preparation;
only wrapper `bash -n` passes. Source/index/history remain frozen for review.

Established logging/native exits/PID-start/accounting functions are copied
byte-for-byte; only selector list/head/fresh labels differ. StopFIRSTnonzero,
retain exactrunner/tee/accounting/accounting-tee exits and UTC boundaries;
nonzero runner is returned unchanged, ancillary125; suffix is explicitly UNRUN.
No retry, flag, outertee, parallelism, quiet/total deadline or control framework.
Root/artifacts are fresh session `final-vps-checks.XXXXXXXX`, with1–6command
directories; EACHselector has distinct `/tmp/os-test-vps-final-checks.XXXXXXXX`
and native `os-test-runner` root. Usual launchhead/PID/start/actualroots, input
hashes, active/results, command.log/runner-state/process-accounting, actualnative
QEMU/runID receipts are preserved. No latch is deleted to authorize a repeat.

Perinvocation2VM/16GiBRAM+16GiBshm/12CPU/max8GiBVM, sparse20Gnode+servicesroot,
sequential costs plus existing native reserve. Sixbootcycles/cloudinstalls make
this long/multi-hour; oldaggregate3316.65s and independent17–37min run costs
are historical scope estimates, not deadlines/ETA guarantees. Parent owns
freshadmission and singleactivecommand observation. Unexpected localkernel
builds require existing stop/escalation; no resource reduction/override.

Affected review acceptance and NEWpublication/freshrefs at9eee precede launch.
Current config/json/selectedscript refs remain in unlock-config-identity.json;
actualpackaged config/script/runner/settings/machine/store/relevant package/
lock/input identity must be bound per invocation. New evaluated9f25 vs oldACTUAL
4ccf33 is not sufficient comparison to infer future runtime inputs. No old VM
pass relabel or current public-key reuse is claimed. All oldlatches/outcomes
remain intact. Parent launches once after gates; owner retains diagnosis/fixes.

## Accepted-response d196 six-selector recipe — prepared, unlaunched

Prepared only AFTER reporting the exact-head narrow review packet ready.
Canonical argv:
`["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/accepted-vps-checks.sh"]`.
CWD `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
SHA256 `b09ef2a524d5de0e46eaf4a90e98af5e2cdd0c0a8cc4e685fc6d8245147cfe1b`.
`bash -n` passed. No driver/selector was launched; fresh
`accepted-vps-checks.lock` and `accepted-vps-checks.launch` are BOTH ABSENT.
Compact exact recipe is [accepted-vps-checks-preparation.json](accepted-vps-checks-preparation.json).

Before each invocation, the unchanged established source guard requires clean
HEADd196778abd5f9a4c3b21761dc38e22cba82c46c9, exact two-commit base
9b913695f58789a5d6cf1e10f2b587e101e696fc and lock
217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858.
Exactly six serial commands, in the accepted order:

```sh
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh test 'vps/reinstall-with-user-data-and-keys'
./test-runner.sh test 'vps/user-data#script'
./test-runner.sh test 'vps/user-data#cloudinit-config'
./test-runner.sh test 'vps/user-data#cloudinit-script'
./test-runner.sh test 'vps/public-key'
```

Aggregate is one shared7example evaluator/VM+DB lifetime; no reset, reassignment
or order workaround between scripts. Regression remains previously UNRUN;
independent3/2/2examples and public-key1 each receive a fresh native invocation.
All six exact-head outcomes remain pending. Old successes retain their original
input scope; actual future packaged config/script/machine/runner/settings/store/
relevant-package/lock/input identity must be bound during execution.

Only head and fresh artifact/latch/TMP labels differ from the accepted original
18b906 wrapper; native accounting implementation is byte-identical. Per-command
logging, PID/start/nativeQEMU receipts and distinct runner/tee/accounting/
accounting-tee exits remain unchanged. StopFIRSTnonzero, no retry/outertee/flags/
timeout/parallelism/monitor machinery; suffix stays UNRUN. Native runner owns
ordinary cleanup; ancillary errors125, original runner nonzero preserved.
Fresh session artifact prefix `accepted-vps-checks.XXXXXXXX` contains1–6command
directories/results; each selector creates its own distinct
`/tmp/os-test-vps-accepted-checks.XXXXXXXX/os-test-runner` root only when launched.
No run roots, reservations or launch state were created during preparation.

Per-invocation profile remains2VM/16384MiBRAM/16384MiBshm/12CPU/max8192MiBVM,
plus the existing8192MiB parent admission reserve. Six independent boot/evaluation
lifetimes and installer/reinstall waits imply a multi-hour batch; historical
timings are scope estimates, not deadlines or ETA guarantees. Unexpected kernel
build stop/escalation remains parent-owned under the established rule.
Review acceptance, fresh publication/ref proof and fresh resource admission must
precede ONE parent-owned launch/active observation. No publication/VM/CI was
performed here. Prior commands/latches/configs/logs remain retained unchanged;
owner retains findings and runtime fixes, with no independent backlog queued.

## Accepted d196 aggregate — closed selector 1 natural PASS

First command ONLY, `./test-runner.sh test 'vps/user-data#*'`, is complete.
Closed artifacts: `accepted-vps-checks.aRpfwoCU/1/{command.sh,command.log,runner-state-path,process-accounting.log}`.
The fixed first results.tsv row was read once:02:36:25Z→03:49:52Z on2026-12-01,
runner0/tee0/accounting0/accountingtee0. Native test successful4227.07s;
outer row includes initial evaluation overhead. This is one aggregate outcome,
with seven unique natural examples in the actual order below (UTC end times):

| Format | Example | End UTC | Seconds | Native log line |
| --- | --- | --- | ---: | ---: |
| cloudinit_config | New VPS first-start effect | 02:57:33Z | 385.96 | 3871 |
| cloudinit_config | Fresh first-start effect after reinstall | 03:10:27Z | 679.34 | 4597 |
| cloudinit_script | New VPS first-start effect | 03:17:32Z | 331.82 | 4964 |
| cloudinit_script | Fresh first-start effect after reinstall | 03:31:38Z | 749.56 | 5690 |
| script | New VPS first-start effect | 03:37:25Z | 208.99 | 5695 |
| script | Fresh first-start effect after reinstall | 03:43:16Z | 243.99 | 5697 |
| script staging | Exact wrapper/payload on an already running VPS | 03:47:35Z | 148.20 | 5699 |

Closed native root:
`/tmp/os-test-vps-accepted-checks.yFTXecwy/os-test-runner/os-test-vps__user-data-f1ae1f18`;
line references above name its `test-runner.log`, read in one forward pass.
Config/cloudscript/script totals2/2,2/2,3/3 cover all7once, within one shared
VM/DB lifetime. Actual immutable config
`/nix/store/rf4yhz2sdrqkr524p8ji4p9bz8myyclk-os-test-vps-user-data.json`,
DRVadjqyz151wqqd3c56xxzw77k10x65m7l, has testScriptJobs1 and actual machineSHA
673172a73eb65628c26d52c9ffd7a3f16f775a59d65d8ac8345ee599fc13e944.
Actual generated script hashes are exactly checked4b81692c97cde6b68582485abd5c5c8bb558fc966a56cddacbcae9cc28f410e0
(config),4f37a1888bece35d0058d665fa29d1f76b8f2e2ba9277dbbff130dbcab0d51fd
(cloudscript),0e51e849e36ecf376cdf9fba4951e963c7256c9671fde7f80b5c3c5d775217a4
(script). Actual resources2VM/16384MiBRAM/16384MiBshm/12CPU/max8192MiBVM match.
The accepted b09ef2a524d5de0e46eaf4a90e98af5e2cdd0c0a8cc4e685fc6d8245147cfe1b
driver's per-invocation clean d196/base9b/lock217f guards and the actual executed
script bytes bind this result to d196, independently of earlier preflight images.

Passed source assertions establish the primary accepted-response/ownership-before-
wait path and required create/reinstall,2035,start done1/status1 audits before
effects, with corresponding failure receipts rejected. Each reinstall example
first creates/verifies its own baseline, then requires fresh contents/marker and
absence of the old marker. Cloud checks retain completion/NoCloud seed assertions;
plain script retains exported VPS ID and boot cleanup. Normal request parameters,
local staging create/deploy behavior, repeated suite unlock and ordinary per-example
guest stop remain unchanged; no reset, attachment or repair was introduced.

Closed accounting records servicesQEMU2346207/start269498868 and
nodeQEMU2346304/start269498971 ended, with no retained QEMU/run-path process.
This describes selector1 cleanup, not global process quiescence. Parent7016
continues the batch and alone observes selector2 in its different fresh fixture;
no later directory/root/proc/tool/CI was read and no later verdict is assumed.
Five other selector outcomes remain pending; named aggregate examples do not
replace their independent invocations. Exact guest image archive checksum,
allocated addresses and apt process exit are unestablished in this bounded
subset; no transaction-forensics or graph collection was added. Original503
issuer remains unknown; this pass does not resolve it. Earlier failures,
natural/interrupted boundaries, old configs/latches and old-scoped passes remain.

## Accepted d196 closed selectors 2–5 — five of six complete

Read only closed `accepted-vps-checks.aRpfwoCU/{2,3,4,5}` and their old native
roots, one forward pass per needed log/config; fixed header+first5results rows
were read once without consuming the moving suffix. Source remains accepted
d196778abd5f9a4c3b21761dc38e22cba82c46c9/base9b/lock217f under the unchanged
b09ef2 accepted wrapper guards. Each row below has runner0/tee0/accounting0/
accountingtee0; dates are2026-12-01 and intervals are exact outer-row UTC.

| Closed directory / selector | Start→end UTC | Natural examples / seconds | Native test seconds | Native TMP suffix |
| --- | --- | --- | ---: | --- |
| /2 preserved reinstall+keys | 03:49:52→04:08:30 | 1/1;456.81 | 1099.91 | 5P9P0Asq |
| /3 user-data#script | 04:08:30→04:36:35 | 3/3;247.63,244.47,147.35 | 1665.17 | mKbwJtst |
| /4 user-data#cloudinit-config | 04:36:35→05:10:01 | 2/2;381.59,728.64 | 1984.27 | EkMidmCL |
| /5 user-data#cloudinit-script | 05:10:01→05:43:14 | 2/2;383.29,755.03 | 1971.30 | H8wAj6up |

Native roots are `/tmp/os-test-vps-accepted-checks.<suffix>/os-test-runner`.
Regression native `os-test-vps__reinstall-with-user-data-and-keys-794f9d4d/test-runner.log`
line35 records its unique success. Independent user-data native
`os-test-vps__user-data-f1ae1f18/test-runner.log` success lines are29/31/33
(script) and391/1117 (each cloud format). Per-command `command.sh`, command.log,
runner-state-path and process-accounting.log agree with the fixed rows and roots.
The cloud-config native success timestamp is05:10:00Z; its outer accounting row
ends05:10:01Z. No extra example or outcome is inferred from that difference.

User-data /3–/5 used the SAME ACTUAL immutable JSON
`/nix/store/rf4yhz2sdrqkr524p8ji4p9bz8myyclk-os-test-vps-user-data.json`
(DRVadjqyz151wqqd3c56xxzw77k10x65m7l), with the4b81/4f37/0e51 exact checked
script hashes already recorded above and parent-sampled for these invocations.
Regression actual JSON is
`/nix/store/0njfqkfxz3yxp0hfx2qqs0m8czbdr04z-os-test-vps-reinstall-with-user-data-and-keys.json`;
its default scriptSHA42b37302136d9f76095948ba1fee9125c8bd0fd8d2a47d18cab576908a64c650
and actual machineSHA673172a73eb65628c26d52c9ffd7a3f16f775a59d65d8ac8345ee599fc13e944
were confirmed from that immutable config. All four actual configs share that
machine identity and2VM/16384MiBRAM/16384MiBshm/12CPU/max8192MiBVM profile.
This is actual current invocation binding, not old-pass or preflight reuse.

Each independent format passes its own primary accepted-response/ownership,
900s authoritative DB wait and required create/reinstall/2035/start done1/status1
and corresponding failure-receipt audit before first-start effects. Fresh reinstall
requires its own verified old baseline, new contents/marker and absence of old
marker. Script additionally passes exported VPS ID/boot cleanup and unchanged
normal standalone wrapper/payload staging; cloud formats retain successful
status and exact NoCloud seed assertions. The preserved regression retains its
ORIGINAL helper/arguments: reinstall/deploy-key/deploy-user-data/start handles,
start reversible2, running VPS, auto-add authorized key and script output after
reinstall. The new primary audit is not attributed to this unchanged regression.

Closed native accounting has both identities ended, no retained QEMU/runpath:

| Directory | Services PID/start ticks | Node PID/start ticks |
| --- | --- | --- |
| /2 | 2786180/269908303 | 2786331/269908405 |
| /3 | 2923553/270020172 | 2923647/270020275 |
| /4 | 3098977/270189418 | 3099052/270189521 |
| /5 | 3361299/270390824 | 3361396/270390927 |

Together with accepted /1, five required invocations and15natural example
executions are complete (7aggregate+1regression+3script+2config+2cloudscript).
Public-key /6 remains UNVERIFIED in this packet and solely parent7016-observed;
no /6 directory/root/current row, proc, CI or parent tool was read. Cleanup here
is specific to these closed fixtures, with no global-quiescence claim.
Image archive checksum, apt process exit and original503 issuer remain unknown;
no service/transaction forensics, graph/query, check, source/history edit or
runtime action was added. All earlier failure/recovery/latch/config provenance
remains retained. This evidence does not gate the already running last selector.

## Final d196 six-selector receipt — local batch PASS

Original parent7016 terminatedEXIT0, all parent observation cells settled.
Accepted driverb09ef2a524d5de0e46eaf4a90e98af5e2cdd0c0a8cc4e685fc6d8245147cfe1b
ran ONCE; artifacts `accepted-vps-checks.aRpfwoCU`. Entire outer batch UTC:
2026-12-01T02:36:25Z→05:57:41Z. Parent's final fixed-row parse verifies EXACTLY
these six unique selectors in planned order, no missing/suffix row and all24
runner/tee/accounting/accountingtee exit fields0. Accepted /1–/5 evidence above
is reused without rereading it; only newly closed /6 and its sixth row were read.

| Selector | Natural example executions | Native test seconds | Outer interval UTC |
| --- | ---: | ---: | --- |
| vps/user-data#* | 7 | 4227.07 | 02:36:25→03:49:52 |
| vps/reinstall-with-user-data-and-keys | 1 | 1099.91 | 03:49:52→04:08:30 |
| vps/user-data#script | 3 | 1665.17 | 04:08:30→04:36:35 |
| vps/user-data#cloudinit-config | 2 | 1984.27 | 04:36:35→05:10:01 |
| vps/user-data#cloudinit-script | 2 | 1971.30 | 05:10:01→05:43:14 |
| vps/public-key | 1 | 848.67 | 05:43:14→05:57:41 |

These are16successful example executions, not16unique behaviors. Aggregate's
shared7example lifetime and each separate invocation are independently covered;
no manual install/reset/repair, flags, retries or pass substitution were used.
Normal primary create/reinstall acceptance and ownership precede the900s
authoritative wait and required transaction-success audit before genuine fresh
effects. First-start contents, reinstall freshness/old-marker absence, cloud
completion/NoCloud seed, script VPS-ID/cleanup and standalone staging remain
asserted. Preserved combined key/script assertions remain unchanged. The separate
key case additionally passes its requested-key exactly-once/count assertions.

Newly closed `/6` command/native logs record its only example naturally succeeded
314.33s at05:57:05Z; native test ended05:57:40Z and wrapper/accounting row ends
05:57:41Z. Native success is `test-runner.log` line32 under
`/tmp/os-test-vps-accepted-checks.oUYnk7ND/os-test-runner/os-test-vps__public-key-d247213d`.
Its closed command.sh, command.log, runner-state-path and process-accounting.log
are in `accepted-vps-checks.aRpfwoCU/6`. ServicesQEMU3612951/start270588955 and
nodeQEMU3613018/start270589058 ended; accounting found no retained runpath.
Together with accepted /1–/5, all12owned VM identities ended and each unique
fixture's native accounting is clean. Batch join is terminal, with no global-host
or remote-CI quiescence claim and no new proc/control inspection.

Parent's immutable /6 sample binds ACTUAL
`/nix/store/8cf2y37v178hbnyplfwai3cksy2rl1fm-os-test-vps-public-key.json`,
DRVyyd85icnzwvsz8rkwwgaj4c0cslnwfxc, defaultSHA
ba460a4dc59bb18bfa160b3efd33963684f20ed7a4c77495d30e2c90a2597448.
Together with the accepted actual user-data/regression configs above, all six
invocations bind actual machine673172a73eb65628c26d52c9ffd7a3f16f775a59d65d8ac8345ee599fc13e944
and2VM/16384MiBRAM/16384MiBshm/12CPU/max8192MiBVM, with reviewed4b81/4f37/0e51
user-data bytes and42b373 regression bytes. These exact current executions are
bound by the accepted clean-d196/base9b/lock217f wrapper guards, not older passes
or direct-evaluation image assumptions. Exact guest image archive checksum,
allocated addresses, apt process exit and original HTTP503 issuer remain
unestablished; no graph/transaction-forensics collection was added to settle them.

Parent's fresh read-only command4984 terminated0 at05:59:10.586339Z: localHEAD
d196778abd5f9a4c3b21761dc38e22cba82c46c9 CLEAN, complete two-commit series
coverage2e7ff7b1f29b50536023cabc50007957f4781ea0 then diagnosticsd196, canonical
SSH origin, remotefeatured196/master9b913695f58789a5d6cf1e10f2b587e101e696fc
unchanged and reviewed-base ancestor exit0. This supplied proof was reused,
without another Git/SSH query. Full history/messages/diff/docs and accepted
narrow four-lane review provenance remain in the
[final source packet](implementation-evidence.md#accepted-response-final-affected-review-packet--ready-at-d196).
No migrations or superseded fixup/update stream was added; README behavior and
deferred NixOS prerequisite explanation remain faithful.

CI remains separate: root runtime observere45ff594377c4db18e058646c0a146ab
validated run46561830269/attempt1/workflow228803702/headd196 IN_PROGRESS at
05:59:10.203579Z. No current CI verdict or old API/i18n result is claimed, and
no CI query/observer was added. No default integration approval, production
deployment or NixOS runtime coverage is claimed. Original natural failures,
interruption/recovery distinctions, earlier SHAs/configs/latches remain intact.
Session remains open/active; parent owns tracking and handoff. This routine final
receipt changes only existing evidence records and does not reopen source review.
