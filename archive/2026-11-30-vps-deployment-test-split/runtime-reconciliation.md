# Duplicate local batch reconciliation

Scope: reconcile only the two session-owned test effects reported by the lead.
No application/source/index/history changes, new tests, replacement watcher,
session/service lifecycle operation or broad process termination were performed.
Lead owns the monitor fence and continued original observation.

Native operation: `2e8b31ae9fe347b6ab2ffae754eaebc1`;
utility: `01a22d53-d354-7c31-92d9-cac0bbd6ce3a`.
The utility reported terminal INCOMPLETE after accidentally launching the same
batch twice. Both original tool handles were inaccessible to implementer0 and
lead (`29206`, `76375`: Unknown process id). Durable artifacts/process identities
remain authoritative for local effect accounting; these reads do not claim a
native tool-session completion receipt.

Boot identity at inspection: `8f3d3e6c-c527-42bd-aad9-bd1ef3fd7c3d`.
All start identities below are Linux `/proc/<pid>/stat` start-time ticks and
were checked against native machine launch receipts where applicable.

| Run / native temporary root | Batch PID/start | Runner PID/start | Evaluator PID/start |
| --- | --- | --- | --- |
| Original `integration-batch.uZSOqn2F`, `/tmp/os-test-vps-deployment-batch.7cBydQFx` | 51080 / 265880879 | 51156 / 265880903 | 53506 / 265882894 |
| Duplicate `integration-batch.mUCkNmM9`, `/tmp/os-test-vps-deployment-batch.DDGMYUpV` | 52682 / 265881535 | 52717 / 265881554 | 53544 / 265882965 |

The duplicate directory is exactly `mUCkNmM9`, including the second capital M;
`mUCkNm9` in the initial utility report was a typo. Both runs were on their first
selector, `vps/public-key`. They built the same native configuration
`/nix/store/5bgc1dd2cq2w0nncb6kqjky7rd88jnhb-os-test-vps-public-key.json`.
Each reserved two VMs / 16 GiB RAM / 16 GiB shared memory / 12 vCPU independently.
Their multicast ports differed (11805 original, 12541 duplicate); sockets,
disks and temporary roots were separate. Duplicate resource reservation was
unnecessary and uncoordinated, but no original resource failure was established.

| Native QEMU identity | Original | Duplicate |
| --- | --- | --- |
| Services PID/start | 88919 / 265909118 | 88752 / 265908739 |
| Node PID/start | 89101 / 265909221 | 88795 / 265908841 |

## Duplicate interruption and terminal evidence

1. Opened pidfds and rechecked duplicate batch/evaluator start ticks and command
   lines. Sent SIGSTOP only to batch 52682, preventing it from advancing to a
   second selector during reconciliation.
2. Sent SIGINT only to evaluator 53544. Its native `test-runner.log` records
   `Interrupt` unwinding through `TestEvaluator#do_run`; the existing ensure
   path performed native VM cleanup.
3. Native duplicate `node-log.log` and `services-log.log` record `qemu_exit`
   status 0 and `destroy` at 2026-11-30T16:46:09Z/16:46:10Z. Both QEMU and all
   four observed virtiofsd process identities disappeared. The evaluator ended.
4. Duplicate runner 52717 reached zombie state with the recorded start identity
   and wait exit_code 256, proving runner exit 1. Only after proving this
   nonzero result, sent SIGCONT via pidfd to the exact stopped batch. It reaped
   its runner, performed its own accounting and exited without another selector.

Duplicate `results.tsv` final row:

```text
vps/public-key  2026-11-30T16:40:19Z  2026-11-30T16:46:45Z  runner=1  tee=0  accounting=0  accounting_tee=0
```

Its `active-selector.tsv` is `ended`. `1/process-accounting.log` confirms both
QEMU identities ended and no retained QEMU/run-path process. Final member
inspection found no duplicate-root process after excluding only the inspection
process and its ancestors. Exact duplicate wrapper/parent 52682/52680, runner
52717, tee 52718, evaluator 53544, QEMU 88752/88795 and virtiofsd
88734/88736/88757/88759 were all absent. No files, directories or logs were
deleted. This is intentional interruption evidence, not an application-test
failure or pass.

