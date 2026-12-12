# Native VM verification result

- Result: **failed** (exit status `1`); the VM test driver did not run because a prerequisite derivation failed.
- Tested revision: `8fbd018f8d3979f2aae598cbd7643e501f393415` (clean worktree verified before launch).
- Command: `nix build --no-link --print-build-logs .#checks.x86_64-linux.session-recovery-boot`
- Working directory: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace`
- Elapsed: 46 seconds.
- Full stdout/stderr: `work/2026-10-18-provider-switch-redesign/http-host-vm-exact.log`
- Exit status: `work/2026-10-18-provider-switch-redesign/http-host-vm-exact.exit`
- VM test derivation: `/nix/store/l81b78nidqrrrxrjp1mk2hfj0dfpcwa1-nixos-test-driver-dev-workspace-session-recovery-boot.drv`
- VM run derivation: `/nix/store/1l8i9wmaf5zrpfm57vikcnybjwmqd6k4-vm-test-run-dev-workspace-session-recovery-boot.drv`

Bounded failure excerpt from the prerequisite `dev-workspace-workspace_host` derivation:

```text
WorkspaceHostTest#test_recovery_vm_wait_returns_terminal_to_python_and_keeps_expected_recovery_phases [source/test/workspace_host/codex_provider_test.rb:653]:
Traceback (most recent call last):
  File "<string>", line 70, in <module>
    assert source.count('with subtest(') == 5
AssertionError
194 runs, 1484 assertions, 1 failures, 0 errors, 3 skips
```

No operation remains running. No retry, diagnosis, source edit, approval, or deployment was performed.
