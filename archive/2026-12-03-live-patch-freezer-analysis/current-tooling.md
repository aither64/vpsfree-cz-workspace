# Current livepatch tooling and freezer layout

Source-only investigation, 2026-12-03, implementer0. No production access,
experiments, builds, benchmarks, source changes or Git mutations were performed.
Only canonical bare Git sources were used; no other session's content was retained.

## Revision and target limits

- vpsAdminOS local `origin/staging`: **`a136df22632c164e0bcb225bfe20a900c4c41e3d`**
  (all OS links below). This establishes current checked source, not the manager
  actually deployed on the affected node; no remote refresh or runtime inspection.
- Target **`6.12.113.2`** is additive batch ordinal 2, payload revision 1, for
  native **6.12.113**, above converged **6.12.113.1**. Native Linux source pin:
  **`1dfea587406b7dd79973831d1677fb2418e5e9aa`**; source archive SHA256
  `sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=`.
  [Batch descriptor][batch], [native pin][pin]. Current stable/unstable selectors
  are 6.12.120/6.18.49, so default-kernel behavior must not be substituted for
  this retained target. [Selectors][selectors]
- The numbered Python manager is selected when livepatching is enabled and its
  catalog matches the configured/native kernel. Its generated config supplies
  exact module variants and expected functions. [Selection][selection],
  [manager configuration][manager-config]
- The source descriptor declares **61 redirects**, including
  `vmlinux:io_cqring_wait@1`, `io_ring_exit_work@1`, `io_tctx_exit_cb@1`,
  `io_uring_cancel_generic@0`, `io_waitid_wait@1`, `io_worker_handle_work@1`,
  `do_wait@1` and `zap_pid_ns_processes@0`. The complete object/symbol/sympos
  list is [batch descriptor lines 31–337][functions]. This list does not prove
  which frame blocks the user's MariaDB instance: its actual stack is unavailable.

## What is stopped

**Complete processes/thread groups (TGIDs), including their nonblocking threads.**
Discovery iterates `/proc/PID/task/TID`, but those TIDs only identify blockers
inside a `TaskGroup` keyed by top-level PID/TGID. `TaskGroup.bind()` opens
`os.pidfd_open(self.pid, 0)`; `PauseGuardian.send()` uses
`signal.pidfd_send_signal(fd, sig, None, 0)`. The guardian sends SIGSTOP then
SIGCONT through that TGID pidfd. Stop/resume checks explicitly cover all current
siblings. [Discovery][discovery], [pidfd binding and sibling checks][task-group],
[guardian][guardian]

Thus one blocking MariaDB thread selects its complete MariaDB process. Multiple
blocking threads in that TGID still produce one action per round. This is not a
negative-PGID/job-control-group signal, recursive child-process stop, or VPS-wide
freeze. No MariaDB/process-name filter exists. The manual explicitly states
TGID-wide behavior. [Selection/action loop][assist], [manual][manual]

## Selection, timing and cleanup

| Stage | Current behavior |
| --- | --- |
| Initial wait | `pollAttempts=60`, `pollInterval="1"`: 60 iterations with 59 inter-iteration sleeps, plus a final convergence read. Reads/verification add overhead; this is not an exact 60-second pause. [Defaults][defaults], [wait loop][wait] |
| Consent | After the wait fails, collect an overview and request approval; `--yes` approves refreshed assistance for this invocation. No TTY without `--yes` refuses assistance. Prompt has no timeout and checks convergence while waiting. [Consent/round setup][assist] |
| Persistent candidate | Each round collects two fresh samples, with a **15-second gap after sample 1 finishes**, checking convergence at up to one-second sleep intervals during the gap. A TGID/start identity and TID/start identity must appear pending in both samples; forward blockers have `patch_state=0`, reverse blockers `1`. New identities can qualify in later rounds. [Discovery][discovery], [round setup][assist] |
| Admission | Retain proc descriptors and pidfd; recheck boot, variant, direction, release, owned link, surviving blocker and every current sibling immediately before action. Refuse host PID 1, manager/ancestors, kernel threads and stopped/traced/ptraced groups. Container PID 1 is not host PID 1. [TaskGroup][task-group], [action loop][assist] |
| Per-action pause | Default `bound=2`, clamped to at most two seconds. Budget starts immediately before SIGSTOP. Guardian observes all siblings with 10 ms retry sleeps; **as soon as all are observed stopped it breaks and sends SIGCONT**. Global convergence/controller cleanup can also shorten observation. There is no deliberate two-second dwell. [Guardian lines 698–807][guardian] |
| Cleanup | Guardian always attempts SIGCONT after an attempted STOP, then observes original exit or every current sibling resumed/untraced, with a separate one-second observation deadline and 10 ms retries. Parent retains identity/lock, reads terminal result and joins guardian; fallback CONT is allowed only after join. Interrupted actions finish cleanup before further work/exit. [Guardian and finish][guardian], [manual][manual] |
| Multiple databases | Eligible TGIDs are handled **serially**, at most once per round; each is resumed/exit-confirmed before the next. Convergence skips the remainder. Persistent groups can be stopped again next round. There is **no fixed round cap, total pause count or global assistance deadline**. [Action loop][assist] |

