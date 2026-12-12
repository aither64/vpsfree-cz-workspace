# Bug 1 proposal: syslog namespace allocation-error cleanup

Status: proposed design/investigation, 2026-10-20. No source change, build,
fault injection, livepatch or deployment was performed. This establishes an
allocation-error fault, with no attribution to the node24 incident or a host hang.

## Evidence and target scope

Read-only local Git reads used `GIT_NO_LAZY_FETCH=1`. Exact source excerpts,
commands and line references are in [syslog evidence](../evidence/syslog-source.md).

| Source | Exact revision | Result |
| --- | --- | --- |
| Original custom 6.12.95 boot | `a2384967b90f24d2470c9eb15f0e66d938df7e08` | Affected |
| Initial custom 6.12.113 | `11058eb4fe1cba30653e8e643546c13bc8bcd792` | Affected |
| Incident custom 6.12.113 | `1dfea587406b7dd79973831d1677fb2418e5e9aa` | Affected |
| Pristine stable 6.12.95 | `296aabce459470a4c1b68ffd0c0c0920e563aaad` | File absent |
| Pristine stable 6.12.113 | `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` | File absent |
| Catalog unstable custom 6.18.49 | `a770f5086fc500ca258852aea1cb3e209a342d2b` | Architect's exact HTTP comparison finds this allocation-error fault already corrected; do not apply the .113 fix blindly |

All three custom pins have the identical `kernel/syslog_namespace.c` blob
`e55346ef9a374d12966d4c10ae3d81fb0d9949c1`. This predates the .113 upgrade.
The incident OS source is `2abbe3cc1c102a4b39022d3f73ef4a432ad4d616`;
the architect owns the OS pin/configuration applicability matrix.
The architect's [shared comparison](../architecture-evidence.md) records the
newer custom line; its object was unavailable locally and was not fetched.

This is custom vpsAdminOS functionality. Current incident history identifies
`ca88e27931186c722b6762f760c0535c08d3ad46` (`[vpsAdminOS] syslog_ns: v21`)
as its logical owner; the later makedumpfile compatibility patch is separate.
Any future shipping patch must follow the current downstream patch-series
policy and establish the highest maintained version before choosing a new one.
Do not rewrite published or merged history as part of this proposal.

