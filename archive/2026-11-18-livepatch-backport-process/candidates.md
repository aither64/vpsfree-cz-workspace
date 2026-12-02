# Linux 6.12.113 livepatch selection record

Revision: `LP-6.12.113-114-118-r4`

Status: **reviewable r4 selection record; the exact ordered
CVE-2026-99249 -> non-CVE signal guard -> CVE-2026-99244 source group and the
unchanged CVE-2026-99270 -> CVE-2026-99288 source group are approved, with
source faithfulness, emitted closure and runtime qualification still pending**

Consumer: a possible next livepatch stacked after `6.12.113.1`; advisory work
is outside this proposal.

This revision supersedes r3 and records the lead-owned selection scope as the
prior `APPROVED-35` plus CVE-2026-99249 and the non-CVE signal-guard
prerequisite needed before CVE-2026-99244: `APPROVED-36`. It does not reproduce
or broaden the user's approval wording; the lead-owned receipt is authoritative.
The optional `C-SCTP-COOKIE` trio remains outside the selected scope. Both
ordered source groups are authorized for bounded implementation under their
established transition and qualification gates.

Selection of a named group authorizes ordinary bounded target-backport
adaptation and required staged split of its exact corrective sources and listed
prerequisites, payload/module and required reference-kernel builds,
artifact/closure work,
technical review and qualification under the existing vpsAdminOS process
without another product approval for each implementation edit. It does not
authorize adding or replacing corrective sources or semantic prerequisites,
inventing a new replacement security fix, a native-kernel version upgrade,
integration, deployment, rollout, advisory publication or email. Security-fix
logic must remain faithful to the selected upstream/stable sources. Any
necessary backport or kpatch adaptation must expose its exact differences; an
unproven narrowing or replacement design is outside approval. Exposure and
preliminary suitability remain separate technical judgments; selection does
not prove livepatch safety.

## Frozen inputs

