# Installed host launcher and shared credentials

Use one opt-in systemd **system** service template per workspace host
configuration, instantiated once per active session incarnation. Systemd
creates the mount namespace and binds that instance's disk-backed scratch.
The template starts one unprivileged supervisor as the configured workspace
account, in the host user namespace. The supervisor starts the lead and all
later members itself. The portal stays outside the unit.

The lead selected an explicit native shared-auth directory for managed
workers. Pass the canonical workspace auth directory to every worker and
give each worker its own persistent dotdir. Keep `DOTDIR/auth` as the native
default and preserve the existing bootstrap config and CLI enrollment at the
workspace dotdir. On the proposed host the canonical path is already visible
inside the unit, so hot add requires no new mount. This changes neither the
credential format nor the enrollment command.
[Session design](design.md) · [Native owner proof](feasibility-owner.md)

## Host prerequisites and service handoff

The installed, root-owned module defines the stable non-root workspace UID,
primary and supplementary groups, workspace state root, immutable bootstrap
entry and a fixed template name. Require unified cgroup v2 with observable
service cgroups, systemd mount namespaces, and owner-private local directories
on a writable disk filesystem for scratch. Prepare and verify the two
`0700` backing directories before starting. Provision the stable,
owner-private canonical auth directory independently of instance creation.
Keep retained state, auth, executable closures and controller and owner
sockets outside scratch. The host prerequisite must be installed before
enabling the matching user-profile application.
[Pi module reference](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/nix/pi-runtime-host.nix#L41-L82)

| Setting | Proposed contract |
| --- | --- |
| Identity | `User` and `Group` from the configured account with normal supplementary groups, `DynamicUser=no`, `PrivateUsers=no`, `UMask=0077`. Keep the initial user namespace for native same-UID socket checks and ordinary operator tools. |
| Mounts | `PrivateMounts=yes`, `PrivateTmp=no`, two required `BindPaths=` from trusted instance storage to `/tmp` and `/var/tmp`, with `TMPDIR=/tmp`. Use fixed normalized roots and a validated instance UUID. Refuse missing backing roots. A service-manager `ExecStartPre` or `ExecReload` runs in a separate mount namespace. Fork members from the long-lived supervisor instead. |
| Entry | `Type=exec`. Start the immutable bootstrap under `User=` with the trusted instance ID. It verifies the frozen request and exact application capability, then directly execs the specified package's fixed supervisor entry. The request names an exact tested store closure with a retained root. |
| Lifecycle | No enablement target and `Restart=no`. Use `KillMode=control-group`, `SendSIGKILL=yes`, a bounded stop grace, and `Delegate=no`. Preserve existing invocations when the NixOS template changes. Verify cgroup drain before cleanup or a successor start. |
| Privilege | Mount setup stays in the system manager. The supervisor and workers receive no new ambient or effective capabilities, privileged mount descriptor, generic broker command, or arbitrary root service operation. Keep `NoNewPrivileges` off as in Pi. A future restriction on privilege gains or the capability bounding set needs compatibility evidence for the supported operator tools. |

A narrow installed host broker can resolve the fixed template and request
under the configured state root. Give it only start, inspect and conditional
stop for that namespace of units. Keep arbitrary unit names, executable
arguments, bind paths and systemd properties outside the privileged interface.
Any existing account-level sudo or service grants remain part of the trusted
workspace-owner boundary. A UID-scoped rule is callable by processes with that
UID. A policy requiring portal-exclusive privilege against programs of the
same UID would need a distinct controller authority.
[Pi controller reference](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/docs/pi-runtime-host.md#private-controller-api-and-recovery)

### Proposed reference handoff

These fields identify the boundary without prescribing a retained format or
reusing the Pi implementation.

| Boundary | Required proof |
| --- | --- |
| Portal admission → host | Freeze the verified workspace, slug, session incarnation and binding revision with the host instance UUID, launch request ID and digest, launch generation and exact application closure. Persist intent before issuing the native start. Replay the same request by inspecting its result, with an explicit unknown outcome if the start cannot be proved. The host derives the unit name and paths from trusted configuration and the instance. |
| Host → portal | Return the request identity and the observed boot ID, systemd `InvocationID`, exact cgroup and main PID. Require those identities to stay consistent. A started unit still needs a ready supervisor. Compare the authenticated control hello and its peer PID with the current observed unit and frozen launch identity. The resource sampler receives the cgroup and scratch paths only after this verification. |
| Supervisor → worker | Supply the exact native executable, cwd and retained native root, private member dotdir, provider config, env and verified shared auth directory. Spawn through the supervisor after member admission. Require the exact native session ID, current owner incarnation, successful SV/1 hello and reachable terminal before reporting readiness. SV/1 controller generation is checked for its own mutations. It is separate from systemd invocation identity. |
| Stop → drain | Fence new work. Under the same host mutation serialization as start, compare the exact boot and invocation immediately before stopping. Keep unknown or mismatched effects held. Require a terminal native unit with no job and an empty or absent exact cgroup before allowing scratch cleanup or replacement. Owner-level Stop uses the native control channel. |

Keep both native sockets under each retained dotdir at
`sessions/<native-id>/{view.sock,terminal.sock}`, reachable to the owner-side
portal and CLI outside the scratch mount namespace. Native same-UID checks
and a successful owner hello remain required even with matching socket paths.
The Linux native code anchors socket operations at the held directory FD and uses the
relative socket basename. A new supervisor socket or a client using an
absolute address separately needs to account for the Linux Unix socket path
limit. [Native endpoint code](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/session_host.c#L418-L478) · [Managed PTY proof](feasibility-owner.md#native-probe-result)

## Auth contract and bind comparison

At native revision `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`, native auth
opens the private directory below a private dotdir using a no-follow open.
It opens the per-provider lock with the same privacy checks and uses POSIX
`fcntl(F_SETLK)`. Writes create private temporary files beside the target,
sync and rename the individual file, then sync the directory. All managed
owners for a provider must use the same directory and lock inodes. Keep the
canonical directory and lock files stable during active use. Replacing a
credential file is supported. Exchanging the whole directory or recreating a
live lock would split that identity.
[Native open and lock](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/auth.c#L82-L145) · [Native atomic replace](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/auth.c#L228-L255) · [POSIX lock implementation](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/platform.c#L3180-L3192)

The native selector takes the authorized absolute shared auth directory as an
explicit managed launch input. Open and validate the directory with the native
ownership, privacy and no-follow checks. An unusable explicit path must hold
launch or report its auth failure explicitly, without falling back to a
per-worker store. Use the same selected directory for native auth records and
locks on every path that loads, reloads or renews credentials. Pass it
independently of the dotdir used for history, sockets and config. Startup and
successful explicit reload build credential snapshots. Atomic replacements
become visible to fresh reads, and live owners still follow the native reload
and same-account refresh rules. The separate enrollment CLI continues to use
the same physical directory by default via its workspace dotdir.
[Native auth snapshots and refresh](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/auth.c#L396-L487) · [Provider proof](feasibility-provider.md#observed-behavior)

| Mechanism | Feasibility |
| --- | --- |
| Registered user service | The existing registry starts transient `systemd-run --user` units with durable request and cgroup records and group-wide stop. The earlier fixture used it with a mapped user namespace and proved separate scratch, counts and descendant drain. User-manager mount namespacing implicitly enables `PrivateUsers` or needs a separate user-namespace wrapper. The fixture therefore does not establish the real host-user namespace behavior of the installed launcher. |
| Pi system service | Source and the existing VM test provide the reference for fixed scratch binds, host-UID and group membership, one worker namespace, verification of native invocation, and real credential file rotation visible to multiple units. Pi keeps the credential directory visible at its canonical path. Reuse this pattern with a separate snajpagent contract. |
| Static per-member directory bind | Works for a known roster with precreated destinations. The whole canonical directory needs a writable bind. A mount of an individual credential file retains the old inode after rename. A symlink fails the native no-follow open. The bind list cannot cover a fresh dotdir added after startup. |
| Dynamic per-member bind | `systemctl bind` in systemd 260 can put a directory into the running main process's mount namespace. Its interface targets a unit name and supplies no invocation compare-and-swap. A safe design would need a narrow privileged operation, serialization with native starts/stops, exact boot/invocation/controller/member checks and backing-inode verification before worker exec. Keeping the canonical path visible and supplying an auth selector removes that operation. |

[Registered launcher source](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/libexec/workspace-session-services.rb#L474-L518) · [Two-unit host proof](feasibility-host.md) · [Pi VM test source](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/nix/tests/pi-runtime-host.nix#L146-L171) · [systemd execution options](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#BindPaths=) · [systemctl bind](https://www.freedesktop.org/software/systemd/man/latest/systemctl.html#bind%20UNIT%20PATH%20%5BPATH%5D)

## Local proof and remaining installed check

Aitherdev, Linux `6.18.57`, systemd `260.5`, host UID `1000`. The finite
fixture used a disposable unprivileged user, mount and network namespace,
with host UID 1000 mapped to UID 0 inside. It bound one synthetic credential
directory into an initial dotdir and a later dotdir and verified identity
`64769:59198191` for the shared directory and `64769:59198194` for the lock.
The second process was blocked by the first's fcntl lock and acquired it after
release. Both directory paths saw file replacements initiated by the canonical
path and by a worker path. The file bind still read the old file, and the
no-follow directory open rejected a symlink. The probe dropped its namespace
capabilities after mounting. The outer process saw the final canonical file
and empty dotdir mountpoints. The probe and outer driver exited 0, and the
temporary tree was removed. The run used synthetic strings without a real credential,
endpoint or live service.
[Fixture source](feasibility-host-launch-fixture/auth-bind.py) · [Exact result](feasibility-host-launch-fixture/auth-bind.log)

From the session tracking directory, both commands exited zero:

```bash
set -o pipefail
python3 -u feasibility-host-launch-fixture/auth-bind.py 2>&1 |
    tee feasibility-host-launch-fixture/auth-bind.log
systemd-analyze --system --generators=no --man=no --recursive-errors=no \
    --instance=9ec4dcee-d95e-4e31-a287-c7c618145829 verify \
    "$PWD/feasibility-host-launch-fixture/host-launch-check@.service"
```

The verify command checked a disposable unit file offline, with a stub
executable and fake mount paths. It emitted no diagnostics and started no
unit. The next installed-path check should use an isolated NixOS VM with
synthetic credentials and the eventual launcher. Exercise two concurrent
units, host UID/GID/groups and user namespace, verified boot and invocation
refs, rejection of a stale stop, and hot add to the first unit while the second
continues. Confirm both managed dotdirs and the existing enrollment CLI
converge on one auth directory, one native lock and one rotated record. Verify
the native owner reload behavior, both sockets across the scratch namespace,
and worktree and ordinary operator-tool compatibility through actual worker
startup. Stop and drain the exact installed fixture units before measuring
scratch retention. This package establishes the primitives and an offline
unit check. The installed launcher and native selector have yet to run
together. [Offline unit fixture](feasibility-host-launch-fixture/host-launch-check@.service)
