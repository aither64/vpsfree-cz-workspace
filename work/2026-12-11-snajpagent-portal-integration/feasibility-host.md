# Per-session host feasibility

Passed on aitherdev on 2026-12-11 using two disposable systemd user services
registered to this initiative. Each simulated session ran a synthetic
supervisor, member and tool in one cgroup v2 and one mount namespace. Each
namespace used separate owner-private, ext4-backed `/tmp` and `/var/tmp`.
The two units produced separate resource observations. Stopping either unit
drained its descendants and preserved its backing scratch. Session B kept
running with the same invocation and processes throughout session A's stop.
This is the host portion of the first feasibility checkpoint.
[Design](design.md#per-session-process-and-storage-boundary)

## Reproduce

From this initiative's tracking directory, with the verified session selected,
run the following. Expect roughly 25 seconds on the tested host, including
A's deliberate 15-second stop grace. The driver logs both literal launch
commands and exact resource IDs. It allocates a fresh private fixture directory
and retires the units by exact ID. Leave that fixture's backing directory in
place until the registry and cgroups prove retirement.

```bash
bash -n feasibility-host-fixtures/entry.sh
python3 -c 'from pathlib import Path; p = Path("feasibility-host-fixtures/proof.py"); compile(p.read_text(), str(p), "exec")'
set -o pipefail
umask 077
python3 -u feasibility-host-fixtures/proof.py 2>&1 | tee feasibility-host-fixtures/reproduction.log
```

The passing run used `attempt-02.log` as its output file. Both syntax checks
and the driver exited 0. Kernel `6.18.57`, systemd `260.5`, host UID `1000`,
boot `8f3d3e6c-c527-42bd-aad9-bd1ef3fd7c3d`. The user manager had
`cpu io memory pids` enabled, and the workspace backing filesystem was
`ext4` on `/dev/vda1`. Existing Nix-store tools provided Bash `5.3p9`,
util-linux `2.42.4`, GNU coreutils `9.11`, and Python `3.13.18`.
The run needed no VM build, installed module change, credentials or endpoint.
Implementer2's independent mount probe established the prerequisites and its
SV/1 and CLI proof used a separate fixture.
[Entry script](feasibility-host-fixtures/entry.sh) · [Driver](feasibility-host-fixtures/proof.py) · [Passing log](feasibility-host-fixtures/attempt-02.log)

## Observations

The cgroup path for each row was
`/user.slice/user-1000.slice/user@1000.service/app.slice/workspace-session-<resource>.service`.
The PID list is in supervisor, member, tool order. The observer stayed outside
both units in mount namespace `4026531832`.

| Fixture | Registered resource | Native invocation | Mount namespace | PIDs |
| --- | --- | --- | --- | --- |
| A | `f2ddb2e5-17d7-4356-b46e-efac8f2c15b6` | `d5dc2a57f36146219b727a23cbdafd5d` | `4026533730` | `1186866, 1186925, 1186933` |
| B | `33b91ad4-9276-485a-9cd0-998be3878bbe` | `080735b8f3034da5979cd06c5ec13c0c` | `4026533794` | `1187125, 1187158, 1187184` |

- A and B wrote different bytes using the same marker basename at both temp
  paths. Each tool read its own marker contents after both finished writing.
  The observer saw neither marker through its temp paths and its directory
  identities were unchanged. In each unit the mountinfo and directory
  device and inode matched the intended ext4 source and mode `0700`.
  Every process inherited `TMPDIR=/tmp` and reported zero effective
  capabilities after the fixture's bind setup. [Passing log](feasibility-host-fixtures/attempt-02.log)
- Each tool started a separate POSIX session with `setsid` and stayed
  in the same cgroup and mount namespace as its parent. The observer checked
  both exact descendant lists through `cgroup.procs` and checked
  `cgroup.events` for `populated 1`. The exercise touched memory, spent
  about 150 ms of process CPU, wrote and synced one file per scratch root,
  then waited for stop. [Passing log](feasibility-host-fixtures/attempt-02.log)
- The observer calculated allocated scratch bytes from `st_blocks * 512`
  and matched `du -B1 -sx` on both owned roots in one invocation. It counted
  the hardlinked inode once and used `lstat` for a symlink whose target
  outside the scratch roots occupied 262,144 bytes. An 8 MiB sparse file
  contributed to logical regular-file bytes and occupied zero data blocks.
  [Passing log](feasibility-host-fixtures/attempt-02.log)

| Sample | A | B |
| --- | ---: | ---: |
| `cpu.stat usage_usec` before → after | 443,356 → 624,935 | 407,123 → 591,598 |
| `memory.current` bytes before → after | 24,260,608 → 35,405,824 | 23,150,592 → 42,545,152 |
| `pids.current` before → after | 3 → 3 | 3 → 3 |
| `io.stat` write bytes on device `253:0` after | 2,097,152 | 4,194,304 |
| Allocated scratch bytes | 2,109,440 | 4,206,592 |
| Logical bytes of unique regular files | 10,485,760 | 12,582,912 |

A's detached tool ignored SIGTERM. Systemd logged the stop timeout and
SIGKILL for PID `1186933`. The registered stop returned after 16.615 seconds,
the unit was inactive with no job, the original cgroup was absent and all three
PID/start-time identities were gone. Scratch still matched the live sample.
B was still populated with its original three PIDs and invocation. B drained
in 1.414 seconds on its own stop, with all three TERM receipts, an absent
original cgroup and retained scratch.
[Passing log](feasibility-host-fixtures/attempt-02.log) · [A journal](feasibility-host-fixtures/f2ddb2e5-17d7-4356-b46e-efac8f2c15b6.journal.log) · [B journal](feasibility-host-fixtures/33b91ad4-9276-485a-9cd0-998be3878bbe.journal.log)

## Attempt history and retained evidence

The first run exited 1 before the first scratch bind. Calling GNU `env` by its
fully resolved path erased its applet name on this multicall build.
The registered service was retired. The second run preserved the `env`
entry-point name and used fresh IDs. A final list confirmed all three owned
records retired and stopped. Their cgroups were absent before removal of the
two disposable backing trees. The retired records remain as normal launcher
history. Source and logs are ignored, untracked, and kept for this checkpoint.
[First run](feasibility-host-fixtures/attempt-01.log) · [First journal](feasibility-host-fixtures/attempt-01.journal.log) · [Final registry](feasibility-host-fixtures/retirement.json) · [Scratch cleanup](feasibility-host-fixtures/scratch-cleanup.log)

| Evidence from the passing run | SHA-256 |
| --- | --- |
| `entry.sh` | `c022b5e6c510b9e72bc52addd95b0aa47b5dbc2524e6569c38b4dd8371b096fb` |
| `proof.py` | `b63a2763ae329d0de8d1b7a03cb9927268eb04df65ea7e0e74c20ea266270bb5` |
| `attempt-02.log` | `bf1a5e3b6a28a523d52a0f6f0c0671970a460a0606815cc912c4f2479c4f930b` |
| `retirement.json` | `d4c2a9519979fc8feff2a2412b976505bc3ebffc692a771a5fb2401a4c13cfdc` |

## Remaining verification

The fixture uses unprivileged user and mount namespaces, with UID 0 inside
mapping to host UID 1000. The proposed installed path uses a system service
with the real workspace UID, host user namespace and systemd-managed binds,
as in the existing Pi host pattern. Its launcher permissions, boot and
invocation binding, recovery, scratch rebind across successor starts, and
namespace compatibility with the native owner need installed-path coverage.
The existing Pi NixOS test is a reference for that proof.
[Pi launcher contract](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/docs/pi-runtime-host.md) · [Pi VM test](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/nix/tests/pi-runtime-host.nix)

This proves temp-path separation among ordinary descendants of a trusted common
host owner. The backing paths remain directly accessible to that owner.
Scratch sums estimate visible allocations. The fixture had no nested mounts
and used a known file inventory. A production bounded scanner still needs
mount-aware traversal, including same-filesystem binds that an `st_dev`
comparison can miss, and explicit handling of incomplete scans. Portal
sampling, native owner and CLI integration, and archive and revive behavior
belong to subsequent checks.
