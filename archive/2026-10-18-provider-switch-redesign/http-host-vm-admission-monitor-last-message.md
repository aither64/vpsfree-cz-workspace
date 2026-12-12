**Result: failed** — exit status 1 after 813 seconds.

- **Tested SHA:** `a54992e295301096987a9f3cfd50421f78170362`
- **Command:** `nix build --no-link --print-build-logs .#checks.x86_64-linux.session-recovery-boot`
- **VM test derivation:** `/nix/store/a154qqmz2way6ak5813cpsh6a86psak8-vm-test-run-dev-workspace-session-recovery-boot.drv`
- **Evidence:** [full log](/home/aither/workspace/ai/vpsfree.cz/work/http-host-vm-admission-exact.log), [exit status](/home/aither/workspace/ai/vpsfree.cz/work/http-host-vm-admission-exact.exit), [result report](/home/aither/workspace/ai/vpsfree.cz/work/http-host-vm-admission-exact-result.md)

The VM test reported `new scoped requests preserve the daemon and foreign processes` failed because “boot package reconciliation did not settle.” The test driver logged cleanup and QEMU termination. No cancellation was taken. This reports verification evidence only; it makes no acceptance decision.