## Original handback

Original run was never signaled or changed. At the last member snapshot,
2026-11-30T16:47:51Z, its batch/runner/evaluator and both QEMU identities above
were present with matching start ticks. It remained on `vps/public-key`;
services reached its login prompt, node was still in native boot/start waiting
with CPU/memory activity. No concrete application failure, kernel build or
runtime pass was established. Original effects are still live, so the old
monitor fence must remain unresolved until their terminal accounting is known.

Lead explicitly owns minimal parent-fallback observation from this handback,
using the original active-selector/results/native logs/receipts. Implementer0
stops parallel polling and retains diagnosis/fixes if lead reports an actual
failure. No rerun or replacement watcher/batch is authorized by this receipt.
The original native utility/tool ownership gap remains explicit.

## Node startup diagnosis checkpoint, 2026-11-30T16:51:54Z

Lead temporarily assigned native-log diagnosis to implementer0 while pausing
parallel native-log reads. The existing run had already advanced: native
`test-runner.log` records 17:50:41+0100, `[1/1] Evaluating 'standalone public-key
deployment deploys the requested key exactly once'`. That entry follows suite
bootstrap, proving services/node startup, API/nodectld/node readiness and key
unlock completed. It is progress evidence, not an example result or runtime pass.

Node console had grown to 4703 bytes and reached the shell prompt. Late startup
included `Waiting for service set-clock to start`, NTP rate-limit responses at
17:49:23/24, then a clock step at 17:50:03 with offset +31.544601s, followed by
`System clock set` and successful set-clock completion. This identifies concrete
environment timing during startup; it does not attribute the entire build/boot
duration to NTP. No native deadline failure or kernel/product failure was found.

Lead accepted this as sufficient progress proof and stopped further diagnosis.
No additional command/run, interruption or source change was needed. Original
observation returns to root's existing parent fallback; implementer0 performs no
parallel original-log polling and retains diagnosis only for an actual failure.

## Read-only observer registration diagnosis, 2026-11-30

Lead reported unconfirmed start and status for observation-only operation
`6fcb1d3263204bf8a12427116b9d399d`. Implementer0 performed bounded read-only
record/process diagnosis; no monitor action, helper, test or process control
was submitted, and original batch logs were not read alongside root.

The authoritative operation-store directory inspected was
`/home/aither/.local/state/dev-workspaces/monitor-operations/8a2a555cb2f65b336ae8727305f7aaaac277dbdf66f266adde8c8af18bf12836/`.
The exact `<operation-id>.json` did not exist. Only `.json.lock` existed:
zero bytes, inode 8599193, mtime 2026-11-30T17:20:25.371510Z, with no matching
holder in `/proc/locks`. Exact argv matching for the absolute
`observe-original-batch.py` path found no helper process.

A read-only SQLite connection (`mode=ro`, `query_only=ON`) to the existing
submission store
`/home/aither/.local/state/dev-workspaces/submissions/bced879de15a05f23836072b53ea2860aa13a982415f07bf83ab93a6ee8c9ea6.sqlite`
found zero `submission_records` rows containing the exact operation ID in
payload or attempt_id at 2026-11-30T17:24:14.527396Z. No unrelated row payloads
were retained.

No durable registration/submission/native launch receipt or visible reader PID
was found. This establishes exact record absence during inspection, not that
an attempted or already-completed helper without persistence is impossible.
Opaque unconfirmed public start/status responses remain the status constraint;
root must not rely on a verified continuation receipt that does not exist.
Investigation stopped at this boundary without a runtime repair, service restart,
private helper, new operation or source/resource mutation. Root owns any unchanged
request retry and all monitor-fence decisions; original parent fallback remains.

## Cloud-config waitpoint diagnosis, 2026-11-30

