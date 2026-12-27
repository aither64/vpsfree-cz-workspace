# Installed New and history pilot gateway correction

## Attempt3 passed

Registered operation `32b2c26c-d657-4888-9d89-fee1e6a90135` ran the sealed fixture once on portal `d6a82d25202d78f81e3828256f4d44d87e23f04b` and native `9a88bb9babba15f2af9715e324c8f60e9f860a41`. The guest emitted `PASS`. The guest probe took 53.02 seconds, the VM test script finished in 100.23 seconds, and QEMU cleanup completed in 0.32 seconds. [Guest result and cleanup](attempt-attempt3/vm.log#L1223)

| Check | Observed result |
| --- | --- |
| Tracked New and original input | Ready binding revision 3 and active ready schema-8 tracking. The original committed `input_received` was at sequence **5**. The fixture matched the retained receipt and issuance and verified the request-local GC root and exact running host. |
| Gateway | One accepted Responses POST with the exact frozen wire digest across both Web processes, one token request, zero catalog requests and zero refusals. |
| Fresh and cold history | Both Web processes returned HTTP 200 and idle with two rows. The cold process had a distinct PID, retained the same receipt, host, worker and native owner, and read history while the exact native CLI was attached from outside scratch. The IDs matched across both pages: user `event/5/input_received` and assistant `60253a9fdf5636ce6b8b727f5487bad2/0`. The CLI detached and the original owner remained. |
| Installed host and drain | Verified the loaded launch snapshot, exact supervisor and lead cgroup, executable and UID, groups, private mount namespace, shared empty auth directory, and backing paths for `/tmp` and `/var/tmp`. Stale stop returned `stale_stop_reference`, and subsequent inspect showed the original invocation still running. The exact stop left `MainPID=0`, no unit job, an empty or absent cgroup, and no original supervisor or owner process. Scratch markers and native journal were retained. |

The drained invocation was `eac49ce26b2f447db9c9805fb7a61b99` on boot `636d6bd7-5553-4b83-aca4-247e384c3a06`. The native frontier was sequence `11`, end `6478`, SHA-256 `5e9e65bbeb79ac673c2a5b8bad36d844f2f74531991517cdc8db265f994a80c4`. The journal SHA-256 remained `01ad1caaa9afd4b0d8c19b95d83eb2a7fc46bef3bdfb9e35358ea569506f9a20` through drain. [History and gateway](attempt-attempt3/vm.log#L1194) · [Stop calls and PASS](attempt-attempt3/vm.log#L1209) · [Drain assertions](src/host_probe.py#L260)

This evidence is limited to the installed disposable candidate, its classic exact-ID attach, and authorized empty redaction on synthetic data. The newer installed authority path, managed FD CLI admission, production history protection, and real provider authentication or traffic remain separate acceptance work. Browser presentation and registered production activation also remain outside the pilot.

| Retained evidence | SHA-256 |
| --- | --- |
| [Sealed source manifest](source.sha256) | `d8278f9a65a7a9006788a994762c43376e4894e021a17f6fc38bf55dd97e0eb4` |
| [Resolved input graph](attempt-attempt3/input-graph.json) | `603c720ebddb091e5b870df16015412cd70423e8025ae11784acba5cf3cb0d10` |
| [Dry-run plan](attempt-attempt3/dry-run.log) | `a30ad5139cfa276b2ca8f62d525d1c7cf64053627edade772ab64f67351d6632` |
| [Exact derivations and outputs](attempt-attempt3/derivations.txt) | `b16d07176e1263961b2dcfc66e0022fbf99e4806cf08b981296e50e4be7cea2f` |
| [VM log](attempt-attempt3/vm.log) | `86a1a095f1b60ea5cffa073755d61fc0c62ae3beac8d445d8e6917b9f9bdc93c` |

The `gcroots/snajpagent-new-history-{candidate,web-test,vm}-d6a82d25-gateway-9a88bb9b-attempt3` links retain the three exact outputs in the derivation receipt. The dry run planned 37 derivations with the cached kernel. The historical [attempt1 failure](../rebased-9c4d14ee/attempt-attempt1/vm.log#L1196) at the omitted worker request directory and [attempt2 failure](../rebased-d6a82d25/attempt-attempt2/vm.log#L1009) at the outer history deadline remain distinct records.

## Gateway correction

Attempt2 reached ready revision 3 with the original committed `input_received` and ready schema-8 tracking. The fixture then received 388 valid history pages without seeing the idle, two-row result. Its 389th request was canceled at the 85-second outer deadline. The original loopback handler required the authorized input to be the last `role=user` item. Native appends a host-context snapshot after that input, so the handler rejects the pinned request shape before serving the terminal SSE response. The failed guest exported no gateway counters. [Attempt2 log](../rebased-d6a82d25/attempt-attempt2/vm.log)

The successor requires one exact standalone authorized input. The following items must match the pinned first-turn host snapshot, including its order, bounded local display item and final developer boundary. Only one Responses POST can receive the synthetic SSE. Both Web processes share that gateway, and the proof still requires the accepted wire hash to match the frozen issuance. The gateway reports capped accepted and refusal counts by fixed label, including on failure. The Go overlay reports the phase, history entry budget, last HTTP status, page state and up to two row kinds without logging the payload. It retains the existing deadline, one-shot input, exact owner, HTTP, attachment and drain assertions. [Gateway](src/probe.py) · [Web overlay](src/snajpagent_new_installed_test.go)

## Exact inputs

| Input | Resolution |
| --- | --- |
| Portal | `d6a82d25202d78f81e3828256f4d44d87e23f04b` |
| Native | `9a88bb9babba15f2af9715e324c8f60e9f860a41` |
| codex-web | `31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5` |
| Portal and VM nixpkgs | `a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4` |
| Native nixpkgs | `dd3cfcafd3168dacca0c76edcb40f60247041ade` |

The lock and host probe are byte-identical to attempt2. Offline Nix metadata matches the complete attempt2 lock graph. The selected kernel `/nix/store/q0l4jdiipfm38m9xd5gra3yv3b6mzm03-linux-6.18.49`, its `bzImage`, the patched Pi SDK source, the exact native output and KVM access were verified locally. The runner and VM test use separate output names and the older manifests, attempt logs and roots remain available. [Source manifest](source.sha256) · [Lock](src/flake.lock) · [Resolved graph](preflight/input-graph.json) · [Kernel](preflight/kernel.json)

## Focused proof

- `python3 -B checks/check_gateway.py` passed 15 request cases using the actual handler with in-memory streams. It accepted the native-shaped request and token count, and rejected repeats, malformed input, wrong bearer or model, missing or duplicated wire and incorrect host context. [Handler log](checks/handler.log)
- The registered local check used the cached native binary, published Python SV/1/PTY transport, and the successor gateway in a fresh loopback-only namespace under UID 1000. It detached the initial CLI, verified the local owner peer and executable, committed one SV/1 `input_received`, and read exact user and assistant rows from the native V1 helper at the idle watermark. Counters recorded one accepted Responses POST, one token request and zero refusals. The fixture exited 0 and its registration was retired. This local check does not exercise the installed unit, Web route, cold tracked New or installed drain. [Local log](checks/local-owner-one/output.log) · [Check source hashes](checks/source.sha256)
- The exact `d6a82d25` Go source archive with the successor overlay passed `gofmt` and `go -C portal test -mod=readonly -count=1 -run '^TestInstalledPilot(StartupWait|SocketPublication)$' -v ./internal/web` using the pinned Nix-shell Go 1.26.6, `CGO_ENABLED=0`, `GOPROXY=off`, `GOSUMDB=off` and no provider catalog. Bash, Nix and Python syntax checks passed. [Overlay log](checks/overlay.log)

The local registration used this argv from the initiative tracking directory. Resource `6d84e25c-66d5-4db4-b4b2-1c13078d31d3` is retired. A future local check needs a fresh resource UUID and output label.

```bash
pilot="$PWD/snajpagent-new-history-pilot/rebased-d6a82d25-gateway"
dev-session service run 2026-12-11-snajpagent-portal-integration --as-is \
  --id 6d84e25c-66d5-4db4-b4b2-1c13078d31d3 --name new-history-gateway-native-exact \
  --cwd "$pilot/checks" --json -- /run/current-system/sw/bin/bash "$pilot/checks/run-local-owner.sh" one
```

## Recorded installed command

The registered operation used this argv from the initiative tracking directory after independent review and lead authorization.

```text
["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-11-snajpagent-portal-integration/snajpagent-new-history-pilot/rebased-d6a82d25-gateway/run.sh", "attempt3"]
```

The runner verified source hashes, KVM, the locked graph, and the cached kernel. Its no-kernel-build dry-run fence passed before it recorded the new Web test and VM derivations and used the exact prior candidate output. The attempt label identifies its retained output and evidence paths. [Runner](run.sh) · [Dry run](attempt-attempt3/dry-run.log)
