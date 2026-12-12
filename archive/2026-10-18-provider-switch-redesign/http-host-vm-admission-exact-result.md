# Exact session recovery boot verification

- Result: **failed** (exit status 1)
- Tested revision: `a54992e295301096987a9f3cfd50421f78170362`
- Command: `nix build --no-link --print-build-logs .#checks.x86_64-linux.session-recovery-boot`
- Working directory: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace`
- Elapsed: 813 seconds
- VM test derivation: `/nix/store/a154qqmz2way6ak5813cpsh6a86psak8-vm-test-run-dev-workspace-session-recovery-boot.drv`
- NixOS test driver derivation: `/nix/store/yd1fqz0wjjh38hbzw5j2lmwvxv2whwhs-nixos-test-driver-dev-workspace-session-recovery-boot.drv`
- Complete stdout/stderr: `work/http-host-vm-admission-exact.log`
- Exact exit status: `work/http-host-vm-admission-exact.exit` (`1`)

Bounded failure excerpt:

```text
!!! Test "new scoped requests preserve the daemon and foreign processes" failed with error: "boot package reconciliation did not settle"
AssertionError: boot package reconciliation did not settle
error: Cannot build '/nix/store/a154qqmz2way6ak5813cpsh6a86psak8-vm-test-run-dev-workspace-session-recovery-boot.drv'.
Reason: builder failed with exit code 1.
```

The build reached the VM test. The VM test driver logged cleanup and QEMU termination. No cancellation was taken. This is verification evidence only; no acceptance decision is recorded here.

Parent collected the utility-owned artifacts from their misplaced work-root paths after terminal completion; original report and placement checksums are retained.
