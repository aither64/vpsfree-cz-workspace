# 6.12.113 cancellation-first feasibility

Investigation owner: implementer3. Evidence date: 2026-12-30. Submitted for lead
acceptance; the design decision belongs to [design.md, package F](design.md#f--612113--investigation-only--held).

**Result: hold .113.9 cancellation and .113.10 policy.** No safe bounded .9
implementation was established within the unchanged daemon protocol, existing
batch admission and lifetime contract. A source counterexample defeats expanding
the existing per-server shutdown callback even if its client enumeration were
perfect. Independently, safe disable/removal of sticky cancellation is unproved
with forced soft throughout. Hard-client survival after .10 reversal is an
additional, not the original, blocker.

No product edits, prototype, build, VM run, deployment or new .113 payload were
made. Preserve forced soft, explicit softerr behavior, the legacy daemon fallback
and the existing .1–.8 stack. This does not block the independent .123, .120 or
.122 packages and is not a claim that every separately designed stateful
livepatch is impossible. No reboot, force transition, manager bypass or tenant
drain is a fallback for this result.

## Exact source and scope

| Input | Inspected identity / qualification limit |
| --- | --- |
| vpsAdminOS research base | `cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d`; daemon, catalog, manager and compatibility source reads use this revision. |
| vpsAdminOS final observed team head | `35d5885d1c0c48f2b1245afdd8658519ffb03c83`, containing another owner's .123 work. The .113 batches tree is unchanged from the research base: `508bb743f2dd55c0dbd005beab6734ffe365927c`. |
| Native .113 build 1 | Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`; parent `7ab40a1fe08da` already fixes cold NLM RPC-client NULL handling in sysfs shutdown. |
| Linux team worktree observed head | `9247251ccab9bf29ca3811515c5e2ea2ec2fba2e`, the independent .123 policy change, **not** the .113 research target. |
| Accepted older .113 boot source | `252b80dfdb4bced0713e8423ef7ba3d5600d05dd`, recorded by current compatibility/docs. Not available locally for source inspection; an attempted retrieval did not supply the object and was stopped. No old-boot source or workload qualification is claimed. |
| New package history | None: no .9 or .10 commit/output, no cherry-pick, migration, history rewrite, index or shared source mutation by this owner. Unrelated team work remains outside this package. |

The configured artifact target is `configured-6-12-113-94a59bbed3e8`. Both .1
producer manifests inspected below bind the current `1dfea...` source, not a
reconstructed build of the older accepted boot. The two facts must not be
conflated.

Relevant product homes checked are `docs/os/livepatches/6.12.113.md`,
`os/livepatches/batches/6.12.113/1/compatibility.nix`, the .113 kernel catalog and
the existing cancellation/stop implementation. This investigation changes only
this session evidence note. It introduces no durable supported product behavior
that needs a new product page.

## .9-only falsifying case: the daemon can perform zero shutdown writes

All Linux line references in this section are at `1dfea...`; daemon references
are at `cf0d9de...`.

1. Retain the run owner's root network namespace with no published NFS server.
   Begin a first mount whose initial RPC connection/ping is stalled. A separate
   child network namespace can be processless but held by a namespace reference.
2. `net/sunrpc/clnt.c:77–95,318,437,488` registers a client on the owning net's
   `sunrpc_net.all_clients` before the initial ping. NFS client creation precedes
   server sysfs publication (`fs/nfs/client.c:561,759–765` and the v4 path noted in
   the design). Thus an existing RPC client need not have a writable server
   shutdown file. Enumeration is not the missing invocation.
3. The old namespace kobject publishes only `identifier`
   (`fs/nfs/sysfs.c:135–148`). Neither `shutdown_tree` nor namespace `shutdown`
   exists on that already-live object.
4. `osctld/lib/osctld/container/nfs_cancellation.rb:276–370` first probes the root
   namespace's `net/nfs_client/shutdown_tree`, then falls back to living-task
   discovery and each retained namespace's `shutdown`, then to discovered server
   shutdown files. The processless child is absent from that task scan; there
   need be no server file in the root. **No write reaches `shutdown_store`.**
5. `container_control/commands/stop.rb:81–99` skips its freezer wait/second pass
   only for a genuine `:tree` result. Pending NFS I/O can still obstruct freezing
   with the legacy path. Falsely returning `:tree` would hide the missing barrier,
   not implement it.

The daemon authenticates a root handle by `NS_GET_USERNS` equality with the
captured owner (`nfs_cancellation.rb:315–318`). A correct tree operation must
cover existing, initializing, processless and later descendant nets, without
affecting host, ancestor or sibling clients. A scan of currently visible RPC
clients alone is not that terminal owner-tree promise.

### Current controls and candidate alternatives

| Candidate | Finding under the current contract |
| --- | --- |
| Expand existing `shutdown_store` to walk `all_clients` | Fails the zero-write case above. The existing server control is also server-scoped: silently promoting every ordinary server write to whole-tree cancellation changes semantics. |
| Reuse `identifier` as a command | `nfs_netns_identifier_store` (`sysfs.c:96–118`) strips/truncates and replaces string data. Its mode is 0644. The daemon never writes it. A magic value or changed write meaning is a new API/permission contract and still has no present caller. |
| Use the existing server control's permissions for tree authority | `__ATTR_RW(shutdown)` (`sysfs.c:297`) is 0644; its callback has no explicit initial-userns `CAP_SYS_ADMIN` terminal-tree check. Namespace visibility and ordinary sysfs mode checks do not establish the new host-only subtree authority. Preserve the existing per-server permission semantics rather than silently tightening or broadening them. |
| RPC transport sysfs or NFS procfs | Transport state/address controls do not express run-owner terminal intent and are not written by this worker. `/proc/fs/nfsfs/{servers,volumes}` is read-only. `fs/nfs/proc.c` implements RPC operations, not a hidden procfs shutdown interface. |
| Infer teardown from lookup/read, setns, freezer or task exit | These occur without terminal cancellation intent. They neither authenticate the owner-tree operation nor cover processless/future nets. Making observation destructive changes the contract. |
| Add attrs only in `nfs_netns_sysfs_setup` | Does not retrofit already-live namespace kobjects. |
| Lazily attach attrs or interpose generic dispatch | Requires a reachable, authenticated trigger plus published attribute storage/callback lifetime, teardown exclusion, failure unwind and drain before code removal. No such admitted design was established; a generic VFS hook or side module is not an inspection bypass. |
| Copy the later native cancellation implementation | It adds live-structure fields, registration/state and ABI/locking changes. Existing objects/modules cannot be resized or assumed initialized by a function-only livepatch. |
| Use private static pointer/inode maps or shadows | A map needs stable identity, coverage of registration races, owner retention, destructors and retirement. Pointer reuse or permanent reference retention is not a lifetime proof. Shadow imports and payload lifecycle callbacks/state are currently excluded; hiding equivalent state does not establish safety. |
| Replace the resident NFSv4 manager loop directly | A pre-existing parked frame can prevent normal convergence. Inlining a changed helper can replace the wrapper even if its source text is unchanged. Actual emitted closure and old-task termination must be proved first. |

Host-only namespace controls in a reopened design would need the intended
initial-userns `CAP_SYS_ADMIN` check, rejection of initial-owner targets, only
value 1, idempotence, no reset, and the same authenticated owner scope. Those are
requirements, **not** properties of the current .113 per-server control.

## Terminal RPC, NFS, NLM and manager obligations

Even after a real control exists, these are independent safety obligations,
not a ready replacement-function list:

* **Registration and task activation:** the existing per-net `all_clients` list
  can enumerate registered clients under `rpc_client_lock`; it does not reject
  new registration. `rpc_task_set_client` links tasks under `cl_lock`
  (`clnt.c:1197–1214`), but `rpc_cancel_tasks` skips inactive tasks (`:911–935`)
  and `rpc_execute` activates later (`net/sunrpc/sched.c:1015–1025`). Serialize
  cancellation against activation, registration, rebind/unregister and retries.
* **Restart:** `__rpc_restart_call` clears both status fields and installs the
  next action (`clnt.c:1689–1696`). `call_start` checking plain `cl_shutdown`
  (`:1757–1767`) is not the missing restart/activation synchronization. The bit
  shares storage with other option writers; preserve unpatched producers too.
* **Sticky scope and publication:** `sunrpc_net`, `nfs_net` and `user_namespace`
  lack the later native terminal fields. Global net enumeration misses a net
  still in pernet initialization. Keep owner-tree state effective for future
  descendants even after the original net disappears. `nfs_mark_client_ready`
  (`fs/nfs/client.c:466–470`) can overwrite terminal failure without new
  serialization. Cover client/server publication, error paths, stable references
  and sysfs drain before client release. Preserve the exported
  `void nfs_server_insert_lists` ABI, not the later native int-return signature.
* **NLM:** `nlm_bind_host` can create `h_rpcclnt` after a cancellation walk
  (`fs/lockd/host.c:426–493`). A cold NULL client is legitimate, not a terminal
  host fence. `nlmclnt_cancel_callback` retries errors and calls rebind, restart
  and delay (`fs/lockd/clntproc.c:814–851`) without checking the restart result.
  Preserve normal lock-operation semantics while preventing terminal reentry.
* **NFSv4 manager:** `nfs4_schedule_state_manager`
  (`fs/nfs/nfs4state.c:1196–1241`) tests shutdown before creating a thread, but
  the resident `nfs4_run_state_manager` (`:2761–2794`) can already be waiting on
  `RUN_MANAGER`, not terminal shutdown. Waking it alone does not ensure exit.
  Changing the resident wrapper or an inlined inner helper can strand a live
  transition. Likewise a synchronous RPC may already hold a changed
  `rpc_execute` frame; waiting for convergence before cancellation is circular
  if cancellation is what could release that frame.

The historical .95 revision `3ff3dee5b3caaa2b81caad3158b8cb6c9fd59067` and retained
`97f9df195^:os/livepatches/bp-6.12.95-production.patch` illustrate a finite
scheduler/old-task approach: prepare signal delivery before publication, retain
task references, match old kthread function plus client membership (not task
names), and manage out-of-struct task/net/userns state with lifecycle callbacks.
They are investigation references, not imported code or admitted payloads. The
native reference `59b2921f2afb0cf3bfce26ece41d0a738d98c5c8` similarly cannot be
transplanted as function replacements.

Exact admitted .113 configuration has `CONFIG_LIVEPATCH=y`,
`CONFIG_MODULE_UNLOAD=y`, `CONFIG_NFS_FS=y`, `CONFIG_LOCKD=y`, `CONFIG_SUNRPC=y`,
and `CONFIG_NFS_V{2,3,4}=m`. Core NFS, lockd and SUNRPC are built in; nfsv4 is a
module. Its `Module.symvers` exports `kthread_func` (`0x3e191b5c`), `kthread_data`
(`0x4df7d144`) and `rpc_cancel_tasks` (`0x8908e8ba`), all GPL. There is no
`__lock_task_sighand` export in that file. Historical signal preparation used a
built-in bridge, not an ordinary nfsv4 import of that private symbol. Module
loaded/absent paths, imports, CRCs and bridge lifetime would need exact ELF proof.

## Inspection, state lifetime and two distinct reversal blockers

At the OS base, `os/livepatches/lib.nix:1154–1162,1183–1191` disallows
payload-authored callbacks/state, shadow imports and state lineage. It permits
explicit function succession matching exact predecessor overlap. Runtime
prevention/recovery/removal text (`:1221–1229`) is descriptive, not an enforced
disable veto. A hand-written private state table is not automatically detected
as a shadow import, but that is not permission or a proof of its lifecycle.

1. **.9 → .8 with forced soft unchanged:** a successful irreversible tree
   cancellation promises rejection of future clients while the canceled scope
   survives. Removing admission gates while that owner/descendant remains breaks
   the promise even if today's client list is empty. Exclude new control entries,
   refuse disable race-free while the promise is live, and drain callbacks,
   tasks, work, sysfs and owner/net/module references before retirement. No safe
   gate was identified. `include/linux/livepatch.h:96–101` makes `pre_unpatch`
   void; `kernel/livepatch/core.c:983–1012` proceeds with disable. Pinning the
   module prevents physical unload, **not** `enabled=0` or reversion of its gates.
   Reversal of an incomplete transition also needs its own lifecycle proof.
2. **.10 → .9 → .8:** .10 first requires independently safe .9. A healthy hard
   client admitted by .10 can outlive removal of .10; a restored forced-soft
   policy changes only later mounts. The manager's whole-prefix unload loop
   (`os/modules/services/livepatches/live_patches.py:2249–2289`) can continue into
   .9. Ordering by ordinal alone does not fence surviving hard clients or
   in-flight admissions. This is an additional removal fence, not the basis for
   rejecting .9-only feasibility.

Do not weaken the inspector, repurpose framework callbacks/state, change
predecessor identities or rely on retaining cancellation by convention. Any
different state/control-lifetime design first requires lead/architect approval
of its scope and full mixed-direction proof.

## .113.1 artifact and overlap evidence

Both locally retained module bytes were hashed again, and all inspection fields
were compared as JSON. Every inspection field except `module` is equal. This is
metadata/closure evidence, not proof of byte-identical modules, behavioral
equivalence on the older boot, or cancellation capability.

| Variant | Canonical | Retained accepted producer |
| --- | --- | --- |
| Store root | `/nix/store/z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds-lp_612113_1_c7a5b8bcc826-1` | `/nix/store/z7r8ffk4gcld04lyr9zpi2mna89gz8wk-lp_612113_1_4e10860a4326-retained` |
| Module | `lp_612113_1_c7a5b8bcc826` | `lp_612113_1_4e10860a4326` |
| Input digest | `c7a5b8bcc826a71006135b2e8dab0c3e7944cdb03b5d7b4e3a69c2866ac9e5da` | `4e10860a4326ea746c7dd960615f9b460f3e29f7d3eb6561c64b9943d7d58881` |
| Actual .ko SHA-256 | `1ed64e9a22979939ca5fbef57706ac735c20e6750564f463a274ae6cdfc9b0aa` | `4ea58f208397edf632a0f727a6b9fdda3f2c5ed2ea1666e24898209d7d4bf48f` |
| Closure result | `matches=true`, `mismatches={}` | `matches=true`, `mismatches={}` |

Each root contains `share/vpsadminos-livepatch/{inspection,manifest,closure}.json`
and `lib/modules/6.12.113/extra/<module>.ko`. Equal inspection facts:

* Replacements: `vmlinux:nfs_free_server@0`,
  `vmlinux:nfs_init_server.isra.0@1`, `vmlinux:shutdown_store@1`.
* Imports, with `.klp.sym.vmlinux.` prefix: `delayed_free,1`,
  `nfs_put_client.part.0,1`, `nfs_release_automount_timer,0`, `nfs_start_lockd,1`,
  `nfs_sysfs_remove_server,0`, `s_sysfs_ids,1`, `shutdown_match_client,1`,
  `uts_proc_notify,0`, `uts_sem,0`.
* Relocation section `.klp.rela.vmlinux..text`; empty `shadowImports` and
  `skippedChangedObjects`; non-replace build. Framework carrier
  `kernel/bpf/core.o`, `replacementFunctions=[]`.
* Standard release callbacks `vpsadminos_uname_level_p1_{pre_patch,post_patch,post_unpatch}`
  and release state `0x48573a1786d6fe85`, version 1. No cancellation state.

Both manifest identities name:

```text
configFile   /nix/store/yw7by14bl6b89wwnh1f42107czykd20g-linux-config-6.12.113
kernelDev    /nix/store/hncj0a1kppfjfjb60k8b9iv2as5402v1-linux-6.12.113-dev
kernelOut    /nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113
kernelSource /nix/store/b5nw0gv1gqqlflc4mb6gd7fwa323nxi8-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz
toolchain    /nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0
zfsBuiltin   /nix/store/xrc97zw8w7j6xglhfps3gfhmxn6llzc0-zfs-builtin-2.3-vpsadminos-6.12.113
```

`vmlinux` is at `kernelDev/vmlinux`; symvers at
`kernelDev/lib/modules/6.12.113/build/Module.symvers`. Other locally present .113
configurations are not substitutes for these bindings.

Any .9 overlap with those three functions needs declared succession and the
semantic union of .1's early sysfs drain, partial-init client ownership and
error-pointer guards with cancellation. Neither variant may be omitted from the
full .1–.8 prefix, forward/reverse, loaded-module and absent-module analysis.
The matching current producer target does not waive exact old boot/marker and
already-loaded producer identity checks.

## Checks, gaps and reopening criteria

Completed read-only checks:

* Revalidated `dev-session current`, observed repository heads and the stable
  session link. No Git index, branch or source writes.
* Read the exact Git objects for the control/daemon, RPC/NFS/NLM/manager paths,
  native and historical references, batch admission and production unload path.
* Read both .1 inspection/manifest/closure JSON files, compared each inspection
  key's parsed value, checked common target bindings, and independently ran
  `sha256sum` on both actual `.ko` files. All non-module fields matched; both
  closure files report success; hashes match their own inspection metadata.
* Read the exact target config and symvers, not a nearby differently configured
  kernel. Checked this note's whitespace and key identity/hash references.

Reproduce source reads with `git --git-dir=<repos/linux.git> show
1dfea587406b7dd79973831d1677fb2418e5e9aa:<path>` and the corresponding OS SHA
above; inspect the artifact JSON/bytes at the listed immutable store paths.
Raw command output remains in this member's runtime journal. There is no new
module to inspect or test. No build, livepatch transition, workload, permission
probe or VM result is claimed, and older-boot source/qualification remains a gap.

To reopen .9, the lead/architect must first supply a reachable authenticated
terminal-control and state-lifetime design resolving the zero-write case within
the supported protocol, or explicitly authorize a different scoped contract.
It must cover existing/initializing/processless/future namespaces; owner/host/
sibling isolation; activation/restart/transport races; ready/server publication;
cold NLM and CANCEL retries; already parked, starting and new v4 managers without
changing a resident frame; and fail-closed reversal/partial-transition/removal
with eventual reference/callback retirement. Retain strict inspection, exact
ELF/import/CRC closure and both .1 variants plus .2–.8 identities. Only after that
design and source closure should authorized tests prove these cases, permission
denial, idempotence, fresh restart, healthy neighbors and safe removal. .10 then
needs its separate surviving-hard-client fence and qualification.

Next dependency: lead acceptance of this investigation and architect-owned
reopening decision if scope changes. Product work remains held; no further .113
execution is ready under the present brief.

Documentation placement: .113 feasibility, exact artifacts and branch-specific
evidence → lead/architect and implementers, temporary investigation → this note;
authoritative current decision → package F in `design.md`; supported product
behavior → existing .113 product docs (unchanged). No migration or upgrade path
was introduced or retired.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-nfs-hard-mounts-team/)
