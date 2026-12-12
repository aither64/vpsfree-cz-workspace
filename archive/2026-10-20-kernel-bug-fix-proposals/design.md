# Kernel fix proposals: integrated design and verification brief

Status: proposal-only investigation complete, 2026-10-20. Architect0 assessed
both implementers' packages and integrated the accepted design directions.
No application source was edited, built or deployed; runtime regression and
livepatch qualification remain unexecuted. None of these bugs has been shown to
cause the node24 hang. This is a planning record, not accepted operational
documentation or a claim that any fix is ready for production.

## Recommended solutions

1. **Syslog:** adapt the acquisition-stage cleanup already present in the newer
   downstream line to stable .113's existing namespace lifecycle. Keep buffer
   allocations local until success, bypass initialized-buffer teardown after
   setup failure, and balance inode, reference and dynamic-name ownership.
2. **Swap:** use one bounded page-arithmetic policy in every virtual v1/v2
   meminfo, sysinfo and swaps branch. Preserve configured finite capacity and
   the historical stable-line virtual-row units; defer the KiB correction.
3. **NFS:** backport the existing upstream allocation-error unwind
   `4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2`, adapted to each selected target's
   API. Release server activation before the captured client reference; retain
   RPC ownership and the server pin that prevents the earlier UAF.

Detailed packages: [syslog](proposals/syslog.md),
[swap reporting](proposals/swap-reporting.md), and [NFS](proposals/nfs.md).
Shared source/pin evidence: [architecture evidence](architecture-evidence.md).
The sections below are sufficient to select and scope later implementation;
package records contain the full line-by-line evidence and test cases.

## Ownership, boundaries and dependencies

| Package | Investigation owner | Future source boundary | Acceptance |
| --- | --- | --- | --- |
| Syslog lifecycle | implementer0 | `kernel/syslog_namespace.c` plus focused tests | Every allocation/error path balanced; initialized teardown only for initialized buffers; dynamic names freed once; static initial namespace preserved |
| Swap reporting | implementer1 | `fs/proc/meminfo.c`, `kernel/sys.c`, `mm/swapfile.c`, private scalar helper in `include/linux/vpsadminos.h`, plus focused tests | Complete v1/v2 branch matrix; bounded T/V/F; accepted conversion domain; unchanged memcg/seq ownership |
| NFS FREE_STATEID | implementer0, after syslog | `fs/nfs/nfs4proc.c` plus focused tests | Proven upstream-equivalent unwind; no double release after RPC allocation failure; async lifetime protection retained |
| Integrated design and target matrix | architect0 | This file and `architecture-evidence.md` | Reconciled source, compatibility, proposed tests and remaining decisions |
| Tracking and eventual integration | lead | Plan/state/portal; later authorized packaging and pins | Correct scope/ownership and exact final artifacts |

The three kernel changes have independent file boundaries and no mutual source
or runtime dependency. The private swap helper must stay scalar: no allocation,
controller reads, exported symbol, stored state or reference ownership. Tests
that touch shared vpsAdminOS registration and final kernel pins require serialized
integration through the lead. No application edit, worktree, ref mutation,
implicit fetch, build, production command, merge or deployment is authorized now.
Canonical repositories were read only with `GIT_NO_LAZY_FETCH=1`.

The lead accepted the syslog inode/name scope, finite swap capacity policy,
separate units follow-up, and 64-bit/representable-compat proposal domain.
These are design directions, not authorization to implement. Planning and
investigation records do not trigger automatic independent final review; the
reviewer remains unassigned. Actual implementation will need its normal review
and verification gates.

## Exact sources and target selection

Incident vpsAdminOS is `2abbe3cc1c102a4b39022d3f73ef4a432ad4d616`.
Its kernel catalog, and the catalog at locally available OS HEAD
`49636f902704ce6019a7a8ae47ec0b3ca6902f68`, select stable 6.12.113 at
`1dfea587406b7dd79973831d1677fb2418e5e9aa` and unstable 6.18.49 at
`a770f5086fc500ca258852aea1cb3e209a342d2b`. `enableUnstable` chooses between
those defaults; `boot.kernelVersion` can override them. The package fetches the
exact downstream archive and its archive-byte hash. This establishes package
selection, not current remote HEAD, fleet configuration or active boot/module state.

