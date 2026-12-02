# Package C: livepatch series, loader and transition analysis

Read-only source analysis completed 2026-12-02. No module was built, loaded,
unloaded or forced, no production state was changed, and no commit was made.

## Recommendation

Do **not** try to load the existing `6.12.113.2` through `.5` artifacts while
omitting `6.12.113.1`. The current catalog, module callbacks and manager encode
one contiguous chain; the existing `.2` callback will return `-ESTALE` on a
native boot without `.1`, even though the `.2` payload functions do not depend
on `.1`'s NFS functions.

If the operating decision is to leave the NFS client-lifetime bug unpatched but
still carry the later fixes, the smallest honest engineering mechanism is a
new, predeclared catalog track rooted at the native kernel. Its first batch may
reuse the reviewed `.2` *source payload set*, but it must have a new public
release/track identity, lineage, digest and module artifact. Rebase `.3`, `.4`
and `.5` onto that track, preserving `.3` then `.4` as separate sequential
stages. Do not relabel the existing canonical releases or claim the canonical
`.1 -> .2` lineage.

This is a design/qualification recommendation, not present-day node activation
approval. The release-specific policy says an already-oopsed boot is ineligible
for preventive activation. Linux livepatch itself and the current vpsAdminOS
activation code do **not** contain a blanket `TAINT_DIE`/Oops hard gate; that
distinction does not make an unreliable boot qualified or safe.

## Exact source binding

- Configuration authority: `vpsfree-cz-configuration` remote
  `master@9cec687a676a8648df5f8c2167158d8b3bc5c256`.
  `cluster/cz.vpsfree/nodes/brq/node5/module.nix:3-6` and
  `cluster/cz.vpsfree/nodes/prg/node25/module.nix:39-42` select the
  `production` channel. `flake.nix:100-102` maps that channel to
  `vpsadminosProduction`; `flake.lock:1175-1180` pins
  `vpsadminos@7019f933390d65284f5a1b0fc4ce51a35de6f55f`.
- vpsAdminOS source examined:
  `7019f933390d65284f5a1b0fc4ce51a35de6f55f`. The later inspected heads
  `49b606eca28b95a172fcf37309442c96b6a8aa79` and
  `cd27b40b55625c3cde751e9c6cac81da77a5a99c` retain the same one-chain
  selection/contiguity behavior.
- Native Linux producer source: `vpsfreecz/linux`
  `1dfea587406b7dd79973831d1677fb2418e5e9aa`, pinned with
  `sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=` in
  `os/packages/linux/catalog/6.12.113.nix:1-5`.
- Fresh log evidence in `runtime-evidence.md` binds the matching Oopses to
  `6.12.113 #1-vpsAdminOS`: node5 on 2026-11-09 and 2026-11-21, and node25 on
  2026-11-12, all at `rpc_cancel_tasks+0x4f/0xb0`, CR2 `0x28`, called by
  `shutdown_store`. It does not establish the exact booted Nix realization or
  current livepatch state.

## Release 1: exact fix and stack overlap

