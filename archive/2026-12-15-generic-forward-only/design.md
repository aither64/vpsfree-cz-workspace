# Carrier netboot test shell and reboot

The Git transport change is integrated. This fix owns
`confctl/tests/suite/carrier/netboot.nix` on
`2026-12-15-confctl-carrier-netboot` from `03c69d9`.

The two CI attempts at the original base and the HTTPS feature head each
reproduce the same failures. In the vpsAdminOS case, PXE downloads the
kernel, initrd and root filesystem and boots to a serial login. The QEMU
firmware fixture supplies `virtconsole`. The carried guest overrides the
shell transport to `virtserialport` via the imported vpsAdminOS test base
module, so it waits indefinitely for the named device. Explicitly select
`testShellTransport = "virtserialport"` for this VM to match its guest.
Its later kexec example fails before any kexec action because the same
shell is unavailable.

The NixOS test reaches a second login after `kexec-netboot --exec`. The
test runner waits for a framed command reply from the old kernel even
though QEMU leaves the Unix chardev socket open across kexec. Finish any
old-shell request before triggering kexec without a reply requirement.
Wait for the replacement test shell's readiness frame before issuing a
framed command. Serial login alone can precede test shell setup, and the
runner's existing boot flag may still describe the old shell. Require
a successful, nonempty boot ID different from the previous boot. Keep
both generation assertions, report real load, execution or readiness
failures, and retain the existing reboot deadlines.

The first local run passed both initial PXE examples. The NixOS kernel and
getty restarted, but the readiness wait timed out on `virtconsole`. In
the same fixture, vpsAdminOS completed a real kexec readiness handshake
over `virtserialport` and returned the expected new boot ID and generation
marker. Virtconsole permits output loss under backpressure. The fixture
will use the flow-controlled `virtserialport` for both PXE guests, with
matching host and carried guest settings. Keep the existing readiness and
boot-ID assertions, and rerun once on the final candidate.

Use the existing test-runner and pinned OS modules. The fix is test-side,
with no production interface, pin, state format or migration change.
Keep the two fixture corrections together because the carrier netboot
suite exercises both in one run.

Quick checks cover Nix formatting and parsing, embedded Ruby syntax, and
the normal hooks. Evaluate the generated fixture and check for unexpected
kernel builds before starting the VM. After independent review, verify just
`carrier/netboot` using one local runner attempt and the existing QEMU guests.
Use debug mode if stepwise checks are needed. Confirm both PXE clients,
both guests' latest and selected-generation kexec boots, changed boot IDs,
and existing marker, HTTP and artifact assertions. Retain the first failed
phase or final result before considering another run.

- [Baseline VM logs](https://github.com/vpsfreecz/confctl/actions/runs/49125521717/artifacts/16683215474)
- [HTTPS feature VM logs](https://github.com/vpsfreecz/confctl/actions/runs/49615493256/artifacts/16928905825)
