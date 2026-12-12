# Boot lock probe result

- Status: failed; command exited 130.
- Elapsed: approximately 7 minutes 10 seconds (started 2026-10-19 00:42 local; completed about 00:49 local).
- Tested source/package: exact prebuilt artifact identified by parent as `a549`.
- Command: `/nix/store/rgvgg298d3mqj2fpxcqspmy0xayk8302-nixos-test-driver-dev-workspace-session-recovery-boot/bin/nixos-test-driver --config /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-probe-config.json --no-interactive --output_directory /tmp/provider-boot-lock-probe-dacy0dnp`
- Raw observation: VM booted and reached private profile setup. Repeated guest script output says `timeout: command not found` and `base64: command not found`; `runuser` reported `failed to execute env: Permission denied`; service wait did not complete. Driver ended with `KeyboardInterrupt`, exit 130.
- Cleanup: driver logged cleanup and QEMU termination for pid 239309. No command remains running. The assigned `/tmp/provider-boot-lock-probe-dacy0dnp` directory was left intact.
- Full captured output available in `boot-lock-probe.log`; exit status in `boot-lock-probe.exit`.
