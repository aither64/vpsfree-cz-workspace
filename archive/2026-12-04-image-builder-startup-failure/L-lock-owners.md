# Package L: live image-builder lock ownership

Read-only diagnosis by implementer0, 4 December 2026. Package stopped after the
bounded progress suffix at 19:39:44 UTC. No application edits or production
operations were performed. Lead accepted the live-owner/namespace milestone.

## Conclusion and limits

The six lock holders belong to the still-running systemd image build launched
at 19:22:48 UTC. Its osvm process, six virtiofsd processes and QEMU use the same
machine name, state directory, disk and socket namespace as the later failed
manual command. The manual command's virtiofsd lock errors therefore have live
foreign owners. These files are not orphaned locks that can safely be deleted.

Installed osvm cleanup unconditionally unlinks the shared filesystem socket
paths. The generated manual script invokes cleanup in its ensure block after
failure. This establishes a mechanism by which a conflicting invocation can
remove the running build's socket paths. No historical audit trace identifies
the exact first unlink actor. This diagnosis does not explain the user's weekly
failures since November 14 or establish their first broken revision.

All six filesystem socket pathnames were absent at 19:38:15 UTC, while the
original connected UNIX sockets remained present in `/proc/net/unix` at
19:39:09 UTC. Existing connections can survive pathname unlinking. Preserve
the original build; neither absence of pathnames nor the oneshot service's
`activating` state establishes a stalled or abandoned build.

## Ownership and identity

Reader identity: `dev-session current` from this session's tracking directory
printed `2026-12-04-image-builder-startup-failure`; both session environment
variables were absent, consistent with the trusted thread binding. Own roster
entry matches thread `01a2428a-0a68-72e0-87a6-9212b21d501c`, address
`implementer0`, access `workspace_write`. No source-session identity was adopted.

The readable sensitivity registry directory was
`/home/aither/.local/state/dev-workspaces/sensitive-sessions/vpsfree.cz-8a2a555cb2f65b33`.
Neither this session nor the source session has a sensitivity metadata record.
Architect independently verified the selected package's registry mapping and
ordinary source-session status. Source tracking and worktrees remained read-only.

All remote reads used `root@build.vpsfree.cz`, OpenSSH arguments
`-o BatchMode=yes -o ConnectTimeout=10`, and the already-installed interpreter
`/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12/bin/ruby -`.
No environment dump, key content or authentication diagnosis was performed.
The exact remote command bodies are in [L-remote-commands.txt](L-remote-commands.txt).

The original service is
`build-vpsadminos-container-image-repository-vpsadminos.service`, invocation
`485b1a7432e94e3fb1e29c407bffd526`. All listed build processes share cgroup
`0::/system.slice/build-vpsadminos-container-image-repository-vpsadminos.service`
and cwd `/`.

| Process | PID | Parent | Start ticks | Derived start UTC |
| --- | ---: | ---: | ---: | --- |
| Original wrapper Bash | 1611214 | 1 | 301443991 | 19:22:47 |
| Original osvm Ruby | 1611218 | 1611214 | 301443996 | 19:22:47 |
| vmSharedDir virtiofsd | 1611282 | 1611218 | 301444078 | 19:22:48 |
| buildScripts virtiofsd | 1611283 | 1611218 | 301444079 | 19:22:48 |
| cacheDir virtiofsd | 1611286 | 1611218 | 301444080 | 19:22:48 |
| logDir virtiofsd | 1611291 | 1611218 | 301444081 | 19:22:48 |
| repoDir virtiofsd | 1611294 | 1611218 | 301444082 | 19:22:48 |
| vpsadminos virtiofsd | 1611298 | 1611218 | 301444083 | 19:22:48 |
| Original QEMU | 1611331 | 1611218 | 301444184 | 19:22:49 |

Derived starts use `/proc/stat` btime and process clock ticks and have roughly
one-second precision. Systemd reports the authoritative wrapper start as
`Fri 2026-12-04 20:22:48 CET`. The process snapshot was 19:37:37 UTC.

| Identity | Original running service | Failed manual invocation (reused checkpoint) |
| --- | --- | --- |
| Wrapper | `/nix/store/zyny4q0plw6k73x17iwsrr66cgcaz4xk-build-vpsadminos-repository-vpsadminos/bin/build-vpsadminos-repository-vpsadminos` | `/nix/store/8pspi8m7i6y1d26gaw26cs4s0zfp87pf-build-vpsadminos-repository-vpsadminos/bin/build-vpsadminos-repository-vpsadminos` |
| CLI | `/nix/store/i4n7506szzrdfbplphyfjqv9h702g03b-osvm-26.05.0/bin/osvm` | `/nix/store/8zdnn7dxqb3d6k93gypkb317abaccpgy-osvm-26.05.0/bin/osvm` |
| Generated Ruby | `/nix/store/0cv6prfpqqca6cv1813wpaxydc90mwmb-build-vpsadminos-repository-vpsadminos.rb` | `/nix/store/dm4khlqwhzlrc1prs53bfiiidydyr3ms-build-vpsadminos-repository-vpsadminos.rb` |
| Machine JSON | `/nix/store/yqg4y5bb37iqslkk4laljybzld07m027-machine-config.json` | `/nix/store/2sxfybznrhfyicbcp1ca5xrmz475j835-machine-config.json` |
| Actual osvm gem root | `/nix/store/8i6qkr766szk8941jjpc01yiw703nvy4-ruby3.4-osvm-26.05.0/lib/ruby/gems/3.4.0/gems/osvm-26.05.0` | `/nix/store/7jysx5wy1m4krimcj9bhjnmfna0xkgjm-ruby3.4-osvm-26.05.0/lib/ruby/gems/3.4.0/gems/osvm-26.05.0` |
| QEMU | 1611331, `/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4/bin/qemu-system-x86_64` | 1613074, immediate exit1 in prior evidence |
| Kernel | `/nix/store/alkl9mci57k88bzql9n7rh609q9c5d73-linux-6.12.118/bzImage` | Linux6.12.120, prior evidence |

