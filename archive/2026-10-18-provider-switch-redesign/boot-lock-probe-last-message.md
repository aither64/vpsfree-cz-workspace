- **Result:** Failed; exit status `130`. The probe did not reach its requested lock-holder observation.
- **Run:** The single assigned command against the parent-identified `a549` artifact; elapsed about 7 minutes 10 seconds.
- **Observed output:** The guest repeatedly reported missing `timeout` and `base64`; `runuser` reported `failed to execute env: Permission denied`. The service wait ended with `KeyboardInterrupt`.
- **Cleanup:** The driver logged QEMU termination. No process remains running; the assigned temporary directory is intact.

Evidence: [full captured output](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-probe.log), [exit status](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-probe.exit), and [run record](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/boot-lock-probe-result.md).