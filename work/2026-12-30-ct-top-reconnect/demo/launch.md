# Single-node demo launch handoff — 2026-12-31

## Prepared; not activated by implementer

Accepted source `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`, tree `f5f03155e29619c6cb349811fe3f68398cde2e12`. Source protection completed at 13:46:38Z: `.gems` + six identified generated files moved (same filesystem rename) to `demo/source-park/`, preserving contents and modes. `source-park-manifest.json` records per-root aggregate hashes/counts, before/after equality, exact source and tree. No tracked changes or remaining ignored/unignored extras. No deletion, rewrite, migration or application commit. First attempt found python3 absent from ambient PATH before any move; used already-installed absolute Python path successfully.

## Service driver correction (13:51Z)

The first lead submission through composed profile `dev-session` was refused before registration: its n8j73 helper dispatch accepts Pi bindings but not this valid retained snajpagent binding; its list also rejects schema-8 portal.yml. Do not edit the binding or change package. Current PATH's supported generic runtime `/nix/store/gz7qwj308idwk579abg2653832i15a5n-dev-workspace-0.2.0/bin/dev-session` successfully lists this exact session/services and supports snajpagent. Use that absolute SERVICE driver with the same UUID/args; retain the composed provider inside start.sh. At diagnosis, reserved UUID absent from registry/unit; own provider.log/status/cluster absent. Current read-only monitor is registered separately and must not be duplicated.

## Sole lead submission

UUID `c0d0f0b5-fb39-477b-90cd-5ad32a257eb3`; no attempt has been submitted by owner. This is the exact argv shape:

```sh
export HOME=/home/aither
export PATH=/home/aither/.local/state/dev-workspaces/profile/bin:/run/wrappers/bin:/run/current-system/sw/bin:/home/aither/.nix-profile/bin
W=/home/aither/workspace/ai/vpsfree.cz
P=/home/aither/.local/state/dev-workspaces/profile/bin
D=/nix/store/gz7qwj308idwk579abg2653832i15a5n-dev-workspace-0.2.0/bin/dev-session
"$D" --workspace vpsfree-cz service run 2026-12-30-ct-top-reconnect --as-is \
  --id c0d0f0b5-fb39-477b-90cd-5ad32a257eb3 --name ct-top-demo --cwd "$W" --json -- \
  /bin/sh "$W/work/2026-12-30-ct-top-reconnect/demo/start.sh"
```

The single-use wrapper exports the same HOME/PATH, records namespace/cgroup, rechecks source with pinned installed `/nix/store/5vpcfsdx1lcnlb2y4k7xyc74shp5qwbh-git-2.54.0/bin/git` (not a possibly dangling home profile), then invokes exactly. Revised `start.sh` SHA256: `fa7b9084ae639dab51637b2b128cd45fdbecf253c6a23cbf37c099f82c8ce9bd`; syntax and all four isolated source gates passed at 13:52Z, log/status still absent. The wrapper itself has not run:

```sh
/home/aither/.local/state/dev-workspaces/profile/bin/vpsadminos-devcluster \
  --workspace vpsfree-cz start 2026-12-30-ct-top-reconnect \
  --topology single --network bridge --timeout 900
```

Host service avoids the agent's private `/tmp`; the provider's detached runner remains in the service cgroup. Preserve registration during the demo. Admission and `active (exited)` are not readiness or quiescence. Wrapper refuses to overwrite a preexisting provider.log; reconcile any failure before retry. Provider timeout does not terminate the runner. No `--force`.

## Observation (existing run only)

- `demo/provider.log`: complete provider output, including Nix config build; output may be buffered by installed host wrapper.
- `demo/provider.status`: actual provider exit code (created only on wrapper exit).
- `$W/.dev-clusters/vpsadminos/clusters/2026-12-30-ct-top-reconnect/runner.log`, `runner.pid`, `ready`, `socket-dir`, `result-config`: runner/config state.
- `/bin/sh "$W/work/2026-12-30-ct-top-reconnect/demo/observe.sh"` is read-only, samples every 30 s, bounded output per sample, stops at provider.status and reads final provider JSON. It never submits activation, changes source or retries. Use native watcher via lead tools if admitted; owner has no declared delegation tool. Independent process snapshots expose builds even when provider output is buffered. Unexpected local kernel compilation must be escalated/stopped under lead lifecycle authority, not silently allowed.
- Once provider succeeds: `vpsadminos-devcluster --workspace vpsfree-cz status SLUG --json`, `info SLUG`; verify runner/cgroup/host sockets and direct SSH survive wrapper exit. Status during provider lock may exit 75 (busy); not failure or permission to restart.

## Capacity/config (accepted 13:37:47Z preflight)

Single node `node1`/`dev-os1`, 4 CPU, 8192 MiB, 20G persistent tank, br0 `172.16.106.71/24`, gateway `172.16.106.1`. Host KVM, bridge/helper, ~66 GiB available memory and 217G available store/disk accepted by lead; own slug absent/stopped, target IP did not answer ICMP (provider rechecks, no force). Other owner's retained cluster untouched. Installed provider default config `/nix/store/vwhwn4xg6b4kkb005mbz29i6aawzlk01-dev-workspace-vpsadminos-cluster.json`. No config override required. Known Linux6.12.123/system/osctl paths present, but exact cluster realization/cache is not claimed before build.

## After healthy boot / lead release

Follow design.md:30–47: exact toplevel and installed TUI source identity, healthy active tank and empty inventory, then Alpine image query inside guest. `provision.sh canary VERSION VENDOR VARIANT`, verify canary, then `provision.sh rest VERSION VENDOR VARIANT`; it refuses unexpected inventory and never deletes or recreates partial IDs. No image version guessed before repository query. Collect two spaced exact-ten/PID samples and real 140x30 PTY/clean-q evidence. No unsolicited restart.

## Recovery / restoration

No shutdown authorized now. For future authorized shutdown, native `vpsadminos-devcluster --workspace vpsfree-cz stop SLUG` FIRST; verify runner and VM quiescence, then lead retires registered service UUID. Never stop service under a live VM. No reset, deletion, manual state surgery, cleanup or unrelated host operation. Retained disk remains under own cluster state.

Parked artifacts remain preserved for source invariance through both builds and identity acceptance. `restore-source.sh` documents exact reverse moves and refuses destinations that already exist; execute only after lead releases source protection, never during provider builds. Manifest supports verification. Restore changes only the identified ignored paths, not HEAD.