| Input | Frozen identity and check |
| --- | --- |
| Accepted r1 baseline | [`candidates-r1.md`](candidates-r1.md), byte-identical to the accepted r1 `candidates.md`, SHA-256 `a30d8fdc4583495a9e0eb9c8ceaf666cb9c7d40dc02a8528fc774b6f2272e32a`. The historical r2 overlay changed only the CVE-2026-99288 selection/suitability response and resulting counts/scope. |
| Accepted r2 baseline | [`candidates-r2.md`](candidates-r2.md), byte-identical to the accepted r2 `candidates.md`, SHA-256 `28d9e1bd25266182ad2a821acff21970542c9c7967bc60451ab7988c79cb82ba`. The r3 overlay adds only the approved CVE-2026-99270 selection scope, resulting disposition count change and resolved phase wording; preliminary suitability is unchanged. |
| Accepted r3 baseline | [`candidates-r3.md`](candidates-r3.md), byte-identical to the accepted r3 `candidates.md`, SHA-256 `1620a828bd72ce5fff649ee8ab81456321339c094a067d11da8c9b3558d58067`. The r4 overlay adds only the approved CVE-2026-99249/non-CVE signal-guard source scope, the resulting disposition change, and D10's focused CVE-2026-99244 suitability correction. |
| Packaged target | vpsAdminOS `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`; downstream Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`, packaged as 6.12.113. The downstream commit descends from stable `v6.12.113`. |
| Exact target config | `/nix/store/3k9xh7n4s8xm7pzjnp0bzyp4ab9gx28z-linux-config-6.12.113`, SHA-256 `8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`; exact target `System.map` SHA-256 `c969921fb5ff6cb2d8779256c7f2bf614bdae5bdc78154f02d128cecba46d82e`. |
| Stable interval | `v6.12.113` `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` excluded; `v6.12.114` `85d82e0d7c2dfd3e75d34f35b7ebbf41f45c9c4e`, `.115` `03bae623ec326c2738198739625832aab0eb120a`, `.116` `5c40a1750f44dd6c7292d8c8d0b4ffff1734576e`, `.117` `d3417611a3b40b7f04a29e558cebac2bf69889d7`, and [`.118` `b869a5313cbfe7102873d3de318ddb68675146d0`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=b869a5313cbfe7102873d3de318ddb68675146d0) included. All adjacent ancestry checks passed. Every full stable fix SHA below is linked individually in the detailed review fragments. |
| Primary CVE snapshot | [`CVEProject/cvelistV5@a7f798cc8a46e7a097b9e059df6e4d7e9719deb5`](https://github.com/CVEProject/cvelistV5/tree/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves), retrieved `2026-11-18T16:08:56+01:00`; frozen Linux-CNA record paths under `cves/2024`, `cves/2025`, `cves/2026`. Detailed fragments link each reviewed primary record at this immutable revision. |
| Mechanical evidence | `evidence/candidates.json`, SHA-256 `c1c9a30090c953b2581c4d4bc2aefbe4699f7627670eb5bfcc5f7e35adcec47d`; frozen analyzer SHA-256 `1d17a85a9b785518585a096aef382b1beaa2ea33e702f281da2f5fe74ae85134`. These files were not changed after group dispatch. |
| Selection policy | `security-advisories/docs/cve-selection.md@5edb29b36cde83750663d6810120209932f192be`, applied only for issue relevance/exposure. Advisory prior-report and draft checks were not imported. |
| Existing livepatch | Target page `docs/os/livepatches/6.12.113.md` at the pinned vpsAdminOS revision. `6.12.113.1` is a downstream-only NFS lifetime repair with no CVE and emitted functions `nfs_free_server@0`, `nfs_init_server.isra.0@1`, `shutdown_store@1`. No reviewed candidate source function overlaps those functions; whole-stack qualification is still required. |

The exact config has `USER_NS`, `IO_URING`, `KEYS`, `BPF_SYSCALL`,
`CGROUP_BPF`, `NET_SCHED`, NFS/NFSD, CIFS, Ceph, SCTP, IPVS, bridge,
netfilter and tracing enabled or explicitly loaded. It has `WATCH_QUEUE`,
`BLK_CGROUP`, PSI and AppArmor disabled. Automatic module loading is denied;
trusted keys, AF_RXRPC, ublk and host KVM are not in the explicit boot list.
The source default also sets `kernel.unprivileged_bpf_disabled=0` and boots
with `cgroup.memory=nokmem`.

These are source/package defaults, not fleet facts. In particular, a
user-namespace-capable filesystem is not automatically tenant reachable.
Mounts still require `CAP_SYS_ADMIN` in the owning user namespace and passing
the effective seccomp/capability/LSM profile. The bounded review did not prove
that every VPS profile has those rights. Likewise, a preloaded module does not
prove a host service, mount, listener, sysctl value, hardware device or
historical use.

## Enumeration and completeness

The stable interval contains exactly 3,321 commits:

| First containing release | Stable commits | Current joined Linux-CNA records |
| --- | ---: | ---: |
| 6.12.114 | 856 | 549 |
| 6.12.115 | 246 | 103 |
| 6.12.116 | 4 | 3 |
| 6.12.117 | 1,535 | 63 |
| 6.12.118 | 680 | 12 |
| **Total** | **3,321** | **730** |

The join used exact current stable corrective-commit references and current
Linux-CNA affected-range fix boundaries, never CVE number or publication date.
It yielded 730 published records, 730 distinct in-range stable fixes and one
fix per current joined record. The current snapshot scan covered 13,973 Linux
CNA records from 2024-2026: 13,766 published and 207 rejected. No rejected
record joined an in-range fix in the current snapshot.

This is not an all-years/all-assigners or full-history census. Removed historic
references, older/non-Linux-CNA IDs and security fixes with no assignment can
be absent. The bounded compensation was: scan all 3,321 commit messages for
CVE/security references, preserve current correction chains encountered during
source review, and inspect named unmatched references. It was not expanded
into exploit research or mining every CVE revision.

Individual source review covers the original 118-row queue (core 27, BPF 39,
storage 22, network 30) plus the two network prerequisites promoted from the
screened remainder, CVE-2026-72398 and CVE-2026-64006: **120 unique records**.
The other **610** records remain mechanically count-closed and rule-screened,
not individually semantically audited. Of those, 21 architecture-mismatch,
107 unconfigured-hardware, 16 non-default virtualization, two AppArmor and one
PSI row have positive default-profile exclusion evidence; the remaining rows
are deferred by the bounded screen rather than called unaffected. Exact IDs
and the set-difference method are retained in the compact
[screened-row appendix](candidates-screened.md).

The accepted r1 dispositions across all 730 records were: **34 include, 28
conditional, 466 defer, 16 native update and 186 exclude**. Its preliminary
suitability counts were: **73 candidate, 24 conditional, 9 native update, 8
unsafe/unsupported and 616 unassessed**.

The historical r2 overlay moved only CVE-2026-99288 from `native update` to
`include` selection and from `native_update` to `conditional` suitability
under the focused transition-safety result. R3 moved its approved semantic
prerequisite CVE-2026-99270 from `conditional` to `include` selection. R4 now
moves CVE-2026-99249 from `exclude` to `include` selection because D10 proved
it is a semantic prerequisite for the selected CVE-2026-99244 correction, and
moves CVE-2026-99244 from `candidate` to `conditional` suitability. The r4
counts are: **37 include, 27 conditional, 466 defer, 15 native update and 185
exclude**; suitability is **72 candidate, 26 conditional, 8 native update, 8
unsafe/unsupported and 616 unassessed**. Both dimensions total 730. The 610
screen-only rows remain suitability-unassessed; source/config exclusion is not
a livepatch-feasibility conclusion.

The exact `APPROVED-36` CVE scope and original corrective objects are:

| CVE | Stable corrective commit | First stable release |
| --- | --- | --- |
| CVE-2026-43009 | `7c72e5f3741d1c5cc53439137162f0e09254e6e9` | 6.12.114 |
| CVE-2026-52956 | `ebc7eddf6225b87e3aae720875f9dd40cb6b1cef` | 6.12.114 |
| CVE-2026-72383 | `d49eff15261dd62e4fa3a316c26cb1f537a60464` | 6.12.114 |
| CVE-2026-72493 | `cbe10ea090ea9d6fa5ff50c9b44f2a86fe56f0b7` | 6.12.114 |
| CVE-2026-90111 | `42ef371466d5648f5c9e8bc219f0af0a2c2bbf8c` | 6.12.114 |
| CVE-2026-98019 | `627089c278df58749f25686c6a3caf7e181b5951` | 6.12.114 |
| CVE-2026-98084 | `cdc93c6370f792d0649df2a145ac0cdcd430e411` | 6.12.114 |
| CVE-2026-98085 | `12c064bcfa56e3631be9f5336ee113b7f849959a` | 6.12.114 |
| CVE-2026-98853 | `cadffc83ee1a560d5cd18e6d607c1d76f6fd4bd4` | 6.12.117 |
| CVE-2026-98978 | `6c8013ea84fcc51cf26aa870b61b5388c7196ed5` | 6.12.117 |
| CVE-2026-98985 | `3c2441e21c3df867e4131e0ff784ecdb3a7a55f8` | 6.12.114 |
| CVE-2026-98989 | `b82f3c1131456537a514595c3991b62652507c9d` | 6.12.117 |
| CVE-2026-98996 | `97c9ca40b67eafbe61a253e28cd51dddb7c6bec4` | 6.12.117 |
| CVE-2026-99117 | `e69d4927dacd6ddaff09777a89efc0d3143d3b0d` | 6.12.115 |
| CVE-2026-99121 | `0800c92ca5d1983df6843a5435299978901d1d02` | 6.12.115 |
| CVE-2026-99130 | `8a241d7ca23be2695a1fbe587ee12eae061c31af` | 6.12.115 |
| CVE-2026-99167 | `969ad6f2b266f383b44194d50d15631969b26222` | 6.12.115 |
| CVE-2026-99218 | `0fce73efee40c65ce26641c5d93942462f9e8307` | 6.12.115 |
| CVE-2026-99220 | `2a40bdd4409567de4c2a141ac66439dc238af752` | 6.12.115 |
| CVE-2026-99225 | `984a178d54515779a1bee100b92a6cee8777c830` | 6.12.115 |
| CVE-2026-99228 | `62996803c1b5f18176de255db4c843021f2d19c8` | 6.12.115 |
| CVE-2026-99229 | `a6cfc85c6bf9498aaf1978b503f9663635a1aa22` | 6.12.115 |
| CVE-2026-99231 | `bf01da1a9cca4a54e5c30b8344e52c26afb87be7` | 6.12.115 |
| CVE-2026-99244 | `30b274508c743f243c82904954c4e416d7143d4c` | 6.12.115 |
| [CVE-2026-99249](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/99xxx/CVE-2026-99249.json) | `4b47107f1a80c809c80093e872bcaccdbae13db4` | 6.12.115 |
| CVE-2026-99254 | `61c761fc21e00e45c33c2bb596be442d92fb8792` | 6.12.115 |
| CVE-2026-99270 | `f7fba81b00699360f96ed7d9a47b8c801e74c6f9` | 6.12.117 |
| CVE-2026-99283 | `4d39a039d0b7737f8475c2431f18572b3b186a3b` | 6.12.117 |
| CVE-2026-99284 | `fe8477e23dd2ee6bce231d65f2586a333b211dc0` | 6.12.117 |
| CVE-2026-99288 | `d69100340b4cae08d40f898f1b601032403f6be6` | 6.12.117 |
| CVE-2026-99296 | `c6696ac94c8c3ad79a9fa57fc334af2dc1a1f72e` | 6.12.117 |
| CVE-2026-99298 | `0a978359afe76aadfbc57acee88c08999543a7ae` | 6.12.117 |
| CVE-2026-99304 | `bf8f13872959af1d87e36b7d27096a09fdcf6e47` | 6.12.117 |
| CVE-2026-99306 | `7931e6798f419bda9ac8cf0c095323eff90a7f52` | 6.12.117 |
| CVE-2026-99307 | `380bc69a0dbc50549cb196da40409aed69c84cfc` | 6.12.117 |
| CVE-2026-99310 | `202b7a6c462daa55a9f4b01f0a25eca2b8d5f2e3` | 6.12.117 |

The four approved non-CVE original source prerequisites are:

| Group/order | Stable source commit | First stable release |
| --- | --- | --- |
| BPF prerequisite 1 | `45dd007c6a06b193ede8592f2fed3b24f0490e7b` | 6.12.114 |
| BPF prerequisite 2 | `ac18f999a73a0c4307ab03701119d2265b0f6bd5` | 6.12.114 |
| BPF prerequisite 3 | `dbc88b9d63ad3d99b3c2888a41af062ef86719da` | 6.12.114 |
| signal-guard prerequisite | `4a52a339587ed193e1d956c9d609283ae3f7a377` | 6.12.115 |

The exact signal/reaper source order is CVE-2026-99249 stable
`4b47107f1a80c809c80093e872bcaccdbae13db4` -> non-CVE stable
`4a52a339587ed193e1d956c9d609283ae3f7a377` -> CVE-2026-99244 stable
`30b274508c743f243c82904954c4e416d7143d4c`; all first shipped in 6.12.115.
Their upstream source authorities are, respectively,
`81933038f5e273d17ed22792f906889393b204c5`,
`22b7f491be8f93ff72de0a3fe02b8ee9e64d3f21` and
`5c0985dd3c32fc2bbd0e8beaf13cf52cd97376a2`.
The exact request-socket order remains CVE-2026-99270 stable
`f7fba81b00699360f96ed7d9a47b8c801e74c6f9` before CVE-2026-99288 stable
`d69100340b4cae08d40f898f1b601032403f6be6`. CVE-2026-99249 was already one of
the 120 individually reviewed records, so r4 adds no census row and does not
re-audit the other 119 source records. D10's focused relationship finding also
corrects the selected 99244 suitability label as recorded above. `APPROVED-36`
comprises **36 unique CVEs and 40 original source objects**: 36 exact CVE fixes
plus the four exact non-CVE prerequisites above. It does not freeze physical
split, payload, fix-descriptor or oracle counts while canonical-versus-adapted
implementation evidence remains pending.

CVE-2026-74752 remains an r4 `include` disposition but is not selected because
it cannot be isolated from the unselected `C-SCTP-COOKIE` group. That complete
optional group remains outside `APPROVED-36`: CVE-2026-53224,
CVE-2026-72398 and CVE-2026-74752. The other 25 selection-conditional records
also remain outside scope. Exposure and preliminary-suitability conditions
remain binding for the selected storage, BPF and network rows; they are
distinct from the selection action. Thus 36 selected CVEs versus 37 `include`
dispositions is intentional: the additional include-disposition row is the
unselected CVE-2026-74752 member of the excluded optional SCTP group.

Detailed review evidence is preserved in [C-core](candidates-core.md)
(`700449511e4c0d5438a3a0cbf7696a9685aae05109f4810a1b89d77f1a99302f`),
[C-BPF](candidates-bpf.md)
(`4fde8d8b97185d7174aa0b88863c665b41ce2d9313005fd7feed700a98716462`),
[C-storage](candidates-storage.md)
(`2d6105301a7b7eaa1bd66407fd2b5ff08cad3b6a16e668ec36ed3817f2cef7f7`)
and [C-network](candidates-network.md)
(`df847f5c6580740c95e7dfba257b0ab6e87ca36ef85f42896f7f2efe89204941`).
These are immutable historical r1 analyses. The focused
[CVE-2026-99288 feasibility addendum](cve-2026-99288-feasibility.md)
(`10acc73acde680556fe8d35ee7e6b99d4fdb498a89533e2a6f80ccdf42615fca`)
supersedes only the r1 CVE-2026-99288 suitability response and its relationship
to CVE-2026-99270; it does not rewrite `candidates-network.md` or any other
source row. The focused
[D10 CVE-2026-99244 prerequisite finding](design.md#d10-cve-2026-99244-prerequisite-compatibility-finding)
supersedes only the r1 closure-only relationship for CVE-2026-99249, its
selection disposition, and CVE-2026-99244's preliminary suitability judgment.
It does not rewrite `candidates-core.md`. This master keeps the exact selected
groups and material skips self-contained while the fragments retain every
historical per-row analysis.

## Exact selected groups and settled reviews

`include` is the selection judgment. `candidate`, `conditional`,
`native_update`, `unsafe_or_unsupported` and `unassessed` are separate
preliminary livepatch-suitability judgments. Even a `candidate` still needs a
configured build, exact emitted closure, sympos/relocations, complete `.1`
stack lineage, ordinary-operation oracles, active-frame convergence and
forward/reverse qualification.

### Retained core and namespace groups

| Group | Exact CVE / stable fixes / first release | Why select; exposure scope | Suitability, confidence and missing evidence |
| --- | --- | --- | --- |
| `C-MOUNT-NS` | CVE-2026-98985 `3c2441e21c3df867e4131e0ff784ecdb3a7a55f8` (6.12.114); CVE-2026-98989 `b82f3c1131456537a514595c3991b62652507c9d` (6.12.117); CVE-2026-98978 `6c8013ea84fcc51cf26aa870b61b5388c7196ed5` (6.12.117) | Prevent pivot-root parent UAF, recursive-bind namespace cycles/resource leak and expiry of locked mounts. Target user/mount namespaces and the relevant mount semantics are present. Exposure `affected` for a profile retaining namespace mount authority; host UAF/isolation/availability are supported, full escape is not. | `include / candidate`, high source and medium-high preliminary suitability. Patches apply with offsets, so later source normalization and exact `path_pivot_root`, `do_loopback`, expiry/helper closure are required. |
| `C-MOUNT-PROP` | CVE-2026-98996 `97c9ca40b67eafbe61a253e28cd51dddb7c6bec4` (6.12.117) | Prevent a propagated tenant tree from making a host synchronous unmount silently detach a busy mount. Exposure `affected` where mount propagation is delegated. | `include / conditional`, high source/medium-low suitability. The 93-addition/32-deletion propagation rewrite applies exactly but is semantically broad. Reject for livepatching unless emitted helpers plus shared/slave mount operation and reversal can be bounded; native update is the fallback. |
| `C-IO-CANCEL` | CVE-2026-99130 `8a241d7ca23be2695a1fbe587ee12eae061c31af` then CVE-2026-99254 `61c761fc21e00e45c33c2bb596be442d92fb8792` (both 6.12.115) | Unprivileged disabled/deferred rings and task-work feedback can make exit/exec spin unkillably. `IO_URING=y`; exposure `affected`. | `include`; `candidate` for 99130 and `conditional` for 99254. Emit one ordered semantic union for shared `io_uring_cancel_generic()` plus the latter exit callbacks; ordinary cancel/exec/exit and reversal or native update. |
| `C-IO-WAITID-UAF` | CVE-2026-99231 `bf01da1a9cca4a54e5c30b8344e52c26afb87be7` (6.12.115) | Unprivileged waitid wake/cancel can complete and reuse a request before the handler owns it. Exposure `affected`; host UAF supported. | `include / conditional`. The canonical stable patch conflicts with the exact target despite equivalent earlier remove-wq logic. Explicit approval of this group authorizes bounded D1 adaptation of the named fix under technical review and complete source-context provenance. Adding or changing a corrective source still requires renewed selection approval. |
| `C-COREDUMP-RCU` | CVE-2026-99218 `0fce73efee40c65ce26641c5d93942462f9e8307` (6.12.115) | Unprivileged multithreaded coredump can wake a freed task. `COREDUMP=y`; exposure `affected`, host UAF/Oops supported. | `include / candidate`, high/high preliminary confidence; exact three-line source application, later emitted closure and ordinary coredump/reversal checks. |
| `C-ASYM-KEY-IDS` | CVE-2026-99220 `2a40bdd4409567de4c2a141ac66439dc238af752` (6.12.115) | Unprivileged PKCS#8 restriction/add-key path dereferences a missing key ID. Built-in keys/asymmetric support; exposure `affected`, host crash supported. | `include / candidate`, high/high preliminary confidence; exact one-function source application and ordinary keyring operation/reversal. |
| `C-REQUEST-KEY-LIFETIME` | CVE-2026-99225 `984a178d54515779a1bee100b92a6cee8777c830` (6.12.115) | Request-key authorization payload can be revoked while a helper descendant searches it. Lifetime primitive is serious; exposure `conditional` on a tenant-controlled host helper request. | `include / candidate`, medium-high. Confirm the request-key service boundary and emitted one-function closure; otherwise native update. |
| `C-IO-WQ-EXIT` | CVE-2026-99228 `62996803c1b5f18176de255db4c843021f2d19c8` (6.12.115) | Unprivileged FIFO-open work can lose its exit signal and hang process exit. `IO_URING=y`; exposure `affected`. | `include / candidate`, high/medium-high. Later structural CVE-2026-99255 touches the same worker but is not a prerequisite; prove the narrow final function is self-contained. |
| `C-IO-CQ-WAIT` | CVE-2026-99229 `a6cfc85c6bf9498aaf1978b503f9663635a1aa22` (6.12.115) | A user-controlled mixed-CQ overflow can make `io_uring_enter()` spin unkillably. Exposure `affected`. | `include / candidate`, high/medium-high; exact source application, ordinary overflow/wait/timeout and reversal. |
| `C-PIDNS-KLP` | [CVE-2026-99249](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/99xxx/CVE-2026-99249.json) [`4b47107f1a80c809c80093e872bcaccdbae13db4`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=4b47107f1a80c809c80093e872bcaccdbae13db4) -> non-CVE signal guard [`4a52a339587ed193e1d956c9d609283ae3f7a377`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=4a52a339587ed193e1d956c9d609283ae3f7a377) -> CVE-2026-99244 [`30b274508c743f243c82904954c4e416d7143d4c`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=30b274508c743f243c82904954c4e416d7143d4c) (all 6.12.115) | 99249 makes `do_wait()` and the final reaper wait freezable; 4a52 supplies the no-notify flag semantics; 99244 prevents livepatch transition signals from repeatedly interrupting the reaper. Independent 99249 exposure remains conditional on suspend/tracer use, but its final-wait behavior is a semantic prerequisite for selected 99244 even without suspend. | 99249 is `include / candidate`; 99244 is `include / conditional`. Canonical 30b alone does not build or provide the complete behavior on the exact target. The proposed bounded two-function localization must prove exact upstream/stable semantic faithfulness, review every exact adaptation difference and emitted caller, and pass closure/qualification. Do not invent or silently narrow a replacement fix; hold 99244 or use an approved native update if the proof fails. |

The complete immutable 27-row retained analysis, including target patch
position results, functions, conditional rows and exclusions, is in
`candidates-core.md`. Its historical count closure is 13 include, 3
conditional, 3 native update and 8 exclude; suitability is 17 candidate, 6
conditional, 2 unsafe/unsupported and 2 unassessed. The r4 overlay moves 99249
from exclude to include and 99244 from candidate to conditional suitability,
so the effective core counts are 14 include, 3 conditional, 3 native update and
7 exclude; suitability is 16 candidate, 7 conditional, 2 unsafe/unsupported
and 2 unassessed.

### Storage/service groups

All six storage selections are source-reachable only for a container profile
that retains `CAP_SYS_ADMIN` in the owning user namespace, can issue the
mount/control syscalls under its effective seccomp profile, and is not denied
by an LSM. vpsAdminOS defaults AppArmor off; an optional generated profile has
NFS rules but no Ceph rule. The effective deployed profile was not established.
That makes exposure conditional even where technical suitability is
`candidate`.

| Group | Exact CVE / stable fix / first release | Primitive and preliminary response |
| --- | --- | --- |
| `C-CEPH-AUTH` | CVE-2026-52956 `ebc7eddf6225b87e3aae720875f9dd40cb6b1cef` (6.12.114) | Peer-controlled short CephX reply causes OOB access in `__ceph_x_decrypt()`. `include / candidate`; conditional on a permitted userns CephFS mount to the peer. |
| `C-CEPH-MONACK` | CVE-2026-99296 `c6696ac94c8c3ad79a9fa57fc334af2dc1a1f72e` (6.12.117) | Short monitor ack reads beyond received data in `handle_command_ack()`. `include / candidate`; conditional profile scope. |
| `C-CEPH-SNAP` | CVE-2026-99304 `bf8f13872959af1d87e36b7d27096a09fdcf6e47` (6.12.117) | Peer-controlled snap-trace count overflow permits OOB access. `include / candidate`; conditional profile scope. |
| `C-CEPH-MDSMAP` | CVE-2026-99306 `7931e6798f419bda9ac8cf0c095323eff90a7f52` (6.12.117) | Oversized MDS-rank map drives a stack OOB access. `include / candidate`; conditional profile scope. |
| `C-CEPH-LEASE` | CVE-2026-99307 `380bc69a0dbc50549cb196da40409aed69c84cfc` (6.12.117) | Short dentry-lease record is read past the message. `include / candidate`; conditional profile scope and emitted static-helper/caller closure. |
| `C-NFSD-OPENOWNER` | CVE-2026-99310 `202b7a6c462daa55a9f4b01f0a25eca2b8d5f2e3` (6.12.117) | Concurrent EXCHANGE_ID/openowner removal can UAF. `include / candidate`; conditional on permitted NFSD userns/control use or a real host service, with exact inlining closure. |

The 22-row storage fragment is `candidates-storage.md`: 6 include, 11
conditional, 2 native update, 3 exclude; suitability 16 candidate, 2
conditional, 2 native update, 2 unassessed. CIFS rows remain conditional on a
real host mount, dialect/options, peer trust and tenant-visible workload;
preload alone is not exposure.

### Network groups

| Group | Exact CVE / stable fix / first release | Primitive, exposure and preliminary response |
| --- | --- | --- |
| `C-SCTP-TIMER` | CVE-2026-72383 `d49eff15261dd62e4fa3a316c26cb1f537a60464` (6.12.114) | Per-net SCTP address-work teardown UAF; `include / candidate`, exposure affected for a namespace profile able to create/use SCTP. |
| `C-NET-BACKLOG` | CVE-2026-72493 `cbe10ea090ea9d6fa5ff50c9b44f2a86fe56f0b7` (6.12.114) | Veth/netns device unregister can queue after backlog flush and use freed routing state; `include / candidate`, exposure affected. Hot core closure must be exact. |
| `C-SCTP-COOKIE` | CVE-2026-53224 `29ab56e7660b6f849c10c46e87e085649df751eb` **then strict prerequisite/follow-up** CVE-2026-72398 `683a012b984fef4bc155e278742fbe01561e102a` (both 6.12.114), grouped for closure/operation with CVE-2026-74752 `7f17984cfa697613800eb693e183b06884129bd3` (6.12.114) | 53224 alone leaves unauthenticated reconstructed INIT unchecked; 72398 adds type/bounds verification in both COOKIE_ECHO paths. 74752 separately fixes peer-controlled AUTH-array OOB reads and a 32-byte OOB write on the same trust boundary. **Conditional group only**: do not approve 74752 in isolation while 53224/72398 is unresolved. Requires a no-HMAC/listening SCTP service and complete multi-function/new-helper module closure; otherwise native update. |
| `C-IP6MR-DST` | CVE-2026-90111 `42ef371466d5648f5c9e8bc219f0af0a2c2bbf8c` (6.12.114) | IPv6 multicast unresolved-report path can clone a freed NOREF dst. `include / candidate`, but exposure is conditional on tenant multicast-routing control; paired function closure. |
| `C-GSO-DEPTH` | CVE-2026-98853 `cadffc83ee1a560d5cd18e6d607c1d76f6fd4bd4` (6.12.117) | Deep IP-in-IP GSO recursion can exhaust the host stack. `include / conditional`; exposure affected for tunnel/GSO-capable tenant profiles, but the shared control-block and three hot handlers must form one exact closure. |
| `C-BRIDGE-MCAST` | CVE-2026-99117 `e69d4927dacd6ddaff09777a89efc0d3143d3b0d` (6.12.115) | Bridge multicast teardown can retain an MDB pointer to a freed port. `include / candidate`, exposure affected where tenants manage bridges/ports; both functions required. |
| `C-FIB-REBALANCE` | CVE-2026-99121 `0800c92ca5d1983df6843a5435299978901d1d02` (6.12.115) | Concurrent multipath/sysctl passes can divide by zero. `include / candidate`; exposure conditional until tenant `ignore_routes_with_linkdown` sysctl delegation is confirmed. |
| `C-TC-ACTION` | CVE-2026-99167 `969ad6f2b266f383b44194d50d15631969b26222` (6.12.115) | Concurrent TC action unbind/delete can UAF. `include / candidate`, exposure affected for netns `CAP_NET_ADMIN`; qualify action lifecycle and reversal. |
| `C-CONNTRACK-RST` | CVE-2026-99283 `4d39a039d0b7737f8475c2431f18572b3b186a3b` (6.12.117) | RST/challenge-ACK handling can expire live conntrack state. `include / candidate`; exposure affected for tracked flows, supported impact state desynchronization/availability rather than memory corruption. |
| `C-SKB-SHARED-FRAG` | CVE-2026-99284 `fe8477e23dd2ee6bce231d65f2586a333b211dc0` (6.12.117) | NFQUEUE/ESP composition can miss the shared-frag marker and overwrite a root-owned read-only file page. `include / candidate`, high-priority integrity primitive; conditional on the composable tenant profile and exact hot-core closure. |
| `C-TCP-REQSK-LIFETIME` | **Approved semantic prerequisite:** [CVE-2026-99270](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/99xxx/CVE-2026-99270.json), stable fix [`f7fba81b00699360f96ed7d9a47b8c801e74c6f9`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=f7fba81b00699360f96ed7d9a47b8c801e74c6f9) (6.12.117), **then requested fix:** [CVE-2026-99288](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/99xxx/CVE-2026-99288.json), stable fix [`d69100340b4cae08d40f898f1b601032403f6be6`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=d69100340b4cae08d40f898f1b601032403f6be6) (upstream `4e2b3ef19e0e04adca38442f07dd6bc93c712bf1`, first stable release 6.12.117); the pair spans request migration/timer teardown and five TCP files/seven lookup, SYN-cookie, Fast Open, migration and request-lifetime functions in 99288 | Lockless established lookup can return a reused but unhashed request socket and panic in RX softirq; ordinary remote TCP listeners establish source reachability. CVE-2026-99270 is `include / candidate`; requested CVE-2026-99288 is `include / conditional`. The target passes `true` when dropping a cloned request after migration failure; 99270 first changes that path to stop the timer, which is required before 99288's refcount cleanup. This supersedes r1's closure-only description. The r1 `native_update` response for 99288 was based on breadth, not a focused proof that livepatching is unsafe; function count and clean source application prove neither safety nor unsafety. The source transition contract is settled: converge the five lifetime functions before the two lookup guards, and reverse the lookup tier before the lifetime tier. Source approval is resolved; emitted closure, producer support and runtime qualification remain pending. |
| `C-ROUTE-CWND` | CVE-2026-99298 `0a978359afe76aadfbc57acee88c08999543a7ae` (6.12.117) | Netns administrator can install a locked zero congestion-window clamp and later trigger divide by zero. `include / candidate`, exposure affected where route metrics are delegated. |

The immutable 30-row r1 network fragment is `candidates-network.md`: 11
include, 8 conditional, 1 defer, 3 native update, 7 exclude; suitability 14
candidate, 9 conditional, 2 native update, 3 unsafe/unsupported, 2 unassessed.
The r2 overlay changed only its CVE-2026-99288 row. R3 additionally moves
CVE-2026-99270 from conditional to include selection, yielding 13 include,
7 conditional, 1 defer, 2 native update and 7 exclude; suitability remains
14 candidate, 10 conditional, 1 native update, 3 unsafe/unsupported and
2 unassessed. The two promoted prerequisite rows remain part of the same
730-record set and are not double-counted in the original 30.

### BPF groups

The source default sets `kernel.unprivileged_bpf_disabled=0`, but the bounded
review did not prove the exact effective seccomp/runtime loader identity. The
four proposed verifier rows therefore have `conditional` exposure even where
the technical suitability is `candidate`.

| Group | Exact CVE / stable fix / first release | Primitive, prerequisite and preliminary response |
| --- | --- | --- |
| `C-BPF-BACKTRACK` | Prerequisites `45dd007c6a06b193ede8592f2fed3b24f0490e7b` -> `ac18f999a73a0c4307ab03701119d2265b0f6bd5` -> `dbc88b9d63ad3d99b3c2888a41af062ef86719da` -> CVE-2026-43009 `7c72e5f3741d1c5cc53439137162f0e09254e6e9`; then CVE-2026-98084 `cdc93c6370f792d0649df2a145ac0cdcd430e411` -> CVE-2026-98085 `12c064bcfa56e3631be9f5336ee113b7f849959a` (all 6.12.114) | Atomic-fetch, callback-frame and legacy packet-load precision backtracking can unsafely prune verifier state. `include`; 43009 `conditional`, 98084/98085 `candidate`. Approval must name the complete ordered prerequisite/fix group and produce one final `backtrack_insn` semantic union. Ordinary verifier load/run invariants only; no vulnerable reproduction. |
| `C-BPF-NULL-PRECISION` | CVE-2026-98019 `627089c278df58749f25686c6a3caf7e181b5951` (6.12.114) | Nullable helper arguments/local-storage flags can prune a path carrying a different scalar. `include / candidate`; source-independent, but final verifier-wide emitted overlap remains later evidence. |

The [39-row BPF fragment](candidates-bpf.md) is count-closed: 4 include, 5
conditional, 2 defer, 7 native update and 21 exclude; suitability 26 candidate,
6 conditional, 4 native update and 3 unsafe/unsupported. Its four non-clean
canonical patches are all outside the proposed inclusion group and retain
their named order/adaptation requirements.

### CVE-2026-99249 -> signal guard -> CVE-2026-99244 approved r4 overlay

R3 excluded CVE-2026-99249 because the default server profile did not establish
its independent suspend/tracer exposure, and treated its shared function with
CVE-2026-99244 as closure-only. D10's exact-target source result supersedes that
relationship: 99249's freezable final reaper wait is required for the selected
99244 correction even when the host never suspends, and non-CVE 4a52 supplies
the signal-guard semantics that canonical 30b expects. This changes 99249 to
`include` selection without asserting fleet suspend exposure.

D10 also corrects CVE-2026-99244 suitability from `candidate` to `conditional`.
The canonical 30b patch alone stops on missing signal-guard declarations, while
directly applying 4a52 would alter the inlined predicate across a broad caller
set. The approved source objects permit a bounded backport/kpatch adaptation
only if its visible diff remains faithful to the existing upstream/stable fix
logic and proves the necessary target closure. Source approval is not a claim
that the proposed two-function localization is already safe, buildable or
qualified. An unproven narrowing, newly designed replacement fix or silent
caller expansion remains outside scope.

The `.2` source plan now includes 4b -> 4a52 -> 30b with separate CVE identities
for 99249 and 99244. Physical payload sharing, descriptor ownership and oracle
counts remain implementation evidence. The `.3` lifetime tier for 99270 and
`.4` lookup tier for 99288, including their forward/reverse ordering, are
unchanged.

### CVE-2026-99270 -> CVE-2026-99288 approved reassessment overlay

R1 selected the native-kernel response with high confidence because the fix
changes seven hot TCP/request-socket functions. That was a conservative batch
decision based on breadth, not a focused transition-safety assessment. The
subsequent request to fix this CVE changed the r2 selection disposition to
`include`; r3 adds its approved semantic prerequisite CVE-2026-99270 as
`include`. CVE-2026-99288 suitability remains `conditional` under the accepted
focused source/D0 result, while CVE-2026-99270 suitability remains `candidate`.
The source transition contract and source approval are settled; emitted
closure, producer support and runtime qualification remain pending.

The reassessment does not change the frozen CVE record, fix SHA, first release
or 730-row census. The underlying reviewed source evidence remains frozen; r3
additionally changes only CVE-2026-99270 selection as recorded above. The
focused source checkpoint has resolved one r1 uncertainty: CVE-2026-99270 is a **semantic
prerequisite**, not merely emitted-closure overlap. On the target, the
cloned-request migration failure path passes `true` to queue drop; 99270 must
first stop the timer with `false` before 99288 applies its request-socket
refcount cleanup. This is now the exact approved source order.

The focused addendum identified the exact source-level lifetime and lookup
tiers, mixed-old/new hazards, ordinary-operation oracle and native-update
fallback. It must not be read as an artifact-safety claim: emitted closure,
symbol positions, imports/relocations and the supported producer's ability to
express the required transition order remain later build evidence. The
addendum supersedes only the r1 CVE-2026-99288 response and the r1 closure-only
description of its relationship to CVE-2026-99270.

The architect's [focused D0 decision](design.md#focused-cve-2026-99288-decision)
keeps CVE-2026-99288 suitability `conditional`, not
`unsafe_or_unsupported` and not yet an unconditional `candidate`. Advancement
requires all of the following:

1. exact order `f7fba81b...` then `d6910034...`, or a reviewed adaptation with
   the identical semantic union and truthful provenance;
2. producer-discovered closure for `reqsk_timer_handler()`,
   `inet_csk_complete_hashdance()`, `inet_csk_listen_stop()`,
   `__inet_lookup_established()`, `tcp_get_cookie_sock()`,
   `tcp_conn_request()` and `__inet6_lookup_established()`;
3. the accepted additive transition order: converge the five lifetime
   functions before the two lookup guards, reverse the lookup tier before the
   lifetime tier, or use an equivalent reviewed post-convergence gate;
   and
4. exact-target producer acceptance of all functions, changed objects,
   imports, relocations and closure without unexplained partial state.

Linux livepatch convergence permits old and new implementations to execute on
different tasks/CPUs; network softirq/timer work does not make this group
machine-atomic. No structure-layout change, callback state or new persistent
field was found, which removes one incompatibility class but is not a safety
proof. Review must cover transient lookup references versus old direct-free and
new refcounted cleanup, RCU/typesafe-slab reuse, SYN-cookie/Fast Open/hashdance/
listener-stop/migration ownership, cloned-request timer execution through
forward convergence, and reversal without patched-only ownership or an armed
failed-clone timer crossing back to old code.

The approved source-level protocol uses consecutive additive releases: `.2`
contains `BASE-33` with the completed ordered 99249 -> signal guard -> 99244
group; `.3` adds and fully converges the five lifetime functions, first
correcting CVE-2026-99270; `.4` then adds and fully converges the two lookup
guards, first completing CVE-2026-99288. Reversal removes and converges `.4`
before reversing `.3`. This ordering does not freeze physical patch-file,
fix-descriptor, payload or oracle counts before implementation evidence.

Within that protocol, forward activation first converges the five lifetime
functions (`reqsk_timer_handler()`,
`inet_csk_complete_hashdance()`, `inet_csk_listen_stop()`,
`tcp_get_cookie_sock()` and `tcp_conn_request()`), then enables and converges
the IPv4/IPv6 lookup guards. Reversal first removes or gates both lookup guards
and converges them while the refcount-aware lifetime tier remains active, then
restores the old lifetime functions. The addendum found no persistent-state
conversion and no source requirement for an extra RCU grace period after the
lookup tier converges. The producer must implement these ordered generations or
an equivalent reviewed post-convergence gate; if it cannot, the one-phase
artifact is `unsafe_or_unsupported` and the safe response is a native update.

The ordinary combined oracle should exercise valid IPv4/IPv6 listeners,
connection churn, SYN-cookie and supported Fast Open paths, plus reuseport
request migration/timer expiry for 99270, across load and reversal. It checks
connection/data integrity, convergence, cleanup and absence of refcount, timer
or fatal kernel warnings without deliberately reproducing memory reuse or the
crash. Separate stable oracle IDs are required for each fix even if they share
one helper.

## Important skips and residual response

| Issue/group | Why it remains visible | Required safe response |
| --- | --- | --- |
| CVE-2026-99223 `13fc051269d670810d9e314061b61c6dd06116a0` | Unprivileged keyring traversal leaks KASLR, but the repair changes persistent key type/tag layouts, indexes and initialization while keys remain live. | `native update / unsafe_or_unsupported`; do not approximate the data transition with function replacements. |
| CVE-2026-99255 `ebe8e97fb99d9f374c482902a00677cfd24a6c27` | Unprivileged io-wq link/cancellation gap can hang exit; the repair changes live `io_wq`/`io_wq_data` layout and several interfaces. | `native update / unsafe_or_unsupported`; residual unkillable-task risk stays until native update. |
| CVE-2026-89682 `9c8ac7c2b9b150e13b7ad0d0fae54f17747dce67` | Tenant-capable NFSD teardown UAF, but the fix moves disposal state into persistent `struct nfsd_net`. | `native update / native_update`; ordinary function-only livepatch contract has no established state migration. |
| CVE-2026-89709 `6e7495972039f212e336e552b58cac9dd54611c3` | NLM dispatch can race nfsd/lockd unload, but the fix changes an RCU global, binding struct/initializer and module lifetime across both modules. | `native update / native_update`; avoid module removal under service until updated. |
| CVE-2026-90099 `bf6006cea193cf065f7a64fc7974247f8112af33` | Tenant classifier allocations are unaccounted, but the 17-function patch is broad and the boot policy explicitly disables kmem accounting. | Review/remove `cgroup.memory=nokmem` and the tenant kernel-memory policy, then native update. A new kernel with the same boot parameter does **not** make `GFP_KERNEL_ACCOUNT` effective. |
| CVE-2026-99285 `3c5fb3a6c8118d15e60295e76fb5b879021eef43` with CVE-2026-64006 `379ff8d40f59632bea1208956629c2a04067d403` | Final nft byteorder semantics require the ordered 64006 overlap-control prerequisite and reject older userspace-generated rules. | Native update the ordered group after container nftables compatibility review; do not patch 99285 alone. |
| CVE-2026-98996 `97c9ca40b67eafbe61a253e28cd51dddb7c6bec4` and CVE-2026-99231 `bf01da1a9cca4a54e5c30b8344e52c26afb87be7` | Both are selected for serious tenant-reachable behavior, but the first is a broad propagation rewrite and the second lacks clean canonical target application. | Keep them conditional at payload handoff: exact emitted closure/operation proof for 98996; bounded D1/source-context provenance for 99231 under its approved group; otherwise native update. |
| CVE-2025-38050 `64e40bc15cacbe2e59e0f9140978d94d68e72738` and storage CVE-2025-39879/CVE-2026-89692 | Their vulnerable implementations depend on post-target introducing commits. | `exclude / not_affected` for this exact target. Do not import later implementations merely to apply corrections; reassess on a changed target. |
| CVE-2026-99179 `f94c45f83e688e41dfe1b3a589806a0a25567260` | Reliable unprivileged watch-queue crash, but exact target has `CONFIG_WATCH_QUEUE=n`. | `exclude / not_affected` for this build; reassess on configuration change. |
| CVE-2026-98048 `a0cd1c3ac63504ba3c50c01a00c11812919b619f` | Fastcall spill/fill rewriting can be unsound across a jump; ordinary helper-call patterns mean tenant relevance cannot be excluded. The repair changes verifier auxiliary layout and broad CFG/rewrite closure. | **Possibly tenant-relevant native update**, not a low-urgency host-only exclusion. Preserve conditional exposure and deliver natively unless a later exact profile review excludes the loader path. |
| BPF host/workload native-only group: CVE-2026-74559 `ecd0d1cde0478c232a867f14ec99cf97aff5eb30` -> context `a04d9e6f45dc89815e382b484b667c765fac52f2` -> CVE-2026-74558 `56036bdc445c468b1defd1780ed2af4a3fc7ddb2`; CVE-2026-90086 `8ba0d143e471c85f8a116707c0b42bf046b0a7b3`; CVE-2026-90247 `931f62311c058d79f29548f20943969bb441ce87`; CVE-2026-98058 `d8cfe9f71d302970ae393616960f2b3021d2b3b0`; CVE-2026-98062 `05757377fa0447163d07c43a119f81abe1eef8dc` | AF_XDP persistent socket/pool state and driver-spanning changes; per-CPU IRQ-work ownership; or static prototype/type data cannot be admitted by the ordinary function-replacement contract. Actual AF_XDP hardware or privileged host BPF use is not established. | `native update`; keep exposure `unknown`/host-privileged rather than implying the urgency of tenant-reachable rows. Do not force an adaptation from missing runtime inventory. |
| BPF deferred source-chain group: CVE-2026-68399 `24139461545e44442df9b80deace26b2eb3e103d` and CVE-2026-74344 `ff3ab3fb956027ab40aca1fb3298cf20dc290273` | 68399 requires `66b5dbc9fa5e82cbe4b5e7ae7acb0ff80d2fe674` -> `416065f257ad46bacca72c244ebdc99e05f40fea` -> `04fd0b821e6e6da177ad40f257655d2e148acb5e` -> `b5702227b996d7e34e749d068409a6afee715f89` plus adaptation. 74344 additionally requires `1b331e197a98b11b31028b8ecc2f1af2e2e7bd49` and that caller-migration chain. Host SK-storage/graph-object use is unknown. | `defer / conditional`; native update is the interim response. Do not select an incomplete migration/cleanup series. |
| CVE-2024-21963 / stable `e8f1f1ac434f24604d93ea3c8cbac513b2dead69` (6.12.118) | AMD-assigned primary record describes guest/IOMMU host availability and labels Linux upstream unaffected, while the stable commit explicitly calls itself a mitigation and changes boot-time AMD-IOMMU device-table sizing plus kdump compatibility. Hardware, IOMMU/guest use and crash-kernel pairing are unknown. | Named unmatched exception: `conditional / native_update`, never a livepatch. Inventory affected AMD family and IOMMU/guest use using an authorized operational phase; update production and crash kernels together if applicable. |

## Conditional, excluded and unresolved appendices

- Core conditional but not selected by the include groups: CVE-2026-99172
  requires the ordered ineffective-fix correction chain
  `9d97118d973cccf1e5ce80661ed4620a3ef9456d ->
  4dd36cf72d2c6c090958c0d7b542fa8211635d2d`; CVE-2026-99226 needs a
  real privileged key-chown workflow; CVE-2026-99227 needs a practicality
  decision for the approximately 2^31-cancel path.
- Storage conditional rows: CVE-2026-98682, CVE-2026-98683,
  CVE-2026-98684, CVE-2026-98685, CVE-2026-99109, CVE-2026-99110,
  CVE-2026-99272, CVE-2026-99274, CVE-2026-99275, CVE-2026-99292 and
  CVE-2026-99295. All need actual host CIFS mount/dialect/options/peer/tenant
  evidence. If selected, order CVE-2026-98685
  `eba974d6c850e77db87f6f9ae343164227dffefc` before CVE-2026-98682
  `6e7a06704457594f06e4ea58a17a5d162ccc735c` and emit their shared
  `cifs_remap_file_range()` semantic union.
- Network conditional rows: CVE-2026-43083, CVE-2026-53224,
  CVE-2026-68426, CVE-2026-74747, CVE-2026-99138, CVE-2026-99139,
  and CVE-2026-99201. CVE-2026-99270 moves from conditional to include
  selection as the approved semantic prerequisite for requested
  CVE-2026-99288; its exposure remains conditional and preliminary suitability
  remains candidate. The r4 record retains r3's supersession of r1's
  closure-only characterization. Deferred CVE-2026-99211 needs an enabled
  reserved-headroom netlink producer. The remaining closure-only orders do not
  expand selection: 74544 -> 90099 in `u32_change()` and 99139 -> 99138 in
  `do_tcp_getsockopt()`.
- Network default-profile/source exclusions: CVE-2026-68441, CVE-2026-74544,
  CVE-2026-90083, CVE-2026-99076, CVE-2026-99112, CVE-2026-99281 and
  CVE-2026-99282. The unchanged 99282 patch also has unassigned source-context
  predecessor `165711bea6f2938749031d9e3fb3a5ae7b74fede`; TEQL is not loaded and
  tenants cannot create its initial-netns master by default.
- BPF conditional rows not included by the two proposed groups:
  CVE-2026-74257, CVE-2026-74715, CVE-2026-92485, CVE-2026-93148 and
  CVE-2026-98033. They require an identified host sockmap, conntrack-kfunc,
  tracing/trampoline, object/kfunc or timer/map-in-map workload respectively.
  CVE-2026-68399 and CVE-2026-74344 remain deferred with the exact source
  chains shown in the important-skips table.
- Existing `6.12.113.1` is already-covered only in the sense described above:
  its three NFS emitted functions remain predecessor stack state. It does not
  cover any selected CVE, and successful source matching does not prove safe
  coexistence with it.
- Commit-message cross-check: Xen CVE-2026-100080, CVE-2026-100081 and
  CVE-2026-100082 are already in the 730-row join. CVE-2026-68445 and
  CVE-2024-53071 appear only as analogy references in stable commit
  `021d9c95a79b55cd21ae085a8e919b251a329b3d`; their named fixes predate the
  target. CVE-2024-21963 is the unmatched exception retained above.

## Selection record and missing evidence

The lead-owned receipt records `APPROVED-36`: the exact 36 CVEs listed above,
the three exact non-CVE `C-BPF-BACKTRACK` prerequisite commits already in
`BASE-33`, and non-CVE signal prerequisite
`4a52a339587ed193e1d956c9d609283ae3f7a377`. This document does not invent or
paraphrase the user's approval words. The complete `C-SCTP-COOKIE` trio remains
outside scope, including its r1 include-disposition member CVE-2026-74752. The
exact `.2` signal/reaper group is CVE-2026-99249
`4b47107f1a80c809c80093e872bcaccdbae13db4` -> non-CVE
`4a52a339587ed193e1d956c9d609283ae3f7a377` -> CVE-2026-99244
`30b274508c743f243c82904954c4e416d7143d4c`. The exact request-socket source
group remains CVE-2026-99270
`f7fba81b00699360f96ed7d9a47b8c801e74c6f9` before CVE-2026-99288
`d69100340b4cae08d40f898f1b601032403f6be6`; both are now selected.

Any newly required semantic prerequisite, changed or added corrective
source/object, target change or materially different response still requires
renewed scope direction. A bibliographic link correction preserving identical
source content does not.

`APPROVED-36` authorizes ordinary bounded adaptation and required staged split
of these exact sources, payload/module and required reference-kernel builds,
artifact/closure work, technical review, qualification and documentation
without per-edit product approval. Adaptation must preserve the selected
upstream/stable security-fix logic and expose exact differences; it does not
authorize an invented replacement fix or unproven semantic narrowing. Approval
does not establish livepatch safety, faithful adaptation, emitted closure or
runtime qualification. It does not authorize a native-kernel version upgrade,
merge/integration, deployment, rollout, advisory work, email or a session
lifecycle action.

Before payload authoring, the generic process must pin the approved group,
exact target-normalized source/prerequisite inputs and any named D1 plan. It
must then, in the existing process order and before readiness or rollout,
establish configured object/function/sympos and compiler-clone closure,
new-helper/data constraints, `.1` stack overlap and lineage, technical review,
active-frame and operation-safety oracles, forward/reverse qualification, and
a native-update fallback for every failed admission. For the request-socket
pair, inability to enforce lifetime-before-lookup forward order and the reverse
lookup-before-lifetime order is a specific `unsafe_or_unsupported` stopping
condition, not evidence against the independent base.

R4 is reviewable with the focused D10 source finding, the earlier addendum/D0
result and both approved prerequisite groups integrated. Source selection is
resolved for the exact 40 original objects; exact adaptation faithfulness,
target-bound closure, producer support for the ordered additive stages,
technical review and runtime qualification remain pending. No build, payload,
vulnerable trigger, deployment, fleet read or production assertion was
performed here.

The lead-owned receipt separately records the user's requirement to run the
ordinary CI regression suite against the affected target kernel and required
active patch stack. That is a future verification/integration package, not a
security-selection change, and C4 does not start or authorize its implementation
outside the separately recorded scope.
