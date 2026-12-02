# Pi supervisor systemd verification

**Passed, disposable NixOS/KVM guest only, 2026-11-22.** This verifies process exit status, but does not deploy the fix or clear a previously latched failed state. It uses one ready idle supervisor and one invalid runtime configuration; it does not exercise active workers, production credentials, or a production activation. No files in the project checkout or its Git index were changed.

## Exact inputs and command

- Reviewed `dev-workspace` head `02f7b7e128573119b675e82348e7900ccbb08376`, containing shutdown fix `5852fd97ce0c6f2db7a6627a77a9b68ef68faeea`.
- `/nix/store/gmsbnfkll1d0kqv2dfz3cil5qrwc3nra-source`, `narHash=sha256-u43j5tsUaWcU55F2ImY6eraH4Ldw6RyYfrpk/oI1md4=`.
- Actual package `/nix/store/8d9ngbmrlyx8a89n9w96yv6wgirwqld0-dev-workspace-0.2.0`, drv `/nix/store/9gqhlqqndpkd01nr4gvsbj36v4bsc0kq-dev-workspace-0.2.0.drv`; `bin/workspace-portal` file hash `sha256-3BciMYV8mPSoM9u2jOs8Mcr8bmsTryDhP7fcKschkv8=`.
- Passing VM drv `/nix/store/vb7lfcvafp2qwli07xi612p73mwf5i5l-vm-test-run-pi-runtime-actual-supervisor-stop.drv`; output `/nix/store/mjcjcn2vi9hzvj60dc3224qc68fs548g-vm-test-run-pi-runtime-actual-supervisor-stop`; driver `/nix/store/6ms32pdmnhxlkpvw4d2daaha0lg2gmlp-nixos-test-driver-pi-runtime-actual-supervisor-stop` and guest test `/nix/store/3ww6xpl2gvhz49qv2ahgas1y803fia01-pi-supervisor-stop-guest.py`.
- Standalone watcher `01a2050e-728b-75e3-a9db-1f0ddc78a639`, `gpt-6-luna`/low, command tool session `62215`. From `/tmp/devworkspace-pi-stop-rerun-02f7b7e1.VZQQ9F`, ran `/run/current-system/sw/bin/bash /tmp/devworkspace-pi-stop-rerun-02f7b7e1.VZQQ9F/run.sh` (exit 0, about 125 s total). The script checked the dry-run for kernel builds then executed:

  ```sh
  timeout -k 10s 150s nix build --no-link --print-build-logs \
    --option builders '' --option max-jobs 3 --impure \
    --expr 'import /tmp/devworkspace-pi-stop-rerun-02f7b7e1.VZQQ9F/fixture.nix'
  ```

The external fixture extended the existing `checks.x86_64-linux.pi-runtime-host` with a single test script, disabled its unrelated old-template specialisation, and added the actual package plus guest assertions to the VM store closure. The guest used the original helper and production unit template, a separate developer account and an empty fake auth directory. It compared the running main `/proc/PID/exe` with the reviewed binary. No host services were registered or touched, no shared `result` link was created, and no kernel build occurred. An initial run of drv `hqa7rrb5qj4rlk2r3knw0kslkzx8h4hf…` hit the 240 s bound before guest assertions because the fixture replaced default guest packages and lost `stty` (`backdoor.service` exit 127). The passing run preserved those defaults; neither attempt modified product source.

## Guest observations

| Case | Direct result |
| --- | --- |
| Start, handshake, authorized stop | Unit `workspace-pi-session@5652bdbe-cee2-476d-8633-606ff37f6b74.service`; boot `88aa62aa-7ba8-4329-8044-2462854c38ff`, invocation `bee575ffc429446cabf940e560341c90`, ready main PID `1082`. Handshake matched frozen launch and runtime-config hashes, boot, invocation, PID and cgroup. Exact-fence `workspace-pi-host stop` then `ActiveState=inactive`, `Result=success`, `ExecMainCode=1` (CLD_EXITED), `ExecMainStatus=0`, `NRestarts=0`, `MainPID=0`, same invocation. |
| Terminal/drain | Request `cb7e13a0-3395-4a5b-bc8a-7e5779b102df`, digest `1eb97d371c78b8cd58417780d580e40ef4988e660edbe350e1f3c7490ebbda6f`. Same-ID reconciliation and root-owned 0600 `host.json`: `phase=terminal`, `result=stopped`, `stop_requested=true`, drain proof `empty=true`, `active_state=inactive`, `load_state=loaded`, no job, matching boot and invocation. The retained cgroup was independently absent or unpopulated and the control socket was removed. |
| Real startup failure | Separate unit `workspace-pi-session@f1f66a75-766a-43ab-8c50-51746b63a520.service`, request `1f3c4315-bbbb-44c6-a381-cac0397f7f2d`, invocation `74e99c416c4643139a7850f7d8cbc3b7`. An empty account binding set in the otherwise frozen config was rejected by the actual binary. Journal matched that executable and `workspace-portal: Pi runtime operation unavailable`. `ActiveState=failed`, `Result=exit-code`, `ExecMainCode=1`, `ExecMainStatus=1`, `NRestarts=0`; no control socket or stop request. |

VM test script completed in 76.76 s. Driver explicitly terminated its own QEMU (sandbox PID 12), joined cleanup in 0.19 s, and no operation-matching processes remained. Both joined attempts' private `/tmp` directories were removed; the commands above record the original invocation. For the full guest trace while the Nix logs are retained, use `nix log /nix/store/vb7lfcvafp2qwli07xi612p73mwf5i5l-vm-test-run-pi-runtime-actual-supervisor-stop.drv`.
