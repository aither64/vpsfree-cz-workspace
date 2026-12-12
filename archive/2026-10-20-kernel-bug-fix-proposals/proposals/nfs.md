# Bug 3 proposal: NFS FREE_STATEID allocation-reference unwind

Status: proposed design/investigation, 2026-10-20. No source edit, build, test,
fault injection, livepatch or deployment was performed. The demonstrated effect
is leaked lifetime pins; neither NFSv4.1 use nor allocation failure at the incident
was established. This is not incident or host-hang attribution.

## Finding, ownership and exact targets

`nfs41_free_stateid()` successfully pins the NFS client and activates the NFS
server/superblock, then immediately returns `-ENOMEM` if calldata allocation
fails. No RPC or calldata exists to invoke a later release, so both acquired
pins remain. The server pin must be preserved: it was added to prevent an
asynchronous FREE_STATEID use-after-free.

[Local source evidence](../evidence/nfs-source.md) records exact functions,
historical alternatives and RPC ownership transfer. Local Git reads all used
`GIT_NO_LAZY_FETCH=1`; canonical repositories remained read-only.

| Source | Exact revision | Calldata allocation-error behavior |
| --- | --- | --- |
| Pristine 6.12.95 and original custom boot | `296aabce459470a4c1b68ffd0c0c0920e563aaad`, `a2384967b90f24d2470c9eb15f0e66d938df7e08` | Client pin leaks; no server pin in raw function |
| Pristine 6.12.113 | `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` | Client plus server-active pins leak |
| Initial and incident custom 6.12.113 | `11058eb4fe1cba30653e8e643546c13bc8bcd792`, `1dfea587406b7dd79973831d1677fb2418e5e9aa` | Same client plus server-active leak |
| Historical livepatch source, adapter selected | `fc37ccc43227ab8eef70b50660a081f2615d0ead` | `vpsadminos_nfs_freeid()` unwinds both; raw fallback remains different |
| Historical corrected boot source | `563bbb35e8753e1bb34dad19ebeec8962ee3c1cd` | Both pins unwound inline |
| Catalog unstable custom 6.18.49 | `a770f5086fc500ca258852aea1cb3e209a342d2b` | Architect's exact HTTP comparison finds both-pin leak; local object unavailable, no fetch |
| Official current 6.18 stable tip | `2ff600d29ee478d0a8d46ef8a58afb5e038fe692` | Both-pin leak, checked by pinned HTTP |
| Official current mainline | `f47d223627f80cb7a1eb14c585fe6cb35de5e984` | Already corrected; checked by pinned HTTP |

The historical adapter is selected when its v6 control exists, and has its own
gate, shadow-operation tracking and release path. Its calldata-failure label
executes `nfs_sb_deactive()` then `nfs_put_client()`. Its raw fallback still
returns directly on allocation failure. The same source distinguishes legacy
in-flight calldata from tracked operations at transition. These are source-level
alternatives, not proof of which module/control was actually loaded on an old
.95.6 boot. Do not label the effective old deployment uniformly leaky or infer
an improvement/regression from pristine fallback alone. Preserve all published
livepatch history; these historical examples are references, not rewrite targets.

## Existing upstream correction: prefer a narrow backport