Lead assigned bounded existing-log diagnosis for the original run's
`cloudinit-config` subset in `/tmp/os-test-vps-deployment-batch.UVzIs4ZJ` while
pausing parallel native-log reads. No new API/guest command, check, interruption
or source change was performed.

Existing `services-shell.log` shows normal create with attached user data from
18:34:28 to 18:36:49+0100, status 0, elapsed 140.95s. Chain/audit queries ended
by 18:37:04. The test advanced through those assertions and VPS running-state
checks; `vps show` reported `is_running:true` at 18:38:16. Thus the current
wait is after successful create/deploy/start operation checks, rather than
evidence of a currently blocked package installation transaction.

Existing `node-shell.log` shows the first exact-effect read at 18:38:16,
ending 18:38:26 with status 1: `/root/user-data-effect` did not exist. The last
completed read in the diagnostic snapshot was 18:44:31–18:44:38, with the same
absence; another read began 18:44:39. This is the asynchronous first-start
effect loop, before the test's later `cloud-init status --wait --long` check.
No guest cloud-init status/unit/journal evidence is present in these host logs,
so active package progress, delayed cloud-init and a cloud-init failure cannot
be distinguished from these reads alone.

The existing framework loop uses its configured 900-second default, starting
at 18:38:16. Its native deadline is approximately 18:53:16+0100 /
17:53:16Z, plus a current bounded read's overhead. No new timeout was added.
The narrow possible follow-up, if lead separately releases guest reads, is one
read-only status/unit/journal bundle for the existing VPS 1 before native VM
cleanup; no repair, reset, install or restart. Otherwise root retains existing
deadline observation and its eventual evidence. Implementer0 stops native-log
polling at this concrete gap and retains diagnosis on a subsequent assignment.

## Released guest diagnostic: safe-interface constraint

Lead subsequently released one read-only guest cloud-init status/unit/journal
bundle, conditional on a supported safely serialized command interface. The
exact existing UVzIs4ZJ node was verified from native launch receipt and `/proc`:
PID 518454 / start ticks 266158284, with its disk argument pointing to this
run's `node-tank.img`. The same run's ordinary create response identifies VPS
1, hostname `cloudinit-config-create-3f2cdad00927`, node 101, template 1, action
state 2.

Actual config `/nix/store/9dh30y6l42qjb6ypqa3xfyw036vndjsx-os-test-vps-user-data.json`
declares `testShells=1`, `shells=[]`, transport `virtserialport`. QEMU has only
shell0, socket `acaa2b0274cba2a5-shell.sock` under this run's socket directory,
and no host-forwarded independent SSH channel. That shell is already used by
the original effect polling.

Pinned `OsVm::Shell` owns a UNIXServer/accepted IO inside the evaluator and
serializes execution with an in-process Ruby mutex. Its `prepare` unlinks and
recreates a socket. The installed OsVM CLI exposes a Ruby script loader, not an
external attach/command broker sharing the evaluator's mutex. An independent
caller therefore cannot establish supported serialization with this active
shell by opening the socket or creating a new Machine/Shell object.

The diagnostic stopped at this interface constraint. No guest/API/shell command
was issued, no raw channel bytes were sent, and no resource/source state was
changed. Cloud-init's concrete guest-side cause remains unknown. The proposed
smallest later correction is bounded on-failure guest diagnostics invoked by
the original test worker through its existing serialized node command path,
before cleanup, once this live attempt is quiescent and a new change is released.
No product fix, manual payload execution or repair boot is proposed from absent
evidence. Root resumes sole native observation; implementer0 stops parallel reads.

## Original cloud-config failure and terminal recovery

The original create example genuinely failed at 18:53:17+0100 after 1137.01s,
following the existing 900-second first-start effect wait. The expected marker
remained absent. Reinstall's example began at 18:54:13; lead then directed
stopping the remaining local batch to avoid another blind wait.

