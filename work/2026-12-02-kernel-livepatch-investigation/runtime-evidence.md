# Package B: crash and runtime evidence

Collected on 2026-12-02 for the read-only livepatch investigation. The crash
evidence below is fresh from `log.int`; the node runtime state remains
unverified because this session has no trusted SSH identity accepted by the two
nodes. No patch was activated, unloaded, forced, or built, no task was signalled,
and no remote file was written.

## Fresh crash evidence

The logger was reached as `root@log.int.prg.vpsfree.cz` at
2026-12-02T23:38:27+01:00. Its rsyslog layout is configured as
`/var/log/remote/%HOSTNAME%/log`; the relevant messages are in the per-node
daily files listed below.

### node5.brq

Two matching oopses occurred in the requested 2026-11-02 through 2026-12-02
window:

- `2026-11-09T23:19:48.010345+01:00`, source
  `/var/log/remote/cz.vpsfree/nodes/brq/node5/log-20261110:1222697`.
  The header reports NULL dereference address/CR2 `0x28`, Oops `[#1]`, CPU 52,
  PID 584098 (`process.rb:68`), and `6.12.113 #1-vpsAdminOS`, untainted.
- `2026-11-21T15:29:05.676532+01:00`, source
  `/var/log/remote/cz.vpsfree/nodes/brq/node5/log-20261122:934447`.
  The header reports the same NULL address/CR2 `0x28`, Oops `[#2]`, CPU 32,
  PID 2097321 (`process.rb:68`), and `6.12.113 #1-vpsAdminOS`; the kernel was
  tainted `G D` by the earlier oops.

Both oopses have the same signature:

```text
RIP: 0010:rpc_cancel_tasks+0x4f/0xb0
Call Trace:
 shutdown_store+0x89/0x1a0
 kernfs_fop_write_iter+0x14a/0x1f0
 vfs_write+0x2c0/0x4d0
 ksys_write+0x70/0x100
 do_syscall_64+0xae/0x1f0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
```

Each faulting process subsequently logged that it exited with IRQs disabled and
with `preempt_count 1`.

### node25.prg

One matching oops occurred in the requested window:

- `2026-11-12T11:20:27.500753+01:00`, source
  `/var/log/remote/cz.vpsfree/nodes/prg/node25/log-20261113:1118904`.
  The header reports NULL dereference address/CR2 `0x28`, Oops `[#1]`, CPU 87,
  PID 1397230 (`process.rb:68`), `6.12.113 #1-vpsAdminOS`, and memory cgroup
  `/system/service/osctld`, untainted.

Its RIP and call trace are identical to the node5 signature above. The faulting
process also logged that it exited with IRQs disabled and `preempt_count 1`.

A bounded scan of both nodes' daily files from November 2 through December 2,
plus the current file, found no additional kernel NULL-pointer oops headers.
Unrelated userspace `general protection fault` messages on node25 were excluded.

## Runtime state: not freshly verified

The request supplied these states, but they are not fresh observations from
this investigation:

- node5 PID 1609635 had one or more task stacks blocked in
  `kernfs_drain -> __kernfs_remove -> kernfs_remove -> __kobject_del ->
  kobject_del -> nfs_free_server`, continuing through unmount/exit cleanup.
- node25 PID 2055110 had a stack blocked in the same
  `kernfs_drain`/`nfs_free_server` prefix, continuing through
  `nfs4_delegreturn_release`, RPC worker cleanup, and a kworker.

This package could not verify whether those PIDs still exist, how many threads
remain blocked, whether further D-state tasks exist, or whether the supplied
stacks persist. It also could not freshly determine:

- `uname -r` and the booted/current Nix system store paths;
- `live-patches status --json`, including canonical/accepted variant and module
  names or operation receipts/markers;
- loaded/enabled livepatch modules and `/sys/kernel/livepatch/*/transition`;
- per-task livepatch transition counts.

Direct access failed without changing trust or credentials:

- `ssh root@node5.brq.vpsfree.cz ...` stopped at host-key verification. The
  server offered ED25519 fingerprint
  `SHA256:0tTD4x+Xem0vJ4WcH5DSOJkvPeCtja0e37QBW/m7pNE`, but this shell has no
  trusted entry for it. Verification was not bypassed.
- Both `root@node25.prg.vpsfree.cz` and `aither@node25.prg.vpsfree.cz` rejected
  authentication. Its existing ED25519 host-key entry verified normally.
- A strict nested SSH attempt from the logger found no trusted node host keys.
- This shell exposes only the aitherdev ED25519 identity
  `SHA256:38gX47C2LkQgccktDtHa27hPk8wXo3kXLMGUQSnswK0`. The current production
  node configuration derives administrator keys from
  `confData.sshKeys.aither.all`, whose `all` set excludes the aitherdev key.

The gap means package B establishes the dated crash identity, but it does not
establish current skip-`.1` activation feasibility. In particular, absence of
an observed transition must not be inferred from the access failure.

## Small read-only operator snapshot

An operator with an already trusted node host key and accepted administrator
identity can close the gap with the following commands. They read status only.

Run the identity and livepatch snapshot on each node:

