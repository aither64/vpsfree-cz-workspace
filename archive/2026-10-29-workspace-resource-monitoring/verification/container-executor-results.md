# Stock container executor demonstration results

```text
repository   dev-workspace
branch       2026-10-29-workspace-resource-monitoring
base         c2182254d29c4175c3e9fe4267e5a92dd1da6b79
verified head 6c3ec46456f2349ad4e6c37d12b676d1a8f42d67
native       codex-cli 0.165.0
native path  /nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0/libexec/codex/bin/codex
run 2        PASS; exit 0; 25.818 seconds including Nix/Go launcher
native test  PASS; 17.92 seconds
source tree  clean; frozen for lead publication
```

The reviewed opt-in test ran one private stock host App Server and two actual
rootless Podman stock exec-servers with a synthetic local Responses backend.
No production service, settings, deployment or default branch was changed.

## Verified assertions

| Check | Result |
| --- | --- |
| Two rootless executors | Separate mount/PID namespaces; user namespace separate from host, shared by the two rootless containers; container root maps host UID 1000. |
| Native command routing | One dispatch per alpha/beta call; distinct marker and output files at identical absolute paths; host and sibling sentinels unchanged. |
| Native patch | One freeform apply_patch dispatch per container; correct private patch contents. |
| Native image | One view_image dispatch per container; backend receives alpha red / beta blue image pixels. |
| Native stdin | Native running session 11927; write_stdin completes alpha-only fixture input file and command exit 0. |
| Shared Git | Disposable shared bare repository; distinct host-consistent private worktrees; container-written blobs verified from host. |
| Shared Nix | Existing store readable; store write returns Read-only file system; daemon ping reports Version 2.34.9, Trusted 1. |
| Unknown environment | Native RPC -32600 rejects missing-fixture-environment. |
| Executor loss | One dispatch returns exec-server transport disconnected; no host/sibling write or blind replay. |
| Cleanup | Native joined, exact private containers removed, private store empty, private pause namespace retired, temporary root removed; follow-up inspection found no owned processes. |

Warnings are expected: rejected store write is an assertion; Nix `ping` is a
deprecated alias for `info`; container network is disabled; Podman reports no
systemd user session and falls back to cgroupfs. The only native.log error is
the deliberately lost executor's disconnected transport. No unhandled error
appears in the passing test output.

## Evidence and cleanup

- [Run 2 output](demo-run-2.log)
- [Run 2 receipt](demo-run-2-result.json)
- [Run 2 exact cleanup acceptance](container-executor-496923579/acceptance-cleanup.json)
- [Run 2 native stderr](container-executor-496923579/native.log)
- [Run 1 failure and root cause](container-executor-1313645491/diagnosis.json)
- [Run 1 reconciled cleanup](container-executor-1313645491/cleanup-reconciliation.json)

Run 2 root `/tmp/container-executor-demo-2937670755` and its private store/runtime
are absent. Recorded App Server PID/process group 2174853 is absent. A read-only
process scan found no PID/group/cwd/argv association with the exact fixture root
or container names. No Podman command was invoked against the deleted store.
All raw run logs and diagnostic receipts remain under this verification directory.

Run 1 was a harness failure after successful alpha native command dispatch:
persisted-history idle RPCs do not support ephemeral threads. The final fixture
uses ordinary persisted history only inside disposable private CODEX_HOME.
Cleanup originally mistook warning stderr for container stdout. Those issues
were fixed and reviewed before run 2. Run 1 also fetched public optional plugin
metadata and got an unauthenticated featured-plugin HTTP 401; it used no real
credentials or external inference. Optional plugin/app discovery is disabled
in the passing fixture. Run 1 resources were separately reconciled and removed.

## Limits

This proves the asserted stock tool routing and fixture teardown, not production
OAuth/subscription refresh, all tool kinds, native child inheritance, terminal
placement, cgroups, queue/goal-safe resume, maintenance admission or a rollout.
The shared Nix daemon socket remains a host-service authority exception; a
read-only socket bind does not make its protocol read-only. Only the requested
read-only ping operation was exercised. No builds, Nix GC, images or live
canonical Git state were changed. The experimental environment API is pinned
to this tested native version.

The reusable invocation and constraints are in the project
`docs/container-executor-demo.md`; this record is individual run evidence.
Lead owns publication and user-facing presentation. No merge is authorized by
these checks. No session lifecycle action was performed or scheduled.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-29-workspace-resource-monitoring/
