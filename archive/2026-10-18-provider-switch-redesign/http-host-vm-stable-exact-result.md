# HTTP host VM stable check result

- Result: passed; launcher exit status `0` and captured exact command exit status `0`.
- Source revision: `8385699aabcc2cfc74b585ca653a4658ff3eef75`.
- Command: `python3 /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/run-http-host-vm-stable.py`
- Working directory: `/home/aither/workspace/ai/vpsfree.cz`.
- Stage: `vm-check`.
- Elapsed: `926.054` seconds.
- Test derivation: `/nix/store/5sqzn5zybnsrqa4jxmbz287grlxlbg0y-vm-test-run-dev-workspace-session-recovery-boot.drv`.

The captured log ends with `test script finished in 585.13s`, VM cleanup, and QEMU termination. It also contains a Python `AssertionError` from a provider state assertion at one point in the test output; the enclosing launcher and captured command both report exit `0`. This records the output without interpreting it.

Evidence:

- Log: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-stable-exact.log`
- Exit receipt: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-stable-exact.exit`
- Command result: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-stable-exact-command-result.json`
- Retained driver root: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/http-host-vm-stable-driver-root`

The disposable VM was cleaned up by the test runner. The retained driver root and evidence files remain in place. No operation is still running.