```sh
ssh root@node5.brq.vpsfree.cz '
set -eu
date --iso-8601=ns
hostname -f
uname -r
uname -v
for link in /run/current-system /run/booted-system; do
  printf "%s=" "${link##*/}"
  readlink -f "$link" 2>/dev/null || echo unavailable
done
if command -v live-patches >/dev/null 2>&1; then
  if live-patches status --json; then
    echo "live_patches_status_rc=0"
  else
    rc=$?
    echo "live_patches_status_rc=$rc"
  fi
else
  echo "live_patches_status=unavailable"
fi
printf "kernel_taint="; cat /proc/sys/kernel/tainted
for p in /sys/kernel/livepatch/*; do
  test -d "$p" || continue
  name=${p##*/}
  printf "%s enabled=" "$name"; cat "$p/enabled"
  printf "%s transition=" "$name"; cat "$p/transition"
done
neg=0; zero=0; one=0; other=0
for f in /proc/[0-9]*/patch_state; do
  test -r "$f" || continue
  s=$(cat "$f" 2>/dev/null || true)
  case "$s" in -1) neg=$((neg+1));; 0) zero=$((zero+1));; 1) one=$((one+1));; *) other=$((other+1));; esac
done
printf "patch_state_counts minus1=%s zero=%s one=%s other=%s\n" "$neg" "$zero" "$one" "$other"
'

ssh root@node25.prg.vpsfree.cz '
set -eu
date --iso-8601=ns
hostname -f
uname -r
uname -v
for link in /run/current-system /run/booted-system; do
  printf "%s=" "${link##*/}"
  readlink -f "$link" 2>/dev/null || echo unavailable
done
if command -v live-patches >/dev/null 2>&1; then
  if live-patches status --json; then
    echo "live_patches_status_rc=0"
  else
    rc=$?
    echo "live_patches_status_rc=$rc"
  fi
else
  echo "live_patches_status=unavailable"
fi
printf "kernel_taint="; cat /proc/sys/kernel/tainted
for p in /sys/kernel/livepatch/*; do
  test -d "$p" || continue
  name=${p##*/}
  printf "%s enabled=" "$name"; cat "$p/enabled"
  printf "%s transition=" "$name"; cat "$p/transition"
done
neg=0; zero=0; one=0; other=0
for f in /proc/[0-9]*/patch_state; do
  test -r "$f" || continue
  s=$(cat "$f" 2>/dev/null || true)
  case "$s" in -1) neg=$((neg+1));; 0) zero=$((zero+1));; 1) one=$((one+1));; *) other=$((other+1));; esac
done
printf "patch_state_counts minus1=%s zero=%s one=%s other=%s\n" "$neg" "$zero" "$one" "$other"
'
```

Then verify the two cited processes and list current D-state tasks:

```sh
ssh root@node5.brq.vpsfree.cz '
pid=1609635
if test -d /proc/$pid; then
  grep -E "^(Name|State|Tgid|Pid|PPid|Threads):" /proc/$pid/status
  ps -L -p "$pid" -o pid=,tid=,stat=,wchan:40=,comm=
  for t in /proc/$pid/task/*; do printf "task=%s\n" "${t##*/}"; cat "$t/stack"; done
else
  echo "pid $pid absent"
fi
ps -eLo pid=,tid=,state=,wchan:40=,comm= | awk "\$3 == \"D\" {print}"
'

ssh root@node25.prg.vpsfree.cz '
pid=2055110
if test -d /proc/$pid; then
  grep -E "^(Name|State|Tgid|Pid|PPid|Threads):" /proc/$pid/status
  ps -L -p "$pid" -o pid=,tid=,stat=,wchan:40=,comm=
  for t in /proc/$pid/task/*; do printf "task=%s\n" "${t##*/}"; cat "$t/stack"; done
else
  echo "pid $pid absent"
fi
ps -eLo pid=,tid=,state=,wchan:40=,comm= | awk "\$3 == \"D\" {print}"
'
```

## Commands used for the fresh evidence

The bounded discovery and extraction used these command shapes; no raw log was
copied locally:

```sh
ssh -o BatchMode=yes root@log.int.prg.vpsfree.cz \
  'find /var/log/remote/cz.vpsfree/nodes/{brq/node5,prg/node25} ...'

ssh -o BatchMode=yes root@log.int.prg.vpsfree.cz \
  'grep -Hn -E -m 20 "BUG: kernel NULL pointer|Oops:|general protection fault|Unable to handle kernel NULL|kernel BUG at" \
    <daily files from 2026-11-02 through 2026-12-02 plus current log>'

ssh -o BatchMode=yes root@log.int.prg.vpsfree.cz \
  'sed -n "<bounded line range>p" <identified daily file> | \
    grep -E "BUG: kernel NULL|#PF:|Oops: Oops:|CPU:|RIP: 0010:|Call Trace:|shutdown_store|kernfs_fop_write_iter|vfs_write|ksys_write|CR2:|end trace|note:"'
```

## Observation limits

The timestamps above are the timezone-qualified timestamps stored by the
central rsyslog receiver. This proves what the logger retained, not lossless
delivery from each kernel. The month scan was intentionally limited to the two
node paths and oops signatures relevant to this decision. It did not inspect
other nodes, unrelated kernel warnings, crash dumps, or metrics. The runtime
claims remain deliberately unresolved until the small operator snapshot is run.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-kernel-livepatch-investigation/