Bounded official HTTP research found
[upstream commit 4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2](https://github.com/torvalds/linux/commit/4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2),
authored by Anna Schumaker on 2026-06-30 and committed on 2026-07-20.
Its exact parent is `cf616096a0f3a2b60f7d68b6b39674a6867ded9c`, the server-pin
fix. It adds shared server/client exit labels for allocation failure; the
`Fixes` trailer identifies `576acc259146`, the earlier client-pin acquisition.
Stable server-pin backport `ed1161ab6239761958b38d5667225634fc2be894` carries
the parent's server lifetime correction without the subsequent allocation unwind.
The current [mainline implementation](https://github.com/torvalds/linux/blob/f47d223627f80cb7a1eb14c585fe6cb35de5e984/fs/nfs/nfs4proc.c)
retains the correct unwind. Research method, pinned sources, response status and
access limitations are in [HTTP evidence](../evidence/nfs-upstream.md).

Recommend adapting that existing upstream fix to each selected stable/custom
target, retaining authorship, sign-offs and exact upstream provenance. Keep
.113's `kmalloc(sizeof(*data), GFP_KERNEL)`, const stateid signature, existing
`nfs4_state_protect` context and `nfs4_init_sequence` API; do not import current
mainline's allocator spelling, stateid mutations or other API changes.
Use a return variable initialized to `-EIO`; failed activation exits through the
client-put label, and calldata failure sets `-ENOMEM` before the server-put
label. The required order is:

1. `nfs_sb_deactive(server->super)` while the explicit client pin is retained.
2. `nfs_put_client(clp)` using the pointer captured before possible server teardown.
3. Return the intended error, without reading `server` again.

`nfs_sb_active()` increments `server->active` and retains a superblock
`s_active` pin for the aggregate active group. Additional active operations do
not each retain another `s_active` increment. Therefore verify the server-active
count and aggregate superblock behavior, not an assumed one-to-one increment
of both counters on every call. Use the helpers rather than direct counter
decrements: the last active operation can trigger `deactivate_super()` and
server destruction while the explicit client reference still protects `clp`.

A two-put inline allocation-error block, as in the historical boot source,
is the smallest equivalent local fix. Prefer the upstream label form for
provenance and maintenance. Allocating calldata before taking references could
avoid this particular unwind but adds new failure ownership branches and
unnecessary reorder risk. Removing the server pin would restore the UAF.
Caller cleanup after every `rpc_run_task()` error is incorrect because RPC
has already released callback ownership on its allocation failure.

No new mainline submission is needed for the same fix. After authorized
implementation and testing, a stable pickup request can name the existing
upstream commit, or supply an adapted backport with explicit context/API notes.
Follow the stable submission rules and consider all affected newer maintained
stable branches, including the checked 6.18 line. The latest checked 6.12 and
6.18 tips lack the correction; pending queues and every other maintained branch
were not exhaustively checked. Recheck tips/queues before any eventual submission.
No maintainer message or submission was sent in this investigation.

## Complete cleanup/transfer accounting

| Path | Required ownership and result |
| --- | --- |
| Client refcount already zero | Return `-EIO`; nothing acquired or released |
| Client acquired, superblock activation fails | Drop only the client reference; return `-EIO`; no server deactivation |
| Both acquired, calldata allocation fails | No callback possible; caller deactivates server then puts client; return `-ENOMEM` |
| Calldata initialized before RPC call | Caller owns calldata plus both pins until handing callback data to RPC |
| `rpc_new_task()` cannot allocate task | Its own failure calls `rpc_release_calldata(callback_ops, callback_data)`, which invokes the FREE_STATEID release; caller returns RPC error with no extra cleanup |
| Successful `rpc_run_task()` | RPC owns callback data/pins; caller drops only the returned RPC task reference with `rpc_put_task()`; asynchronous work retains its task ownership |
| Delay/retry | Prepare/done sequence handling can restart the task; no per-retry extra pin or release |
| Final async success, RPC error or cancellation | Task cleanup invokes release once: capture clp, deactivate server, put client, free calldata |

At the exact .113 source, `rpc_run_task()` returns an error from
`rpc_new_task()` before starting execution; later RPC status belongs to the
asynchronous task. `rpc_release_calldata()` invokes `.rpc_release`, and normal
`rpc_free_task()` also reaches it. The early task allocation first tries its
slab cache and then a mempool fallback. Allocation failure there must be treated
separately from calldata allocation. `nfs4_state_protect()` only selects the
existing RPC client/credential at this point; it introduces no extra pin to
release in the proposed ENOMEM block.

## Discriminating verification design

No runtime tests were performed. A future test must call the real modified
function/path with `CONFIG_NFS_V4_1=y`, not a separately written refcount model.
Use a disposable client/server VM fixture with controlled FREE_STATEID work
(lock-state or expired-state recovery), and prove the target call/site was hit.
A small test-only seam may be needed to trigger the static function reliably;
ordinary file I/O or mount/unmount alone does not prove that it ran.

Force calldata allocation failure after successful client/server activation,
with a stable pre-call baseline. Assert `-ENOMEM`, no RPC task or release
callback created, unchanged client/server-active counts after return and correct
aggregate `s_active` behavior. Repeat N times: old .113 must show +N client and
+N server-active pins; the fixed source must show zero net increase. Test
initial `server->active` both zero and nonzero under controlled fixture ownership
to discriminate the aggregate-superblock case. Hold independent fixture refs
so observations cannot race freed objects. Then release the fixture and require
eventual server/client reclamation and successful bounded teardown.

Separately fail client acquisition and superblock activation: require `-EIO`
and precisely the releases in the table. Force task allocation failure only
after calldata success, exhausting/failing both the slab and mempool routes or
using a verified test seam. Require one callback, one calldata free, both pins
balanced, and no caller double put. This case should already pass the old source;
it guards against a common incorrect repair.

Exercise asynchronous success, terminal transport/server errors, delay/restart
and cancellation during teardown. Require references to remain held while the
operation is in flight and release exactly once at its end. Include concurrent
unmount with a delayed RPC to verify the server-pin UAF fix remains effective.
Use reference/event observations and KASAN/refcount diagnostics; a lack of
kmemleak reports alone cannot prove correct mount/client reference accounting.
If historical adapters are a selected delivery target, test control-disabled,
control-enabled and legacy-in-flight transition paths independently under their
existing recovery contract. Do not replace those semantics with the raw fix.

Acceptance: negative control demonstrates the calldata leak on affected .113;
fixed source has zero reference delta on that path; every table path balances;
the task-failure control has exactly one release; async/unmount coverage has no
UAF or refcount warning. Build/ABI checks and these tests require future scoped
implementation authorization and the normal review/verification workflow.

## Compatibility and delivery boundaries

This is an upstream lifetime correction, not custom product behavior. Carry
it as an independent generic backport under the downstream patch-series policy;
do not fold it into or rewrite published livepatch history. Source changes are
limited to `fs/nfs/nfs4proc.c` plus focused tests/test seams. OS pins, kernel
packaging and delivery are separately coordinated integration work.

The change requires no disk format, database, NFS wire protocol, module ABI or
namespace/data-structure layout change. Existing servers interoperate; mixed
fixed/unfixed nodes can roll independently. No coordinated all-node upgrade
is intrinsically required. Rollback loads the same persistent state and restores
the leak. Preventing new leaks does not identify or safely remove old leaked
pins; do not attempt an arbitrary decrement repair in a running kernel.

NFSv4 is tristate; `nfs4proc.o` belongs to `nfsv4`. A corrected module is an
option only when the running build uses modules and all mounts/operations and
dependent modules can be drained so safe unload is possible. Busy/leaked pins
can defeat that route; copying a .ko does not replace loaded code. Built-in
NFS requires a matching rebuilt kernel/reboot unless a separately qualified
livepatch is delivered.

A function-only livepatch is plausible with unchanged calldata layout and
release ABI, preserving existing pinned in-flight operations. Exact binary
identity, module placement, static symbol/ftrace eligibility, compiler output,
relocations, existing livepatch/control stack and transition safety remain
unverified. A raw function replacement is not automatically compatible with
historical adapter control/shadow ownership. No livepatch is ready for use.
Default future delivery is a matching fixed kernel/module set with a planned
reboot; retain a known prior boot generation. Disabling a patch reintroduces
the leak, and neither rollback nor patching recovers pins already leaked.

Remaining decisions: supported stable/custom branches; whether to request
stable pickup or carry the adapted upstream fix pending pickup; deterministic
fixture/injection mechanism; kernel/reboot versus separately qualified module
or livepatch delivery. No operational action is authorized by this proposal.