Implementer0 rechecked batch PID 51080 / start 265880879 and exact script argv
through a pidfd, then SIGSTOPped that wrapper. Current cloud processes were
runner 502898 / 266146636, tee 502899 / 266146636, evaluator 504257 / 266148658.
Native QEMU receipts matched services 518395 / 266158181 and node 518454 /
266158284. After rechecking selector/start identity, SIGINT was sent only to
the evaluator, allowing native ensure cleanup. Node/services native logs record
qemu_exit status 0 and destroy at 18:57:18/19+0100. Runner exit 1 (zombie wait
code 256) and tee exit 0 were proven before SIGCONT resumed the exact wrapper
to reap, record accounting and exit naturally.

Final original `results.tsv`:

| Selector | Started–ended UTC | Runner / tee / accounting / accounting tee |
| --- | --- | --- |
| `vps/public-key` | 16:40:12–16:57:16 | 0 / 0 / 0 / 0 |
| `vps/user-data#script` | 16:57:16–17:24:29 | 0 / 0 / 0 / 0 |
| `vps/user-data#cloudinit-config` | 17:24:30–17:57:59 | 1 / 0 / 0 / 0 |

Active selector is ended. All three original per-command accounting logs record
native QEMU identities ended and no retained run-path processes. Targeted final
inspection of all three original temporary roots found no matching processes,
excluding only the diagnostic process and its ancestors. Original wrapper,
cloud runner/tee/evaluator, both QEMU and virtiofsd 518335/518337/518401/518403
were absent. Original and duplicate logs/receipts remain intact; no files or
resources were deleted outside native runner cleanup.

The native second-example failure event at 18:57:18 / 184.68s resulted from
intentional interruption. Existing services log has no reinstall API call; it
does not establish a reinstall pass or product failure. Cloudinit-script,
aggregate user-data and the preserved combined regression were unrun locally.
All old local batch effects are quiescent; original opaque tool-session exit
receipt and monitor-fence decisions remain root-owned, not inferred here.

### Smallest proposed diagnostic change (not implemented)

Limit source scope to a small local helper and cloud-format calls in
`tests/suite/vps/user-data.nix`. Collect one read-only bundle from the original
worker's existing `node` object / `vps_exec` path at first running state and on
failure, before after-example stop/native VM cleanup. This shares the existing
evaluator serialization and needs no external broker, shell, fixture or selector.

Bundle: nonwaiting `cloud-init status --long`; actual available cloud-init
units and their LoadState/ActiveState/SubState/Result/ConditionResult; bounded
relevant journal/cloud-init log tails (about 80 lines); disabled-marker and
NoCloud seed metadata plus supplied payload header only. Print every command's
exit independently so nonzero status cannot suppress remaining evidence.
Use a roughly 30-second diagnostic command bound, never exceeding 60 seconds.

Count the initial snapshot within the existing effect polling window; retain
the original first-start assertions and 900-second eligibility deadline. On
failure, capture diagnostics without masking/replacing the original exception,
timeout or result, even if diagnostics themselves fail. Do not catch an
intentional Interrupt for extra diagnostic work. No payload execution,
cloud-init wait/reset/clean/install/enable/restart or repair boot.

After lead releases the brief: quick parsing/generated-Ruby/required hook
checks, a committed focused change and affected independent review precede one
monitored cloudinit-config diagnostic run. No new test attempt or source patch
has been started by this proposal. Production cause/correction remains unknown
until worker-owned guest evidence is obtained; do not infer a handler fix.

## Diagnostic operation validation triage

After affected review cleared diagnostic head cf7e04ac, lead reported generic
unconfirmed start/status for `a831f2c4dbed47c7952d699eb7148be7`. The proposed
2000-character brief limit was a hypothesis, not the inspected validator.

Selected `/home/aither/bin/dev-session` points to package
`/nix/store/xh9kkcmnbnw4j2gb00gns174igvbwwh7-dev-workspace-0.2.0`; its exact
derivation source is `/nix/store/qx6i725nf13siprb7yxcjrj9x3pc4n34-source`.
The retained zzb605qj package's source is
`/nix/store/64nw0ir61qdrissxm1pn5ic3bic2j9kw-source`; the relevant limits agree.