Bounded official HTTP checks on 2026-10-20 resolved Torvalds master to
`f47d223627f80cb7a1eb14c585fe6cb35de5e984` (2026-10-20). Its
[Kconfig](https://github.com/torvalds/linux/blob/f47d223627f80cb7a1eb14c585fe6cb35de5e984/init/Kconfig)
has no `SYSLOG_NS`, and the custom file request returned HTTP 404. Together
with both exact stable bases, this supports downstream ownership; there is no
upstream equivalent fix to cherry-pick from the trees checked. This is a bounded
check, not a claim that every mailing-list proposal or vendor fork was searched.

## Failure and ownership chain

`clone_syslog_ns()` reserves a user namespace count, allocates a zeroed namespace,
allocates its namespace inode number, takes user/parent references and duplicates
the name. It then calls `syslog_ns_setup_log_buf()`.

The setup helper allocates the ringbuffer object, text, descriptors and info
array in that order. It owns all four allocations until success. Its error labels
free every component it acquired and return `-ENOMEM`. `ns->prb` is assigned
only after all four allocations and non-failing `prb_init()` finish. Thus it
remains NULL on each setup failure. Descriptor/info allocation failure also
leaves `ns->log_buf` pointing at text that the helper has already freed.

The caller jumps to `fail_free_log_buf`, drops user/parent refs and calls
`syslog_ns_log_buf_free(ns)`. That function's first expression dereferences
`ns->prb->desc_ring.descs`; NULL is unavoidable on these paths. The dangling
text pointer is a second ownership defect in the interface, but the source does
not demonstrate an executed text double free: the NULL dereference comes first.
No immediate caller visibly retains the syslog mutex, dump-list spinlock or
console semaphore across this unwind. There is no demonstrated lock-orphan or
host-wide hang chain.

Two adjacent lifetime issues matter to a correct unwind. The setup-error path
does not release the already acquired namespace inode number. The duplicated
`ns->name` is unchecked and is never freed by either that path or normal
`free_syslog_ns()`. `create_new_namespaces()` frees its own input name after
`copy_syslog_ns()` returns, so that is a different allocation, not a later owner
of `ns->name`. A NULL duplicated name can reach tagged printing's `strnlen()`.
Include the name problem in the bounded lifecycle correction below.

## Recommended correction

Use the existing newer custom
[6.18.49 lifecycle correction](https://github.com/vpsfreecz/linux/blob/a770f5086fc500ca258852aea1cb3e209a342d2b/kernel/syslog_namespace.c)
as a backport reference: it checks name allocation, frees the name, clears the
freed text pointer and bypasses initialized-buffer teardown after setup error.
That is direct downstream precedent for repairing .113. Its `ns_common`,
namespace-tree and name-registry lifecycle differs, so a blind cherry-pick
would import unrelated interfaces and ownership. Adapt its acquisition-stage
principle to .113's existing kref/inum lifecycle. Do not replace initial static
namespace/buffer semantics. The local-only publication refinement below avoids
leaving a dangling text field in the first place.

Keep stage-specific ownership rather than making initialized teardown guess
whether setup completed:

1. Setup keeps all allocation results local. Initialize `prb_init()` using
   `new_log_buf_len`, and assign `ns->log_buf`, `ns->log_buf_len` and `ns->prb`
   only after initialization succeeds. On any error, free local components
   exactly once and leave the destination fields unchanged. Retain the current
   success-only assignment of global `prb` for `init_syslog_ns` if that case is
   retained; do not convert initial static buffers into owned allocations.
2. A setup error in clone enters a metadata/ref unwind that never calls
   `syslog_ns_log_buf_free()`. Release the acquired parent/user references,
   namespace inode number, namespace allocation and ucount exactly once.
   Preserve the helper's error (`-ENOMEM` or `-EINVAL`). The `ns_alloc_inum()`
   failure label must continue to skip `ns_free_inum()`.
3. Include the bounded name-lifetime companion repair: check `kstrdup()` immediately, returning
   `-ENOMEM` with the same metadata/ref unwind; free the owned duplicate on
   clone failure and normal dynamic-namespace destruction. Keep the static
   `init_syslog_ns.name` out of that path. Do not change the syscall name/API
   semantics. Lead/architect guidance accepted this lifecycle scope. Exact
   callers show no legitimate nameless creation: `copy_syslog_ns()` has one
   caller in nsproxy; its `new=true` flag is set only after the syscall has
   successfully allocated a non-NULL terminated name buffer with positive
   input length. Embedded NULs can yield an empty duplicated string; preserve
   that existing behavior. `new=false` may have
   a NULL input name, but returns the old namespace without duplicating it.

The smallest crash-only change is removing the caller's buffer-free call after
failed setup. It avoids the fault but leaves the inode-number/name leaks and
the misleading partially published fields. It is useful as a minimal emergency
candidate, not the recommended complete acquisition/unwind contract.

A generic NULL guard inside `syslog_ns_log_buf_free()` is weaker: guarding only
the ringbuffer dereference still permits freeing dangling text, and returning
early hides acquisition errors without balancing metadata. Publishing partial
objects and teaching teardown all construction states is possible but adds
states and couples helper failure to caller cleanup without a benefit here.

## Required path accounting after correction

| Exit | Acquired resources and required action |
| --- | --- |
| Ucount refusal | Return `-ENOSPC`; no decrement for a failed acquisition |
| Namespace `kzalloc` failure | Decrement the acquired ucount; return `-ENOMEM` |
| Inode-number allocation failure | Free namespace and decrement ucount; no inode release or parent/user put |
| Name duplication failure (companion fix) | Drop acquired parent/user refs and inode number, free namespace, decrement ucount |
| Invalid buffer length | No buffer allocation; same clone metadata/ref unwind |
| Ringbuffer allocation failure | No buffer release needed; metadata/ref unwind only |
| Text allocation failure | Helper frees ringbuffer; caller metadata/ref unwind only |
| Descriptor allocation failure | Helper frees text and ringbuffer; caller metadata/ref unwind only |
| Info allocation failure | Helper frees descriptors, text and ringbuffer; caller metadata/ref unwind only |
| Successful setup/clone | Transfer all four allocations and metadata to namespace; return one initialized kref |
| `copy_syslog_ns(false,...)` | Retain its old-namespace reference as returned ownership; no new resources |
| `copy_syslog_ns(true,...)` success/failure | Its temporary old reference is always put; successful child's parent reference remains until teardown |
| Normal final kref put | Existing ucount, parent, user, inode, descriptor/info/ringbuffer/text releases exactly once; companion fix also frees dynamic name |
| Initial namespace | Existing get/put exceptions and BUG guard preserve static storage ownership |

## Discriminating verification design

No tests below were run. Static evidence proves the old NULL path; it does not
validate a future patch or livepatch artifact.

Use a disposable VM with this custom kernel and `CONFIG_SYSLOG_NS=y`. Exercise
the actual custom `SYSLOG_ACTION_NEW_NS` followed by clone path, including the
nsproxy unwind. Record each injection site's exact hit rather than equating an
arbitrary failed allocation with the desired one. Systematic per-task `fail-nth`
or narrowly filtered failslab/page injection can help, but `kvzalloc()` can
fall back from slab to vmalloc: a single slab failure may still succeed. Force
the whole selected `kvzalloc` operation to fail through a test-only allocation
seam or verified control of both allocation routes. Generic function injection
requires an eligible `ALLOW_ERROR_INJECTION` target; do not assume these
functions are injectable. See the exact source's fault-injection documentation.

For each of the four setup allocations, force failure with all earlier stages
successful. Expect `-ENOMEM`, no namespace publication, no Oops/KASAN warning,
no double free and zero resource/reference deltas after unwind. Track ucount,
parent kref, user reference, inode allocation/release and each actual buffer
allocation/free. Repeat beyond normal namespace-count thresholds to catch
leaks. The old source must fail the no-Oops oracle at every setup site.

Also exercise ucount refusal, namespace allocation failure, inode allocation
failure, invalid helper length and name duplication failure.
On the old source, the name test can return success with a NULL name; the fixed
source must return `-ENOMEM` without publication or leaked metadata. Exercise
successful named namespaces (including the existing positive-length input with
an initial NUL), nested parents, namespace-fd reference retention,
normal logging/reading and last-reference teardown. Verify all four buffers and
the name are freed only when the final reference disappears, parent/user/ucount
and inode ownership balance, and initial namespace logging remains intact.
Use KASAN/refcount diagnostics and targeted allocation/free observations;
kmemleak alone is insufficient evidence of correct reference balancing.

Acceptance requires coverage of every row above, observable old/fixed
differences at the four setup failures, and unchanged successful logging/name
behavior. A test that merely boots or creates one namespace does not qualify.

## Compatibility, delivery and remaining decisions

The correction changes construction failure semantics and resource ownership;
it changes no persisted format, database, userspace API number, protocol,
namespace structure layout or Nix option. Old/new hosts can coexist and upgrade
independently; no all-node coordinated update is required. Rollback can load
the same disk state, but reintroduces the fault/leaks. No on-disk repair is needed.

`CONFIG_SYSLOG_NS` is a boolean and `kernel/Makefile` builds the implementation
into the kernel, so an ordinary replacement module cannot deliver this fix.
A rebuilt kernel normally needs a reboot. A function-only livepatch is
plausible for clone/setup/destructor,
with unchanged layout and no need to migrate valid existing namespaces.
In the exact inspected tree every dynamically created namespace's name is its
owned `kstrdup` allocation or NULL from unchecked allocation failure; the static
initial name has a destructor guard. Freeing names of pre-existing dynamic
namespaces is therefore compatible with this source. Any different effective
livepatch/control source must independently prove that ownership invariant
before adding the destructor free.
This is feasibility, not approval: exact vmlinux symbols, ftrace eligibility,
compiler/configuration, existing patch stack, relocation access and a consistent
transition of the complete changed function set must first be verified. Existing published livepatch/control history
must remain intact. Livepatch prevents future faults; it cannot recover an
already faulted task or reconstruct previously leaked ownership. Disabling it
would restore the vulnerability; recovery planning should prefer a verified
fixed kernel and controlled reboot when runtime state is uncertain.

Implementation boundary: `kernel/syslog_namespace.c`, plus narrowly necessary
test-only fixtures/tests and logical-owner message/version updates in a new
authorized kernel worktree. No printk locking redesign, namespace ABI change,
initial boot buffer rewrite, incident diagnosis or operational mutation.

Remaining decisions: select supported custom branches; choose deterministic
allocation-failure instrumentation and
resource observations; choose kernel/reboot delivery versus a separately
reviewed exact-build livepatch; establish maintained patch-version lineage.
