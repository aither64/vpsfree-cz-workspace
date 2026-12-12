# Exact session recovery boot verification

- Result: **failed** (exit 1).
- Tested revision: `f2a26ea79c128ed0786f909c1facd39231ebb8b4` (worktree was clean before launch).
- Command: `nix build --no-link --print-build-logs .#checks.x86_64-linux.session-recovery-boot`
- Working directory: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace`
- Elapsed: 758.808 seconds.
- Test derivation: `/nix/store/4zmb8k8417rc2nhxjpn19wljarxpk642-vm-test-run-dev-workspace-session-recovery-boot.drv`
- Complete stdout/stderr: `work/2026-10-18-provider-switch-redesign/http-host-vm-final-exact.log`
- Exact exit status: `work/2026-10-18-provider-switch-redesign/http-host-vm-final-exact.exit`
- Owned build process and VM: finished; VM cleanup was logged.

Bounded failure evidence:

```text
vm-test-run-dev-workspace-session-recovery-boot> machine: (finished: waiting for success: runuser -u developer -- env XDG_RUNTIME_DIR=/run/user/1000 test -S /run/user/1000/dev-workspaces/fixture/tmux.sock, in 0.35 seconds)
vm-test-run-dev-workspace-session-recovery-boot> (finished: subtest: lingering starts the application after a disposable VM reboot, in 56.95 seconds)
vm-test-run-dev-workspace-session-recovery-boot> subtest: new scoped requests preserve the daemon and foreign processes
vm-test-run-dev-workspace-session-recovery-boot> machine: must succeed: runuser -u developer -- env XDG_RUNTIME_DIR=/run/user/1000 sh -c 'systemctl --user show workspace-codex@fixture.service -p MainPID --value'
vm-test-run-dev-workspace-session-recovery-boot> machine # [   49.518514] runuser[1180]: pam_unix(runuser:session): session opened for user developer(uid=1000) by (uid=0)
vm-test-run-dev-workspace-session-recovery-boot> machine # [   49.798985] runuser[1180]: pam_unix(runuser:session): session closed for user developer
vm-test-run-dev-workspace-session-recovery-boot> machine # [   51.812627] workspace-host[748]:     </body>
vm-test-run-dev-workspace-session-recovery-boot> machine # [   51.821388] workspace-host[748]: </html>, url: http://127.0.0.1:2455/v1/models?client_version=0.163.0
vm-test-run-dev-workspace-session-recovery-boot> machine # error: workspace package transition is in progress; retry shortly
vm-test-run-dev-workspace-session-recovery-boot> machine # [   54.614897] runuser[1204]: pam_unix(runuser:session): session closed for user developer
vm-test-run-dev-workspace-session-recovery-boot> machine: output:
vm-test-run-dev-workspace-session-recovery-boot> !!! Test "new scoped requests preserve the daemon and foreign processes" failed with error: "command `runuser -u developer -- env XDG_RUNTIME_DIR=/run/user/1000 sh -c '/nix/store/9a0yicr46s5g8qvapj3k143zfpy381jy-dev-workspace-0.2.0/bin/workspace-host provider request fixture pooltwo cccccccc-cccc-4ccc-8ccc-cccccccccccc'` failed (exit code 1)"
vm-test-run-dev-workspace-session-recovery-boot> !!!     return machine.succeed(user_prefix + "sh -c " + shlex.quote(command))
vm-test-run-dev-workspace-session-recovery-boot> !!! 
vm-test-run-dev-workspace-session-recovery-boot> !!! RequestedAssertionFailed: command `runuser -u developer -- env XDG_RUNTIME_DIR=/run/user/1000 sh -c '/nix/store/9a0yicr46s5g8qvapj3k143zfpy381jy-dev-workspace-0.2.0/bin/workspace-host provider request fixture pooltwo cccccccc-cccc-4ccc-8ccc-cccccccccccc'` failed (exit code 1)
vm-test-run-dev-workspace-session-recovery-boot> cleanup
vm-test-run-dev-workspace-session-recovery-boot> kill QemuMachine (pid 12)
vm-test-run-dev-workspace-session-recovery-boot> machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/bin/python3.13)
vm-test-run-dev-workspace-session-recovery-boot> machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/bin/python3.13)
vm-test-run-dev-workspace-session-recovery-boot> (finished: cleanup, in 0.23 seconds)
error: Cannot build '/nix/store/4zmb8k8417rc2nhxjpn19wljarxpk642-vm-test-run-dev-workspace-session-recovery-boot.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n04q2ndpl4jssfmvgbw5mrhnd7c10gij-vm-test-run-dev-workspace-session-recovery-boot
```
