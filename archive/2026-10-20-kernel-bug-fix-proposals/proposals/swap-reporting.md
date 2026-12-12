# Proposal: bound ordinary cgroup swap reporting

Status: proposal only; no source change, kernel build, runtime test, livepatch or
deployment. implementer1 independently investigated Bug 2 under architect0's
design ownership. The architect and lead accepted the bounded page policy and
preserving finite configured capacity. The historical virtual `/proc/swaps`
bytes/KiB mismatch is an explicitly deferred, separate logical follow-up.

## Conclusion and scope

Repair the downstream 6.12.113 ordinary virtual memory views by calculating
capacity and usage in pages with saturating differences, clipping displayed
usage to displayed capacity, and deriving displayed free space from that same
pair. Apply the policy to every finite/unlimited v1/v2 branch of virtual
`/proc/meminfo`, native/compat `sysinfo()`, and virtual `/proc/swaps`.

Keep the existing finite configured capacity and unlimited host-total fallback.
Do not add accounting locks or retry loops: the interfaces remain approximate
samples, but their arithmetic must stay bounded for every sampled tuple.
Preserve the existing memcg selection and reference ownership.

The proven consequence is invalid reporting to userspace. The audited
expressions do not feed allocations, indices, charge enforcement or reclaim.
They establish neither actual swap-accounting corruption nor a cause of the
node24 host hang. No incident-time triggering sample was captured.

## Source and version ownership

The handoff is in this session's [plan](../plan.md); exact source blobs,
read commands, branch history and HTTP hashes are in
[source evidence](../evidence/swap-source-audit.md). The architect owns the
cross-bug pin matrix in [design](../design.md) and the newer-line HTTP evidence
in [architecture evidence](../architecture-evidence.md).

| Source | Applicability and ownership |
| --- | --- |
| vpsAdminOS incident `2abbe3cc1c102a4b39022d3f73ef4a432ad4d616` | `available-kernels.nix` pins stable .113 to the incident source below and original .95 to `a2384967`. No evidence here establishes an exact loaded livepatch state. |
| Original 6.12.95 `a2384967b90f24d2470c9eb15f0e66d938df7e08` | Proactive-swap wrappers bound finite v1 free space and virtual displayed Used. With proactive usage zero, neither handed-off witness produces the incident's unbounded output. Capacity races and byte-valued virtual rows still need separate assessment. |
| Initial 6.12.113 `11058eb4fe1cba30653e8e643546c13bc8bcd792` | Retains those proactive wrappers. Its meminfo blob equals the original .95 blob; full inspected sysinfo and fake-swap regions retain the bounds. This is not evidence that every aspect of old reporting was correct. |
| Incident 6.12.113 `1dfea587406b7dd79973831d1677fb2418e5e9aa` | Ordinary reporting after proactive removal/restoration has the proven raw finite-v1 free and virtual Used expressions. The complete tip patch touches all three reporting files. Its parent already contains the raw expressions: do not attribute their first introduction to this tip diff alone. |
| Downstream ordinary-view baseline owner `34eca213f739506c140858d3046c5ee35f9f05c5`; tip owner `1dfea587` | The raw ordinary finite-v1 and fake paths are in the virtual-view lineage; tip v3 repairs some other branches. Reconcile the shared arithmetic with these logical owners in a future maintained series. Do not rewrite an already consumed incident ref. |
| Upstream .95 `296aabce459470a4c1b68ffd0c0c0920e563aaad`, .113 `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` | The audited cgroup virtual reporting code is downstream functionality, absent from these upstream views. This is not an upstream charge/reclaim defect. |
| Newer downstream unstable 6.18.49 `a770f5086fc500ca258852aea1cb3e209a342d2b` | Architect0 checked exact HTTP source because the commit is missing locally. Its distinct dual-memcg/proactive path uses saturating `vpsadminos_memcg_swap_limit/usage`, saturating free space and KiB virtual rows with bounded Used. Do not apply this .113 proposal there mechanically. See the architect's authoritative matrix/evidence. |

