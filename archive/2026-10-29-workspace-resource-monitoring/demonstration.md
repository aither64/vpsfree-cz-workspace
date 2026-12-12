# Container executor demonstration

The corrected demonstration passed on the installed Codex 0.165.0. One private
host App Server drove two stock executors in real rootless containers. No Codex
rebuild, credential copies or extra subscription login was needed by the
executors. The host fixture used synthetic model responses; the live workspace
login and services were untouched.

```mermaid
flowchart TB
  P[Host portal and session runtime] --> A[One host App Server and login]
  A -->|Session A environment| EA
  A -->|Session B environment| EB
  subgraph CA[Session A container]
    EA[Stock exec-server] --> WA[Private home, tmp, caches and worktrees]
  end
  subgraph CB[Session B container]
    EB[Stock exec-server] --> WB[Private home, tmp, caches and worktrees]
  end
  EA --> G[Shared bare Git repositories]
  EB --> G
  EA --> N[Host Nix daemon]
  EB --> N
  N --> S[Shared host nix store]
  S -->|Read-only mount at /nix/store| CA
  S -->|Read-only mount at /nix/store| CB
```

The diagram shows the proposed product layout. The demonstration exercised the
App Server, executors, filesystems and shared-service connections; it did not
implement the portal controls or production session launcher.

## What actually happened

The local synthetic backend emitted real Codex tool calls. These are shortened
observations from [the passing run](verification/demo-run-2.log):

```text
exec_command in A       route:alpha; private files contain alpha
exec_command in B       route:beta; private files contain beta
apply_patch in A and B  correct private file updated in each container
view_image in A         red image received by the backend
view_image in B         blue image received by the backend
write_stdin in A        stdin-alpha:fixture-input; command exited 0
host Nix daemon        Version: 2.34.9; Trusted: 1
write to /nix/store     Read-only file system
unknown environment    RPC -32600: unknown turn environment id
lost executor B        exec-server transport disconnected
final result           PASS
```

Host and sibling sentinels remained unchanged. The containers used distinct
mount/PID namespaces; both shared Podman's rootless user namespace, whose root
mapped to host UID 1000. They shared one disposable writable bare Git repository
with separate host-consistent worktree paths. The host verified the Git objects
written from each container. No real canonical repository was modified.

The disconnected executor produced an error instead of running on the host or
the sibling. The fixed fixture issued each planned tool call once; it did not
recover by replaying a command onto another target.

The complete command took **25.818 seconds**, including the Nix/Go launcher;
the native test took 17.92 seconds. It passed on commit
`6c3ec46456f2349ad4e6c37d12b676d1a8f42d67`. The test removed its private state,
and follow-up inspection found no owned containers or processes remaining.

## How resource monitoring would use this boundary

The host retains authentication and model requests. Executors receive no
subscription credentials. Tool workloads and managed terminals belong to their
session container; shared App Server and Nix daemon costs stay shared.

Runtime-created writable container directories and registered private worktrees
form the disk inventory automatically. A model writing to an unexpected ordinary
path inside its container still writes into that inventory. Shared bare Git
objects, Nix store paths and permitted host-helper effects are separate categories.
Shared daemon access remains a host capability, not an exclusively owned session
disk. No manual storage-registration command is required.

On this ext4 host, the first implementation uses staggered, bounded scans every
30 minutes and cached allocated-block totals. It does not depend on project
quotas or sparse images. Scans miss deleted-but-open files and cannot promise
exclusive reclaimable bytes; host filesystem free space remains authoritative.

At sustained usage above 90%, the runtime requests cleanup from all runnable
sessions, prioritizing those with at least 5 GiB measured usage. Busy sessions
clean at a safe boundary and resume their task. Safe idle sessions perform one
maintenance turn and return idle. Requests have persistent hourly cooldowns,
backing off to 6 and 24 hours when no space can be reclaimed. Unsafe or held
execution states defer visibly. These are design decisions, not implemented
features of this demonstration.

## What remains before production

The environment API is experimental. The next production gates are restoring
the correct environment **before** cold resume can release queued work/goals;
covering team members, utilities, native children and terminals; and keeping
legacy sessions compatible without host fallback. Maintenance-only idle turns
also need a native race test before automatic cleanup can be enabled.

The fixture queried the host Nix daemon but did not run builds or garbage
collection. It did not test real OAuth, cgroup accounting, scanner performance,
production recovery or a portal deployment. Ordinary shared-server
authentication remains the existing design; there is no cross-server refresh
sharing mechanism to implement.

The first run exposed fixture errors in ephemeral-history polling and cleanup
output parsing, plus unexpected optional plugin discovery. Those were diagnosed
and corrected before the passing run. [Failure and cleanup evidence](verification/container-executor-results.md)
is retained with the passing result.

## Source and evidence

- [Completed product design](design.md)
- [Technical results and receipts](verification/container-executor-results.md)
- [Passing run output](verification/demo-run-2.log)
- [Exact cleanup acceptance](verification/container-executor-496923579/acceptance-cleanup.json)
- [Published demonstration branch](https://github.com/aither64/dev-workspace/tree/2026-10-29-workspace-resource-monitoring)

The branch contains the opt-in test and a reproducible invocation guide.
Independent review and focused follow-up review preceded the passing run.
No feature content has been merged or deployed.