| Source | Syslog setup-error bug | Swap witnesses | NFS calldata failure |
| --- | --- | --- | --- |
| Boot .95 `a2384967b90f24d2470c9eb15f0e66d938df7e08` | Affected | Old proactive wrappers bound the two handed-off outputs; other historical limits/units issues remain | Raw function leaks client only; no server pin there |
| Initial .113 `11058eb4fe1cba30653e8e643546c13bc8bcd792` | Affected | Retains old proactive bounds | Leaks client and server-active pins |
| Incident .113 `1dfea587406b7dd79973831d1677fb2418e5e9aa` | Affected | Affected ordinary virtual reporting | Leaks client and server-active pins |
| Catalog unstable .18.49 `a770f5086fc500ca258852aea1cb3e209a342d2b` | Reported setup failure already corrected in a different namespace implementation | Witnesses bounded in a different dual-memcg/proactive implementation; already uses KiB | Same both-pin leak visible |
| Pristine .95 `296aabce459470a4c1b68ffd0c0c0920e563aaad` | Custom feature absent | Custom virtual feature absent | Client-only leak |
| Pristine .113 `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` | Custom feature absent | Custom virtual feature absent | Both-pin leak |
| Historical adapter source `fc37ccc43227ab8eef70b50660a081f2615d0ead` | Not a new selected target | Effective loaded state not established | Selected `vpsadminos_nfs_freeid` adapter balances pins; raw fallback differs |
| Historical corrected boot `563bbb35e8753e1bb34dad19ebeec8962ee3c1cd` | Not assessed as a new target | Not assessed as a new target | Both pins balanced inline |

Recommend all three fixes on the maintained .113 ordinary line, and a separately
adapted NFS backport on the catalog .18.49 line if it remains a maintenance target.
Do not apply the stable syslog/swap patches to the newer refactored paths. Old
catalog entries (.18.44, .110, .109, .95, .48) are not automatically additional
supported-target commitments. Historical livepatch adapter/control alternatives
cannot establish what was actually loaded on the old .95.6 system.

The local Git object `a770f5086fc500ca258852aea1cb3e209a342d2b` was unavailable:
`ls-tree` with lazy fetch disabled returned exit 128, “not a tree object”. No
object was materialized. Exact-hash public HTTP reads succeeded for the relevant
files; [architecture evidence](architecture-evidence.md) records URLs, response
hashes and line ranges. This proves the targeted control-flow comparison, not
complete local source availability or build equivalence. Obtain and inspect the
complete selected source under a future authorized implementation workflow.

### Upstream and downstream provenance

The syslog file is identical at the three old custom pins (blob
`e55346ef9a374d12966d4c10ae3d81fb0d9949c1`), so its crash is not a .113
regression. Its downstream logical owner is `[vpsAdminOS] syslog_ns: v21` at
`ca88e27931186c722b6762f760c0535c08d3ad46`; establish maintained version lineage
before preparing a new shipping series. The newer a770 correction is a backport
reference, not authority to import its namespace-tree/registry architecture.

Swap's raw expressions already exist in the tip's parent. The ordinary-view
lineage and removal of proactive wrappers expose the unbounded outputs; do not
claim `1dfea587` first introduced every raw expression. Baseline virtual-view
owner `34eca213f739506c140858d3046c5ee35f9f05c5` and later reporting changes
must be reconciled under the downstream logical-patch policy. Preserve the
already-balanced CSS ownership patch and consumed history.