Exact selected-source references:

- `portal/internal/monitoroperation/service.go:24`: bounded text uses Go
  string byte length, valid UTF-8 and no NUL.
- `service.go:55-57`: brief must be nonempty and at most **20,000 bytes**;
  error is `monitor start requires a stable ID and bounded nonempty brief`.
  Cancellation scope is bounded to 4096 bytes; encoded source to 16 KiB, and
  argv/source text fields have their separate 4096-byte limits.
- `portal/cmd/workspace-portal/monitor.go:24`: whole request limit is 128 KiB.
- `portal/cmd/workspace-portal/monitor_mcp.go:63-64`: invalid start shape returns
  explicit `No monitor action was submitted`; lines 81-82 instead mask an
  invocation-run error with the generic unconfirmed response.
- `service.go:344-401`: validation precedes owner/session checks, reservation
  and `launch`; `store.go:331` creates the durable per-ID reservation/lock.
  `launch.go:110-116` saves `CreateAttempted` before starting a native thread.
  Existing ID reuse with a changed request digest is rejected at service.go:369.

Exact a831 operation JSON **and** `.json.lock` were absent in the existing
workspace monitor store. Read-only submission-store lookup found zero matching
payload/attempt IDs. Both `cloudinit-diagnostic.launch` and `.lock` were absent;
exact argv process matching found no wrapper. The wrapper's cf7 head/hash08024
identity was not modified or executed. Under the inspected normal submission
path, native launch requires the earlier durable reservation; no such registered
or submitted source is evidenced here. Generic acknowledgement alone still
does not identify the pre-reservation error or prove a length rejection.

No monitor/test/helper retry, CI polling, service/private lifecycle action,
runtime repair or source/resource mutation was performed. A shorter ASCII brief
with a reference to the existing run receipt is within the explicit limit, but
is not a proven fix for this opaque error. Root owns any request correction and
fresh/same-ID decision after checking durable idempotency; implementer0 stops at
this evidence and does not submit a corrected request.


## Corrected 993f attempt: accepted stop before baseline refresh