The official release listing checked on 2026-10-20 identifies latest 6.12 as
6.12.113 and released mainline as 7.3. The three corresponding v7.3 source
files omit the downstream selector and fake swap path. The inspected upstream
trees do not contain this custom feature or an equivalent correction to
backport. Maintain the correction downstream, and re-evaluate it when porting
that feature. This bounded check does not claim to search every upstream topic
branch. [Official releases](https://www.kernel.org/releases.json),
[v7.3 meminfo](https://raw.githubusercontent.com/torvalds/linux/v7.3/fs/proc/meminfo.c),
[v7.3 sysinfo](https://raw.githubusercontent.com/torvalds/linux/v7.3/kernel/sys.c),
[v7.3 swapfile](https://raw.githubusercontent.com/torvalds/linux/v7.3/mm/swapfile.c).

## Failure chain and discriminating witnesses

Use pages throughout this section. Let L be sampled memory.max, C sampled
memsw.max (v1) or swap.max (v2), U the earlier resident-memory counter read,
M the later combined v1 counter or v2 swap-only counter, and H host total swap
from `si_swapinfo`. The v1/v2 fields share a union; v2 M must never have U
subtracted from it.

`page_counter_read()` is an atomic read of one counter. It does not jointly
sample U, M, L, C or H. The charge path updates the v1 memsw counter before
the memory counter; cancellation/free updates the counters separately. A
complete legal charge/free between the reader's two samples is sufficient
for the two reported bugs, without relying on a partially completed charge.

1. **Finite-v1 sysinfo free underflow.** Hold limits L=1024, C=1280, so
   virtual capacity is 256. Read U=0. Another task charges 512 resident pages
   successfully, leaving memory=memsw=512, actual swap=0 and both limits
   respected. Read M=512. Incident finite-v1 sysinfo evaluates
   `256 - (512 - 0)` in unsigned long. On 64-bit this is
   18,446,744,073,709,551,360 pages before byte scaling. A signed intermediate
   alone would not justify subtracting a negative/out-of-range estimate.
2. **Virtual v1 Used underflow.** Start with memory=memsw=512 and swap=0,
   read U=512, successfully release 256 resident pages, then read M=256.
   `(256 - 512) * PAGE_SIZE` wraps. With 4-KiB pages on 64-bit it prints
   18,446,744,073,708,503,040 in the historical byte-valued column. The
   actual post-free counters are both 256; no swap-counter corruption is
   required. Restoring only the outer free-space clamp does not fix this
   separate lower-bound failure.
3. **Finite-v1 capacity underflow from legal limit writes.** Read old L=1024
   from a cgroup with C=1280 and low usage. The writer lowers L to 512, then
   C to 768. Every committed limit pair obeys L<=C, enforced by
   `memcg_max_mutex`, yet the reader obtains C=768 and old L=1024. Raw C-L
   wraps in all three interfaces. Taking only this writer mutex would not
   make the usage counters or host sample jointly consistent.
4. **Finite-v2 over-limit usage and unlimited host drift.** Lowering v2
   swap.max below existing swap usage is supported; entries drain gradually.
   Free space must stay zero and displayed Used must be clipped. In an
   unlimited group, H can also precede swapon and subsequent charging, so a
   later M may exceed sampled H. The incident unlimited-v2 meminfo subtraction
   lacks the clamp already present in sysinfo.

The first two witnesses were independently verified against the reporting
read order and the real v1 charge/uncharge paths, then checked in a scalar
arithmetic model. This was source reasoning, not execution of those
interleavings in a kernel.

## Complete incident branch audit

“Bounded” below means the particular usage/free arithmetic, assuming the
sampled capacity itself has not underflowed. The proposed shared policy also
fixes that capacity assumption.

| Branch | Incident meminfo | Incident sysinfo (native and compat shared path) | Incident virtual swaps | Proposed behavior |
| --- | --- | --- | --- | --- |
| No selected memcg / memory controller disabled | Native host report | Native host report | Native host iterator | Preserve native path and ownership |
| v1 C=0 or C=L | Total/free zero | Total/free zero | Header only | T=V=F=0; header only |
| v1 finite C>L | Positive M-U and free saturate | Both raw M-U and T-(M-U) unchecked | Raw M-U; no upper cap | T=positive(C-L), V=min(T,positive(M-U)), F=T-V |
| v1 finite sampled C<L | C-L wraps before existing usage clamps | C-L wraps | C-L wraps and scales | Zero capacity; no row; also handles old L=MAX mixed with finite C |
| v1 C=PAGE_COUNTER_MAX | H and bounded swap-only usage/free | H and bounded swap-only usage/free | H, raw M-U and uncapped Used | H; apply identical bounded v1 usage policy |
| v2 C=0 | Total/free zero | Total/free zero | Header only | T=V=F=0 |
| v2 finite C>0 | Total=C; free saturates | Total=C; free saturates | Total=C; Used=M without upper bound | T=C, V=min(C,M), F=T-V |
| v2 C=PAGE_COUNTER_MAX | Total=H; raw H-M | Total=H; free saturates | Total=H; Used=M without upper bound | T=H, V=min(H,M), F=T-V |
| Any derived T=0, including H=0 unlimited | Normally zero except raw v2 unlimited subtraction | Zero/bounded except v1 sampled-capacity issue | Existing final zero test omits row | Always zero scalars and header only |

Sentinel interpretation must precede finite subtraction. A v1 equality with
both limits at MAX was historically grouped with zero; the proposed policy
uses unlimited H if that tuple is obtained after selection. Stable ordinary
finite groups retain their configured C-L; v2 retains C even when larger than
H. These are configured virtual capacities, not guaranteed physical free
swap. Adding `min(T,H)` would be a separate reporting-policy change.

## Recommended correction and boundaries

Define one scalar policy shared by the three callers:

```text
positive_difference(a,b) = a > b ? a-b : 0
T = C == 0 ? 0 :
    C == PAGE_COUNTER_MAX ? H :
    v1 ? positive_difference(C,L) : C
R = v1 ? positive_difference(M,U) : M
V = min(T,R)
F = T-V
```

Required invariants for one sample: `0 <= V <= T`, `0 <= F <= T`, and
`V+F=T`. Every subtraction is ordered before evaluation. Clipping R after
an already wrapped M-U is insufficient: the second witness would then
display full usage rather than the specified lower-saturated estimate.
Keep sampled scalars unchanged and reuse them within one invocation.

The minimal recommended source set is four files: the three reporting C files
plus `include/linux/vpsadminos.h` for a private static-inline scalar helper
that produces T/V/F. The helper does not acquire or retain memcg references,
allocate, read controller state, add exported symbols or alter any persistent
structure. All callers pass their existing page samples. No change to
`kernel/vpsadminos.c`, controller charging, cgroup limits, reclaim, sysinfo
UAPI, proc open/release operations or global host accounting is needed.
The final helper name/private result type belongs to implementation design.
Three local copies are a smaller file count but make another missed branch
more likely; if chosen, identical scalar-policy regression coverage is needed.

The .113 ordinary reporting series is the only implementation target of this
proposal. An eventual backport to proactive .95 or unstable .18.49 must be a
separate line-specific design preserving those counters and helper semantics.
Do not restore proactive state or counters as a way to restore the old bounds.

## Snapshots, units and scalar limits

Saturation bounds an estimate; it does not recover true swap usage. In witness
1 it reports V=256/F=0 although actual swap remains zero; witness 2 reports
V=0/F=256. That is preferable to unsigned wrap and agrees with the existing
bounded virtual-view contract. Raw cgroup controller counters remain the
place to inspect real over-limit usage. The proposal does not hide or alter
those counters.

There is no promised global snapshot, no exact equality across separate
reads, and no guaranteed equality across interfaces while tasks, limits,
host devices or the selected memcg change. `/proc/swaps` retains the memcg
selected at open; sysinfo/meminfo select at invocation. Quiescent comparisons
require the same selected memcg and appropriate unit normalization.

Page-based arithmetic avoids premature multiplication. Incident sysinfo
scales page fields using `mem_unit`; meminfo emits KiB; fake `/proc/swaps`
historically multiplies pages by PAGE_SIZE and prints bytes in columns where
the native iterator uses `K(pages)` (KiB). Preserve this historical byte ABI
for the minimal arithmetic fix. A future units correction should emit KiB
directly from bounded pages and must include parser/consumer compatibility
review. It is already correct in the architect-inspected different .18.49
line, but was also byte-valued at both old .95 and initial .113 pins.

For the intended 64-bit vpsAdminOS line, `PAGE_COUNTER_MAX=LONG_MAX/PAGE_SIZE`.
A finite v2 T is below that sentinel and finite v1 T cannot exceed C. After
clipping, V/F cannot exceed T. Converting finite T/V/F to bytes therefore
fits signed LONG_MAX and unsigned long, and converting to KiB fits as well.
Unlimited H uses the existing host `si_swapinfo` capacity; preserve its
representability assumptions and the native sysinfo scaling checks rather
than treating the sentinel as a capacity. Do not multiply a wrapped raw
counter difference or use an intermediate of narrower type.

Native 32-bit is a separate pre-existing conversion limitation:
PAGE_COUNTER_MAX is LONG_MAX **pages**, so a large finite value times
PAGE_SIZE can overflow unsigned long. The sysinfo host-size overflow check
also precedes cgroup substitution and can jump over virtualization altogether.
Compat sysinfo shares do_sysinfo and subsequently rescales toward PAGE_SIZE,
then narrows to u32; capacities beyond that ABI's representable page count
can still truncate. The arithmetic fix must not claim universal 32-bit or
arbitrarily large compat capacity support. Ordinary representable compat
values are included in acceptance. If broader support is required, design
it explicitly: widen proc formatting before shifts and place sysinfo's
scaling/overflow decision after virtual substitution, with an explicit
compat representability policy. Do not silently cap configured capacity or
change mem_unit semantics as part of this bounded .113 repair.

## Ownership, success and failure paths

`get_current_most_limited_memcg()` is already balanced at all final pins;
its whole source blob is identical. Retain the RCU/CSS reference acquisition,
ancestor selection, transfer and NULL fallback. Both meminfo and do_sysinfo
keep their one put at the existing common exit; scalar-zero branches must
not bypass it. In do_sysinfo, the pre-existing host-overflow `out` exits
before acquisition and has no memcg reference to release. Native/compat
copy-to-user failure occurs after the shared implementation has released it.

`swaps_open` passes the owned reference to single_open. On single_open
failure it puts the reference itself; on success seq->private owns it until
swaps_release puts it once, clears private and calls single_release. A
zero-capacity show returns after the header and keeps that open-file owner;
it must not put the memcg. Repeated reads, seeks, partial reads, release and
task migration retain this behavior. The native seq_open error path and
native iterator swapon_mutex start/stop behavior stay unchanged. No allocation
or new error return is introduced by the scalar helper.

## Alternatives and tradeoffs

- Patching only finite sysinfo free is smallest textually but leaves virtual
  Used lower/upper failures, the limit race and unlimited-v2 meminfo defect.
- Reintroducing the old proactive wrappers mixes incompatible policy and
  state; restoring their bounds directly in ordinary page arithmetic is
  sufficient.
- Signed subtraction detects one negative estimate but still needs lower,
  upper and conversion bounds. Comparisons before unsigned subtraction
  express the contract directly.
- `MEMCG_SWAP` statistics or another swap-only source could avoid v1's
  difference estimate, but changes the sampled quantity, flush/lag behavior
  and maintained-version contract. It needs separate evidence and regression
  design; it is unnecessary for bounded output.
- A new reader lock, a writer-only mutex or retries cannot create one global
  snapshot of independent lockless charges, limits and host swap. Making
  those writers participate would enlarge the accounting hot-path change;
  a retry can also fail to stabilize. Neither is justified for these views.

## Verification plan and acceptance

**Performed:** read the complete incident three-file diff and reporting/owner
paths; compare exact old/initial regions; inspect v1 charge/uncharge and
limit writers; inspect sentinel, conversion and compat source; bounded
official HTTP check; execute the scalar model in
[swap-arithmetic.py](../evidence/swap-arithmetic.py) with output in
[swap-arithmetic-output.txt](../evidence/swap-arithmetic-output.txt).
That model checks a proposed formula, not a compiled helper or running kernel.

Every test below is **proposed and unexecuted**. Kernel tests and builds are
outside current authorization. A future implementation should first land
deterministic scalar/caller coverage, then have final review and only then
run separately authorized longer concurrent integration under the workspace
monitor procedure.

| Proposed test | Discriminating acceptance | Status |
| --- | --- | --- |
| Exact witness 1 tuple in every v1 finite caller | T=256,V=256,F=0; faulty finite sysinfo formula must fail the free bound | Unexecuted |
| Exact witness 2 tuple in every v1 usage calculation | T=256,V=0,F=256; a clamp applied only after wrapped subtraction must fail the expected V | Unexecuted |
| Exact old-L/new-C tuple and zero/equal limits | T=V=F=0; no enormous capacity or virtual zero-size row | Unexecuted |
| v1/v2 zero, finite, MAX sentinel; H=0/nonzero; U<M, U=M, U>M; R below/equal/above T | All branches select the documented T and satisfy V+F=T; v2 never subtracts resident U; finite capacity is not clamped to H | Unexecuted |
| Deterministic v2 finite reduction and H-before-swapon unlimited tuples | Free=0, displayed Used<=T, including formerly unchecked unlimited-v2 meminfo | Unexecuted |
| Sentinel-adjacent and representable extreme values, 4/64-KiB pages | No subtraction/multiplication/shift wrap in the accepted 64-bit conversion domain; detect native-32/large-compat limitations explicitly | Unexecuted |
| Native and compat sysinfo in the representable domain, plus user-copy failure | Same normalized T/F, correct mem_unit; no reference leak on EFAULT | Unexecuted |
| Container v1 hybrid and v2 unified quiescent smoke checks, with/without host swap | Normalized sysinfo and meminfo T/F agree; fake Size/Used agree under the retained byte-unit policy; host/root/no-limited-memcg behavior unchanged | Unexecuted |
| Repeated proc open/read/partial-read/seek/close, cgroup migration and teardown; injected single_open allocation failure | Existing CSS lifetime remains balanced; no use-after-free, double put or leak; zero branch does not consume the open reference | Unexecuted |
| Later concurrent allocation/free, allowed limit changes and separate disposable-host swapon/off cycles | Every read stays bounded under its own tuple; no exact cross-read snapshot assertion; no new lockdep/sanitizer findings | Unexecuted |
| Separate future KiB conversion/parser-compatibility change | Native and virtual columns use KiB; a known 256-page/4-KiB capacity prints 1024, not legacy 1048576; consumers normalized intentionally | Unexecuted, outside minimal fix |

Runtime orchestration must not depend on hitting a tiny race to prove the
fix. Use deterministic scalar samples to distinguish the two witnesses;
later stress checks integration and lifetime preservation. Exercise all
three callers rather than validating only an isolated helper. Do not run
swapon/off or fault injection on production hosts.

## Compatibility, delivery and recovery

The scalar fix changes only reported values for inconsistent/over-limit
samples. Ordinary in-range finite and unlimited behavior, interface formats,
sysinfo UAPI layout, mem_unit convention and retained fake-row units remain.
No persisted state, database/schema, API client, protocol, on-disk format,
generated Nix option or charge/reclaim policy changes. It requires no
coordinated fleet-wide update: nodes can use old/new reporting during a
rolling kernel update. Consumers may observe corrected values sooner on
updated nodes; no protocol ordering dependency is introduced.

These are built-in reporting functions, so replacing an ordinary loadable
module cannot fix them. A rebuilt/pinned boot kernel followed by a reboot
is the straightforward delivery path. Use matching in-tree and external
module artifacts, including OpenZFS, through the existing packaging process;
unchanged exported source APIs do not justify mixing kernel build IDs or
module trees. No build or reboot has been performed here.

A livepatch is conceptually feasible because the changes are stateless
function replacements with no new shared object layout or lock ordering.
Feasibility for an actual target is unproven: inspect the exact boot build
ID/config, function traceability and compiler inlining, replace the actual
compiled meminfo/sysinfo/fake-swap containing functions, resolve static symbol
relocations and include both native/compat paths where do_sysinfo was inlined.
Changing a header helper alone does not patch existing caller machine code.
The incident .113 package entry does not enable features.livepatch, whereas
.95 does; do not infer .113 livepatch support from historical .95 artifacts.
No transition forcing or production action is authorized by this proposal.

Rollback to a prior boot kernel/module closure reintroduces the reporting
defect but needs no state conversion; data created under the fixed report
is unchanged. A separately approved livepatch rollback would need the normal
target-specific transition/lifetime proof and would similarly restore old
reporting. A future units change has its own userspace rollback implications
and must not be hidden in this arithmetic patch.

## Remaining decisions and handoff

1. Authorize implementation on the .113 ordinary line and confirm its final
   maintained base; no source/ref/worktree mutation is part of this proposal.
2. Choose the shared private helper's final interface and the future series
   ownership/versioning without rewriting consumed history. Suggested source
   boundary is the four files listed above; no memcg/seq lifetime edits.
3. Confirm accepted architecture/compat capacity domain. The recommendation
   is the 64-bit deployed line plus representable compat values; wider native
   32-bit or huge compat reporting needs a separate conversion design.
4. Schedule the historical fake bytes/KiB follow-up independently. The lead
   accepted deferral; no factor-1024 ABI change belongs in the minimal fix.
5. Choose ordinary reboot delivery or investigate an exact-target livepatch
   only if separately needed and authorized. Runtime regression execution,
   independent final review, packaging, pinning and rollout remain future work.

Stable session: [kernel bug fix proposals](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-20-kernel-bug-fix-proposals/).