`6.12.113.1` contains one fix, `nfs-sysfs-client-lifetime`, and one patch,
`nfs-drain-server-sysfs-before-client-release`. Its source is downstream-only
commit [`02beaa9040c47f489991bac14c0bdc00b7a737c9`](https://github.com/vpsfreecz/linux/commit/02beaa9040c47f489991bac14c0bdc00b7a737c9);
the descriptor explicitly records `upstream = null` and `stable = null`
(`os/livepatches/batches/6.12.113/1/fixes/nfs-sysfs-client-lifetime.nix:1-31`).
There is therefore no separate upstream or stable commit identity to claim.

The source patch changes:

- `nfs_init_server`: retain the NFSv2/v3 `nfs_client` reference through later
  initialization errors;
- `nfs_free_server`: call `nfs_sysfs_remove_server()` first, draining sysfs
  callbacks before releasing RPC/shared-client state;
- `shutdown_client` (emitted through `shutdown_store`): treat NULL and error
  RPC-client pointers as unavailable using `IS_ERR_OR_NULL`.

The exact emitted redirects are
`vmlinux:nfs_free_server@0`, `vmlinux:nfs_init_server.isra.0@1` and
`vmlinux:shutdown_store@1`
(`os/livepatches/batches/6.12.113/1/default.nix:9-43`).

This directly overlaps both observed failure surfaces:

- the fresh Oops trace contains `shutdown_store -> rpc_cancel_tasks`;
- the supplied blocked-task stacks contain
  `kernfs_drain -> __kernfs_remove -> kernfs_remove -> __kobject_del ->
  kobject_del -> nfs_free_server` (node25 continues into delegation/RPC worker
  cleanup).

Consequently, `.1` is exactly the release most likely to be held in transition
by those supplied stacks. It is also preventive: it cannot repair the client,
RPC, filesystem or service state after the Oops.

## Later releases and dependency boundary

All five releases are additive (`replace=0`) modules. Each producer applies its
own payloads to the same native Linux source; it does not consume the preceding
module artifact. The current *activation* contract nevertheless requires the
previous release because every module embeds predecessor uname/system-state
metadata.

| Release | Payload/functions | Source/semantic dependency | Supplied stack overlap |
| --- | --- | --- | --- |
| `.2` | 34 fixes, 39 ordered payloads, 61 redirects; includes `nfsd:client_has_state@1`, not NFS client teardown | Has intra-batch BPF prerequisites, shared io_uring semantics and a PID-namespace source chain; no payload source/function/semantic-state dependency on `.1` was found, but current activation metadata requires `.1` | None of the 61 redirects is `nfs_free_server`, `shutdown_store`, a kernfs/kobject teardown function, mount cleanup function, delegation-release function, RPC worker function or `task_work_run`. Full authoritative list: `docs/os/livepatches/6.12.113.md:478-539` and the batch descriptor. |
| `.3` | `inet_csk_complete_hashdance@0`, `inet_csk_listen_stop@0`, `reqsk_timer_handler@1`, `tcp_conn_request@0`, `tcp_get_cookie_sock@0` | Timer correction plus refcounted request-cleanup preparation | None |
| `.4` | `__inet6_lookup_established@0`, `__inet_lookup_established@0` | Semantic successor of `.3`; lookup takes transient references that must not meet old direct-free cleanup | None |
| `.5` | `nfsd:nfsd4_sequence@0` | No source prerequisite; current runtime chain declares `.4` predecessor | None; NFSD server code is distinct from the NFS client teardown stack |

The `.3`/`.4` boundary is safety-significant. Release `.3` establishes
refcounted cleanup and must fully converge before `.4` activates lookup code
that takes a transient reference. The functions do not overlap, but the object
lifetime semantics do. `docs/os/livepatches/6.12.113.md:686-709,728-735` and
`:841-860` explicitly record this split. Any selective lineage must preserve two
stages and reverse `.4` before `.3`; combining them into an unqualified legacy
cumulative module would erase the proven convergence boundary.

## Why the existing loader cannot omit `.1`

The following is source-proven at vpsAdminOS
`7019f933390d65284f5a1b0fc4ce51a35de6f55f`:

1. `os/modules/services/livepatches/default.nix:37-42` filters only by exact
   kernel version and then sets `selectedCatalog = configuredCatalog`. The only
   public options at `:619-659` are enable/automatic task-pause/load-on-boot/
   load-on-switch; there is no release or fix exclusion option.
2. `default.nix:75-104` asserts ordinal `index + 1`, immediate predecessor,
   rollback label, and lineage depth for every deployment.
3. `os/livepatches/lib.nix:680-715` derives one
   `<kernel-version>.<ordinal>` release per directory. `:749-757` derives the
   predecessor as ordinal minus one. `:1018-1067` includes exact lineage and fix
   semantics in the digest and module name
   `lp_<kernel-no-dots>_<ordinal>_<digest12>`.
4. `lib.nix:1193-1219` rejects a second direct successor, requires root iff
   ordinal 1, requires immediate ordinal succession, rejects duplicate ordinals,
   and requires complete ancestry. The current validator therefore forbids two
   roots or branches for one target.
5. `os/modules/services/livepatches/live_patches.py:207-217` rejects a
   noncontiguous configured list. `:1718-1754` rejects runtime gaps, and
   `:1934-1955` permits only the active tip plus one and otherwise walks upward
   in order.
6. `os/livepatches/framework/release-level.patch:63-73` statically requires
   predecessor ordinal plus one. Its `_predecessor_matches()` at `:98-110` and
   `_pre_patch()` at `:129-144` check the preceding KLP system state and exact
   rollback uname, returning `-ESTALE` on mismatch. Direct `insmod` does not
   bypass this.
7. Batch descriptors declare `.1` as root and `.2 -> .1`, `.3 -> .2`,
   `.4 -> .3`, `.5 -> .4` as their exact lineage.

The canonical release-1 module is `lp_612113_1_c7a5b8bcc826`; the retained
legacy compatible release-1 module is `lp_612113_1_4e10860a4326`
(`docs/os/livepatches/6.12.113.md:120-145`). The exact `.2` through `.5`
runtime names were not freshly read from either node. Re-lineaging any batch
changes its digest and module name by design.

## Bounded selective-track design

### Recommended: distinct track with an alternate ordinal-1 root

Define one named, reviewed track, for example
`without-nfs-sysfs-client-lifetime`, rather than a free-form host fix selector.
Give it public release labels that cannot be mistaken for canonical
`6.12.113.1` through `.5` (the precise allowed syntax is a design decision).
Its ordered content would be:

1. alternate ordinal 1: canonical `.2` source payload/fix set;
2. alternate ordinal 2: canonical `.3` payloads;
3. alternate ordinal 3: canonical `.4` payload, only after ordinal 2 fully
   converges;
4. alternate ordinal 4: canonical `.5` payload.

Each manifest, manager status row, receipt and monitor record must carry:

- native kernel/build identity and track ID;
- distinct published and rollback uname labels;
- new module/digest identity;
- included fix IDs and their original source-release attribution;
- an explicit intentionally omitted fix ID
  `nfs-sysfs-client-lifetime`, reason, and the fact that the NFS failure remains
  unprotected;
- current track ordinal and predecessor within that track.

This requires design changes, at minimum, in:

- catalog discovery/normalization and validation:
  `os/livepatches/batches/default.nix`, `os/livepatches/lib.nix`, and
  `os/livepatches/qualification.nix`;
- embedded release/predecessor callbacks:
  `os/livepatches/framework/release-level.patch` (separate native base release,
  track identity, published label and track predecessor);
- selection, module/manager configuration and monitor JSON:
  `os/modules/services/livepatches/default.nix` (the monitor schema is emitted
  at `:717-777` and currently reports only per-module included fixes);
- runtime validation/status/receipts:
  `os/modules/services/livepatches/live_patches.py` and its man page/tests;
- manifest inspection and catalog tests:
  `os/packages/livepatch-module/inspect.py`, `os/packages/livepatch-module/tests`,
  `os/livepatches/tests`, and `os/modules/services/livepatches/tests`;
- qualification capture/verification and release documentation:
  `tools/livepatch/discover.sh`, `tools/livepatch/verify.sh`,
  `tools/livepatch/run-profile.sh`, `.github/workflows/livepatch-qualification.yml`,
  and `docs/os/livepatches/{process,6.12.113}.md`.

The monitor reader/exporter must be deployed with the new schema and must label
the selected track and omitted fix IDs, so "all selected modules healthy" is
not misread as NFS coverage. Its generated authority is
`/etc/vpsadminos/livepatch-monitor.json`; this analysis located the schema writer
and vpsAdminOS integration tests, but did not separately attribute the packaged
exporter's upstream source revision.

### Not recommended: legacy/owned cumulative path

`os/livepatches/available-patches.nix:10-65` discovers legacy owned patches and
filters them only by kernel range. The scalar path combines its selected source
set into one `livepatch_<version-sum>` module
(`os/modules/services/livepatches/default.nix:137-140,180ff`). It is selected
only when the numbered generic catalog is absent (`:566-605`), so it is not an
existing alternate-track selector for this target. More importantly, one
cumulative `.2-.5` artifact would collapse the required `.3 -> .4` convergence
stage and lacks the numbered manager's exact lineage, artifact and qualification
contract. It is not the minimum safe mechanism.

Linux atomic-replace cumulative patches are a different mechanism: `replace=1`
can replace older patches, but reversal is not straightforward and callbacks
from replaced patches are ignored. The present releases are additive
`replace=0`; changing to atomic replace would require a new design and
qualification, not merely repackaging. See the primary
[Linux cumulative-patch documentation](https://docs.kernel.org/livepatch/cumulative-patches.html).

### Current selection hook

There is none. Configuration can disable all livepatches or automatic loading,
but it cannot exclude `.1`, select `.2+`, choose a branch, or choose individual
fix IDs.

## Oops/taint gate versus qualification policy

### Mechanically source-proven

- Exact target `kernel/livepatch/core.c:1083-1148` validates the patch/module,
  livepatch initialization, architecture support, compatibility with installed
  livepatches, module reference, object initialization, symbol/relocation work
  and callbacks. It contains no `test_taint()`, `TAINT_DIE`, `TAINT_OOPS` or
  generic prior-Oops rejection. A grep of the exact target's `kernel/livepatch`
  and `Documentation/livepatch` trees found no such gate.
- vpsAdminOS `release-level.patch:129-144` gates on the release's own state,
  exact predecessor KLP state and uname. The manager gates on immutable artifact,
  configured chain and transition state. The bounded activation paths inspected
  contain no kernel-taint check.
- Therefore, a post-Oops kernel is not universally prevented by Linux from
  enabling an otherwise compatible independent livepatch. For the *existing*
  `.2` module, omission of `.1` is mechanically rejected by its predecessor
  callback, not by `TAINT_DIE`.

### Documented policy/risk boundary

`docs/os/livepatches/6.12.113.md:7-28,382-392` and
`docs/os/livepatches/process.md:1010-1038` qualify only healthy boots and say an
already-failed or unexplained-Oops boot is not eligible for preventive
activation. This is a release/operator qualification boundary: an Oops may have
left corrupt or uncertain state that later fixes cannot repair. It remains
applicable even if the user deliberately accepts the NFS bug being unsolved.

## Transition, force and rollback semantics

Linux switches tasks only when their affected-function stacks are safe. A task
stuck in the initial patch state can keep a transition pending indefinitely;
the supplied `nfs_free_server` stack is therefore a direct `.1` blocker, while
the established `.2-.5` redirect sets are stack-disjoint. Stack disjointness is
strong source evidence that those particular stacks should not block an
independent later-fix transition; it is not an activation test and does not
exclude other blockers.

The primary [Linux livepatch consistency documentation](https://docs.kernel.org/livepatch/livepatch.html#consistency-model)
states that only one patch can transition at a time, a transition can remain
indefinite, and writing the opposite `enabled` value cancels/reverses an
in-progress transition. It also warns that writing `force=1` may harm the
system, permanently disables module removal, can affect future livepatches, and
should be followed by a reboot with no more patches applied. Exact target source
matches this at `Documentation/livepatch/livepatch.rst:95-171`; the force sysfs
handler is `kernel/livepatch/core.c:423-449`.

The supported current rollback is newest-first after full reverse convergence.
Configuration rollback alone does not restore kernel state. A new track must be
rolled back within its own lineage, `.5` equivalent first and `.4` equivalent
before `.3` equivalent. It cannot later be silently reconciled into the
canonical chain: returning to canonical `.1-.5` or to native-fixed code needs a
separately designed/qualified transition or reboot. No force operation is
recommended.

## Smallest faithful checks (not run)

First close the runtime identity gap on each node with read-only evidence:

```sh
uname -r
readlink -f /run/booted-system /run/current-system
live-patches status --json
cat /proc/sys/kernel/tainted
for p in /sys/kernel/livepatch/*; do
  test -d "$p" || continue
  printf '%s enabled=' "${p##*/}"; cat "$p/enabled"
  printf '%s transition=' "${p##*/}"; cat "$p/transition"
done
```

The exact-node-build negative check for today's artifacts is a disposable guest
booted from the node's exact kernel image/modules/notes with no patch active:
attempt direct insertion of the exact canonical `.2` artifact. It should fail
with the callback's `-ESTALE` and leave native uname/no livepatch state. This
validates the current no-skip mechanism; it is not a production command.

The minimum positive validation for a newly authored selective track is one
disposable guest using that same exact build and final userspace:

1. capture native identity and require no livepatch state;
2. load alternate ordinal 1, wait for `enabled=1`, `transition=0`, `replace=0`
   and its distinct published uname; run every included `.2` oracle plus ordinary
   NFS client/server I/O;
3. load alternate ordinal 2 and wait for full convergence;
4. only then load alternate ordinal 3 and wait for full convergence, exercising
   the `.3/.4` semantic boundary;
5. load alternate ordinal 4, run all included oracles, then reverse
   4 -> 3 -> 2 -> 1 -> native with the same checks.

That is the smallest honest skip validation because omitting the `.3/.4`
intermediate convergence would not validate the chosen source semantics. It
proves artifact/ABI/manager/transition behavior on the exact build, but it does
not prove safety on the already-oopsed production boot or reproduce the supplied
stuck task. Production activation remains untested and, under current release
documentation, ineligible.

## Evidence commands and limits

Representative read-only source commands used:

```sh
git --git-dir=repos/vpsfree-cz-configuration.git show \
  9cec687a676a8648df5f8c2167158d8b3bc5c256:<path>
git --git-dir=repos/vpsadminos.git show \
  7019f933390d65284f5a1b0fc4ce51a35de6f55f:<path>
git --git-dir=repos/linux.git show \
  1dfea587406b7dd79973831d1677fb2418e5e9aa:<path>
git --git-dir=repos/linux.git grep -n -E \
  'TAINT_|test_taint|oops|die' \
  1dfea587406b7dd79973831d1677fb2418e5e9aa -- \
  kernel/livepatch Documentation/livepatch
```

The official kernel documentation URLs were freshly opened on 2026-12-02 and
agree with the exact target's in-tree RST. No build or runtime experiment was
performed. Current `uname -r`, boot/current store paths, accepted module
variants, manager receipts, sysfs transitions, taint values and supplied stuck
PIDs on node5/node25 remain unknown because fresh node SSH could not be
established without changing trust/credentials; see `runtime-evidence.md`.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-kernel-livepatch-investigation/
