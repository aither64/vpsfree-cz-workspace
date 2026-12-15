# APU TFTP boot fixture

## Final result

The isolated NixOS test passed on `4ec75825`. With the secondary address delayed, TFTP waited. After assignment the client downloaded the sentinel and matched its bytes. Forcing the provider to fail kept the daemon down and UDP/69 closed. The wrapper completed at 22:23:09 UTC with exit 0. JUnit reports one test and zero failures or errors.

The fixture is prepared for the lead's post-review run. It has not been
built or started. It binds CONFIG base
`78d856c66250ceab5056957cf3bb2ca3c05f0c28` and final candidate
`4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6`, tree
`fdc2dfa00896082e8bc4c879b14c450a58f608a5`, in the registered
`configuration-int-apu-tftp` checkout. It uses stable nixpkgs
`66c57d8321982360dbdfea29dc7815778ae28b97` and the rendered output from
pinned confctl `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`.
Implementer1 confirmed the frozen revision and supplied the rendered Brno
and Prague units and the effective health check. The two actual host builds
remain in implementer1's scope.

## What the one guest checks

- The NixOS test system consumes the exact Brno TFTP and address unit
  derivation outputs. Before boot the wrapper compares both files and the
  native NixOS address script byte-for-byte against the source owner's
  rendered evidence. The daemon is atftp 0.8.1 with the unchanged
  `--daemon --no-fork --bind-address 172.19.254.253` and carrier root.
  The production provider still configures the same two addresses and route.
- The fixture creates a dummy `enp1s0` and supplies the primary address
  inside the guest. A guest-only systemd `ExecStartPre` drop-in blocks the
  real address provider. Check that `network.target` is active, the
  secondary address is absent and TFTP remains queued without a process
  or socket. The provider's native script remains unchanged.
- Release the gate. Require a successful provider, active TFTP, and
  `172.19.254.253:69` as the sole UDP/69 listener. Read a fixture sentinel
  through the real atftp client and compare bytes. The active assertion is
  the same property used by both hosts' confctl health checks.
- Stop the address unit and require TFTP to stop and UDP/69 to clear.
  Force the address-unit gate to exit 23 and attempt to start TFTP again.
  Require systemd's dependency failure, no new daemon start timestamp,
  no PID and no listener. This uses the same boot, guest and unit graph.

One direct-boot local KVM guest, one vCPU, 1 GiB RAM. Its dummy link and both
addresses exist only inside the guest. It uses no test VLAN, forwarding,
production files, access or external traffic. The Prague configuration
continues to have its own rendered-unit and host-build checks.

## Command and bounded cost

Run once in `/tmp/2026-12-13-apu-tftp-native.9XUTUm` on aitherdev, using the
normal local Nix daemon, sandbox and configured signed caches, with two
local jobs and four cores per job. Use the lead's normal monitor procedure.

```sh
bash /tmp/2026-12-13-apu-tftp-native.9XUTUm/run-once.sh
```

The exact driver dry plan exited 0 with 50 local generated/unit/VM
derivations and seven cache paths (47.4 MiB download, 96.9 MiB unpacked).
The initrd is an ordinary substitute. The kernel, QEMU and atftp are
already available. No cold kernel/compiler/QEMU build or APU system build
is in this plan. KVM was available with 244 GiB free disk and roughly
64 GiB available memory. Allow about 2–5 minutes combined. The first
runtime marker is `network.target` reached and TFTP queued.

The expected driver is
`/nix/store/wm6ffnfp3zh9p01c4zzll9kq5gjm3h19-nixos-test-driver-apu-tftp-address-order`
from `/nix/store/k394sc0cknd1r1yraykr86m529fs123b-nixos-test-driver-apu-tftp-address-order.drv`.
The wrapper roots it under `gcroots/apu-tftp-native-4ec75825/driver` and
checks the root, exact candidate and fixture digests. It retains build,
native, JUnit and first terminal receipts in scratch `run-4ec75825/`.
Stop on a cold kernel/compiler/QEMU build, materially different scope,
unexpected unit bytes or actual test failure. The driver owns guest
teardown. Verify the one driver and guest joined before consuming the result.
Keep the driver root through qualification, then reassess retention.

Nix syntax, Python compilation, shell syntax and source/receipt digests
passed. Wrapper SHA256
`9a42e4936e8fcfd7b76393bd05d4c687bf2c8653c70a9e7f6bba516adfb511d8`.
Dry-plan SHA256
`3eac9ef2843ba85fb2c2c7ce9506fd2bd6721db63d8be3316399eb3869907ec0`.
The preflight created no driver root or runtime directory.

The ready report to the lead was retried with message ID
`52067163-d976-484c-9983-961e6f242174`. Delivery remains unconfirmed.