The original service's virtiofsd executable is
`/nix/store/id6aapqvdg7x73qja8vjnwp5ssiwg5m7-virtiofsd-1.13.3/bin/virtiofsd`.
Its Bash executable is
`/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash`.
The Ruby interpreter above is shared by the two CLI wrappers.

At 19:38:44 UTC systemd's *current* `ExecStart` pointed to the newer `8ps...`
wrapper, while `/proc/1611214/cmdline` proved the original process still ran
`zyny...`. Current unit configuration is not proof of the running invocation's
executable. No configuration-change history was investigated.

## Exact locks and filesystem correspondence

State root: `/var/lib/build-vpsadminos-repository/vpsadminos`.
Every PID-file path is `<state>/62297666c0efd5ca-fs-<name>.sock.pid`.
At 19:38:15 UTC every owner held fd3 on the same inode as the corresponding
PID-file pathname. Device was major0/minor32 (`00:20` in fdinfo); every fdinfo
reported an advisory WRITE FLOCK from the listed PID, byte0 through EOF.
All six PID files were 8 bytes with mtime `2026-12-04T19:22:49Z`.

| Name | Owner PID | PID-file inode | Shared directory argument |
| --- | ---: | ---: | --- |
| vmSharedDir | 1611282 | 3712806 | `/var/lib/build-vpsadminos-repository/vpsadminos/shared-dir` |
| buildScripts | 1611283 | 3715468 | `/nix/store/nkp567zaa0a7bqldbn29bajhnbq4g321-image-scripts` |
| cacheDir | 1611286 | 3714063 | `/var/lib/vpsadminos-container-image-repository/vpsadminos/cache` |
| logDir | 1611291 | 3715412 | `/var/lib/vpsadminos-container-image-repository/vpsadminos/log` |
| repoDir | 1611294 | 3711406 | `/var/lib/vpsadminos-container-image-repository/vpsadminos/repository` |
| vpsadminos | 1611298 | 3708030 | `/nix/store/199gkd2lybrl3kbdriwzd4y4x5qcb2fg-nzs9hh7m2l2n1wkyk7if09irqlspiqgw-source` |

The original QEMU arguments name all six matching socket paths, machine
`os-vm-builder-vpsadminos`, 24576MiB, 16vCPU, and disk `<state>/sda.img`.
Connected UNIX inode records were vmSharedDir97357325, buildScripts97387261,
cacheDir97348371, logDir97375905, repoDir97375911 and vpsadminos97410138.

## Source mechanism and progress

Both exact installed gems were read without evaluating/loading their code:

- `machine.rb:438–445`, `cleanup`: unlink each shared-filesystem socket path,
  ignoring only ENOENT; no cross-process ownership check.
- `machine.rb:1043–1064`, `start_virtiofs`: open each fixed log with `w`, spawn
  virtiofsd and record its PID. This can overwrite another invocation's log.
- `machine.rb:1321–1339`, `socket_hash`: name/hash-base identity and process-local
  registry; this is not interprocess exclusion.
- Manual installed `machine.rb:257–265`: log/disks/shell preparation precede
  virtiofsd startup. `shell.rb:44–53` unlinks the shared shell path before bind.
- Original generated Ruby: both tmpdir and sockdir are the shared state root;
  line35 runs `build-image-repository-vpsadminos` with no extra arguments for
  the original service. Lines39–42 ensure kill/finalize/cleanup.
- The reused checkpoint binds the manual script's identical ensure cleanup to
  its startup failure. Its old error/log evidence was not rerun or reconstructed.

At 19:39:09 UTC the original osvm still held its machine/shell/console log fds.
The common machine log had mtime19:25:58 and a size inconsistent with the
original fd's current offset, so fixed-name logs cannot be attributed wholesale
to the original build after the overlapping invocation. The original QEMU held
sda.img inode34090418, size64424509440, mtime19:39:01 UTC: recent disk writes,
not proof that image building has completed.

The bounded final read through `/proc/1611218/fd/6` at19:39:44 showed pool checks
eventually succeeding, online check succeeding, then
`COMMAND: build-image-repository-vpsadminos`. No build completion was observed.
Both osvm and QEMU had `do_sys_poll` wchan; that alone implies neither stall nor
success. The bounded service journal contained its startup message only.

## Correction prerequisites / stop

Architect owns the design. A narrow candidate boundary is exclusion around the
owning repository wrapper **before** Machine construction, log opening, disk or
socket preparation, retained through cleanup and the intended publication
sequence. Preserve rejection status and failure-gated upload behavior. Changing
only socket names would still leave shared disk/log/repository effects.

The live original invocation predates any new guard and does not hold a future
wrapper lock. Installing a guard alone cannot retroactively protect it. Before
any later authorized retry or correction activation, reconcile the original
build's completion and shared resources using the approved operational brief.
No kill, lock/socket deletion, VM/build retry, evaluation, source acquisition,
publication, deployment or default-branch integration was authorized or done.

All read commands completed and handles joined; no background watcher or child
was started. One initial Python read exited127 because remote `python3` is
absent, before its script could read files. It was replaced by the exact installed
Ruby interpreter without source acquisition. MCP reporting refused this caller;
lead approved and received actual-sender CLI reports. No tool/roster repair.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-image-builder-startup-failure/
