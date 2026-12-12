**Result: failed**, exit status `1`. The test stopped at the `dev-workspace-workspace_host` prerequisite, so the VM test driver did not run.

- **Revision:** `8fbd018f8d3979f2aae598cbd7643e501f393415` (clean HEAD verified)
- **Command:** `nix build --no-link --print-build-logs .#checks.x86_64-linux.session-recovery-boot`
- **Elapsed:** 46 seconds
- **Artifacts:** [full log](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-exact.log), [exit status](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-exact.exit), [result report](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-exact-result.md)
- **VM test derivation:** `/nix/store/l81b78nidqrrrxrjp1mk2hfj0dfpcwa1-nixos-test-driver-dev-workspace-session-recovery-boot.drv`

The prerequisite reported an assertion failure in `test_recovery_vm_wait_returns_terminal_to_python_and_keeps_expected_recovery_phases`. No process remains running. I did not retry or diagnose the failure, and made no source, approval, or deployment changes.