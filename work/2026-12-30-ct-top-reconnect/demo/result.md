# Single-node demo — completion packet

**Ready for lead acceptance, 2026-12-31 14:09 UTC.** One running bridged VM, ten running Alpine containers, retained for the user. No application edits, merge/rebase, new code commits, migration, production operations, daemon restart or cluster reset/delete.

## Identity and retained ownership

- Source: branch `2026-12-30-ct-top-reconnect`, HEAD `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`, tree `f5f03155e29619c6cb349811fe3f68398cde2e12`; final source check remains clean, without ignored/unignored extras. This is the already accepted/published feature, not a new staging snapshot.
- Guest: `node1` / `dev-os1`, direct SSH `172.16.106.71`, single/bridge, 4 CPU, 8192 MiB. Running system exactly `/nix/store/hnkl9ggacgdvzaxfj61wi36inqh4bris-vpsadminos-system-dev-os1-26.11pre-git`, compared with rooted `result-config`'s `machines.node1.toplevel`.
- All **21 installed top/TUI Ruby files** hash-match accepted source. Installed osctl `/nix/store/l4mfb419bivpcv5p38z1r37gqs1sxk8a-osctl-26.11.0`.
- Lead-owned service UUID `c0d0f0b5-fb39-477b-90cd-5ad32a257eb3`; actual unit `workspace-session-c0d0f0b5-fb39-477b-90cd-5ad32a257eb3.service`, active/exited, RemainAfterExit=yes, KillMode=control-group, runner PID1807838 still in this cgroup after wrapper exit. Host mount namespace and host-root `/tmp` sockets verified. Initial `dev-session-...` unit-name probe was wrong and is corrected in the appended persistence evidence; private agent `/tmp` absence is not host socket loss.
- Retain `$W/.dev-clusters/vpsadminos/clusters/2026-12-30-ct-top-reconnect/result-config`, config, service and `state/node1-tank.img` (20GiB file-backed disk). `$W=/home/aither/workspace/ai/vpsfree.cz`. Other owner's cluster untouched.

## Provisioned image and CTs

Default trusted repository narrow query returned Alpine **3.25**, vendor **vpsadminos**, variant **minimal**, arch **x86_64**, tags latest/stable. Coordinates were selected from this live repository, not guessed. Created `demo01` canary, confirmed `ct exec true`, then `demo02`–`demo10` serially with the same coordinates. Disabled start-menu, started each with bounded wait and confirmed exec. No CT addresses/forwarding/custom credentials or extra workload added.

Two samples at **14:08:23Z** and **14:08:27Z** each verified exactly ten intended IDs on tank, matching distribution/version, running, distinct live positive init PIDs; PID/startticks unchanged between samples:

| CT | init PID | startticks |
| --- | ---: | ---: |
| demo01 | 2727 | 32014 |
| demo02 | 3445 | 66555 |
| demo03 | 3926 | 67908 |
| demo04 | 4402 | 69356 |
| demo05 | 4885 | 71153 |
| demo06 | 5361 | 72460 |
| demo07 | 5842 | 73774 |
| demo08 | 6318 | 75076 |
| demo09 | 6792 | 76393 |
| demo10 | 7273 | 77682 |

Observed memory ~6–7MiB per CT (~61.6MiB total in TUI), tank/ct135MiB used, 18.7GiB available. Pool ONLINE, zero read/write/checksum errors, no known data errors. The preexisting feature-flags-not-enabled notice is informational; no zpool upgrade performed.

## Verification and evidence

All under `work/2026-12-30-ct-top-reconnect/demo/`:

- `postboot-provider.log`, `persistence.log`: running/ready bridge single, wrapper exit0 and retained runner/cgroup/host sockets.
- `health.sh`, `health.log`, `health.status=0`, `expected-toplevel`, `top-source.sha256`: exact source/toplevel, hostname/ping, healthy active initially empty tank, 21 hashes and Alpine catalog.
- `image.txt`, `provision.sh`, `canary.log/status=0`, `rest.log/status=0`: exact coordinates and all ten create/start/exec operations.
- `verify-ten.sh`, `verify-ten.log/status=0`: spaced identity/PID/image samples and resource/pool readback.
- `pty-check.py`, `pty.raw`, `pty.screen`, `pty-result.json`: **real SSH PTY 140×30**, all ten rows and all three loads in one complete wide frame, footer rendered; `q` led to SSH exit0 in **0.121s**, no error. Command was ordinary `osctl ct top`. Guest display clock is local time; sample/operation timestamps above are UTC.
- Shell scripts parsed with `/bin/sh -n`; PTY Python AST parsed. No feature test reruns; this package is operational provisioning, not a product change. No unsolicited restart-recovery demonstration was run; prior feature acceptance remains separate evidence.

## Submission correction / source provenance

First lead submission through composed n8 service helper was refused before registration because it did not support this valid snajpagent binding. Read-only evidence showed reserved UUID/unit/provider artifacts absent. Lead approved same-ID retry using current installed gz7qwj generic `dev-session` SERVICE driver; composed provider unchanged. Four source gate git invocations pinned to installed git because home profile was dangling. Final start.sh hash `fa7b9084ae639dab51637b2b128cd45fdbecf253c6a23cbf37c099f82c8ce9bd`. Corrected service admitted13:53:22Z, provider exit0 at13:58:12Z; lead's existing runtime-local observer reported success13:58:24Z. Owner did not submit activation or duplicate the observer.

`.gems` + six generated files were reversibly parked outside source at `demo/source-park/`; `source-park-manifest.json` records per-root aggregate hashes/counts and before/after equality. Nothing deleted/rewritten. Keep parked material preserved; `restore-source.sh` documents exact reverse moves but has NOT run. Restore only after lead releases source protection, never during a future source build. No history changes or migrations in this package.

## User access

From the workspace host terminal, preferably at least 140×30:

```sh
HOME=/home/aither /home/aither/.local/state/dev-workspaces/profile/bin/vpsadminos-devcluster \
  --workspace vpsfree-cz ssh 2026-12-30-ct-top-reconnect node1 -t -- osctl ct top
```

Quit with `q`. For a guest shell, omit `-t -- osctl ct top`. Restart recovery is optional user action described in design.md:45; no restart has been performed here.

**Leave VM, ten CTs, service, config root and disk running/retained.** No shutdown is currently authorized. Future authorized shutdown must call native provider `stop` first, verify runner/VM quiescence, then lead retires the service UUID. Do not stop the service with a live VM, and do not reset/delete/manual-repair state. Next dependency: lead's final acceptance and user handoff; no executing member command remains.