Lead released exact native interruption before any refresh/rebase, to avoid
spending guest time on the superseded baseline. Verified session/env and
retained implementer settings. Launch receipt binds source
`993f3fd39a52367c73d7c755df58667bc5031ada`, wrapper 3514202/start267155604,
`cloudinit-consolidated.J75hGHyO`, and
`/tmp/os-test-vps-cloudinit-consolidated.NSPIM8Rs`. Wrapper hash remains
`9903eaa6077441e720bfc945e3f6d84f0211f822801853540ed5bc3a15a2bc06`;
lock hash `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.

Exact pre-control process identities (PID/start ticks): wrapper3514202/267155604,
runner3514362/267155628, tee3514364/267155628, evaluator3520284/267157752,
services QEMU3639019/267191941, node QEMU3639426/267192092, services virtiofs
3638809/267191841 and3638831/267191851, node virtiofs3639128/267191992
and3639137/267191993. Parent edges, argv and unique run-root paths matched.
Native services/node launch receipts independently matched both QEMU identities.
Runner/evaluator argv used pinned33m7zq...test-runner and Ruby3.4.12; wrapper
argv was the exact consolidated script. Only evaluator3520284 was signaled.

At2026-11-30T20:26:11.726484Z, pidfd was opened, evaluator start/parent was
revalidated, and pidfd SIGINT sent. Its native ensure cleaned both machines.
Bounded recovery command session98963 joined exit0 and confirmed evaluator
pidfd terminal. No batch freeze was needed for the single-selector wrapper.
Node native log records TERM20:26:11Z, QEMU exit0/destroy20:26:15Z; services
records TERM20:26:15Z, QEMU exit0/destroy20:26:16Z. All ten known identities
are absent; fresh unique-run argv/cwd scan found no retained process.
Wrapper process-accounting independently records both QEMU identities ended
and no retained QEMU/run-path process.

Wrapper row: start20:12:40Z, end20:26:17Z, runner1/tee0/accounting0/
accounting-tee0; active selector ended. Parent independently joined original
49482 exit1 at20:26:17Z and reports observation cells384/387/390/396/399/
401/403/404 settled. No outer handle was queried by this owner. Native script
log has zero [1/2] or [2/2] example-evaluation markers, zero diagnostic BEGINs,
and no prior example pass/failure result. Post-interruption exception appears
at3479 (21:26:15+0100), Thread#join Interrupt at3549. This was an intentionally
interrupted bootstrap attempt, not a natural assertion timeout or create/
reinstall payload verdict. Runner's terminal failure status remains genuine
command accounting without a fabricated functional result.

Actual retained native config.json resolves to
`/nix/store/zd0wp3insb4vmvvbdv1gr8qp129rnjmn-os-test-vps-user-data.json`;
that immutable file remains present. Parent reported derivation9fhp65s7rikj3bhl09khkddywn9g65p2,
selected cloud-config hash f824af74b2efdf44d6751c7654a34044f4b94198be70d5c36814c46f34913107
and actual packaged machine canonical SHA
0b7552939bff84d2d7b672ff54c2f4204c9f5f5788be22fe5a628f81b7801fb5.
This runtime provenance supersedes the preflight machine digest for this
attempt; no old/new VM pass is inferred from either. Native logs, launch,
results and completed receipts remain retained; no latch/artifact was deleted.

No source/index/history, rebase, replacement run, push/CI, dependency-delta
investigation, session/service lifecycle or unrelated resource control occurred.
Own physical effects are quiescent and parent tool completion is now reported.
Further refresh work awaits lead acceptance and its separate bounded brief.


## Final9eee aggregate: genuine first failure, then native stop

Launch final-vps-checks.Sz0bFYFi/source9eee/lock217f/wrapper18b906 matches
receipt; TMP7nJ0Bif2. Verified PID/start/argv/parent/cwd before control:
wrapper1605912/268873763, runner1606002/268873790, tee1606003/268873790,
evaluator1630035/268892700, servicesQEMU1680556/268916531,
nodeQEMU1680645/268916634, virtiofs1680497/268916431,1680499/268916432,
1680561/268916534,1680563/268916535. QEMU launch receipts matched unique
runroot disks/sockets. Only evaluator pidfdSIGINT sent01:41:32.381985Z,
with start/parent revalidated afteropen. No wrapperfreeze needed: current
aggregate was already genuinely failing and driver stops at nonzero.
Recovery tool87989 terminal0, evaluator pidfdterminal confirmed.

Node native TERM01:41:32Z/exit0+destroy01:41:36Z; services TERM01:41:36Z/
exit0+destroy01:41:37Z. All10identities absent, fresh unique-run argv/cwd scan
empty; wrapperaccounting independently confirms QEMUended/no retainedrunpath.
Onlyaggregate row:00:59:01Z→01:41:38Z,runner1/tee0/accounting0/accountingtee0.
Parent50372 terminal1/cell760+allparentcellssettled, not queried by owner.
Later5outerselectors UNRUN. No other controls/source/history/VM/CI action.

Preserve NATURAL firstscriptcreate failure at02:38:10+0100/83.18s, before
SIGINT. Priorcloudscript2/2naturalPASS394.51s/688.81s. Script[2/3] failure
02:41:36/MachineShellClosed and staging[3/3]02:41:37/streamclosed follow
signal/cleanup; not independent natural assertion outcomes. Closed log starts
cloudconfig script/setup02:41:37 aftersignal but no cloudconfig example entry.
Summaryfailure does not invent payloadfailure for it. Actualconfig symlink
remains bagnkaddw8wrzwdik1m5zdpj05ds67aj JSON/DRVwzwsqbaia156awhgrllfhp4fqbahcf87,
actualmachine3c0c8252db4da4e213bae822240a8780d04490bc10b66caf91b4e433b0a3c70c.
All logs/latches/inputs retained. Cause/gaps in implementation-evidence.md.