The two-second action budget is not measured pause duration or a hard wall-clock
guarantee: host scheduling/failure, reads, signaling and cleanup can extend elapsed
time. There is no evidence here for milliseconds of downtime, aggregate outage,
convergence speed or application timeout rates. Discovery and admission have
finite work limits but no short global wall-clock deadline. [Manual][manual]

**Many-VPS limit:** discovery permits 65,536 initial process identities, 262,144
thread observations and only **32 pending-thread records**, plus 32 stack lines
per record and 64 KiB structured output. Encountering a 33rd pending thread marks
discovery truncated; assistance refuses the truncated overview/sample instead of
processing it as a 32-thread batch. One DB with many blocking threads can hit the
same limit. Unrelated unreadable observations may make a sample partial without
excluding independently inspectable groups; global invalidity or hard truncation
prevents assistance. [Discovery][discovery], [round checks][assist], [manual][manual]

Ordinary SIGINT prevents subsequent actions, waits for cleanup and exits 130;
the pending kernel transition and operation intent remain resumable. No force
transition, task migration or SIGKILL fallback is used. Recovery is not guaranteed
through host failure/lost authority/simultaneous uncatchable death. [Manual][manual]

## Cgroup v1 and v2: source-defined layout and APIs

The OS defaults to v2, but `boot.enableUnifiedCgroupHierarchy=false` selects v1
hybrid, and `osctl.cgroupv=` can override the boot choice. The canonical site
configuration at **`cd4a33258877b5fca5e92ee40d35dcc005a6dfed`** explicitly contains
both modes, e.g. [brq/node5 v1][site-v1] and [brq/node6 v2][site-v2]. These are
configuration snapshots, not proof of an affected machine's current boot mode.
[OS cgroup reference][cgroup-doc], [boot mounts][mounts]

| Host mode | Hierarchy/freezer locations |
| --- | --- |
| v1 hybrid | `/sys/fs/cgroup` is tmpfs; separate controllers include `/sys/fs/cgroup/freezer` mounted with `-t cgroup -o freezer`. There is also `/sys/fs/cgroup/unified` mounted as cgroup2; its presence alone does not mean osctld uses v2. Private host view: `/run/osctl/cgroup/freezer/<relative-path>`. |
| v2 unified | cgroup2 at `/sys/fs/cgroup`; host PID 1/init are moved under `system/init`, services under `system/service`. Private host view: `/run/osctl/cgroup/<relative-path>`. |

Stage 1 recursively bind-mounts the existing hierarchy at `/run/osctl/cgroup`,
makes it private and writes `/run/osctl/cgroup.version`. osctld also adopts the
existing mount on live activation. `CGroup.fs` selects the usable private mount
before the public mount; legacy `CGroup::FS` remains `/sys/fs/cgroup` and must not
be mistaken for that selection. `abs_cgroup_path('freezer', path)` adds the
`freezer` controller component only in v1. [Mounts][mounts], [selection][cgroup-code]

For both host modes, the current payload path is:

```text
osctl/pool.<pool>/[group.<group>/...]/user.<user>/ct.<id>/user-owned/lxc.payload.<id>/...
```

The adjacent `lxc.monitor.<id>` and the outer `wrapper` are separate cgroups.
Container-created/service cgroups can descend below the payload; do not assume
all MariaDB threads live at its top level or that one service cgroup contains
exactly one TGID. [Group paths][group-path], [container paths][container-path],
[hierarchy reference][hierarchy-doc]

