# Boot lock observation result

- Command: `python3 /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/run-boot-lock-observe.py`
- Source revision: `a54992e295301096987a9f3cfd50421f78170362` (sourcea549)
- Launcher result: exit `0`; elapsed `178.945` seconds.
- Captured log: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-observe.log`
- Exit artifact: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-observe.exit`
- Command result: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-observe-command-result.json`
- Runtime metadata: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-observe-runtime.json`
- Retained root: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-observe-driver-root`

Raw observations from the captured log:

```text
BOOT_OBSERVATION=register-7
Id=boot-probe-register.service
ActiveState=activating
SubState=start
MainPID=986
Result=success
ExecMainStatus=0

Id=workspace-codex-provider@fixture.service
ActiveState=inactive
SubState=dead
MainPID=0
Result=success
ExecMainStatus=0

Id=workspace-codex@fixture.service
ActiveState=active
SubState=running
MainPID=1494
Result=success
ExecMainStatus=0

PID COMMAND         MODE   PATH
1228 .workspace-host WRITE* /home/developer/.local/state/dev-workspaces/transition.lock
986  .workspace-host WRITE  /home/developer/.local/state/dev-workspaces/transition.lock

PID  PPID STAT WCHAN                   COMMAND
986  821  Ssl  futex_do_wait            .workspace-host
1228 821  Ssl  locks_lock_inode_wait    .workspace-host
```

The log ends with `REGISTER_DID_NOT_COMPLETE_WITHIN_PROBE_WINDOW` and `BOOT_OBSERVE_PROBE_COMPLETE`. Captured cleanup lines: `cleanup`, `kill QemuMachine (pid 295371)`, `qemu-system-x86_64: terminating on signal 15`, and `(finished: cleanup, in 0.23 seconds)`. The launcher reached terminal status; the disposable VM cleanup completed in the log. No additional cleanup was performed. The retained root and temporary data remain in place.