The exact official NFS fix is
[4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2](https://github.com/torvalds/linux/commit/4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2),
authored 2026-06-30 and committed 2026-07-20. Its parent is the server-pin fix
`cf616096a0f3a2b60f7d68b6b39674a6867ded9c`; its Fixes trailer names the earlier
client-pin commit `576acc259146`. Stable backport
`ed1161ab6239761958b38d5667225634fc2be894` brought the server pin without the
following allocation unwind. Preserve upstream authorship/provenance and carry
the correction as a generic backport, not new custom product behavior.

Official checks on 2026-10-20 found the NFS correction in pinned Torvalds master
`f47d223627f80cb7a1eb14c585fe6cb35de5e984`, but not in the inspected function
at stable 6.12.y `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` or 6.18.y
`2ff600d29ee478d0a8d46ef8a58afb5e038fe692`. Official v7.3 reporting files
omit the custom swap feature; pinned mainline Kconfig/custom-file checks omit
SYSLOG_NS. The release index then listed 7.3, 6.18.57 and 6.12.113.
[Syslog evidence](evidence/syslog-source.md),
[swap evidence](evidence/swap-source-audit.md), and
[NFS upstream evidence](evidence/nfs-upstream.md) record exact URLs and scope.
Browser/kernel.org access failures were followed by successful official GitHub
API/raw-source reads. No global absence claim is made about pending queues,
mailing lists or vendor trees. Recheck before eventual submission; no maintainer
message was sent. NFS needs a stable pickup/adapted-backport request, not a
new mainline fix for the same defect.

## Syslog design

`clone_syslog_ns()` allocates a zeroed namespace. Setup allocates ringbuffer,
text, descriptors and info, publishing `ns->prb` only after success. On any
allocation failure, setup frees what it acquired, but clone invokes a destructor
that dereferences NULL `ns->prb`. Some failures leave a dangling text pointer;
the NULL dereference occurs first, so an executed double free is not established.
The source does not show an immediate global lock orphan or host-hang chain.

Use the existing a770 lifecycle correction as a selective stable-backport
reference. Adapt its error ownership to .113's kref/inode lifecycle; do not
import ns_common, namespace trees, registry or deferred-wake machinery.

- Keep all four setup allocations local; initialize with the local buffer length,
  then publish log pointer, length and ringbuffer together on success. On error,
  free locals once and leave destination fields unchanged. Preserve the static
  initial namespace/global ringbuffer special case.
- Setup failure returns through metadata/ref cleanup only. Release acquired
  parent/user refs, inode number, name, namespace allocation and ucount exactly
  once. `ns_alloc_inum` failure must skip inode release.
- Check `kstrdup`; return ENOMEM before publication if it fails. Free the dynamic
  name on clone failure and final dynamic-namespace destruction. The original
  nsproxy input is a different allocation. New=true callers supply a non-NULL
  terminated input; positive input length with an initial NUL remains a valid
  empty name. Preserve the initial static-name destructor guard.

| Path | Required result |
| --- | --- |
| Ucount refused | ENOSPC; no decrement of an unacquired count |
| Namespace allocation fails | ENOMEM; decrement acquired ucount |
| Inode allocation fails | Free namespace/count only; no parent/user/inode release |
| Name allocation fails | ENOMEM; release acquired metadata/refs/count; no buffer destructor |
| Invalid helper length | EINVAL; no buffer allocation; caller metadata unwind |
| Ringbuffer allocation fails | ENOMEM; no buffer allocation to release; caller metadata unwind |
| Text allocation fails | Helper frees ringbuffer; caller metadata unwind |
| Descriptor allocation fails | Helper frees text/ringbuffer; caller metadata unwind |
| Info allocation fails | Helper frees descriptors/text/ringbuffer; caller metadata unwind |
| Successful creation | Namespace owns all four buffers, metadata and name until final put |
| Copy without new namespace | Return retained old namespace; no duplicate allocation |
| Copy with new namespace | Always put temporary old reference; successful child's parent reference survives |
| Last dynamic reference | Release all buffers, name, inode, user/parent/count exactly once |
| Initial namespace | Preserve static storage and existing get/put/destructor exceptions |

A destructor NULL guard alone can still free dangling text and does not repair
inode/name ownership. A crash-only removal of the erroneous call is smaller but
incomplete. The recommended bounded lifecycle repair addresses the whole local
acquisition contract without changing structure layout or namespace ABI.

## Swap design

The values are sampled independently, even though individual counter reads are
atomic. Let L=memory limit, C=v1 memsw limit or v2 swap limit, U=resident-memory
usage, M=v1 combined usage or v2 swap-only usage, H=host swap total. All are pages.

```text
positive_difference(a,b) = a > b ? a-b : 0
T = C == 0 ? 0 :
    C == PAGE_COUNTER_MAX ? H :
    v1 ? positive_difference(C,L) : C
R = v1 ? positive_difference(M,U) : M
V = min(T,R)
F = T-V
```

For each invocation require `0 <= V <= T`, `0 <= F <= T`, `V+F=T`.
Interpret the unlimited sentinel before finite subtraction, including the
mixed/equal-MAX tuple. Do not subtract resident usage for v2. Use the sampled
scalars once; never clamp only after unsigned subtraction has already wrapped.

| Branch | Required behavior in all three interfaces |
| --- | --- |
| No selected memcg/controller disabled | Existing native host path |
| v1 finite C>L | T=C-L; lower-saturated difference usage capped by T |
| v1 finite C<=L or zero C | Zero total/used/free; virtual swaps header only |
| v1 unlimited C | T=H; same bounded v1 usage difference |
| v2 finite | T=C; V=min(M,T); over-limit actual swap does not underflow free |
| v2 unlimited | T=H; V=min(M,H), including host-capacity drift |
| Any T=0 | Zero scalars; header only; retain open-file ownership |

Finite configured capacity stays C-L or C even if larger than host swap H;
adding a host-capacity cap would change policy. Unlimited uses H. This does not
create a coherent snapshot or change charges/reclaim. Stable in-range samples
retain their meaning; separate proc reads/syscalls need not agree while state
changes. `/proc/swaps` keeps its selected memcg from open, while the other views
select per invocation.

The helper is a private scalar static inline in `include/linux/vpsadminos.h`,
called from all three reporting files. Preserve `kernel/vpsadminos.c`, controller
charging, limit writers, proc open/release and sysinfo UAPI. Meminfo/sysinfo put
their acquired memcg at the existing common exit. A native sysinfo early exit
before acquisition has nothing to put. User-copy errors occur after release.
For swaps, failed single_open puts its input reference; successful open transfers
ownership to seq->private until release. Show/zero/partial-read/seek paths do not
consume that reference. Native iterator locking remains unchanged.

Three discriminating witnesses, in pages:

| Interleaving | Old defect | Proposed T/V/F |
| --- | --- | --- |
| L=1024,C=1280; read U=0; charge 512 resident pages; read M=512 | Finite sysinfo computes 256-512 and wraps | 256/256/0 |
| Same capacity; read U=512; free 256 resident pages; read M=256 | Fake Used computes (256-512)*PAGE_SIZE and wraps | 256/0/256 |
| Read L=1024; writer legally lowers L to512 then C to768; read C=768 | C-L wraps despite valid committed limit pairs | 0/0/0 |

The first case can report full estimated use despite zero true swap; bounding
an inconsistent observation cannot recover the missing snapshot. Raw controller
counters remain unchanged. Also cover v2 usage above a newly lowered limit and
unlimited usage newer than the sampled host total. No extra accounting lock or
retry loop is justified: serializing only limit writers cannot synchronize all
counter/host changes, and accounting-hot-path locking would enlarge this repair.

Keep arithmetic in pages until conversion. Meminfo uses KiB; sysinfo retains
its existing mem_unit scaling; stable fake swaps historically prints bytes.
Lead accepted deferring the factor-1024 fake-row correction to a separate logical
follow-up with parser/consumer tests. The newer .18.49 implementation already
uses KiB, but has materially different proactive/dual-memcg semantics.

Accepted proposal domain: 64-bit vpsAdminOS and representable compat values.
On 64-bit, finite counters below LONG_MAX/PAGE_SIZE make bounded finite byte/KiB
conversion safe; unlimited H retains native host representability assumptions.
Native32 uses LONG_MAX pages, so large byte conversion can overflow; huge compat
capacities can truncate to u32. Existing sysinfo early scaling decisions can
also precede virtualization. These are explicit pre-existing limitations, not
fixed by the scalar policy. Broader support needs a separate conversion design;
do not silently cap finite capacity or claim universal 32-bit correctness.

## NFS design

The caller pins clp and activates server/superblock before calldata allocation.
On ENOMEM no RPC exists to run a release callback. Adapt the exact upstream
labels to .113's existing kmalloc, const stateid signature, state-protection and
sequence API; do not import unrelated current-mainline semantics.

Use default error EIO. Failed activation goes to client cleanup. Calldata ENOMEM
goes to server cleanup, followed by client cleanup:

```text
out_put_server: nfs_sb_deactive(server->super)
out_put_clp:    nfs_put_client(clp)
               return intended error
```

Capture clp before teardown and do not access server after deactivation. The
explicit client pin protects it while the final active-server release may tear
down the server. Use helpers rather than direct reference decrements. Server
active operations share an aggregate sb->s_active pin, so not every operation
adds a persistent independent superblock count.

| Path | Ownership/result |
| --- | --- |
| Client ref already zero | EIO; no release |
| Client acquired, activation fails | Client put only; EIO |
| Both acquired, calldata fails | Server deactivate then captured client put; ENOMEM; no callback |
| Data initialized, RPC not called | Caller still owns calldata and both pins |
| rpc_new_task allocation fails | RPC invokes rpc_release_calldata and the FREE_STATEID release; caller returns error with no additional cleanup |
| rpc_run_task succeeds | RPC owns data/pins; caller puts only returned task reference |
| Retry/delay | Preserve task and pins across restarts; no per-retry duplicate acquisition/release |
| Final async success/error/cancellation | Release callback captures clp, deactivates server, puts clp, frees data once |

The RPC slab allocation can fall back to a mempool; distinguish that failure
from calldata allocation. Its existing callback cleanup is why a generic
caller two-put block on every rpc_run_task error is wrong. Keep the server pin
that fixed the UAF. A two-put inline block is equivalent but the upstream labels
retain clearer provenance. Allocating calldata before pins changes unrelated
ordering and is unnecessary. A fixed function prevents new leaks; it cannot
identify and safely remove previously leaked references.

## Compatibility, delivery and recovery

No proposed correction changes persistent/on-disk formats, database schemas,
NFS wire protocol, daemon messages, API/client/CLI schema, Terraform behavior,
namespace structure layout or generated Nix options. Swap consumers can observe
corrected bounded values; the separately deferred units change has its own
compatibility implications. No coordinated all-machine/node update is inherently
required. Mixed old/new nodes can roll independently, with old defects remaining
on nodes not yet updated.

Default eventual delivery is a correctly packaged fixed kernel and matching
module set, followed by planned node reboot. Rebuild/validate external modules
including OpenZFS against the exact selected build; source-API similarity does
not justify mixing module trees. Kernel pins/hashes change only after final
source and checks. No pin, package or reboot action occurred here.

| Fix | Module/livepatch implications |
| --- | --- |
| Syslog | Boolean-built-in namespace support; ordinary replacement module cannot fix it. A function-only clone/setup/destructor livepatch is plausible after exact binary qualification. Valid existing dynamic names are owned or NULL in the inspected source; static initial name is guarded. Other effective patch stacks need the same proof. |
| Swap | Built-in reporting functions; replace actual compiled callers, including native/compat containing functions if inlined. Updating a header alone does not update loaded code. Stateless replacement is plausible; exact symbols/relocations/transition remain unverified. |
| NFS | nfsv4 may be a module or built-in. Module replacement requires matching build and completely drained mounts/operations/dependencies; busy/leaked pins may prevent unload. Function livepatch is plausible with unchanged calldata/release ABI, but historical adapter/control ownership needs separate transition analysis. |

Common config enables LIVEPATCH/function tracing, but only some catalog entries
(.95/.110) declare the special features.livepatch build-identity contract.
Do not infer .113 artifact support from old .95 patches. Any livepatch requires
exact boot build ID/config/compiler, ftrace eligibility, containing symbols,
module placement, relocations, existing patches and transition completion.
Source feasibility is not artifact readiness. No transition forcing is proposed.

Retain a known prior complete boot generation and matching modules for rollback.
No on-disk conversion is needed. Rollback reintroduces the bugs; neither rollback
nor applying a patch repairs a previously faulted task, corrupted runtime state
or leaked NFS pins. Recovery of an already affected kernel is a separate
operational decision, normally involving a planned reboot rather than guessed
counter adjustments. This document authorizes no recovery operation.

## Verification performed and future acceptance

Performed in this investigation:

- Exact binding/roster and required-guidance checks; bounded local source,
  blob/history, caller/error-path and OS pin/configuration inspection.
- Exact-hash HTTP comparison of the newer downstream default, plus bounded
  official upstream fix/current-source attribution. Access and missing-object
  limits are preserved in the evidence files.
- Implementer1 executed a scalar arithmetic model: 1,288,408 sampled tuples
  passed its proposed page invariants, including the three witnesses and
  sentinel/extreme examples across 32/64-bit arithmetic and 4/64-KiB pages.
  [Model](evidence/swap-arithmetic.py) and
  [output](evidence/swap-arithmetic-output.txt) are reasoning evidence, not tests
  of compiled kernel code or universal conversion correctness.
- Both package owners checked their local links/whitespace; swap Python syntax
  was checked. Architect assessed final packages and reconciled target/scope
  decisions. There has been no independent final product review.

Every following build, runtime, fault-injection and livepatch test is unexecuted.
After implementation authorization, use tests that reach the real changed code,
with an affected-source negative control; a separately duplicated model alone
cannot qualify the patch. Quick checks precede independent final review;
longer integration runs follow review and use the required fresh watcher.

| Package | Quick implementation checks | Longer discriminating acceptance |
| --- | --- | --- |
| Syslog | Full exit/ownership inventory; static init unchanged; no layout/ABI change; all four buffer and name allocation failures covered | Disposable VM forces each exact setup allocation failure: ENOMEM, no oops, no publication and zero buffer/inum/user/parent/ucount deltas. Repeat beyond normal quota thresholds. Test namespace/inum/name failures, invalid length, success after failures, nested/fd-held namespaces, empty-name compatibility, logging isolation and final teardown. Old source must fail the no-oops oracle at each setup site. |
| Swap | Test real shared scalar helper and every caller with all v1/v2 zero/finite/MAX branches, exact A/B/C tuples, lower/upper bounds and accepted conversion extremes | v1/v2 VM quiescent checks normalized to retained units, native/representable compat, root/native bypass, no-host-swap, limit/charge/free races and disposable host-capacity changes. Every tuple bounded; no exact cross-read equality requirement. Repeated open/seek/partial read/close and single_open failure preserve CSS lifetime; user-copy EFAULT leaves no reference. |
| NFS | Adapted upstream diff equivalence; preserve pin/API ordering; every table path accounted; RPC failure must not gain caller cleanup | Actual FREE_STATEID calldata allocation fails after pins: old source leaks +N client and +N active refs over N iterations; fixed source has zero net delta. Observe aggregate sb pin with active baseline zero/nonzero and independent fixture refs. Separately fail client/activation, slab+mempool task allocation, and exercise async success/error/retry/cancellation/unmount; exactly one release and no UAF. |

Allocator injection must prove the intended site was reached. `kvzalloc` can
fall back to vmalloc; one failslab hit may not fail syslog setup. RPC task
allocation has its own fallback. Use narrowly verified injection or a test-only
seam; generic function injection requires an eligible annotated function. KASAN,
refcount/lockdep and allocation events support the assertions; absence of a
kmemleak warning or successful boot alone does not prove correct ownership.
Do not run these fault or swap-device experiments on production hosts.

## Remaining implementation decisions

The proposals are complete within investigation scope. A future implementation
still needs the user/lead to select the maintained exact base(s), authorize source
work, choose deterministic test seams and resource observations, and decide
ordinary reboot delivery versus investigating an exact-build livepatch. Confirm
whether the accepted 64-bit/representable-compat reporting domain is sufficient;
native32/huge-compat conversion support and stable fake-row KiB correction remain
separately scoped follow-ups. Recheck official stable pickup/queues before carrying
or submitting NFS, and establish downstream patch-version lineage before revising
syslog/reporting owners. No published or merged history is to be rewritten.

Lead owns subsequent plan/state/portal and any tracking commits. No original
investigation records or runtime were accessed or modified. Leave this session
open for follow-up.

Stable session: [kernel bug fix proposals](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-20-kernel-bug-fix-proposals/).