Existing osctld freezer helpers are **not used by the livepatch manager**:

| Helper | v1 | v2 |
| --- | --- | --- |
| `freeze_tree(path)` | Write `FROZEN` to `freezer.state`. | Write `1` to `cgroup.freeze`. |
| `wait_frozen(path, timeout: 30)` | Poll `freezer.state == FROZEN`. | Poll `cgroup.events` for `frozen 1`. |
| `thaw_tree(path)` | Recursively clear descendant `FREEZING`/`FROZEN` states by writing `THAWED`. | Recursively clear descendant freeze requests by writing `0`. |

`wait_frozen` polls every 50 ms; a freeze request alone is asynchronous. Request
write errors in `freeze_tree` are logged, not propagated. `thaw_tree` clears
descendant requests indiscriminately, so reuse would need an explicit way to
preserve freezes owned by others. Neither these helpers nor a frozen state prove
livepatch convergence. [Freezer helpers][freezer-code]

Kernel configuration source explicitly enables `CGROUPS`, `LIVEPATCH` and required
ftrace support. It has no explicit `CGROUP_FREEZER` override. The standard
x86_64 base-config path preserves architecture boolean defaults; architect0
confirmed the exact native kernel's `x86_64_defconfig` sets
`CONFIG_CGROUP_FREEZER=y`, whereas v2 freezer is available with `CGROUPS=y`.
The realized node config was not inspected. [OS common configuration][config],
[config generator][generator]; exact kernel evidence and the different v1/v2
freeze/livepatch semantics belong to architect0's `design.md`.

## Constraints on a freezer replacement

- Must explicitly support **both host modes** and use the selected host mount,
  not infer mode from the existence of the hybrid `unified` directory.
- Freezing an existing payload/service subtree changes scope from one TGID to
  all member tasks and descendants. Freezing the whole VPS payload also pauses
  its unrelated applications. Freezing a parent containing monitors or control
  processes has additional effects. No process relocation occurs today.
- Preserve pre-existing/ancestor/descendant freeze ownership and verify thaw;
  the broad existing `thaw_tree` is not an ownership-preserving replacement for
  the pidfd guardian. Keep the controller/cleanup actor outside the chosen scope.
- Retain the kernel's own convergence check and failure recovery. A freezer
  request or acknowledgment cannot replace `enabled/transition/replace` checks.
  Which blocked frames can transition under each freezer is kernel-semantic
  evidence owned by architect0, not established by this userspace trace.
- There is no source-backed performance conclusion for many MariaDB VPSes.
  Current serial actions, per-round 15-second sampling and hard 32-thread
  discovery limit are concrete scaling properties; application impact and
  actual deployed manager identity remain unmeasured.

[batch]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/livepatches/batches/6.12.113/2/default.nix#L4-L8
[functions]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/livepatches/batches/6.12.113/2/default.nix#L31-L337
[pin]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/packages/linux/catalog/6.12.113.nix
[selectors]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/packages/linux/available-kernels.nix#L19-L20
[selection]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/default.nix#L31-L135
[manager-config]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/default.nix#L480-L580
[defaults]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/default.nix#L154-L175
[discovery]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L563-L695
[task-group]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L406-L534
[guardian]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L698-L933
[wait]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L1225-L1321
[assist]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L2029-L2277
[manual]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live-patches.8.adoc#L78-L173
[cgroup-doc]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/docs/os/cgroups.md
[mounts]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/config/runit.nix#L38-L162
[cgroup-code]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/osctld/lib/osctld/cgroup.rb#L8-L139
[group-path]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/osctld/lib/osctld/group.rb#L116-L130
[container-path]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/osctld/lib/osctld/container.rb#L554-L575
[hierarchy-doc]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/docs/osctld/cgroups.md
[freezer-code]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/osctld/lib/osctld/cgroup.rb#L535-L630
[site-v1]: https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/cd4a33258877b5fca5e92ee40d35dcc005a6dfed/cluster/cz.vpsfree/nodes/brq/node5/config.nix#L180
[site-v2]: https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/cd4a33258877b5fca5e92ee40d35dcc005a6dfed/cluster/cz.vpsfree/nodes/brq/node6/config.nix#L85
[config]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/packages/linux/common-config.nix#L551-L559
[generator]: https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/packages/linux/generate-config.pl#L1-L5
