# D5 BASE-33 assembly evidence

## Scope and status

D5 assembles release `6.12.113.2` from the accepted D1-D4 domain files and the
approved D10 PID-namespace prerequisite chain. The intended release-2 source
set is the BASE-33 corrections, CVE-2026-99249 and four approved non-CVE
prerequisites. The overall approved release-2-through-release-4 scope is 36
CVEs and four non-CVE prerequisites. CVE-2026-99270 and CVE-2026-99288 remain
later consecutive releases; the unselected SCTP cookie fixes are not inputs.

The application worktree is
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos`.
The current committed head is
`2c34e4cee0985c90b157b3a339d1e543d4e327c9`, which records the coherent D5
central catalog, series, qualification selection and target-page candidate
above accepted E1 head `72e9b0205ef546838bfa848df8525117e43d1052` and accepted D10 fix-local head
`e870e7e3c724e936fae03ac520698a8a1e24499d`. D5's four CORE descriptor
metadata corrections are at `8b2a582315d642fbc912fb3d9a05f7793d4ca58d`,
above accepted D14 head `5fc9443dd552df786d2d094df2f6d818d9d41921`; D1 is
`fdae607f72c1803ae565116ad8c753948174d91e`. The four-path D5 commit has exact
parent `72e9b0205ef546838bfa848df8525117e43d1052`; the index and application
worktree are clean after commit. Publication is held until the complete
intended source, quick checks, the lead's packet inspection and mandatory
independent final review are complete.

## Catalog, lineage and qualification plan

The pre-D10 direct catalog validation found:

| Release | Fixes | Payloads | Oracle manifests | Predecessor |
| --- | ---: | ---: | ---: | --- |
| `6.12.113.1` | 1 | 1 | 1 | native |
| `6.12.113.2` | 33 | 36 | 33 | `6.12.113.1`, payload revision 1 |

This table is historical evidence for the pre-D10 catalog. Its release-2
counts are superseded by the approved D10 source expansion and must not be used
as final counts. The complete current counts will be recorded only after the
accepted D10 fix-local inputs normalize.

The following normalization paragraph is also historical pre-D10 evidence. The
post-D10 complete result and committed candidate are recorded below.

The configured path-flake normalization selects one contiguous set with members
`[6.12.113.1, 6.12.113.2]`. It has 34 active fix oracles, 68 coverage tuples,
76 plan and matrix rows and eight generic profile/platform tuples. No release-2
function overlaps release 1, so the authored function-lineage list is empty.
The source revision is truthfully `unversioned` while the D5 files are
untracked; the final committed evaluation must replace this provisional
normalization receipt.

The first complete reviewed candidate selects the supported
`development-short` evidence class. After its published head passes the full
matrix, one tracked qualification-only revision will select `release`, rerun
the affected quick checks and receive committed-selection/history review before
the exact final head's release-aged matrix. The development head and capture
are an intentional externally consumed qualification-evidence boundary, not a
payload version or WIP commit. Producer inputs, payloads, closure and artifact
identity must remain identical across the selector-only phase; the separate
capture and audit receipts remain authoritative for their own phases.

The workflow has no exact-capture older-boot/newer-userspace lane. Final
older-boot evidence therefore remains a separate production-manager operation
in a disposable lab guest. The explicit public reference is vpsAdminOS
`252b80dfdb4bced0713e8423ef7ba3d5600d05dd` with Nixpkgs
`8c259fc0dd1f3ccc1aaf4f9156ab16b7328b5a4f`, if the exact pair remains pinned,
accessible and reproducible. The operation must record exact old/new source,
input, system and capture tuples and scopes eligibility only to those inputs.
Neither the private manager fixture nor manual procedure text substitutes for
that actual evidence. An unknown fleet predecessor does not block batch
authoring, and no fleet read, production activation or rollout is authorized.

The aggregate check initially stopped at the old one-member actual-catalog
fixture. D8 owns the bounded `flake.nix` actual-plan/capture expectation update;
D5 does not change or bypass that check.

## Final source order and application

`series.nix` follows the exact linear stable-6.12.y topology of every selected
source object. It preserves each domain's internal dependency order and places
the approved downstream waitid adaptation at its selected stable source's
position. The exact order is:

1. `namespace-check-mounts-before-pivot-parent`
2. `bpf-factor-atomic-pointer-type-check`
3. `bpf-factor-atomic-rmw-check`
4. `bpf-factor-verifier-load-store-checks`
5. `bpf-track-atomic-fetch-precision`
6. `cephx-decrypt-header-bounds`
7. `sctp-shutdown-address-work-timer`
8. `net-serialize-backlog-enqueue-on-unregister`
9. `ipv6-drop-dst-before-multicast-resolution`
10. `bpf-mark-null-call-argument-precise`
11. `bpf-preserve-callback-frame-precision`
12. `bpf-handle-legacy-load-subprog-exit-precision`
13. `tc-serialize-action-release-counters`
14. `ipv4-guard-zero-weight-fib-rebalance`
15. `bridge-preserve-multicast-port-teardown-walk`
16. `io-uring-cancel-stop-local-work-spin`
17. `io-uring-waitid-own-request-before-head-clear`
18. `io-uring-wait-stop-stuck-overflow-spin`
19. `io-wq-preserve-exit-signal`
20. `io-uring-limit-cancel-task-work`
21. `keys-check-auth-payload-in-process-search`
22. `asymmetric-keys-reject-trust-keys-without-ids`
23. `coredump-hold-rcu-releasing-parked-threads`
24. `pidns-preserve-reaper-signal-progress`
25. `skb-propagate-shared-frag-on-zerocopy`
26. `net-limit-ip-gso-recursion`
27. `conntrack-use-unack-timeout-for-nonclosing-rst`
28. `ceph-monitor-command-ack-bounds`
29. `ipv4-reject-locked-zero-route-cwnd`
30. `fs-preserve-busy-propagated-mounts`
31. `namespace-reject-recursive-bind-loop`
32. `namespace-never-expire-locked-mount`
33. `nfsd-openowner-list-locking`
34. `ceph-mdsmap-rank-bounds`
35. `ceph-dentry-lease-record-bounds`
36. `ceph-snap-trace-count-bounds`

An isolated alternate index initialized from exact target
`1dfea587406b7dd79973831d1677fb2418e5e9aa` accepted all 36 stored payloads
with `git apply --cached --verbose --whitespace=error-all`. There was no fuzz,
reject or whitespace failure. The expected exact-context line offsets were
pivot root -2, backlog -19, BPF NULL precision -3, the final two BPF backtrack
changes -22, io_uring task-work -13 and the later namespace changes -23.
`git diff --cached --check` passed. The resulting source tree was
`e0b553fa4ae081391832965cc0f65b0c31b4b077`. The originally recorded
21-file, 272-insertion and 130-deletion statistic is **superseded**: it used the
bare repository's wrong comparison base rather than exact target
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. A root read-only comparison of
the existing tree objects gives the correct old target-to-tree statistic of 30
files, 432 insertions and 181 deletions. The disposable alternate index is not
source authority.

The Linux D1 source history remains the isolated published feature ref
`2026-11-18-livepatch-backport-process-core` at
`2904ad84b510af32ee889812560861507059ce2c`. Its 13-commit order, twelve
stable patch-ID equivalences and the exact waitid adaptation difference are in
`d1-core-evidence.md`; the final packet must retain that evidence.

## Configured producer inputs

The current configured target evaluates to:

- kernel source:
  `/nix/store/b5nw0gv1gqqlflc4mb6gd7fwa323nxi8-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz`;
- kernel development output:
  `/nix/store/hncj0a1kppfjfjb60k8b9iv2as5402v1-linux-6.12.113-dev`;
- kernel output:
  `/nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113`;
- configuration:
  `/nix/store/yw7by14bl6b89wwnh1f42107czykd20g-linux-config-6.12.113`;
- kernel derivation:
  `/nix/store/g8hx98lsrpnjcrc48rdrzadbdlf304kq-linux-6.12.113.drv`; and
- configuration derivation:
  `/nix/store/pl7zh9463pznqnwdkh7ll4g82dbg1vv3-linux-config-6.12.113.drv`.

The current config and original
`/nix/store/3k9xh7n4s8xm7pzjnp0bzyp4ab9gx28z-linux-config-6.12.113` are
byte-identical at SHA-256
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`.
The `tc-action-release-ordering` object correction from `act_api` to `vmlinux`
therefore reconciles existing configured metadata; it is not a configuration,
source-selection or payload change.

The dry producer graph contains only generated metadata, the inspector Python
environment and the intended release-2 producer. The native kernel derivation
is already realized and is an input, not a planned build.

The first intentional target-bound producer ran through the active parent PTY
handle because the session monitor refused a non-owner start. It stopped during
the grouped patched-module `modpost`, before module emission or inspection.
The selected `nfsd`, `bridge`, `libceph`, `nf_conntrack` and `sctp` objects need
their ordinary configured module dependencies present in the same reference
build. The diagnostic named unresolved `auth_rpcgss`, LLC/STP, `libcrc32c` and
IPv4/IPv6 defragmentation exports, with further errors suppressed. The failed
build is retained at
`/nix/var/nix/builds/nix-1001993-588614960/build`.

`modprobe --show-depends`, using the exact configured kernel output, closes the
producer target set with these unmodified dependency modules:

- `arch/x86/crypto/crc32c-intel.ko`;
- `crypto/crc32c_generic.ko`;
- `lib/libcrc32c.ko`;
- `net/802/stp.ko` and `net/llc/llc.ko`;
- `net/ipv4/netfilter/nf_defrag_ipv4.ko` and
  `net/ipv6/netfilter/nf_defrag_ipv6.ko`;
- `net/ipv4/udp_tunnel.ko` and `net/ipv6/ip6_udp_tunnel.ko`; and
- `net/sunrpc/auth_gss/auth_rpcgss.ko`.

The selected objects remain `vmlinux`, `fs/ceph/ceph.ko`,
`fs/nfsd/nfsd.ko`, `net/bridge/bridge.ko`, `net/ceph/libceph.ko`,
`net/netfilter/nf_conntrack.ko` and `net/sctp/sctp.ko`. Adding their configured
dependency build goals changes no selected source, payload, patch object or
runtime target. The producer's internal original/patched reference-output
compilation is expected; no separate Nix native kernel derivation was launched.

The corrected producer derivation is
`/nix/store/bdwbyi9aj5hpyq3w1rw8km6kih6w7iln-lp_612113_2_faf1765bf0d1-1.drv`.
It completed the original/reference build with the dependency targets and
entered patched-source compilation, so the grouped module dependency failure
is resolved. Patched compilation then stopped before module emission at
`kernel/pid_namespace.c`:

```text
error: unknown type name 'class_no_notify_signal_t'
error: cleanup argument not a function
error: implicit declaration of function 'class_no_notify_signal_constructor'
```

The selected CVE-2026-99244 commit
`30b274508c743f243c82904954c4e416d7143d4c` uses
`guard(no_notify_signal)()`. Its stable parent already contains
`4a52a339587ed193e1d956c9d609283ae3f7a377` (upstream
`22b7f491be8f93ff72de0a3fe02b8ee9e64d3f21`), which adds
`PF_NO_NOTIFY_SIGNAL`, the guard helpers and the corresponding
`signal_pending()` behavior. Exact target `1dfea587` does not contain that
commit. Removing or spelling around the guard without the prerequisite would
retain the race that the selected fix addresses. Because the prerequisite
changes a broadly inlined helper and is outside the approved three BPF
prerequisites, its source selection and emitted closure require lead handling
before another producer run. The failed tree is retained at
`/nix/var/nix/builds/nix-1366470-1904777183/build`.

The architect's bounded source assessment further found that `4a52` is
required but insufficient. The stable parent also contains CVE-2026-99249
commit `4b47107f1a80c809c80093e872bcaccdbae13db4` (upstream
`81933038f5e273d17ed22792f906889393b204c5`). Its final-wait
`TASK_IDLE | TASK_FREEZABLE` behavior is necessary because the exact target's
`set_notify_signal()` directly wakes `TASK_INTERRUPTIBLE`; it also changes the
static `do_wait()` freezability path. Neither source is approved for this
release. The current 99244 descriptor and payload are therefore incomplete and
do not establish correction, emitted closure or coverage.

Final function, clone, symbol-position, import, relocation and changed-object
evidence remains pending that source-scope decision and a corrected producer
run.

### Remaining-payload context screen and diagnostic subset

A cheap static screen compared every added function-like call, guard class and
uppercase macro symbol in the stored producer patches with exact target
`1dfea587`. All dependencies are target-present or introduced by the same
payload. The apparent missing BPF refactor and GSO helper calls are
same-payload definitions, mount helper names are comment-only, and numeric
patch 36 contains producer-generated callback/header symbols. The sole
target-absent invocation dependency is `guard(no_notify_signal)`; the
`guard(rcu)` used by the coredump correction is target-present.

This is only a source/declaration/context screen. It does not compile every
changed translation unit or establish emitted closure. The selected 99244
change places the guard before the `kernel_wait4()` loop, so its lifetime also
covers the later `pid_allocated` wait loop until `zap_pid_ns_processes()`
returns. The target's one-shot `clear_notify_signal()` or
`clear_thread_flag(TIF_NOTIFY_SIGNAL)` can race with `klp_send_signals()` and
cannot make the target's `signal_pending()` ignore a newly raised notification.
No target-native, function-local equivalent was established.

The lead authorized one independent diagnostic producer with 99244 held. Its
disposable snapshot is `/tmp/d5-without-99244.QnWC1D`, with:

- snapshot NAR `sha256-D6RYEEJkHlB0rwzbrRZQWRR45MsxCJ1q0j8pvvCmi/U=`;
- batch-2 NAR `sha256-aMrY/DwGV619Y9UiL7uhV4hESbNSHt6E6SNatGeZkHk=`;
- 32 fix descriptors, 35 patch files and 32 release-2 oracle manifests;
- `default.nix` SHA-256
  `2844290ac553e900e7251d68060176212528d695e36975ad0f9b2bdf4b7399c8`;
- `series.nix` SHA-256
  `863eb7ea7e01fa94ee7dbec5e2c0d6ebd214303841b21afaa58e871a020dba71`;
  and
- `qualification/default.nix` SHA-256
  `88a22812752e80ac9b1148931afebb9c0b2562ceda958050c14834d81cfac7af`.

The normalized diagnostic plan has two planned members, 33 total active
oracles including release 1, 66 coverage tuples and 74 matrix rows. Its
producer derivation is
`/nix/store/j3vncfszrbklz96zw0j58xck7m672gmb-lp_612113_2_65a6f6f26590-1.drv`.
Both original and patched configured builds completed, including the grouped
dependency modules. `create-diff-object` then stopped on
`fs/namespace.o`: `__do_sys_pivot_root` has no patchable function entry, so
the selected CVE-2026-98985 source is not directly livepatchable on this
configured target. The producer exited 1 without emitting a livepatch module
or structured inspection/closure artifact. The retained build is
`/nix/var/nix/builds/nix-2442574-2623988479/build`. The daemon build log has
SHA-256 `d705d30f8ceb7b5a04efb3be0e80f6dff422d5d1ce71da0f1f031df6250099d0`.
The 5,322-byte client log at `/tmp/d5-without-99244-producer.log` has SHA-256
`852b07a77aa944e1341e938dff3945a15607d79cef89ee310430fc4732f29389`.
The single active-parent PTY invocation returned its terminal exit status 1;
the handle is closed and no matching producer process remains. Thus this probe
has one frozen snapshot, one producer derivation, one terminal invocation, one
completed original build, one completed patched build, zero emitted livepatch
modules and zero structured inspection artifacts. The snapshot, retained
original and patched ELF trees, daemon build log and client log all remain at
the paths above.

Before that terminal error, kpatch reported these configured compiler results:

- CORE: `search_process_keyrings_rcu`, `io_tctx_exit_cb`,
  `io_ring_exit_work`, `io_cqring_wait`, `io_uring_cancel_generic`,
  `io_waitid_wait`, `io_worker_handle_work`, `propagate_mount_busy`,
  `key_or_keyring_common` and `do_coredump`. The last name replaces the
  provisional `coredump_finish` expectation. Analysis of the other
  `fs/namespace.o` changes is not usable while the pivot-root object is
  unreconcilable.
- BPF: `is_sync_callback_calling_insn`, `verifier_remove_insns`,
  `in_rbtree_lock_required_cb.isra.0`, `get_kfunc_ptr_arg_type`,
  `check_max_stack_depth_subprog`, `add_kfunc_call`, `convert_ctx_accesses`,
  `visit_insn`, `mark_fastcall_pattern_for_call`, `__mark_chain_precision`,
  `do_misc_fixups`, `push_callback_call`, `check_helper_call`,
  `check_kfunc_call.isra.0` and `do_check_common`, plus the producer-generated
  uname callback/publish functions. Kpatch also logged nonterminal version
  disagreements for several BPF and XDP tracepoint symbols; the final producer
  must reconcile them.
- storage: `mon_dispatch`; new `__ceph_x_decrypt`, `ceph_x_decrypt` and
  `ceph_x_add_authorizer_challenge`; `ceph_update_snap_trace`,
  `parse_reply_info_lease`, `ceph_mdsmap_decode` and `client_has_state`.
- network: `__tcf_action_put`, `tcf_idrinfo_destroy`, `skb_zerocopy`,
  `skb_try_coalesce`, `enqueue_to_backlog`, `register_netdevice`,
  `__skb_gso_segment`, `inet_gso_segment`, `ipv6_gso_segment`,
  `ip6mr_cache_report`, `ip6mr_cache_unresolved`, `fib_rebalance`,
  `ip_fib_metrics_init`, `nf_conntrack_tcp_packet` and `sctp_defaults_exit`.
  The metrics object also warned that static `__msg.0` could not be correlated
  and was assumed new.
- bridge: new `br_multicast_find_del_pg.part.0`,
  `__br_multicast_del_pg`, `br_multicast_group_src_expired`,
  `br_multicast_port_group_expired`, `__br_multicast_disable_port_ctx`,
  `br_multicast_block.constprop.0`, `br_multicast_toin.constprop.0`,
  `br_multicast_star_g_handle_mode` and `br_multicast_del_port`.

The D13 owner reconciled three storage expectations against the exact target
ELFs and retained compiler output. The shared expected set now uses
`libceph:mon_dispatch@0` instead of `handle_command_ack`, uses both
`libceph:ceph_x_decrypt@0` and
`libceph:ceph_x_add_authorizer_challenge@0` instead of the new helper
`__ceph_x_decrypt`, and uses `nfsd:client_has_state@0` instead of
`client_has_openowners`. Each replacement target occurs once in its target
module with a 16-byte `__pfx_` entry, establishing symbol position zero for
this expected-set correction. The filtered diagnostic log digest is
`b6978925be528459c426abf096b1277de3924a453c342fc6279649ba92bd5c0f`;
this remains compiler/metadata evidence, not an artifact or runtime claim.

The D12 owner likewise reconciled all four BPF fixes as one mandatory
15-function `vmlinux` redirect group. The shared expected set now contains,
each at symbol position zero:

- `__mark_chain_precision`, `add_kfunc_call`, `check_helper_call`,
  `check_kfunc_call.isra.0` and `check_max_stack_depth_subprog`;
- `convert_ctx_accesses`, `do_check_common`, `do_misc_fixups`,
  `get_kfunc_ptr_arg_type` and `in_rbtree_lock_required_cb.isra.0`; and
- `is_sync_callback_calling_insn`, `mark_fastcall_pattern_for_call`,
  `push_callback_call`, `verifier_remove_insns` and `visit_insn`.

Each has one original target-ELF symbol, one `__pfx_` companion, one
`System.map` target and a patchable-function-entry relocation at offset
`+0x10`. The source-level names `backtrack_insn`, `check_atomic`, `do_check`
and `check_func_arg` are not emitted target functions and have been removed
from the shared expected set. The producer-generated uname callbacks remain
outside the fix-owned group. Twelve functions have byte-identical machine
text and three have changed text; seven warnings across five functions are
line-number-only churn. Eleven version/CRC warnings remain final
inspector/import/load gates rather than function targets. The authoritative
D12 evidence SHA-256 is
`2987fd1d09453f6e75d20fe89cb296ae263649ab1c5b8e11b0764569ddaca81e`.
This changes no payload, selected source or oracle and is not aggregate-build
or runtime evidence.

The retained original and patched ELFs give this bounded CORE patchable-entry
audit. Each of the ten functions below is a function symbol in its own
executable section, has a raw `__patchable_function_entries` relocation in
both ELFs and was classified as changed by `create-diff-object` before the
terminal namespace failure.

| Object | Changed function | Binding | Original / patched size (bytes) |
| --- | --- | --- | ---: |
| `security/keys/process_keys.o` | `search_process_keyrings_rcu` | global | 231 / 246 |
| `io_uring/io_uring.o` | `io_tctx_exit_cb` | local | 63 / 73 |
| `io_uring/io_uring.o` | `io_ring_exit_work` | local | 1,219 / 1,241 |
| `io_uring/io_uring.o` | `io_cqring_wait` | local | 1,832 / 1,819 |
| `io_uring/io_uring.o` | `io_uring_cancel_generic` | global | 704 / 690 |
| `io_uring/waitid.o` | `io_waitid_wait` | local | 155 / 155 |
| `io_uring/io-wq.o` | `io_worker_handle_work` | local | 1,340 / 1,404 |
| `fs/pnode.o` | `propagate_mount_busy` | global | 249 / 836 |
| `crypto/asymmetric_keys/restrict.o` | `key_or_keyring_common` | local | 640 / 649 |
| `fs/coredump.o` | `do_coredump` | global | 6,544 / 6,554 |

This establishes only the configured compiler's raw entry metadata for those
ten redirects. It does not establish final symbol positions, CRC agreement,
imports, data or relocation safety, active-frame safety, module closure or
loadability. In particular, `fs/namespace.o` remains unusable as closure
evidence. Its original and patched local `__do_sys_pivot_root` symbols are
1,467 and 1,466 bytes and their sections contain raw patchable-entry
relocations, but `create-diff-object` refused that local function as lacking an
admissible patchable function entry. The unchanged global x86-64 and IA32
syscall wrappers are 23 and 21 bytes and have raw patchable entries, but this
probe did not emit either wrapper as changed.

The probe reported no new CORE correction helper. Its six new functions are
classified separately: four producer-generated uname lifecycle functions in
`kernel/bpf/core.o`, the network compiler clone
`br_multicast_find_del_pg.part.0`, and the storage helper
`__ceph_x_decrypt`. A possible pivot-root helper and wrapper adaptation is a
D11 assessment input only; it is absent from this snapshot and has no source,
producer or delivery claim.

The exact domain observations were sent to the original D2-D4 owners for
descriptor and suitability reconciliation. They remain diagnostic compiler
evidence, not final artifact closure. This subset is not the selected batch,
qualification input, capture receipt, skip decision or authority to remove
99244. The selected 33-fix candidate still requires resolved 99244 source,
resolved pivot-root suitability and a fresh complete producer. CVE-2026-98985
and CVE-2026-99244 are held and not delivered by this diagnostic snapshot.

## Documentation and remaining gates

The target page now contains a quick-lookup row for the qualified release-1
non-CVE correction and all selected release-2 CVEs. CVE-2026-98985 is authored
with the accepted D11 wrapper adaptation but remains unqualified and
unavailable. CVE-2026-99244 remains held and has neither a first correcting
livepatch nor a closure claim. The other release-2 rows name their fix, full
canonical source, first stable release and authored-but-unqualified status. The
release-2 section records the exact exclusions, prerequisite relationships,
provisional source-derived closure, source-conditional service/module/BPF
reachability and the preventive-only CVE-2026-99298 pre-existing FIB,
destination, TCP-cache and socket-state condition. It retains release 1 as the
maximum qualified depth and does not claim rollout or per-node activation.

The lead's final technical and writing pass is applied to the committed target
page. It preserves authored-but-unqualified status, source and adaptation
provenance, the pivot-root old-frame qualifier, the CVE-2026-99298 state-clearing
requirement, and all activation, refusal, rollback and recovery contracts. The
page-to-catalog identity and fix mapping checks remain exact after that pass.
D8 is accepted locally at `93b226b6984713c7853298cbd51f9ea2576183af`;
its unchanged historical aggregate check was not repeated. D5 still needs the
complete producer inspection and closure agreement, the affected current-head
checks, mandatory independent whole-branch review and the complete `.1`-`.4`
development-short and release-aged campaigns. Branch publication occurs only
after the complete intended source is reviewed and the lead releases each
phase.

There are no schema migrations, runtime-state migrations, advisory changes,
native kernel pins, final backports refs, deployment or rollout actions in D5.

## Current metadata and focused namespace checkpoint

This checkpoint supersedes the earlier provisional function names and the
earlier 21-file ordered-source result. The current local vpsAdminOS head is
`5fc9443dd552df786d2d094df2f6d818d9d41921`. It contains the accepted D11
pivot-root change, D12 BPF metadata correction, D13 storage metadata correction
and D14 network correction at, respectively:

- `67c4aa3837de6b3a3eafd741da8ab58ca9f911e8`;
- `c432ce29f3920a331b5446e5d4c6532d2fab9f3e`;
- `756f2969b73578ee88c6c9c42c5331ca50cbf467`; and
- `5fc9443dd552df786d2d094df2f6d818d9d41921`.

The D14 network correction has 21 redirect tuples and two bounded
source-line adaptations at published Linux head
`5c8e1987e80cff7ca6187c59d538a03802819334`; its authoritative evidence
SHA-256 is
`9be504c9d7f77321a42a83ec59ed70da6b1491d65a5e672430c4cfb97c1da23b`.
The central expected set excludes the canonical diagnostic-only
`register_netdevice` and `skb_try_coalesce` functions. It includes the final
two-function TC closure, eight-function bridge redirect group, SCTP parent,
IPv4 metrics parent and all other accepted D14 functions. The bridge clone
`br_multicast_find_del_pg.part.0` remains a bundled local helper, not a
redirect. The exact storage seven-function and BPF 15-function sets described
above remain unchanged.

### CORE descriptor reconciliation

The retained target-bound compiler evidence and the focused namespace check
replace the remaining source-level CORE guesses:

- `do_coredump` replaces `coredump_finish`;
- `propagate_mount_busy` is the only propagation redirect;
- `do_move_mount` and `path_mount` replace `do_loopback` for recursive bind;
  and
- `mark_mounts_for_expiry` and `path_umount` replace the expiry pair that
  included `shrink_submount`.

The other ten CORE redirects retain the raw configured patchable-entry audit
recorded above. The current descriptor and shared-default union therefore has
17 CORE tuples, including the still-held provisional
`zap_pid_ns_processes` tuple. No correction or coverage is claimed for that
tuple.

The four descriptor corrections are committed at
`8b2a582315d642fbc912fb3d9a05f7793d4ca58d`, with exact parent
`5fc9443dd552df786d2d094df2f6d818d9d41921`. The commit contains only:

- `fixes/coredump-parked-task-lifetime.nix`;
- `fixes/mount-expiry-locked-mount.nix`;
- `fixes/propagated-mount-busy-unmount.nix`; and
- `fixes/recursive-bind-namespace-loop.nix`.

Its diff is eight insertions and 18 deletions. Cached and committed whitespace
checks passed. The clean-B4 declared toolchain's full Overcommit run passed
RuboCop and Nixfmt; the commit-time Nixfmt hook and all commit-message hooks
also passed and changed no input. The index is empty after the commit. No
application branch push occurred; the remote feature branch remains at
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c` pending coherent assembly and
review.

### Focused compound namespace admission

The disposable object-only check is retained at
`.d5-namespace-focus`. It reused the accepted D11 exact configured compiler,
generated headers, producer flags, `objtool`, parent symtab,
`Module.symvers` and `create-diff-object` route. It applied the current
pivot-root adaptation, recursive-bind correction and locked-expiry correction
with zero fuzz to a clean exact-target source file. The exact inputs and
outputs are:

- source `fs/namespace.c` SHA-256
  `6e735fb53f8852b9c0d15e5256c81d13aba6c7ccfd8e0e1006329d8f8736704b`;
- original object SHA-256
  `d1d48e8723f1d49103b96808013c7bdf0ce7993da1dcc9ed048d341b6307f17b`;
- patched object SHA-256
  `2ea86cea9eb4812fe27eff7f55ea817e1c40cf0899903a1e7d57f7205cc178ea`;
  and
- admitted diff-object SHA-256
  `ddf76bc83d57fac2117d7d1461dd62d04c2722e2f902c12d1fc5624b4ed3f8d9`.

`create-diff-object --klp-arch` exited zero and admitted exactly these six
redirects:

- `do_move_mount`, `path_mount`, `path_umount` and
  `mark_mounts_for_expiry`; and
- `__x64_sys_pivot_root` and `__ia32_sys_pivot_root`.

It also retained exactly two new local helper closure members:
`check_for_nsfs_mounts` and `__kpatch_do_sys_pivot_root`. The emitted kpatch
function section is six 56-byte records. Each redirect has one exact target
symbol, one System.map entry and an original patchable-entry relocation at
offset `+0x10`, establishing symbol position zero. Both `do_move_mount` and
`path_mount` call `check_for_nsfs_mounts`; both syscall wrappers retain the D11
call/return frame through `__kpatch_do_sys_pivot_root`. The output's 29 global
undefined imports each have exactly one configured `Module.symvers` row.

Primary log digests are:

- zero-fuzz application:
  `6363fc4aec7c8f296c4740c6ad2544b979b362ec697a8eed13b9d0e4c79b8ef6`;
- exact compiler command:
  `9b29786a67bdb54d6eef7258e9baf08f644b826f906567053bd9eeebd50ddd0b`;
- `create-diff-object` output:
  `3ff0050b9042558ce3fa2daa81b236a663d78d32b1f37a62ed6fcae4b1e0a095`;
- symbol inventory:
  `ad3425e97b28eabbcd59b70294b12e3a98f230e51a941baeb8244f360d7921f5`;
- target uniqueness:
  `f2c85ce112ae2a2571cb9f3f744fde9f396a681c31dde41f4f84fedb82e99adf`;
- helper callers:
  `92e76313c093328bf05b14929d367f86a08176993f0088cf72f942970c05f39f`;
  and
- import-to-symvers counts:
  `eaebb5a205d432cbf4f43cc3af794a9ed85be65a2e6d452db3a0d8280bedb161`.

The first disposable-source setup used `git apply --directory` beneath an
ignored path and reported skipped patches. Its resulting pivot-only object is
not compound evidence. The retained result above instead used an explicit
zero-fuzz dry run and application, then a fresh compile and admission. No
whole producer, reference link, vmlinux build, livepatch module, inspection
artifact or VM run was started by this check.

### Current catalog and ordered source

The cheap current catalog evaluation succeeds. The two releases normalize to
34 active oracles, 68 coverage tuples, 76 planned/matrix rows and two planned
members. Release `6.12.113.2` has 33 fixes and 60 unique configured function
tuples: 17 CORE, 15 BPF, seven storage and 21 network. The CORE count includes
the held CVE-2026-99244 tuple; target evidence establishes only the other 59
as expected redirects. The sorted tuple list at
`.d5-namespace-focus/logs/catalog-functions.tsv` has SHA-256
`3549da8236082168bd95425b5a091b4476f999eb8da4cadee0e9152744056d60`.
This is catalog/ownership agreement, not producer or qualification evidence.
An independent extraction from the target-page table and its two shared-group
paragraphs finds exactly those 59 established tuples, with no missing or extra
entry after excluding the explicitly held provisional 99244 tuple.

The current 36-entry `series.nix` was extracted and applied in order to an
alternate index based on exact target
`1dfea587406b7dd79973831d1677fb2418e5e9aa` with
`git apply --cached --verbose --whitespace=error-all`. Every payload applied
without fuzz or rejection. The result is tree
`6c49abfaa640dab7ea684ac8fd13eb36770a1676`, changing 30 files with 437
insertions and 190 deletions. The series JSON, application log, target-based
diff check and tree record have SHA-256 values:

- `643e0b0c44f96c926653e2037b4010955ab1f290285a35150b5452eb0b9abd7e`;
- `cf0a7b1d1b50f51b3ceefcbec0b9182703b9af45dfe9bb37b8b65ede89876419`;
- `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`;
  and
- `09d9946ddbaab52a55ba7b9394c908a8e4ddda54cdf88b1781dd8bb2817174d9`.

The existing-tree delta from the prior canonical result
`e0b553fa4ae081391832965cc0f65b0c31b4b077` to the current result touches only
`fs/namespace.c`, `net/core/dev.c` and `net/core/skbuff.c`, with five
insertions and nine deletions. Thus the old and current exact-target statistics
are 30 files with 432 insertions/181 deletions and 30 files with 437
insertions/190 deletions, respectively. The composition change is exactly the
pivot-root and two bounded network adaptations; it is not a missing-payload
delta.

An initial `git diff --cached --check` omitted the exact target base and
therefore compared the alternate index with the bare repository's obsolete
HEAD. Its unrelated diagnostics are not source-order evidence. The recorded
empty check above is from `git diff --cached 1dfea587... --check` against the
required target.

At this historical checkpoint, the ordered-source proof above predated D10 and
did not cover the expanded CVE-2026-99244 chain. Accepted D10 payload bytes and
a new exact-target replay therefore remained required. The completed
post-D10 replay below supersedes that gap. Final structured inspection,
helper/data/import/relocation closure, artifact capture and qualification remain
pending. The application index is empty and the central files remain unstaged.
The granted four-path window was released immediately after commit; no other D5
commit window is active.

## D10 central draft boundary

The accepted D10 interface expands the PID-namespace source order immediately
before the existing 30b payload to:

1. canonical stable
   `4b47107f1a80c809c80093e872bcaccdbae13db4` as
   `pidns-make-reaper-waits-freezable`, owned by both
   `pidns-freezable-reaper-wait` and `pidns-livepatch-reaper-progress`;
2. the localized 4a52 adaptation as
   `signal-localize-no-notify-guard`, owned by
   `pidns-livepatch-reaper-progress`; and
3. byte-identical stable
   `30b274508c743f243c82904954c4e416d7143d4c` as the existing
   `pidns-preserve-reaper-signal-progress` payload.

Both fixes explicitly own `vmlinux:do_wait@0` and
`vmlinux:zap_pid_ns_processes@0`. The existing 99244 descriptor records the
exact stable-source prerequisite order
`4b47107f1a80c809c80093e872bcaccdbae13db4`, then
`4a52a339587ed193e1d956c9d609283ae3f7a377`. Its downstream source authority
is `vpsfreecz/linux@7d8430b9bc0d47578d0146d0d924c1d6ef355ba7`, retaining
stable 30b and upstream 5c provenance. The focused configured admission found
exactly the two unique target functions at symbol position zero. Its first
create-diff-object receipt incorrectly used the legacy `--klp-arch` option and
is excluded from admission evidence. The corrected invocations reused the
unchanged proven object pairs with the pinned Linux 6.12 producer's empty flag
array. Both exited zero and still emitted exactly `do_wait` and
`zap_pid_ns_processes`, with no helper or extra redirect. The corrected exit
and PID-namespace output SHA-256 values are, respectively,
`72a9cb74ff240cca68debccb20bcbcf469c826ca76cce09a2a6c0f39a0792d8d`
and `c359b522e3031c8ad0e99472bef36cb188b2832fcda2bfc1dc52779b470a4dbd`.
The correct `do_wait` output retains its 16-byte `__jump_table`, two
relocations and the corresponding 40-byte kpatch relocation and symbol
record. The PID-namespace semantic sections are unchanged apart from omitting
the empty legacy `.kpatch.arch` pair. Final D10 fix-local evidence is
`d10-pidns-evidence.md` at SHA-256
`2c2bfe4f92b71a495243dd54bb3bc0e61bc3ac4af1ac0e5732ebae47d7b1e5b6`.
The stored 4b, localized 4a52 and byte-identical 30b payload SHA-256 values are,
in series order:

- `a8c215873277429816ad74fd5d32e3a4f68a1b0f8437f304853be5bfa99f8c1e`;
- `e0ef833e776101571174cda0c9df6dcfbff7d75bdf92a1f264f3d5039160b041`;
  and
- `1fdd54176e8621fc2ebf262a885550285de29979eb3db6aa50aa119ecaa5f8a4`.

Owner2's exact ordered alternate-index application reaches downstream source
tree `29ba9a63500a1f57345225b5a5dfd094d4d0b98e`. The accepted fix-local
application commit is `e870e7e3c724e936fae03ac520698a8a1e24499d`. The dated
Linux ref `2026-11-18-livepatch-backport-process-pidns` is locally and remotely
equal at `7d8430b9bc0d47578d0146d0d924c1d6ef355ba7` on canonical SSH remote
`git@github.com:vpsfreecz/linux.git`.

The D5 shared `series.nix` and `default.nix` draft encode this settled mapping.
The target-page draft adds the separate 99249 coverage identity and keeps both
PID-namespace fixes unqualified and unavailable. The earlier 36-payload source
tree and catalog counts are superseded inputs; the complete post-D10 result is
recorded below.

At this historical draft boundary, the three central Nix files parsed, the
target-page diff check passed and the application index was empty. A clean-B4 Nix formatting check unexpectedly began
realizing a large toolchain closure and was stopped before reaching the check;
no formatting result is claimed from that attempt, and no duplicate was
started. The accepted D8 evidence instead supplies the declared pinned
`nixfmt` 1.5.0 executable at
`/nix/store/y7dzw78kc9rcr53j9zzsjw3imljn4ax4-nixfmt-1.5.0/bin/nixfmt`.
Its direct scoped `--check` passes for `default.nix`, `series.nix` and
`qualification/default.nix`. Mandatory Overcommit and commit-message hooks
were still required at this boundary and passed in the coherent commit window
recorded below.

## Post-D10 complete normalization and source replay

The complete working-tree catalog was evaluated once after accepted D10 and E1
commits, with an empty application index at committed head
`72e9b0205ef546838bfa848df8525117e43d1052`. The three central batch files
remain untracked, so the plan truthfully reports source revision `unversioned`;
this is a pre-producer topology receipt, not a final clean-head capture or the
later complete release-4 head H.

Release 2 normalizes to 34 fix descriptors, 38 ordered payloads, 34 oracle
manifests, 61 unique expected functions and 17 build targets. Release 1 remains
one fix, one payload, one oracle and three expected functions. The contiguous
set has members `[6.12.113.1, 6.12.113.2]`, with 35 active oracles, 70 coverage
tuples, 78 plan and matrix rows and eight required generic
profile/platform tuples. The release-2 selector is `development-short`; the
published release-1 selector remains `release`.

The release-2 function distribution is bridge 8, ceph 3, libceph 3,
nf_conntrack 1, nfsd 1, sctp 1 and vmlinux 44. The expected set exactly equals
the unique descriptor function union. It has no overlap with release 1, and
the authored lineage-function list remains empty. Every fix has exactly one
oracle manifest. The normalized catalog, ordered series and flat patch
directory agree exactly on all 38 patch IDs, owner fix IDs and file names.

The normalization artifacts are under
`.d5-normalization-d10.KgAhdP/`. Important SHA-256 values are:

- plan JSON: `f3fddaef42c1cd5f3310cab57f06e9737b4edb8ec2a83f9157b8fb30997125f6`;
- normalized catalog JSON:
  `2154d2d2f66bc8bdfa3a643b10d37a6e9a21a1c5beca15a65fa322901004b9c7`;
- ordered catalog-patch map:
  `c40745b02b0c190c6a087ecc9e2cb9268ab12b94234cd8cf5ed9980552740f43`;
- exact release-2 function keys:
  `369d7733c80f627fdeec4bec670bd34b02d1680fa2f877dbdc685539de75f82e`;
  and
- application-head record:
  `a3b9ab0e6986a9803c14e735ddc25b58ce01a8d9f9053e99394d44437ebe3427`.

An isolated shared-object clone initialized its index from exact target
`1dfea587406b7dd79973831d1677fb2418e5e9aa` and applied all 38 series entries
with `git apply --cached --verbose --whitespace=error-all`. Every patch applied;
the target-based `git diff --cached 1dfea587... --check` output and the
flat-patch membership diff are empty. The result is source tree
`d78006da7a352fefdb993ca722bd89697e4134a7`, changing 31 files with 469
insertions and 193 deletions. No producer, reference link, kernel build, module,
inspection, capture, aggregate or VM command was started.

The exact replay artifacts are under `.d5-source-replay-d10.Zi9GJU/`:

- ordered series JSON:
  `57bcfc39f2c89374f6a149d1ab4d18b9df4bc348f68bf7eea844dcb9143e40e3`;
- payload/source/hash ledger:
  `61cb5b08d49f11df0e1ebd1240c96f9bf67c21002916dd95f2a908b546876f69`;
- application log:
  `afca58f45b17fe1633a33a3006256780ef65bab9027ae7ee797763bf0241e247`;
- target statistic:
  `68a91177c2f214349e13d4bc6bd243994a45e9b944842dc48d7e156be5f34c39`;
  and
- result-tree record:
  `964e9ef778ec8f055608f2f367a2e1dc339aa3af7dad8c3bff7b2a41b7937f91`.

The D10 entries occupy series positions 24 through 26. Their stored payload
hashes remain the accepted 4b, localized 4a52 and canonical 30b hashes above;
their format-patch producer commits are, respectively,
`4b47107f1a80c809c80093e872bcaccdbae13db4`, downstream adaptation
`1415ca4c3fcd945a940b99210281a3dd2889e8fb` and
`30b274508c743f243c82904954c4e416d7143d4c`. The published downstream chain
ends at `7d8430b9bc0d47578d0146d0d924c1d6ef355ba7`.

The exact replay changes 31 paths. Their sorted list has SHA-256
`6d5a472c495cd9e4526af9058e3c32f7b16572e17c7a3e410cff8a5dfd2c4a7c`.
The only changed header is `include/net/gso.h`; its one-entry list has SHA-256
`d53aa41c3b73c9203b20d826f91891854160db810f0b05b6bbe48164af60594b`.
Its intersection with D6's frozen 865-path five-object dependency union is
empty. This supplies the requested complete-release-2 dependency boundary for
D6 reuse; it does not establish D6 phase-2 module or runtime compatibility.

The target page agrees with the catalog on all 34 CVE identities and all 34
fix/patch/oracle mappings. That check exposed and corrected one table-only
fidelity error: the SCTP row had omitted its patch-ID cell. The page now states
the exact 38-payload target replay and the 34/38/34/61 catalog counts while
retaining unqualified, unavailable and whole-producer-pending status. The three
page agreement diff artifacts are empty. The lead's final technical and writing
pass was then applied and the agreement checks remained empty.

Remaining producer gates are unchanged: realize the complete intended source,
verify the exact module, structured inspection and helper/data/import/relocation
closure, and specifically retain the corrected `do_wait` 16-byte jump table,
two relocations and corresponding 40-byte kpatch record. Final capture,
qualification, older-boot compatibility evidence, review and rollout authority
remain separate and pending.

## Coherent central candidate commit

The lead-granted four-path window started from exact head
`72e9b0205ef546838bfa848df8525117e43d1052`. The final writing pass changed no
producer or source input. It was checked against the actual descriptor and
series mappings before commit:

- the coverage and release-section CVE lists each contain the same 34 entries;
  their final text files both have SHA-256
  `c33b7691a927d217bca911c62400c91c550164a00e1489e5835db0f907056ac7`;
- the final page fix/patch/oracle map has SHA-256
  `871849ace67bb1fa3ac51e3339c29e6c32e65a9961db7a73df0eb94b0f3e0113`;
  and
- the coverage-list, release-list and fix-map comparison files are all empty.

The two adapted network coverage citations point to downstream commits
`ec9793c2279c5210a8f2d0191ef34c3891ac4e2b` and
`5c8e1987e80cff7ca6187c59d538a03802819334`, with their stable source commits
retained. The CVE-2026-99244 cell links both prerequisite source commits. The
human-facing PID-namespace patch list uses source order while the descriptor's
machine contract remains sorted. Link and table-field inspection, scoped
`git diff --check`, and the declared pinned Nixfmt 1.5.0 check all passed.

The ordinary Git-flake `nix develop .#vpsadminos --command mkdocs build
--strict` could not include the then-untracked central file, and the path-flake
development shell began realizing an unrelated large closure; neither attempt
produced a docs result. The already-declared MkDocs output was therefore used
directly:
`/nix/store/spqk66ymvmhynls96vj2cz39xagxqhg9-python3.13-mkdocs-1.6.1/bin/mkdocs
build --strict`. It completed successfully. The only messages were
informational navigation omissions for existing pages, not strict-build
warnings or errors.

Before commit, the exact staged set was:

- `docs/os/livepatches/6.12.113.md`;
- `os/livepatches/batches/6.12.113/2/default.nix`;
- `os/livepatches/batches/6.12.113/2/series.nix`; and
- `os/livepatches/batches/6.12.113/2/qualification/default.nix`.

The cached whitespace check passed. Mandatory Overcommit 0.76.0 ran with the
repository bundle, Ruby 3.4.12, RuboCop 1.75.8, pinned Nixfmt 1.5.0 and the
declared Git 2.54 output. A first direct invocation lacked Bundler's child
process setup and therefore selected an unrelated global RuboCop; it is not a
hook-pass receipt. The corrected environment added
`RUBYOPT=-rbundler/setup`, and the same run passed Nixfmt and RuboCop. The
commit invocation used that corrected environment; its pre-commit Nixfmt and
commit-message text-width, single-line-subject and trailing-period hooks all
passed.

The resulting logical commit is
`2c34e4cee0985c90b157b3a339d1e543d4e327c9`, subject
`livepatches: assemble 6.12.113.2 candidate`, with exact parent
`72e9b0205ef546838bfa848df8525117e43d1052`. Its diff is four files, 882
insertions and four deletions. Final file SHA-256 values are:

- target page:
  `fcbb80499c475383c71ebff47f74e5a683ae952a71418eb3dc4c7fa701558446`;
- central default:
  `93e67b2b48e69cdae520f16426ae7f34fe31348df30dc5970c75946bb16ea28a`;
- series:
  `84568039759fd486920b2e521c1eca66fa2d1e9b5879390075ee9a9862870070`;
  and
- qualification default:
  `b131f5e54ecb9b123fa41046c9cb84baa13c2bbcd9df4410b761674f77726ab8`.

The application index and worktree are clean after commit. No application
branch push occurred; the remote feature branch remains at
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. This commit introduces no schema
or runtime-state migration, generated update stream, native pin, deployment,
capture, VM run or rollout action. The four-path index window is released.

## D15 whole-branch history preparation

### Preflight and protected range

D15 started from the clean source-only head
`63db98eaa34a8cbe6b65e618e382e63c8f73844d`, tree
`691678f2e8ba81cf32ea78153cae4fb58b447230`. A fresh canonical SSH fetch
confirmed:

- `origin/staging` at
  `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`;
- the published feature ref at
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`; and
- both refs as ancestors of the old source head.

The exact old head is retained by both the existing isolated reqsk branch
`2026-11-18-livepatch-backport-process-reqsk` and dated local backup branch
`2026-11-19-livepatch-backport-process-pre-d15`. The published documentation
commit `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c` was used as the rebase boundary
and remains the identical commit object. No default, remote or Linux ref was
changed.

The unchanged `.overcommit.yml` has SHA-256
`a3678b6a7b551750a35b799c836ee28d8122d9d3d4ae0b1abfe90c728ebb3d93`.
The declared Overcommit 0.76.0 installation and configuration signature were
refreshed normally before rewriting. No hook was bypassed.

### Old commit disposition

The unpublished 18-commit range after `f44b7c0` was consolidated into nine
logical commits. Every later adaptation, compiler-closure correction and
metadata repair is folded into its owning source domain.

| Old commit(s) | Final commit | Disposition |
| --- | --- | --- |
| `d0633e192`, `93b226b69` | `e394d9d73` | Inherited NFS, generic-safety and actual-catalog stack compatibility combined with its catalog checks. |
| `51bb57856`, `c432ce29f` | `2e91175ef` | BPF source, qualification and final 15-function closure in one owner. |
| `a172016a5`, `756f2969b` | `ebe0aeee0` | Storage source, qualification and final emitted-caller metadata in one owner. |
| `8373ad23a`, `5fc9443dd` | `410e10975` | Network source, qualification, final closure and two line-preserving source adaptations in one owner. |
| `fdae607f7`, `67c4aa383`, `8b2a58231`, `e870e7e3c` | `16fc87707` | CORE source, pivot adaptation, emitted-parent metadata and complete PID-namespace prerequisite group in one owner. |
| `be850f6b0` | `8efa94fdb` | Retained as one meaningful cross-family supplied-stack qualification boundary. |
| `72e9b0205` | `77a47deb1` | Retained affected-target ordinary CI and process contract. |
| `2c34e4cee` | `acf6be335` | Retained coherent release-2 catalog, series, qualification selection and target-page assembly. |
| `540c2fee7`, `37f7fc063`, `63db98eaa` | `5ee218417` | Request-socket source, release-3/release-4 catalogs and serialized page combined into one staged-fix owner. |

The final complete series from the unchanged base is:

1. `f44b7c0bc` `docs: add security livepatch backport workflow`;
2. `e394d9d73` `livepatch: support stacked qualification catalogs`;
3. `2e91175ef` `livepatch: add selected BPF verifier fixes`;
4. `ebe0aeee0` `livepatch: add selected storage fixes`;
5. `410e10975` `livepatch: add selected network fixes`;
6. `16fc87707` `livepatch: add selected core fixes`;
7. `8efa94fdb` `livepatch: validate supplied qualification stacks`;
8. `77a47deb1` `ci: test affected livepatch targets`;
9. `acf6be335` `livepatch: assemble 6.12.113.2 candidate`; and
10. `5ee218417` `livepatch: add staged request-socket fixes`.

All rewritten subjects use the repository area convention. Every message line
is at most 80 characters. The network and CORE owners retain the original
`Assisted-by: LLM` credit from their folded adaptations. Each reword operation
ran the installed pre-commit Nixfmt hook and commit-message TextWidth,
SingleLineSubject and TrailingPeriod hooks. All hooks passed; TextWidth emitted
only its nonfatal 72-column warnings.

### Tree, patch and identity equivalence

The consolidated head is
`5ee2184176f6692a9e0e870f8ea8a9e24a51bd4f`. Its tree is exactly the old tree,
`691678f2e8ba81cf32ea78153cae4fb58b447230`. Direct old-to-new binary diff has
zero bytes. The full binary base-to-head diff SHA-256 is identical for both
ranges:
`571dd213aad96e11966622256551b552a4ce8afab8191bd6cfb397ce1d615b21`.
The 2,670-line range-diff has SHA-256
`999d4761b9e9679728f47aab003db9d30397db2f73c0675c3f7aae127e240631`.

Old and new Git tree manifests are identical for these protected scopes:

| Scope | Files | SHA-256 |
| --- | ---: | --- |
| `flake.lock` plus native target pin | 2 | `aea0fd003f6372a3aee205c5441caad235765fb57faddd08462ef76cbb00ba58` |
| Catalog and qualification libraries | 2 | `66358685d47eb71e4c54eeb5287e9c133448723f54d7c5020a23b5c022852fbb` |
| Livepatch producer tree | 27 | `3e7fed0460ee2554d209a5d21ed3b5bba4822c3103b0cada55b6636c03e1e2e4` |
| All release payloads | 42 | `a95b57f000aea20c901de7106bdcf5d70f2216139a540026de394d909fc886b6` |
| All fix descriptors | 38 | `49739834545a788a2457314911ca40766c07aba5457066438beac0f7a6321eac` |
| All oracle manifests | 38 | `4197b4390f634c57d1e2d1c61eb73eae244b355a012e7181b33273d0e8a858be` |
| Complete qualification trees | 115 | `c0de61c6a865c75a689b207ad491f49eeda17446fea6453165d999ebee9e338e` |
| Complete 6.12.113 batch tree | 203 | `79ba07c02018a7a2115452f7c36f8ebbf2b39486a9b12a37ffe3acb860471b58` |

`flake.lock` retains blob `37964be5ec958bea46963a26e801238755e1dafd`
from base through old and new heads. The native source/target catalog retains
blob `b8947c21a64a3c33d12d3f5b79b7ad069351aeca` and exact Linux source
`1dfea587406b7dd79973831d1677fb2418e5e9aa`.

### Frozen clean-head producer plan

Evaluation of the clean Git flake at exact consolidated head `5ee218417...`
reports `sourceRevision = 5ee2184176f6692a9e0e870f8ea8a9e24a51bd4f`.
The plan still has four contiguous releases, 38 active oracles, 76 coverage
tuples, eight generic profile/platform tuples and 84 plan/matrix rows. Its four
planned producer derivation and output paths exactly equal the D6 record:

| Release | Derivation | Output |
| --- | --- | --- |
| 6.12.113.1 | `/nix/store/v897k3kk4frl09qyllq3z1ldcix0v2n4-lp_612113_1_4e10860a4326-1.drv` | `/nix/store/mgwk91h5w92qpwmwlfs4a2aixqqqh351-lp_612113_1_4e10860a4326-1` |
| 6.12.113.2 | `/nix/store/2icf93igvkabd15lzxzg01m9h2swi3c2-lp_612113_2_3ae89ce3c476-1.drv` | `/nix/store/8dzaa6kpnzzgfd09zf3glf1qz4820l9g-lp_612113_2_3ae89ce3c476-1` |
| 6.12.113.3 | `/nix/store/4a15f04i0mxjma1rbw409c7c5709x9cd-lp_612113_3_730e93d99163-1.drv` | `/nix/store/2m64nl6qgaq8j2drfn0inh8jd5zl96q2-lp_612113_3_730e93d99163-1` |
| 6.12.113.4 | `/nix/store/zivk6dphf9msmcgxmp550lf7sv18nwkm-lp_612113_4_0ddbe9c2a474-1.drv` | `/nix/store/wwl7q537d0bfwh0f8h0pmbkl3b6y2iq1-lp_612113_4_0ddbe9c2a474-1` |

The corresponding direct derivation input-scope counts and normalized
SHA-256 values are:

| Release | Input derivations | Input sources | Scope SHA-256 |
| --- | ---: | ---: | --- |
| 6.12.113.1 | 34 | 5 | `e89f705a09b96f87548e6adccff29c9baa244fd46d79dbd9695f3288665521f9` |
| 6.12.113.2 | 34 | 42 | `7411ec4dae9acf1a01feb23d16f1bba1de066241d4d3f3f48b334d0021d43c12` |
| 6.12.113.3 | 34 | 6 | `7636bd7ffaa56babdf3a53e7646dbdedade0fa71307ad288ba4a773a29eab3e2` |
| 6.12.113.4 | 34 | 5 | `cc3668aee17f2eb4005eee46a3bbbe48644bda00fb07e9fbf7285de8cc19a6f6` |

This was evaluation and derivation inspection only. None of the four producers
or outputs was realized. The only provenance difference is the truthful plan
`sourceRevision`, which now names the tree-equivalent consolidated Git head;
all producer derivation, output and direct input identities remain unchanged.

One initial plan-summary query asked for `producerAttr` on a release record,
where that field does not exist. The corrected query reads it from set members
and produced the exact result above; the failed query changed no input and is
not a verification result.

## D15 retained follow-up: D17 fold and final source freeze

### Protected revisions and logical history

This follow-up started from accepted D17 head
`81b4a749b7f8541693da9980d440740c80df24e2`, tree
`c25a6cc06c975fa2ce558d182989c8dd5c2ef60d`, on top of D15 head
`5ee2184176f6692a9e0e870f8ea8a9e24a51bd4f`. A fresh SSH preflight still
reported `origin/staging` at
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf` and the published feature ref at
unchanged `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. Both remain ancestors of
the local candidate. The exact D17 range is retained by dated local backup
branch `2026-11-19-livepatch-backport-process-pre-d17-fold` at `81b4a749...`.

The D17 descriptor and payload were folded into the logical network owner. Its
target-page source, status and focused-admission prose were folded into the
existing final page owner, after the release-3 and release-4 page context it
depends on. Intermediate reconstructed head
`c88993fb674349aaf9e922599b62459525462693` had exact tree
`c25a6cc06c975fa2ce558d182989c8dd5c2ef60d`. Direct old-D17-to-intermediate
diff was empty. The base-to-head binary diff SHA-256 was identical at both
heads:
`cd033a24df86735d87a22151c5f7853b571bb08573a28eddcbf8672d956e1d78`.
This proves the history-only reconstruction before the intentional replay-
backed page refresh.

The clean final source head H is
`20dbed78efd62fc0cb2e7c355d228821d776d7e3`, tree
`3d474c6ac128df3448b4ea9e0573017eaea8ec9b`. The only tree delta from accepted
D17 is the authorized eight-line-addition/eight-line-removal target-page
refresh: it replaces the pending replay statement with the verified 38-payload
tree and restores the complete ordered application record as accepted evidence.
Its exact diff has SHA-256
`2b4af6fecd655e1833be3930cad54d066afa8b5f1c25d6ce7eca2b58620df429`.

The complete final series is:

1. `f44b7c0bc` `docs: add security livepatch backport workflow`;
2. `e394d9d73` `livepatch: support stacked qualification catalogs`;
3. `2e91175ef` `livepatch: add selected BPF verifier fixes`;
4. `ebe0aeee0` `livepatch: add selected storage fixes`;
5. `1167be50c` `livepatch: add selected network fixes`;
6. `23b324cfc` `livepatch: add selected core fixes`;
7. `518fbb419` `livepatch: validate supplied qualification stacks`;
8. `59e610558` `ci: test affected livepatch targets`;
9. `40c5f7e33` `livepatch: assemble 6.12.113.2 candidate`; and
10. `20dbed78e` `livepatch: add staged request-socket fixes`.

The first four commits through storage are unchanged. D17 source commit
`81b4a749b` is represented by the network owner `1167be50c`; its page portion
and the subsequent verified-tree wording are represented by `20dbed78e`.
Downstream commit objects changed only because their network-parent identity
changed. No fixup, WIP or separate caused-repair commit remains. The final
old-D17-to-new range-diff has 207 lines and SHA-256
`13f7d654ae5d4d0f767884b9a4711f9b267041c1fb2ec799326172a06da4894a`.

The base-to-H diff is 214 paths, 15,693 insertions and 304 deletions. It still
contains no schema or data migration, persisted-state format, native kernel
pin, lockfile or generated dependency update stream. The published first docs
commit is unchanged. No later application head has been published, qualified,
deployed or externally consumed. The historical release-1 receipt remains
outside the rewritten range. The intentional future development-short and
release selector boundary is not part of this source history.

### Complete release-2 source replay

One isolated shared-object replay clone initialized its own index from exact
native source `1dfea587406b7dd79973831d1677fb2418e5e9aa`. It applied all 38
release-2 payloads in catalog order with
`git apply --cached --verbose --whitespace=error-all`. All applications
completed without rejection or whitespace failure. The flat patch directory
and ordered series agree exactly, and target-based cached `git diff --check`
is empty.

The final source tree is
`3c494d92dccb9ac70a37a638d27f540c40f9e64d`, changing the same 31 paths as the
accepted pre-D17 replay with 472 insertions and 193 deletions. The sole D17
tree delta is `net/ipv4/metrics.c`, four insertions and one deletion. The only
changed header remains `include/net/gso.h`. The complete changed-path list has
SHA-256 `6d5a472c495cd9e4526af9058e3c32f7b16572e17c7a3e410cff8a5dfd2c4a7c`;
the one-header list retains SHA-256
`d53aa41c3b73c9203b20d826f91891854160db810f0b05b6bbe48164af60594b`.
Its intersection with D6's frozen 865-path request-socket dependency union
`2fd52a4d...` is empty. The accepted D6 object reuse boundary therefore remains
valid for the complete final release-2 source delta; this is not module,
inspection or runtime evidence.

Replay artifacts are retained under the absolute directory
`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.d15-d17-source-replay.wijIcP/`:

- ordered series JSON:
  `57bcfc39f2c89374f6a149d1ab4d18b9df4bc348f68bf7eea844dcb9143e40e3`;
- payload/source/hash ledger:
  `33bb3a0d24af11fe092440ebe3d79f4a8cd5aa530486f0975b9d066c2b6c47be`;
- application log:
  `e26f2140393a1005a73d3ba4a23597636e3b39769ad7e96e8525d44dbc2ff07c`;
- target statistic:
  `2f48c158e943c2744ef44dda59f92495a28945f071164b3ab2927902e6bd0c98`;
- result-tree record:
  `ed3c217d122ed40b98e67333dc28aec558ffe49aa577f968621933a6f8dcac67`;
- empty target whitespace result and patch-membership diff; and
- empty request-socket dependency intersection.

The D17 payload at series position 31 has exact SHA-256
`ec36eb6a3c7b615206fc5f60cac377808ecbb2d72f66e54ef39e0a81fe87a259`
and downstream source authority
`vpsfreecz/linux@f62db2f88d7bd211a7eb95aae4ad55d89ff0d206`. The exact page,
descriptor and payload file SHA-256 values at H are, respectively,
`ba6241ee0c368aaf6c640b2c8b6a60f212691601c8be7dbfb8ceb5faa1ae30f9`,
`3641ac52f0bae33aaf6cb42e9778a9297cbd8c262860ca82a383f7810132aabd`
and the payload hash above.

### Final source-bound catalog and producer topology

The clean Git-flake plan at H has source revision exactly
`20dbed78efd62fc0cb2e7c355d228821d776d7e3`. It contains four contiguous
members, 38 active oracles, 76 coverage tuples, eight generic tuples and 84
plan and matrix rows. Catalog normalization agrees with every plan member's
fix and oracle IDs. The four releases normalize as follows:

| Release | Fixes | Payloads | Oracles | Unique expected functions |
| --- | ---: | ---: | ---: | ---: |
| `6.12.113.1` | 1 | 1 | 1 | 3 |
| `6.12.113.2` | 34 | 38 | 34 | 61 |
| `6.12.113.3` | 2 | 2 | 2 | 5 |
| `6.12.113.4` | 1 | 1 | 1 | 2 |

All 71 expected function keys are unique. The plan/catalog membership diff is
empty. Absolute evaluation artifacts are under
`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.d15-d17-topology.BYitUx/`:

- `plan.json`, SHA-256
  `abb8670f6bb536d0579b91ad83778ba0caad4d15e3dd940fe907707f2fc676f0`;
- `matrix.json`, SHA-256
  `c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`;
- `catalog.json`, SHA-256
  `57ad8f7b4c15cbb0034cdac403769635a288946252255f15c62fd50622d771ab`;
  and
- `producers.tsv`, SHA-256
  `88f16f98f47f8320714245d72bf2f33e6f952cfc698c73290a9576811dc6bf60`.

Planned producer identities are:

| Release | Derivation | Output |
| --- | --- | --- |
| `6.12.113.1` | `/nix/store/v897k3kk4frl09qyllq3z1ldcix0v2n4-lp_612113_1_4e10860a4326-1.drv` | `/nix/store/mgwk91h5w92qpwmwlfs4a2aixqqqh351-lp_612113_1_4e10860a4326-1` |
| `6.12.113.2` | `/nix/store/8akqi6jl7igvwi6b3jvm6a9g4ramk8zm-lp_612113_2_afcd655449a9-1.drv` | `/nix/store/4d1q7z3s8cns524r0v6gyq5dhajq3y62-lp_612113_2_afcd655449a9-1` |
| `6.12.113.3` | `/nix/store/y7g2fhqcifnqgy8s07zz557g88s97b81-lp_612113_3_b71ceb2c867f-1.drv` | `/nix/store/bigdlmy24kin2zwkj1bw48jibc0c3hd1-lp_612113_3_b71ceb2c867f-1` |
| `6.12.113.4` | `/nix/store/wrmzy88c6phsa435cm8smwhvbmrsx0ic-lp_612113_4_7ee2ede6bd9f-1.drv` | `/nix/store/3mkgwn1sakd86qals6m45bkcvjb25k4h-lp_612113_4_7ee2ede6bd9f-1` |

The exact sorted direct-reference scopes are:

| Release | Input derivations | Input sources | D15 reference-list SHA-256 | H reference-list SHA-256 |
| --- | ---: | ---: | --- | --- |
| `6.12.113.1` | 34 | 5 | `e462d42a1f3b1a50d7d6dc42c0dfcd850196776106b42ff5e09170b7ce0d612d` | `e462d42a1f3b1a50d7d6dc42c0dfcd850196776106b42ff5e09170b7ce0d612d` |
| `6.12.113.2` | 34 | 42 | `4b53de54eb5ffa9d268e58277ad93017d69678d2cfa21515a368dcf66ad47246` | `4b2c3fbdafc52efe3562a8a484ea6599451772dd87d93d5535aa7306de16bd8b` |
| `6.12.113.3` | 34 | 6 | `2a66227f103ffe38b2326e0bfd01606add270aba456b20f26813e44e676d4aff` | `2db677d7625d8ed2e9fe8a494889e5504e251a8990f5b1749012f3aae4fee74f` |
| `6.12.113.4` | 34 | 5 | `5a079514720dc08a01ba9e0015e3ee0495171e909aecc6a74200b101162ac62c` | `08d5cd9d0ecc7db229757703654778bac15e871a6bd7238340404bd324b9e937` |

Release 1 is byte-for-byte identical to the D15 derivation, output and direct
input scope. Release 2 changes as required by the D17 payload, source authority
and producer digest. Releases 3 and 4 are not reused: their own payloads,
expected functions, producer digests and normalized semantic manifests are
unchanged, but their module/input identities truthfully cascade from the new
release-2 lineage identity. Normalized release-3 and release-4 manifest diffs
are empty after removing only module/input names and lineage digest fields.
Every release retains the D15 direct input cardinality: 34 derivations and,
respectively, 5, 42, 6 and 5 direct source inputs. None of these derivations or
outputs was realized.

`flake.lock` remains blob `37964be5ec958bea46963a26e801238755e1dafd`
with SHA-256 `4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`.
The native target catalog remains blob
`b8947c21a64a3c33d12d3f5b79b7ad069351aeca`, selecting exact source
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. The source status record is empty,
so the plan and paths above bind the clean H rather than a working tree.

### Affected checks and remaining gates

The page's 34 release-2 fix/patch/oracle mappings and 34 coverage CVEs agree
with the normalized catalog. Both comparison artifacts are empty. Scoped
whitespace checks passed. The declared direct MkDocs 1.6.1 tool completed
`mkdocs build --strict`; its only output was the existing informational list of
pages outside navigation. Mandatory declared Overcommit 0.76.0 Nixfmt,
RuboCop, subject, text-width and trailing-period hooks passed for the final
network and page owners. TextWidth emitted only its accepted nonfatal
72-column warnings. Every final commit-message line is at most 80 characters.

No aggregate, producer, reference link, kernel, module, structured inspection,
capture, prebuild, VM, CI, publication, deployment or lifecycle action was run.
D5 artifact work remains parked. Complete module closure, helper/data/import/
CRC/relocation inspection, the `do_wait` jump-table/KLP record, E1 final-H
metadata, affected aggregate, independent review and both qualification phases
remain pending.

### Migration, update and external-use conclusion

The complete 214-path final diff contains no schema or data migration, native
kernel pin, lockfile update, generated dependency update, persisted-state
format or repeated input/channel update stream. No post-`f44b7c0` application
head was published, qualified, deployed or externally consumed. The historical
release-1 receipt at `cf062322` is outside this rewritten range and remains
unchanged. The intended future development-short and release selector revisions
have not been created and therefore are not part of this consolidation.

D16 confirmed the CVE-2026-99298 extack module-data lifetime limitation after
the original D15 tree-equivalence checkpoint. D17's correction is now folded
into the logical network owner at final H `20dbed78...`. E1 final inventory,
complete producer inspection, aggregate checks, review, capture and VM
campaigns remain pending; the D17 source-correction dependency itself is
resolved.

## H2 artifact phase-0 preflight

This preflight is bound to clean application head
`481a76bc47345f34194ee8a4e5029c19eaf665b8`, tree
`a57beca1c8949501955b4471f61df19c69d2d4ef`. It uses owner1's immutable H2
topology under `.e1-final-h2-topology.EppusA/`: plan SHA-256
`d6194175fca4f708ee6ee930bc9e71481d2a09cef8c2aaa067c94153e00e5fa2`,
matrix `c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`,
catalog `57ad8f7b4c15cbb0034cdac403769635a288946252255f15c62fd50622d771ab`,
and producers `88f16f98f47f8320714245d72bf2f33e6f952cfc698c73290a9576811dc6bf60`.
The recorded source revision and application head equal H2 and the status
record is empty.

One explicit four-release `nix build --dry-run --no-link` completed in 16.3
seconds with exit status 0. It realized no producer, kernel, reference link or
module. Evaluation copied one Nixpkgs source from the configured cache. The
prospective graph contained 14 builds: small builder/Python inputs, generated
manifest/header/expected-inspection inputs for releases 2 through 4, and those
three producer derivations. It proposed 17 small tool downloads totalling 2.5
MiB compressed and 9.1 MiB unpacked. It did not propose the native kernel,
configured kernel, source, compiler, kpatch-build, ZFS integration or an
unrelated kernel derivation. The log is
`.d5-artifact-preflight.i8jUCJ/dry-run.log`, SHA-256
`05bcc2f49276523a0a339cbff7eafa313c3c04e1d725f84c9e4ab7b5d59c179c`.
No process or watcher remains.

The dry evaluation restored derivation metadata that had previously been
garbage-collected. Release 1's derivation and output are valid. The release 2,
3 and 4 derivations are valid but their outputs do not exist. Release 1 has an
older external GC root; releases 2 through 4 have no root. No new root was
created. Exact validity, root, direct-reference and transitive-requisite lists
are retained in `.d5-artifact-preflight.i8jUCJ/`; their principal SHA-256
values are:

| Record | Release 1 | Release 2 | Release 3 | Release 4 |
| --- | --- | --- | --- | --- |
| Direct references | `e462d42a1f3b...` | `4b2c3fbdafc5...` | `2db677d7625d...` | `08d5cd9d0ecc...` |
| Requisites | `75338395ce57...` | `ad0e557e057d...` | `2bd425a9da51...` | `3a683ba1d82d...` |
| Direct/requisite counts | 39 / 1869 | 76 / 1906 | 40 / 1870 | 39 / 1869 |

The complete validity table has SHA-256
`8c97ca86aeedec319c752cf0f8b0f42a14ff386c2da6762dd9aa8b3dc0ea79df`;
the root table has SHA-256
`1dd3f4506c2d0171fc1ca93cadcc2f5d27d637b774d3d55a79491076cf1d3727`.
Because unrooted derivation metadata can disappear again, the future build
must revalidate the exact H2 derivation and input paths and create an explicit
artifact-evidence out-link. Cache presence is not assumed.

### Producer inputs and reference authority

All four producers share 35 direct references. Release 2 adds its 38 payload
inputs and three generated inputs. Its exact configured inputs are present:
native source tarball for `1dfea587406b7dd79973831d1677fb2418e5e9aa`,
Linux `6.12.113` development tree, config, GCC 15.3 wrapper, pinned
kpatch-build, ZFS builtin-source integration, repository inspector, framework
patch, configured `vmlinux`, full `Module.symvers`, and `scripts/module.lds`.
Only the small generated release-2 header, manifest and expected-inspection
outputs are absent and appear in the dry graph. The exact role and validity
records have SHA-256 `28636a65a2c98103197bc9cfc69ce38d02402ea299de6a9842f418af5c67494d`
and `ae4d4fd7fc4c128f30b2273117262d26eb991cea683d75735ee575e9ae434a36`.

The producer copies the configured kernel development tree and then installs
that tree's full `Module.symvers` and `scripts/module.lds`. The configured
symvers has 24,119 records: 11,653 for `vmlinux` and 1,387 for ZFS modules.
The ZFS integration input supplies builtin source layout through
`copy-builtin`; its own build `Module.symvers` is empty and is not the version
authority. The configured kernel development tree is therefore the sole
full/builtin symbol-version and reference-input authority. The target config
selects `CONFIG_ZFS=m`; source integration still makes original and patched
producer builds use the configured target's source composition. No native
kernel rebuild is expected from the current dry graph.

The producer builds original and patched configured objects for 17 release-2
targets, invokes pinned kpatch-build in non-replace mode against the configured
`vmlinux`, and runs the repository inspector in its check phase. A successful
derivation must emit and inspect the module plus build log, changed objects,
diff objects, closure, manifest, generated header, framework and exact expected
inspection. The inspector requires a 64-bit unstripped livepatch module and
checks the exact function/object/sympos set, `.klp.sym.*` imports,
`.klp.rela.*` relocations, callbacks, state records, framework carrier, module
identity, vermagic, signature and non-replace behavior. It rejects missing or
extra functions, skipped changed objects, shadow imports and closure mismatch.
Expected source metadata is not treated as emitted artifact evidence.

### Required structured inspection

The first complete release-2 result must establish all 61 expected redirects
and reconcile actual helpers, data, imports, CRCs, relocations and symbol
positions. In particular it must:

- correlate the bridge-local `br_multicast_find_del_pg.part.0` helper and its
  native/static data relocations without treating it as a redirect;
- prove the D17 `ip_fib_metrics_init` caller-owned message buffer, native old
  messages, formatting-helper CRC/import resolution and absence of an escaping
  module-data message pointer;
- preserve `do_wait`'s 16-byte `__jump_table`, two relocations and matching
  40-byte livepatch record;
- resolve the 15-function BPF group and its 11 retained version/CRC warnings
  through actual imports and relocations, without reviving stale source-level
  function names; and
- establish all common framework callbacks/state, target module names,
  vermagic and exact non-replace closure.

Release 3 then must establish exactly its five reqsk redirects, and release 4
exactly its two redirects, including their lineage, framework, helper/data,
import and relocation closure. The earlier native-object CDO observations are
input evidence only and do not replace complete module inspection.

### Released-build handoff

When the artifact phase is separately released and H2 is still authoritative,
the first new realization should be the exact immutable release-2 derivation
`/nix/store/8akqi6jl7igvwi6b3jvm6a9g4ramk8zm-lp_612113_2_afcd655449a9-1.drv`,
output
`/nix/store/4d1q7z3s8cns524r0v6gyq5dhajq3y62-lp_612113_2_afcd655449a9-1`,
with a new explicit out-link below the artifact evidence directory. Release 1
is already present and rooted; it should be identity-checked, not rebuilt.
Budget 10 to 30 minutes for release 2, with an activity-based reassessment at
10 minutes; the duration is uncertain and cache presence is not assumed.

Before starting, recheck the clean source revision, exact planned derivation,
input validity and a fresh dry graph. Stop before realization if H changed, an
input is missing, or the graph requests a native/configured/unrelated kernel
derivation not present in this preflight. Run the one producer under a fresh
Luna/low native watcher as required by `dev-session-monitor`, retaining its
single execution handle and visible parent fallback. Do not start a duplicate
build if the handle is lost. On any producer or check-phase failure, retain the
log/output boundary and stop; diagnose before any retry or release-3/4 build.
On success, inspect the structured output and the obligations above before
serially considering release 3 and release 4. No output is a qualification,
capture, runtime, activation or rollout receipt.

This phase ran no producer, reference link, kernel, module, capture, verify,
prebuild, VM, CI, push, deployment or lifecycle operation. Artifact work is
parked again pending the lead's separate release after terminal E1 checks.

## Final-H release-2 artifact attempt

The separately released phase-1 attempt is bound to clean application head
`b17e2983f129646b99624f176b7fb850c05ce6ce`, tree
`4832567b76dd396089d7f0f520f2be676e66d2c7`. The authoritative topology is
`.r1-final-h-topology.b17e2983/`: plan SHA-256
`0accc661bb6060cd163959c2dfc405c02eb0e2fc352f10f49abe88d6d634ee24`,
producer table `88f16f98f47f8320714245d72bf2f33e6f952cfc698c73290a9576811dc6bf60`,
and topology manifest
`29ef771639e84fbb1006c62b3e3eef37c0430beebd37d0e20a398dfeb54d73c1`.
The plan source revision, application head and empty status record agree.

The first identity check was accidentally run from the workspace root and
correctly refused because that directory has no current session binding. It
started no graph, watcher or build. Repeating the required check once from the
canonical tracking directory returned the exact session slug; both optional
environment markers were absent, and the retained roster confirmed
`implementer0` with `workspace_write`. No prior operation survived.

### Preflight and operation receipt

Garbage collection had removed the exact release-2 derivation, 38 payload
copies and three generated metadata derivations. A single final-H dry graph
restored them in 16 seconds. It requested only the exact producer, generated
header/manifest/expected-inspection, two small build-environment derivations,
and 17 known small tool downloads. It did not request a separate native,
configured or unrelated kernel derivation. The exact derivation then existed,
its output did not, and all 76 direct inputs in the immutable topology were
valid. The dry-run record is
`.d5-release2-artifact.b17e2983/release2-dry-run.log`, SHA-256
`7e09bdd1970ee55c44c6ec8dc07284d000a59a70eb322686c5964e01b1d1cc69`.

One fresh Luna/low native watcher ran exactly:

```text
nix build -L --keep-failed \
  --out-link .d5-release2-artifact.b17e2983/release2-result \
  /nix/store/8akqi6jl7igvwi6b3jvm6a9g4ramk8zm-lp_612113_2_afcd655449a9-1.drv^out
```

The sole exec session was `92204`. It completed with exit status 1 after 1,648
seconds. The watcher accounted for the session and all its own cells; no
operation-owned process remains. The complete outer log is
`.d5-release2-artifact.b17e2983/release2-build.log`, 13,647 lines and 1,035,161
bytes, SHA-256
`fb2f7b739d775d406cd208b60d925be7ea302b2b617b82f17d2f0a4fa715726a`.
Status and elapsed records have SHA-256 values
`4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865`
and `4f484ef77d74132038b6abea88ababd5de354eddb902bdae78af4269d11299cf`.
The failed build directory is retained by Nix at
`/nix/var/nix/builds/nix-3866449-445769284/build`. There is no output or result
out-link to root because the derivation failed. Selected immutable evidence was
copied to `.d5-release2-artifact.b17e2983/failed-build-evidence/` instead; it is
116 MiB and includes the module, both inspection JSON files, the complete
76,759,108-byte kpatch build log, changed-object list, all 30 emitted diff
objects, generated inputs, and the relevant original/patched filter objects.

### Terminal check-phase failure

Both configured source compilations, the 17 requested targets, kpatch diff
objects and the release-2 module were emitted. The repository inspector then
ran and rejected the artifact. This is a check-phase failure, not a compiler or
module-link failure. `closure.json` is false with exactly four mismatch groups:

| Field | Actual | Expected | Result |
| --- | ---: | ---: | --- |
| Functions | 61 | 61 | same object/symbol set; 41 symbol positions differ |
| Imports | 359 | 0 | expected metadata absent |
| Relocation sections | 7 | 0 | expected metadata absent |
| Skipped changed objects | 1 | 0 | forbidden `net/core/filter.o` skip |

The function-key diff with symbol positions removed is empty, SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
The artifact reports 20 global redirects at symbol position zero and 41 local
redirects at symbol position one. All 61 authored tuples had position zero, so
the exact 41-row correction set is retained in
`function-sympos-mismatches.tsv`, SHA-256
`f469dbc58b6adf7f7012b6efe5341abaa01711bac1ce9e921a895a809d3d3e08`.
This is real emitted livepatch symbol-position data; target symbol uniqueness
did not make local livepatch symbols position zero.

The actual 359 `.klp.sym.*` imports and seven relocation sections are retained
in `actual-imports.txt` and `actual-relocations.txt`, SHA-256
`b8ec92233c58ccbf30684aae367efc03dd1ed3201fdabdb9b90e913e0f99498f`
and `02ee9e5fca0350575c65d4c1ba10fab6044ae3c2f96e1a9623e0f4777f78b12e`.
There are no shadow imports. The seven sections are bridge, Ceph, libceph,
nf_conntrack and vmlinux text, plus vmlinux static-call and jump-table
relocations. The final module has 220 ordinary modversion records; every one
has exactly one full configured `Module.symvers` row with the identical CRC.
The comparison is empty of failures and has SHA-256
`1f3ca598574a6c7a59c6a14584273f2f19f4c47b35e3e5be36ffa8e3b65c0b45`.

The producer logged the same 11 BPF/XDP version-disagreement symbols seen in
the earlier focused evidence. None is an undefined or livepatch import in the
final module, because all originate in the skipped `net/core/filter.o`. They do
not create a final module CRC mismatch, but neither do they prove the skipped
object safe. The exact warning list has SHA-256
`8199276bfa023c839972f00cff1925a7517d0f70e836183f8f44049db5a14363`.

`net/core/filter.c` is not a selected changed source path, but its compilation
depends on the sole changed header, `include/net/gso.h`. The original and
patched objects differ by eight bytes and have SHA-256 values
`aa3ba0d7f3b5ffd27ab245db0027413a79405e6822169d10d9f0f3a8da8e243f`
and `4c1c514f5dbb9bdd7c4aff90d171fb7cba2a1b7dc9280a61446e1725f556ac83`.
Their symbol tables are byte-identical as rendered. Their section-table diff
shows only a three-byte `.debug_loclists` size increase and the resulting file
offset shifts. After exact-toolchain `objcopy --strip-debug`, both objects are
byte-identical at SHA-256
`260a92e7c638eeaad2cb502a6fe46c2d64684266d3f0305d74e6e1abc3832733`.
Nevertheless, kpatch-build explicitly skipped the object and the inspector
correctly refused that skip. This evidence cannot replace an admitted object or
authorize weakening the forbidden-skip check.

### Partial artifact facts retained from the failed result

The uninstalled module is
`lp_612113_2_afcd655449a9.ko`, SHA-256
`0514ceee7ab75f2d2827add3a71a6ec77b6ce27ccca771249d89b1ee43eb8ff1`.
It is an unstripped 64-bit livepatch module named
`lp_612113_2_afcd655449a9`, with non-replace requested, vermagic
`6.12.113 SMP preempt mod_unload modversions`, the three release-2 uname
callbacks, the expected state record and sentinel, and no signature. The
framework carrier is present in `kernel/bpf/core.o`; it contributes no
replacement function. These facts are diagnostic only because closure failed.

The retained emitted objects also establish the following limited facts:

- all 17 configured targets are recorded in `targets.txt`, SHA-256
  `7c6a73a38727fe16e7c9588130cf18484453d6ddb700aaa312103cf6a19bd0e6`;
- the bridge diff object bundles local helper
  `br_multicast_find_del_pg.part.0` and caller relocations without listing it as
  a redirect;
- the libceph diff object bundles local helper `__ceph_x_decrypt`; both
  `ceph_x_decrypt` and `ceph_x_add_authorizer_challenge` relocate to it, while
  only the two existing callers are redirects;
- the metrics diff object contains only the new 35-byte message and format,
  imports native `__msg.0` through `__msg.3` at positions 37, 38, 29 and 26,
  and imports ordinary `snprintf` with the configured CRC. None of the four old
  message strings is copied into module data;
- the `do_wait` diff object retains a 16-byte `__jump_table`, exactly two
  relocations to `do_wait+0x17` and `do_wait+0xc8`, and a 56-byte function
  record. Its `__jump_table`, 40-byte-entry `.kpatch.relocations` and
  `.kpatch.symbols` contents are byte-identical to the accepted focused output;
  the three-section comparison has SHA-256
  `782c60405bb3bb2ff10111fc9b723d2a09ea80ec728e17a35b9770735472ff14`;
  and
- the exact 61 function keys include the complete 15-function BPF group.

The raw bridge, Ceph, metrics and `do_wait` receipts have SHA-256 values
`55a804e15558caa228d37d9bc63e16869221c27af2c05dcec078ecb35a699570`,
`1367045721a03dc1df03ec762adeaec2274c180085ec6a1ea8b4519ed8586d49`,
`a346e2bfdaa0f036bd36f99696bad71a52b19fbc9bac9de295af490cba9d46ae`,
and `1e33fe6bfff9f2ec884e47a09e61d3305698f6904ecd0255c1fc62361d96a01a`.

### Correction boundary and remaining gates

No retry is authorized or justified with unchanged inputs. Before another
release-2 producer, the source package needs an accepted correction that:

1. records the 41 emitted local-symbol positions rather than the provisional
   all-zero positions;
2. records and reviews the exact import and relocation expectations; and
3. obtains producer admission for the debug-only `net/core/filter.o` change
   without bypassing or weakening the inspector.

The retained evidence does not choose whether the last correction belongs in
source adaptation or producer handling. It does prove that simply accepting an
uninspected skipped object is not sufficient. Any correction changes producer
inputs and therefore requires a fresh exact derivation and the affected review
before one new producer attempt.

There is no successful store output, installed artifact, complete closure,
capture, verify, prebuild, VM, CI, runtime, activation or qualification claim.
Releases 3 and 4 were not started. No source, application index, Git history,
remote, deployment or lifecycle state changed. Final H remains clean and exact.

## D18 artifact-metadata correction candidate

This section records the source candidate prepared after the terminal
release-2 artifact failure. It does not promote the failed module or record a
successful replacement artifact. The application base remains
`b17e2983f129646b99624f176b7fb850c05ce6ce`; the candidate is unstaged and
awaits the lead's final writing pass, commit window and affected-lane review.

### Retained-object admission prerequisite

The prerequisite used the retained, unstripped original and patched objects,
the pinned producer `create-diff-object`, the saved producer environment and
empty Linux 6.12 CDO flags. Its fifth positional argument was the patched
built-in `/build/src/Module.symvers`, with 11,973 unique symbols and SHA-256
`0b587f815a8f838255d73a4a84dd3b4f46f69583ad8365249a18b9ab38e30dae`.
The full configured 24,119-symbol authority, SHA-256
`fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`,
remained a separate CRC/reference input and was not substituted into the CDO
call.

`net/core/filter.o` returned the required status 3, wrote an empty log and
emitted no output. The genuinely changed `net/core/gso.o` control used the
same invocation shape, returned status 0, reported only changed function
`__skb_gso_segment` and emitted a 431,240-byte object with SHA-256
`c4a123fd3379151e15d8b624841377fa5433fa26472c0cb2d8b001eb46949019`.
The receipt is
`.d5-release2-artifact.b17e2983/d18-cdo-probe.7YNGSj/receipt.tsv`, SHA-256
`b156ad5b33a3c4154930af296f3f43ed63d416247834d3aabbc6d65d85291652`.
No source compilation, link or producer rerun occurred.

Only after that prerequisite passed, the candidate removed `filter.o` from
the producer's early-continue list and the inspector's legacy forbidden list.
The remaining four lists are identical and still refuse
`kernel/trace/ring_buffer.o`, `net/bpf/test_run.o`,
`kernel/bpf/helpers.o` and
`drivers/net/ethernet/chelsio/cxgb4/t4_hw.o`. Their sorted list has SHA-256
`8656ee6a57f132e7a0320a595c697b09bb5bb7fb1206703525ead4b912ce1730`;
the parity diff is empty.

### Normalized metadata and ownership

The release-2 catalog still contains 34 fixes, 38 payloads and 34 oracle
manifests. It now normalizes to the exact retained emitted inventory:

- 61 replacement functions, 20 global symbols at position zero and 41 local
  symbols at position one;
- 359 imports; and
- seven relocation sections.

The normalized and retained function lists are byte-identical at SHA-256
`d084c5288fc186a539912e309a93a79f65c58a5c22b9d2e07f76795aa2eb5ad8`.
The function, import and relocation diffs are empty; the normalized import and
relocation lists retain the diagnostic SHA-256 values
`b8ec92233c58ccbf30684aae367efc03dd1ed3201fdabdb9b90e913e0f99498f`
and `02ee9e5fca0350575c65d4c1ba10fab6044ae3c2f96e1a9623e0f4777f78b12e`.
Exactly 23 release-2 descriptors own local tuples. Descriptor ownership union
equals the central expectation, and all four BPF fixes retain the same complete
15-function position-one group. Release 3 changes only
`vmlinux:reqsk_timer_handler` to position one in its central expectation and
both owning descriptors; its four other functions and both release-4 functions
remain global at position zero.

The pinned Nixfmt check passed over the 28 affected Nix files. The exact kpatch
patch parses as seven insertions, scoped `git diff --check` passes, and the
existing inspector suite passes all 18 tests. A small dry graph for only the
current expected-inspection JSON and declared Python/pyelftools environment
contained three small derivations and seven small cached inputs; realizing
those check inputs took four seconds and did not request a kernel or producer.

A diagnostic run of the unchanged inspector against the retained rejected
module passes the corrected 61/359/7 closure after replacing only the expected
module name with the retained module's old digest-derived name. Its closure
file has SHA-256
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`
and records `matches: true` with no mismatch. This is a bounded consistency
check, not current artifact evidence: changing kpatch inputs changes the real
module name and requires a fresh producer and full structured inspection.

The declared direct MkDocs 1.6.1 tool completed `mkdocs build --strict`. Its
only output besides build progress was the existing informational list of
pages outside navigation. No warning or error was emitted.

The page still lists exactly 34 release-2 fix rows. Its fix, patch and oracle
map is byte-identical to the accepted catalog-backed map at SHA-256
`34822db23dd75e8c7d0600d58b575ae007312ac38cfe194018804d61931ad200`;
the comparison is empty. The position changes and shared-group prose match the
normalized central and descriptor tuples described above.

### Planned producer cascade

The unversioned working-tree plan, catalog and producer table are under
`.d18-candidate.xZRGwb/`, with SHA-256 values
`a2f9a2a417fd54b97e5554ebaeac04c1056aab0406f91729bd0149514ed0cb43`,
`ca9530501e1bf61719fb66f25d852a78d14a18127b6170ae4f05b1f7c6288e51`
and `80bc45d661f973af971795a78c0f06b03a3bc22b27c88b53ebf757fb42a8477c`.
It truthfully reports `sourceRevision=unversioned`; it is not a capture or
clean-commit receipt.

All four planned producer derivations and outputs change because the kpatch
package is an input to every release, and each release regenerates its build
header, manifest and expected-inspection input. The direct input cardinalities
remain 39, 76, 40 and 39. Each list replaces exactly four entries: kpatch plus
the three generated metadata derivations. Those changes induce the new producer
identity. Payload inputs, native source, configured kernel, toolchain and lock
inputs otherwise remain unchanged. The new planned tuples are:

| Release | Derivation | Output |
| --- | --- | --- |
| `6.12.113.1` | `/nix/store/p9b8m1s778nw0qcl9a16nqvif7l9ycp2-lp_612113_1_2d14a62c076c-1.drv` | `/nix/store/z0m71g4h30kq47l2zqsx5vi34sr9fpmw-lp_612113_1_2d14a62c076c-1` |
| `6.12.113.2` | `/nix/store/qh6i9miyyfbmdfk6zyxpjxd47bkgvnyr-lp_612113_2_80746ed8b4e2-1.drv` | `/nix/store/chwznsq0yckr5jb860q4b638dljs3l5s-lp_612113_2_80746ed8b4e2-1` |
| `6.12.113.3` | `/nix/store/cx4w0qmi5xnmffzd3yaz78zi5kr8sxvc-lp_612113_3_6a0950bec382-1.drv` | `/nix/store/2wxzik2k6pvwhfyfj9garwahd60s1jm2-lp_612113_3_6a0950bec382-1` |
| `6.12.113.4` | `/nix/store/gzil87l2zjjvsgip5sia0afi6pay3y16-lp_612113_4_85c2ff56cccd-1.drv` | `/nix/store/lw3zsmhwmg9d08m0gbpghxai9599rza2-lp_612113_4_85c2ff56cccd-1` |

The four new sorted input-list SHA-256 values are, in release order,
`1250eb546e6ab198c6c4f97ef9fe9be925d3659b6489cf68cd17979708a126fe`,
`4d23a2fd3e973b2fae211103feb7ecca0a48e7aaa55d7884360d0f67537b51fc`,
`5bff796e604e3f9b64da9414e5ec8b368c074587e7638c7a6fd0823d0e3d8ce8`
and `3871b53edcffbf708bea72851fc101cbabc616815bc41ae51df32e1c31b7f263`.
The evaluation process ended after writing all four derivation JSON files. The
fresh Luna/low watcher found the original PID absent and no matching survivor;
neither the evaluator output nor the watcher showed a build or realization.

Historical release-1 qualification and all earlier module identities therefore
remain historical only. The full stack still contains 42 payloads, releases
2--4 contain 41 and release 2 contains 38. No current module, capture,
qualification, runtime, activation or rollout evidence exists. A fresh
release-2 producer, structured inspection and affected-lane review remain
mandatory before any later artifact or campaign phase.

## D18 committed correction and clean-head topology

The accepted 31-path candidate was reconstructed in the isolated topic
worktree `worktrees/2026-11-18-livepatch-backport-process/vpsadminos-d18` from
the unchanged published documentation object
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. The dated backup
`2026-11-20-livepatch-backport-process-pre-d18` retains the previous head
`b17e2983f129646b99624f176b7fb850c05ce6ce`. The final feature head is
`744f7da3d4edc073547b6e17bf60c1838d1150d2`, tree
`2a5244c2a43d833be58565a028e9634b05ffe499`; both application worktrees are
clean and point to that exact object.

The reconstruction folded local-symbol corrections into the BPF, storage,
network and CORE owners. Release-2 expectations remain in the assembly owner,
and release-3 positions plus target-page prose remain in the reqsk/page owner.
The filter admission is the independently useful final commit because its
three package/test paths correct baseline producer behavior that predates this
feature range:

```text
f44b7c0bc docs: add security livepatch backport workflow
1bbc14a49 livepatch: support stacked qualification catalogs
991e66366 livepatch: add selected BPF verifier fixes
f93fe5193 livepatch: add selected storage fixes
264b22708 livepatch: add selected network fixes
c842a21c4 livepatch: add selected core fixes
8bad1397b livepatch: validate supplied qualification stacks
badf98466 ci: simplify livepatch regression coverage
f2d771a21 livepatch: assemble 6.12.113.2 candidate
c595e3f3d livepatch: add staged request-socket fixes
744f7da3d livepatch: inspect changed filter objects
```

The primary dirty candidate and reconstructed topic tree compared equal before
the feature ref moved. The D18 delta is exactly 31 paths, 586 insertions and
189 deletions. The full base-to-head range is 233 paths, 17,632 insertions and
2,032 deletions. Range-diff, series, diffstat and exact paths are retained in
`.d18-final-history.31OOEy/`; `old-new.range-diff` has SHA-256
`9c968881bb5b2ed4ef96dbe6bfe35e067438e50d4ffd0590d16091d40e2de27c`.
There are no schema/data migrations, native pins, `flake.lock` updates or
generated dependency/update streams in D18.

The maintained kpatch patch now truthfully carries version 4. Lineage review
found the unversioned initial patch in `4c8cbf296d16`, its substantive message
revision in `2efa5a809ad`, and the three BPF fan-out skips in
`5ac596b6bde`. Version 4 records removal of only `filter.o` from the early skip
after the exact retained-object CDO returned status 3 with no output. Original
authorship, sign-off, boot-only/debug rationale and the four remaining skips
are preserved. The positive GSO control and CDO receipt are unchanged.

Every reconstructed commit used a temporary message file and the declared
Overcommit 0.76/Ruby/Git/Nixfmt environment. Nixfmt pre-commit and subject,
width and trailing-period commit-message hooks passed without bypass; accepted
TextWidth warnings remain within the 80-column rule (maximum 79). The primary
worktree's missing local signature was reconciled with normal
`overcommit --sign`/`--install` using the already-declared topic bundle before
branch movement. Both the D18 and complete base-to-head `git diff --check`
runs pass. The declared MkDocs 1.6.1 strict render passes in 1.18 seconds;
`.d18-final-history.31OOEy/mkdocs.log` has SHA-256
`edfd480192e1ab7f346ee97ccd96ee38dc2604818b291d1a9e8670e395e999f8`.
It reports only the same three informational navigation omissions.

The final tree is byte-identical to the checked candidate, so the exact
filter/GSO probe, Nixfmt, 61/359/7 normalization, 23-owner/BPF co-ownership,
inspector 18-test suite, page/catalog map and retained diagnostic consistency
evidence above remains applicable. No broad inventory, compiler, CDO or
producer check was repeated solely for history reconstruction.

### Final clean-head planned topology

The evaluation-only receipt is `.d18-final-topology.NPRXd1/`.
`source-input-binding.tsv`, SHA-256
`e71a3531e7c6e48b015eba1a134f5213d90053300fd10485c3a4f9c4d79e7226`,
binds clean source revision `744f7da3d4edc073547b6e17bf60c1838d1150d2`,
tree `2a5244c2a43d833be58565a028e9634b05ffe499`, `flake.lock`
SHA-256 `4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`
and native source `1dfea587406b7dd79973831d1677fb2418e5e9aa`. The topology
manifest has SHA-256
`28654e933c9b4ef1baab8403cd1b204966c5a931861491b5dfe4224b08ace178`.

The final hashes are:

- `plan.json`: `250ab0043c835b96bada25f0ef1cbbd31051325ea92b35a610e3e3aa459ad4f7`;
- `matrix.json`: `c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`;
- `catalog.json`: `543255ce7223053d03ff142846fa07f9e545648090048d6f972e9d8a98f8d2e6`;
  and
- `producers.tsv`: `c36ca18ee8d4cb68d0cce46d8f2a1ad0d3029e5fc4480c6de729df96f02e45a8`.

Removing only `sourceRevision` makes the final and unversioned candidate plans
equal, and the sorted catalogs are equal. The matrix remains byte-identical to
the accepted pre-D18 matrix. Counts remain one four-member set, 38 active
oracles, 76 coverage tuples, eight profile/platform tuples and 84 rows.

| Release | Final derivation | Final output |
| --- | --- | --- |
| `6.12.113.1` | `/nix/store/q8vwflswg6znhnzap5s971h07dy6k2b6-lp_612113_1_c7a5b8bcc826-1.drv` | `/nix/store/z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds-lp_612113_1_c7a5b8bcc826-1` |
| `6.12.113.2` | `/nix/store/0rac61yr3i29c7walla99jm4kiwdfxs1-lp_612113_2_e41012242cd9-1.drv` | `/nix/store/h7xmysc1mr0rpcwy6cd3asjhzsap9k81-lp_612113_2_e41012242cd9-1` |
| `6.12.113.3` | `/nix/store/2qmq5wvn7mibbqq99dy0d1vcrpfc8iq1-lp_612113_3_3bab3072d3a5-1.drv` | `/nix/store/grnawbbdykyvm3jwz6qgj9lqzjb1i5ra-lp_612113_3_3bab3072d3a5-1` |
| `6.12.113.4` | `/nix/store/ncb7f482jmvvzqgqy27xdi71zxikjb0w-lp_612113_4_68df448d6803-1.drv` | `/nix/store/80y2x3xq7j78njc5jdxhnz9qsc1j1msb-lp_612113_4_68df448d6803-1` |

Direct-input cardinalities remain 39, 76, 40 and 39. Relative to both the
failed-artifact H and the unversioned candidate, every release replaces exactly
four inputs: kpatch plus the generated build header, manifest and expected
inspection JSON. The final kpatch input is
`/nix/store/xvhb3bijwd0fdfvpgh033m3ipm2ij1ds-kpatch-build.drv`.
All payload, native source, configured-kernel, toolchain and lock inputs are
unchanged. Input-list SHA-256 values, in release order, are
`8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438`,
`0aa9a7ab255a0c4829f34ac2c8ced7a0a8c9adfeb2067cadf6a504028c8f6423`,
`a137d4c31b41ac979b006624b1ca6656b92ff412c42db10d08f7f0cef99d9395`
and `e8ab405f8465b98c07b4f0e2a958665b1a96f511867f95eaf465a5013e235048`.

Evaluation copied the locked Nixpkgs source from the binary cache and emitted
derivation metadata only. It did not realize kpatch, a kernel or a producer.
All four producer identities changed, so no historical module or release-1
capture is reusable. No current module, physical capture, qualification, VM,
CI, activation or rollout result exists. Affected-lane review and a separately
released fresh release-2 producer/inspection remain mandatory.

### Fixed-base review boundary

A final SSH remote read and fetch observed that `origin/staging` advanced from
the recorded base `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf` to
`30565844b628eda7af39e1f540dee9f05558146c` by one commit,
`flake: update nixpkgs, nixpkgsUnstable`. Its delta is only `flake.lock`
(six insertions and six deletions), with no literal path overlap with this
feature range. It nevertheless changes the Nixpkgs/toolchain input contract
and would change the evaluated producer identities.

The lead therefore fixed D18 review at the exact recorded base and clean head
`744f7da3d4edc073547b6e17bf60c1838d1150d2`. No rebase, input relabeling or
reuse of the topology against the new lock occurred. This is an exact-input
diagnostic and metadata-correction boundary, not current-staging integration
readiness. Before later publication or integration, compare the new lock and
its compatibility/input effects explicitly, then repeat the affected
sourceRevision-sensitive evaluation and checks for the selected baseline.
The remote feature branch remains the unchanged published
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.

## Reviewed-head release-2 artifact

After the D18 affected-lane review completed with no findings, the lead
released one producer realization at the fixed reviewed head. The source was
clean at `744f7da3d4edc073547b6e17bf60c1838d1150d2`, tree
`2a5244c2a43d833be58565a028e9634b05ffe499`, and the final topology manifest
still had SHA-256
`28654e933c9b4ef1baab8403cd1b204966c5a931861491b5dfe4224b08ace178`.
The initial store lookup found that garbage collection had removed the exact
derivation before any build started. Re-evaluating the clean reviewed source
materialized the identical derivation and output names without changing an
input. The subsequent dry graph contained eight derivations: three generated
metadata inputs, the declared Python environment and builder, the kpatch
source and revised kpatch package, and the one release-2 producer. It requested
no separate native or configured kernel package and no other producer.

The dry-run and build receipt is
`.d5-release2-artifact.744f7da3.OofwjS/`. Its `dry-run.json`, `dry-run.log`
and `build.log` SHA-256 values are respectively
`ca9674d07f4efedfb2dbdaad4d5fcf66033577e19781ae1e424314e128d2c76c`,
`685fa573ba018fcb6190facf49357eb0b7c182753eae4648573f1d8f3cedeeef`
and `c5b69dd4b56965489ceddf91afdb14399af209b5388d9f2ee237f96f8a128556`.
A single Luna/low watcher owned exec session 9576 and the exact command:

```text
nix build -L --keep-failed \
  --out-link .d5-release2-artifact.744f7da3.OofwjS/result-release2 \
  /nix/store/0rac61yr3i29c7walla99jm4kiwdfxs1-lp_612113_2_e41012242cd9-1.drv^out
```

It returned zero after about 25 minutes; the producer itself reported a
28-minute build phase. The handle is closed, no matching process survives and
no second watcher or build was started. The result root points to the exact
expected output
`/nix/store/h7xmysc1mr0rpcwy6cd3asjhzsap9k81-lp_612113_2_e41012242cd9-1`,
whose registered deriver is the exact requested derivation. Its NAR hash is
`sha256-6GXCzsBsaAz9IfdRY2opHIVLVi2mlk0XTEwMwOAzbF4=` and its NAR size is
114,670,808 bytes. The earlier rejected module and retained objects remain
untouched under `.d5-release2-artifact.b17e2983/`.

### Structured inspection

The fresh module is
`lib/modules/6.12.113/extra/lp_612113_2_e41012242cd9.ko`, 14,775,928 bytes,
with SHA-256
`2904a090781209243722fbe1dda267540ae867daf3e2752902b81b1560c9c705`.
It is an unstripped 64-bit livepatch module named
`lp_612113_2_e41012242cd9` with vermagic
`6.12.113 SMP preempt mod_unload modversions`, no signature as configured,
and `--non-replace` recorded in both the manifest and inspection input. The
producer compile used `KLP_REPLACE_ENABLE=false`. The manifest input digest is
`e41012242cd9597421dc1328730438c5438fa2acb36e0b49989ca7be9699bf21`
and the producer digest is
`541285f74ce28abaac0471fccf5d8bc4af82ff2b7bfdc2e7342b9893a88f399d`.
It retains the exact native `1dfea587406b7dd79973831d1677fb2418e5e9aa`,
config, GCC 15.3, 17 targets, release-1 predecessor and additive lineage from
the reviewed manifest.

The installed `closure.json` has SHA-256
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`
and records `matches: true` with no mismatch. The module independently emits
the expected:

- 61 replacement functions, split into 20 global symbols at position zero and
  41 local symbols at position one;
- 359 imports and seven nonempty `.klp.rela.*` sections;
- three release-2 callbacks, the expected initial state record and zero
  sentinel;
- no shadow imports and no forbidden skipped object; and
- a present `kernel/bpf/core.o` framework carrier with no framework function
  misclassified as a replacement.

The actual and expected canonical function, import and relocation lists are
byte-equal. Their SHA-256 values remain
`d084c5288fc186a539912e309a93a79f65c58a5c22b9d2e07f76795aa2eb5ad8`,
`b8ec92233c58ccbf30684aae367efc03dd1ed3201fdabdb9b90e913e0f99498f`
and `02ee9e5fca0350575c65d4c1ba10fab6044ae3c2f96e1a9623e0f4777f78b12e`.
The vmlinux position-one group contains the exact complete 15-function BPF
union. The module has 220 ordinary modversion records; every name has exactly
one row in the full configured 24,119-row `Module.symvers`, SHA-256
`fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`,
and every CRC matches.

The build repeated the known 11 BPF/XDP version-disagreement diagnostics. The
sorted names retain SHA-256
`8199276bfa023c839972f00cff1925a7517d0f70e836183f8f44049db5a14363`;
none is an undefined module symbol or livepatch import. The messages therefore
remain distinct producer diagnostics rather than an unresolved module CRC.
Nix fixup also printed 62 nonfatal `patchelf: wrong ELF type` notices while
examining relocatable kernel objects and the module. It returned zero, changed
no inspection result and left every ELF available to `readelf`, `modinfo` and
the structured inspector.

### Object, helper and data closure

The producer no longer bypasses `net/core/filter.o`. The exact trace invokes
`create-diff-object` with the configured vmlinux symtab and patched built-in
`Module.symvers`, receives status 3 and emits no filter diff object. The next
genuinely changed `net/core/gso.o` invocation receives status zero, reports
`__skb_gso_segment` and emits a diff object. The changed-object inventory
contains both source objects, while the fresh module has no forbidden skipped
object.

The current diff objects and final module also establish these closure facts:

- the bridge object bundles local helper
  `br_multicast_find_del_pg.part.0` and its caller relocations, but the helper
  is not one of the eight bridge redirects;
- the libceph object bundles `__ceph_x_decrypt`; both selected caller
  redirects relocate to it, while it is not itself a redirect;
- both x64 and IA32 pivot-root wrappers are position-zero redirects. Their
  current disassembly decodes the two ABIs, calls
  `__kpatch_do_sys_pivot_root` with a retained call/return frame and only then
  reaches the return thunk. The internal helper and
  `check_for_nsfs_mounts` are not redirects, and X32 remains disabled;
- the metrics object contains the 36-byte new diagnostic, imports ordinary
  `snprintf`, and imports the four native persistent messages as
  `.klp.sym.vmlinux.__msg.[0-3]` at positions 37, 38, 29 and 26. The extack
  path formats into the caller-owned 80-byte buffer at `extack + 0x37`, traces
  that buffer and stores its address in the extack; the NULL path uses the
  local message only for the immediate trace; and
- the current `do_wait` object retains a 16-byte `__jump_table`, exactly two
  relocations to `do_wait+0x17` and `do_wait+0xc8`, and a 56-byte function
  record. Its `.kpatch.relocations` section uses 40-byte records and its first
  record binds the jump table; the final module retains both `do_wait`
  relocations and the nonempty vmlinux jump-table livepatch relocation section.

The final manifest has 34 fixes and exactly 38 payload entries. Each payload's
materialized store bytes, manifest SHA-256 and reviewed repository patch bytes
match; there are zero mismatches. The generated manifest and expected
inspection files installed beside the module are byte-identical to the exact
generated producer inputs. The installed producer `build.log`, changed-object
inventory, inspection, manifest and expected-inspection SHA-256 values are
respectively
`f422611fc520d4ad20068c647b92f3d4b967139c030308ff23b015603475b9af`,
`f724de53bf18d1ad9157b7e1a153a21708203a2403d0a99b5105ed6fb8b357ec`,
`c60d78633ed2dc1a7bb82aea850be0fadf853a397fb2661e490b199a558a6912`,
`313de590316244af8031d9673a56cce8daa8cf711e1de57bee06806b63129497`
and `d829c08616f843c9172704db13c6867edb0ace94534781d9df3c627b8a7cf604`.

This is successful release-2 producer and structured artifact evidence at the
fixed reviewed source. It is not a physical capture, module load, transition,
operation, qualification, activation or rollout result. Releases 1, 3 and 4
were not rebuilt, and no aggregate, prebuild, VM, CI, push, integration or
deployment ran. The historical release-1 receipt is not relabeled for the new
kpatch input. Full-stack capture and both accepted qualification phases remain
separate later gates, and the recorded `origin/staging` lock drift still needs
an explicit input/compatibility comparison before publication or integration.

## Current-head release-1 artifact

After the release-2, release-3 and release-4 artifact packages were accepted
and parked, the lead released one current release-1 realization at clean head
`886666660ac269356c2eaa8e131047332e597b66`, tree
`02ca53a353c742cb54f0c8efd2508910ee819985`, on recorded base
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`. The lock remained
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`.
The accepted frozen plan, producer ledger and release-1 input ledger have
SHA-256 values
`ab4f25e6f1fabecb9994995ae3d96ee933a8bea3cfc56daca044bf1c7eaa8825`,
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`
and
`8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438`.

Garbage collection had removed the frozen derivation and output before the
operation. A clean-head evaluation rematerialized the identical derivation
and output identities:

```text
/nix/store/q8vwflswg6znhnzap5s971h07dy6k2b6-lp_612113_1_c7a5b8bcc826-1.drv
/nix/store/z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds-lp_612113_1_c7a5b8bcc826-1
```

Its 39-entry direct-input ledger remained byte-equal to the frozen ledger.
The fresh dry graph requested the release-1 producer, its manifest, generated
header and expected-inspection inputs, the declared Python environment and
builder, plus 17 small declared fetches. It requested neither another
livepatch producer nor a separate Nix native or configured kernel package.
The dry JSON and stderr receipts under
`.d5-release1-artifact.886666660.EFY6xs/` have SHA-256 values
`5b800589bb18b901b04f5ac49c691cfe9cd28e1a0904e9c76a592d6dcdf2ef3c`
and
`f0ae9b885ec93a074f27b268665c1d51a6cf828b9d105eab6acdb1f8a47fdaaa`.

A single Luna/low watcher owned exec session 11541 and the exact command:

```text
nix build -L --keep-failed \
  --out-link .d5-release1-artifact.886666660.EFY6xs/result-release1 \
  /nix/store/q8vwflswg6znhnzap5s971h07dy6k2b6-lp_612113_1_c7a5b8bcc826-1.drv^out
```

It returned zero after about 22 minutes. The handle is closed, no matching
process survives and no second watcher or build was started. The outer build
log has SHA-256
`6b53aac82a8d8942fad04de4035155c6f3b65547dcf38156e8156d70b136c1d8`.
The persistent result root resolves to the exact expected output, whose
registered deriver is the exact requested derivation. Its NAR hash is
`sha256-PCE516gCtDSOMVucZZoae6vvOJnIr07d/hhjKksYS8M=` and its NAR size is
80,568,080 bytes.

### Release-1 structured inspection

The installed module is
`lib/modules/6.12.113/extra/lp_612113_1_c7a5b8bcc826.ko`, 1,647,408 bytes,
with SHA-256
`1ed64e9a22979939ca5fbef57706ac735c20e6750564f463a274ae6cdfc9b0aa`.
It is an unstripped 64-bit x86-64 relocatable livepatch module named
`lp_612113_1_c7a5b8bcc826`, with vermagic
`6.12.113 SMP preempt mod_unload modversions`, no signature as configured and
the requested non-replace build mode. The manifest binds native source
`1dfea587406b7dd79973831d1677fb2418e5e9aa`, config SHA-256
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`,
GCC 15.3, kpatch revision
`bea635fbbeb11c5f0f5c0d4ffce34c2e9d2e8a6a`, one payload, no predecessor
and the common additive framework. The current kpatch input is derivation
`xvhb3bijwd0fdfvpgh033m3ipm2ij1ds-kpatch-build.drv`, whose exact output is
`/nix/store/grrnnk74fmc4qqn7pya4md59vr3smyk9-kpatch-build`.

The installed `closure.json` has SHA-256
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`
and records `matches: true` with no mismatch. Independently canonicalized
actual and expected lists are byte-equal for:

- the exact three redirects `vmlinux:nfs_free_server@0`,
  `vmlinux:nfs_init_server.isra.0@1` and
  `vmlinux:shutdown_store@1`;
- nine KLP imports; and
- one nonempty `.klp.rela.vmlinux..text` section containing 16 relocation
  records.

The canonical functions, imports and relocation arrays have SHA-256 values
`e29eb070c3c156fd26d138a749e6981d4677e2e9a34cd5afd2a85c10301a8167`,
`32a0411f6f5048734385cee4ca53b582181682dd248661c2b0a587185e01d8ec`
and
`5ac408322db8d411af208e5eb709beb10cbf126a295d653538ed535d5d08f8de`.
The callback sets are also byte-equal after canonical ordering. The inspection
reports no shadow import and no skipped changed object.

The exact configured target has one binding for each replacement and KLP
import. `nfs_free_server` is the global position-zero replacement;
`nfs_init_server.isra.0` and `shutdown_store` are local position-one
replacements. The nine import positions similarly agree with the target's
global or local binding. The target-binding receipt has SHA-256
`9acdb657429d1cae47d4fee100cb00a55ee6a5c48c9d0f16f2cbd15a5726e343`.
The three 56-byte `.kpatch.funcs` records retain positions 1, 0 and 1 in their
emitted order and the expected object/name relocations. The KLP text relocation
receipt has SHA-256
`fc129fa7e661be389fe5e95b991ac4033b79e235628f7b36de0caecba862ea66`.

The module has 39 ordinary modversion records. The 38 ordinary undefined
symbols and the standard extra `module_layout` record each have exactly one
row in the full configured 24,119-row `Module.symvers`, SHA-256
`fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`,
and every CRC matches. None of the nine KLP import names shadows an ordinary
undefined symbol.

### Release-1 helper and state closure

The changed-object inventory contains only `fs/nfs/client.o`,
`fs/nfs/sysfs.o` and framework carrier `kernel/bpf/core.o`. The two NFS diff
objects define only the three replacement functions, their patchable-entry
prefixes and the one-byte local `__already_done.4` data object; they bundle no
additional helper or clone. The carrier object defines the three expected
callbacks, the publish helper and its cold clone, the 24-byte release-1 state
and its carrier-local trace-system name. The inspector records the carrier as
present and records no framework function as a replacement. Kpatch loader
functions and data remain separate infrastructure in the final module.

The `.kpatch.system_states` section is exactly 48 bytes: the release-1 state
record with ID `0x48573a1786d6fe85`, version 1 and null data, followed by the
24-byte all-zero sentinel. Each pre-patch, post-patch and post-unpatch section
has exactly one callback record with the expected function and `vmlinux`
relocations. The pre-patch disassembly contains the single `-ESTALE` return
path recorded by the inspector; the post callbacks publish or roll back the
release string through the shared state. The generated header and framework
patch match their exact producer inputs with SHA-256 values
`77e3c2bdef746a65fcf2f907f9cac23acefc2a638ed1ebcdad1fa226b5b461de`
and
`46c9e631d4c8a767e32d49e3ee1e8cef7ca43f926628cd9c817e7fd47983a597`.

The sole payload's repository bytes, materialized store bytes and manifest
entry are identical with SHA-256
`1aaa7fa0d3804f80f234fd99be28ba7c789dae54d02e4ef99396587e34ed9bdf`.
The generated manifest and expected-inspection files are byte-identical to the
installed copies. The installed producer build log, changed-object inventory,
inspection, manifest and expected-inspection SHA-256 values are respectively
`041ebb6e85d218db50ae1500021d6c546b58e4eff75d90f413df0500d2d26b03`,
`2cb3e7ae8e907b526e06efbf06f5c5ca693935828a77445e6ea32bcc361ab8b7`,
`495b750429f6129fc104e934f948b666e6b66509aa2bd725d9cea645643c9797`,
`62659c34672bd07f22c5d28cc1705305db203af86105340f694be8ac45ea451a`
and
`35b30a2d1198315d846af99acee7ee28c85d0345172438f0affad7bcd2c9fa64`.
Nix fixup printed eight nonfatal `patchelf: wrong ELF type` notices while
examining relocatable ELF files; the command returned zero, and all immutable
ELFs remained readable by the declared tools.

This closes the current-head release-1 producer and structured artifact
inspection only. It does not transfer or relabel the historical release-1
qualification receipt and is not a physical capture, module load, transition,
operation, qualification, activation or rollout result. Releases 2, 3 and 4
were not rebuilt. No aggregate, capture, prebuild, VM, CI, push, integration,
deployment or lifecycle action ran. The recorded `origin/staging` lock drift
remains a separate compatibility and input comparison gate.

## Four-member installed-artifact reconciliation

The read-only reconciliation used the clean application head
`886666660ac269356c2eaa8e131047332e597b66`, tree
`02ca53a353c742cb54f0c8efd2508910ee819985`, and lock SHA-256
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`.
The worktree and index were clean. The frozen plan, catalog and producer ledger
under `.d6-r4-closure-correction.cc3fcd3.4mtMNO/` have SHA-256 values
`ab4f25e6f1fabecb9994995ae3d96ee933a8bea3cfc56daca044bf1c7eaa8825`,
`10530e2672f51a8d06bb2d4659bb44db17a9926082334ffd6f301ba8a33957cf`
and
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
No evaluation, build, capture, verification campaign or source mutation ran.

The four frozen producer/output pairs are present, retain their persistent
result roots, and report the exact frozen derivation as their registered
deriver:

| Release | Producer derivation | Installed output |
| --- | --- | --- |
| `6.12.113.1` | `q8vwflswg6znhnzap5s971h07dy6k2b6-lp_612113_1_c7a5b8bcc826-1.drv` | `z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds-lp_612113_1_c7a5b8bcc826-1` |
| `6.12.113.2` | `0rac61yr3i29c7walla99jm4kiwdfxs1-lp_612113_2_e41012242cd9-1.drv` | `h7xmysc1mr0rpcwy6cd3asjhzsap9k81-lp_612113_2_e41012242cd9-1` |
| `6.12.113.3` | `xlhjmgpnvg32sa89vqkavgmbrd4a512y-lp_612113_3_4186dda8b964-1.drv` | `zac31g0ps1i54ky9gz137gwwjvc3k1j4-lp_612113_3_4186dda8b964-1` |
| `6.12.113.4` | `d6z6pxj12f7n0f467qq7aghp375936dh-lp_612113_4_dd20ad533d84-1.drv` | `8b414vv64im8lkbjwm9ib7yms2ihhkf6-lp_612113_4_dd20ad533d84-1` |

### Artifact identities and lineage

All four manifests bind target `configured-6-12-113-94a59bbed3e8`, native
source `1dfea587406b7dd79973831d1677fb2418e5e9aa`, the same configured kernel,
config, vmlinux, `Module.symvers`, ZFS, GCC 15.3 and kpatch-build identities,
and kpatch revision
`bea635fbbeb11c5f0f5c0d4ffce34c2e9d2e8a6a`. They all use additive mode,
`--non-replace`, framework SHA-256
`46c9e631d4c8a767e32d49e3ee1e8cef7ca43f926628cd9c817e7fd47983a597`,
state ID `0x48573a1786d6fe85`, state version 1 and the same 24-byte zero sentinel.
Each inspection records the three callbacks, one state, framework carrier,
one `-ESTALE` guard, no framework replacement, no shadow import and no skipped
changed object. Every closure records `matches: true`, no mismatch, and the
same SHA-256
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.

The lineage is an exact additive chain with no declared function or state
overlap:

| Release | Module / input digest | Immediate predecessor |
| --- | --- | --- |
| `.1` | `lp_612113_1_c7a5b8bcc826` / `c7a5b8bcc826a71006135b2e8dab0c3e7944cdb03b5d7b4e3a69c2866ac9e5da` | native target |
| `.2` | `lp_612113_2_e41012242cd9` / `e41012242cd9597421dc1328730438c5438fa2acb36e0b49989ca7be9699bf21` | exact `.1` module and input digest |
| `.3` | `lp_612113_3_4186dda8b964` / `4186dda8b96495f10b0abb8431ca59179d9332f8125f1ac7a2b3a2346e3bc440` | exact `.2` module and input digest |
| `.4` | `lp_612113_4_dd20ad533d84` / `dd20ad533d84649b46ca1062ff112b553f8f032855b1ec3f928d1007e0566b9a` | exact `.3` module and input digest |

The immutable module, manifest and inspection SHA-256 values are:

| Release | Module | Manifest | Inspection |
| --- | --- | --- | --- |
| `.1` | `1ed64e9a22979939ca5fbef57706ac735c20e6750564f463a274ae6cdfc9b0aa` | `62659c34672bd07f22c5d28cc1705305db203af86105340f694be8ac45ea451a` | `495b750429f6129fc104e934f948b666e6b66509aa2bd725d9cea645643c9797` |
| `.2` | `2904a090781209243722fbe1dda267540ae867daf3e2752902b81b1560c9c705` | `313de590316244af8031d9673a56cce8daa8cf711e1de57bee06806b63129497` | `c60d78633ed2dc1a7bb82aea850be0fadf853a397fb2661e490b199a558a6912` |
| `.3` | `fbdbbb41405a7e4d5e11df5f529ab61fa4198980a68580e70e456bb6b196b8e1` | `6f9b00f8ba600c72168e7ee0d4b59e6b5caa89c71f403ad09ca0797e0fe8c44a` | `3e9929409a573e249912482e8197d4b9f46497c24ac0ea17bde038fcd8a31e81` |
| `.4` | `262059fabcb387c10b75da4133fb8dad6a2784471fc563ce9def5d072d201cad` | `f3686cd5a20e3e7e772967733d5a025ed1d80e35ff93f375907553a03dcf3235` | `eddc567b7fd1f1b39b0e87d1c9242d6627b41c8a23be2ea8a30a5a4cb15e6332` |

### Catalog, ownership and redirect union

For every release, the installed actual redirect, import and relocation lists
equal the manifest expectations after canonical sorting. The manifest's core
`object`, `symbol`, `sympos` function tuples equal the frozen catalog, and its
patch array, including order, ownership and payload SHA-256 values, is
byte-equal to the catalog patch array. Fix IDs and oracle IDs equal the plan.
The four actual redirect sets have no pairwise overlap. Their sizes are
3 + 61 + 5 + 2, for an exact 71-tuple union; no successor or implicit
replacement was introduced.

The first raw comparison receipt is retained under
`.d5-four-artifact-reconciliation.886666660.K2WzJh/`. Its nine reported lines
are representation differences, not semantic mismatches: eight compare the
manifest's enriched function ownership records with core artifact/catalog
tuples, and one compares catalog descriptor order with fields that
`normalizeStringList` canonically sorts in the manifest. Projecting functions
to `object`, `symbol`, `sympos` and canonically sorting set-valued fix fields
makes all comparisons true. The authoritative release-2 catalog still records
the PID-namespace prerequisite source order 4b then 4a52, and the exact patch
series is 4b, localized 4a52, then 30b. The generated manifest's sorted
prerequisite set does not replace that source-order authority.

The installed totals are 38 fixes, 42 payloads, 38 oracle manifests and 71
replacement tuples. They agree with the frozen plan's four releases, 38 active
oracles, 76 coverage tuples, eight required profile/platform tuples and 84
rows. The prior per-artifact evidence remains the authority for detailed
native bindings, CRCs, helpers, bundled data and relocations; no ELF or payload
audit was repeated because no input changed.

The producer derivation JSON and direct-input ledgers name derived store inputs
rather than a flake input node or root revision. They bind the same stdenv,
configured kernel, config, GCC and kpatch inputs for all four releases, and
contain no `nixpkgsUnstable` or `unstable` reference. Attribution to the stable
`nixpkgs` root therefore comes from the clean-head old-lock topology receipt,
not the direct-input lineage alone. Every current installed output matches the
exact derivation/output pair frozen at clean H886. Release 2 was physically
realized at reviewed H744, but H886 retained the identical derivation, output
and direct-input identities; no historical artifact with a different common
kpatch input is included.

This comparison is installed-artifact consistency evidence only. It is not a
physical capture, load, transition, ordinary-operation, qualification,
activation or rollout result. The artifacts and result roots remain retained.
The `origin/staging` lock drift and its compatibility implications remain an
open input decision before publication or integration.

## Current-staging rebase and input comparison

This development-preparation package rebased the complete unmerged feature
series before the first capture or long qualification campaign. The accepted
old boundary was branch `2026-11-18-livepatch-backport-process` at
`886666660ac269356c2eaa8e131047332e597b66`, tree
`02ca53a353c742cb54f0c8efd2508910ee819985`, based on
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`. A dated backup ref,
`backup/2026-11-21-livepatch-backport-process-pre-staging-886666660`, preserves
that exact head. The exact published historical boundary remains
`origin/2026-11-18-livepatch-backport-process` at
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.

Fresh SSH preflight confirmed destination `origin/staging` at
`30565844b628eda7af39e1f540dee9f05558146c` and the published feature boundary
at `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. The destination contributes one
upstream `flake.lock` update: stable `nixpkgs` changes from
`f68407657ad294471eb4b2e65d193df26edf729f` to
`3457b69ac4aba6d9ea9a743370af160fb502db29`, and `nixpkgsUnstable` changes from
`04906337b6d53e8bb0eaf0470ae9f070a4d4eb55` to
`0bb8272318b4ca41bf0edc6224df3e3e3046b70d`. The new lock SHA-256 is
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.

The replay ran in isolated topic worktree
`.vpsadminos-staging-rebase.lurgH4` on branch
`2026-11-21-livepatch-backport-process-staging-rebase`. All 12 commits replayed
without conflict. The final branch and topic head is
`f37451a98478ede35e6735b9b297078a4e085855`, tree
`4cf69282720e29728151d8553bff899b9fc4a538`, with both worktrees and the index
clean. The main ref transfer used an exact-old-H guard after detaching the main
worktree; no reset, stash, force-push or publication occurred.

The complete range disposition is:

| Old | New | Subject |
| --- | --- | --- |
| `f44b7c0bc` | `fc46998de` | `docs: add security livepatch backport workflow` |
| `1bbc14a49` | `b7e0c413c` | `livepatch: support stacked qualification catalogs` |
| `991e66366` | `5bec9eaf8` | `livepatch: add selected BPF verifier fixes` |
| `f93fe5193` | `3e48749f3` | `livepatch: add selected storage fixes` |
| `264b22708` | `13370d8f1` | `livepatch: add selected network fixes` |
| `c842a21c4` | `dc8e55c87` | `livepatch: add selected core fixes` |
| `8bad1397b` | `6542c2ce3` | `livepatch: validate supplied qualification stacks` |
| `badf98466` | `dc0fddf9f` | `ci: simplify livepatch regression coverage` |
| `f2d771a21` | `8f7839d84` | `livepatch: assemble 6.12.113.2 candidate` |
| `9ef1e3596` | `d2c183005` | `livepatch: add staged request-socket fixes` |
| `e463c2171` | `7d2876225` | `livepatch: inspect changed filter objects` |
| `886666660` | `f37451a98` | `docs: record livepatch artifact inspection` |

`git range-diff` marks all 12 entries `=` and has SHA-256
`5ce80ee30236980969e717b020f61a9d46a1d74cdc895f447d08386cb04d96b5`.
The complete author identity and full commit-message stream is byte-equal
before and after replay, SHA-256
`151594191fd60ca2add1b12c14a7298b7df749af6b78c421fcd46cd87c2f839e`.
The old-base-to-new-base and old-head-to-new-head raw tree deltas have the same
SHA-256,
`daa1798a697f10e8742ea8059d3860686cf5332d4d61d68dbf7c26edc7723dfd`:
the only old-to-new final-tree change is the upstream `flake.lock` blob from
`37964be5e` to `912a49bca`; every other blob and mode is identical. No migration,
schema, pin stream beyond that single upstream lock update, generated update,
payload, descriptor, oracle, qualification or documentation content changed.

### Current-lock topology and direct inputs

One installed-policy Luna/low utility evaluated the current-lock topology at
clean source revision `f37451a98478ede35e6735b9b297078a4e085855`. It exited
zero after about 41 seconds, with no surviving operation-owned process. Its
receipt is `.d5-staging-input-comparison.f37451a.8B1tSu/`; the raw plan,
matrix, catalog, producer and source-binding SHA-256 values are respectively
`78b3ce8cd886a6711b802cca99d39bfadc420175d469f49ea25aad45c09af5cd`,
`67533feb36b72992d1f955211b2a164d1d65a10b41a050ea1c0e409fc08a499d`,
`10bcf8b79f7f4b589d7f1d5d10f0babe85cfc0dc033d76d215147665aeb9c486`,
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`
and
`f19caad8a7089da0ec1274bbb117a357e4c012f17f1d791d0d60790395f8cceb`.

Removing only `sourceRevision` from the plan produces the same SHA-256 as the
accepted H886 plan,
`d95bbe288f7628b72fbaf5f11a574372840c66e214addfcb9ab377e2dc1c71ac`.
The sorted matrix remains
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`,
and the path-normalized catalog remains
`8bb8dbb4e25d939127bca1821fefc879c8cd5a48092fd3ac9ec72d2f645ace5d`.
All three semantic comparison files are empty. The plan still contains four
ordered members, 38 active oracles, 76 coverage tuples, eight required
profile/platform tuples and 84 rows; all source, patch order, fix, oracle,
lineage and expected-function semantics are unchanged.

All four producer derivation JSON files, output paths and sorted direct-input
ledgers are byte-equal to the frozen H886 records:

| Release | Producer / output identity | Direct-input ledger SHA-256 | Recursive requisites |
| --- | --- | --- | --- |
| `.1` | `q8vwflswg6znhnzap5s971h07dy6k2b6` / `z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds` | `8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438` | 1,869 paths, `4deba3fe78ec912ecf23ba59366a07a910f9659c14adc8289ee7c6b4554ceb90` |
| `.2` | `0rac61yr3i29c7walla99jm4kiwdfxs1` / `h7xmysc1mr0rpcwy6cd3asjhzsap9k81` | `0aa9a7ab255a0c4829f34ac2c8ced7a0a8c9adfeb2067cadf6a504028c8f6423` | 1,906 paths, `db7a089de49256bbec61a461af9fa5aa465de92b61bf90d4424f90edd33a01d1` |
| `.3` | `xlhjmgpnvg32sa89vqkavgmbrd4a512y` / `zac31g0ps1i54ky9gz137gwwjvc3k1j4` | `74c802145002472e4f077f28bbb217a1da9d30b9733e651ad5bd9e89bc4e226c` | 1,870 paths, `65132cfe1417c2c881cbbf605aa22f7ead3f7bad8e8941e5b24cb1524939c47e` |
| `.4` | `d6z6pxj12f7n0f467qq7aghp375936dh` / `8b414vv64im8lkbjwm9ib7yms2ihhkf6` | `496b0f92a825b3944a2ea81e6f4188a097c656a4c4b07a55461a2cee8c36a9e9` | 1,869 paths, `ba12e0c0b65e04dd0dc28017fa92a6db0a0f55751be70edec6426498c71df229` |

The exact direct inputs remain native source
`5yykvvg78yxf2m1dv05s4jfgnb3l59c1`, configured target
`g8hx98lsrpnjcrc48rdrzadbdlf304kq`, config
`pl7zh9463pznqnwdkh7ll4g82dbg1vv3`, GCC 15.3
`k778qv7gyawiclsvdw0jfakbax4vy9rc`, binutils 2.46
`62gqcaqljwppgszhisz4i8y8xqcifby5`, stdenv
`1cspisn3f1f14v92yrfhm6j42vf48s5f`, and kpatch-build
`xvhb3bijwd0fdfvpgh033m3ipm2ij1ds`, with every supporting input unchanged.
Thus the stable and unstable flake-root attributions changed, but neither root
revision occurs in or changes a livepatch producer's direct or recursive
derivation graph. There is no changed producer candidate, so no candidate dry
graph, separate kernel-package realization, rebuild or new inspection is
required by this rebase. The accepted four installed artifacts remain bound to
the exact same derivations, outputs and full input graphs; this identity result
does not relabel their historical capture or runtime qualification evidence.

### Checks and limits

`git diff --check 30565844..f37451a9` passed. All replayed commit-message lines
remain at most 80 columns. Overcommit 0.76.0 was installed and signed with the
declared Ruby 3.4.12/Git 2.54.0 environment; its supported
`--diff 30565844...` pre-commit run passed Nixfmt. An initial default
`overcommit --run` was stopped after it exposed an unintended repository-wide
Ruby scan; its exact process group was terminated, no source or index change
occurred, and the scoped run replaced it. An earlier clean-B4 development-shell
attempt was likewise stopped before hooks after it began realizing an unrelated
large shell closure; those owned processes are absent. No producer, kernel,
module, capture, prebuild, VM, CI, publication, integration, deployment,
cleanup or lifecycle action ran in this package.

The history receipt is `.d5-staging-rebase.886666660.zn86f1/`. The current-lock
input receipt is `.d5-staging-input-comparison.f37451a.8B1tSu/`. Publication
and integration remain unauthorized; the main branch is a clean local feature
candidate on the new staging base, while the exact pre-rebase head, published
documentation head and accepted artifact result roots remain retained.

## Final artifact-status page reconciliation

The bounded documentation package started from clean head
`f37451a98478ede35e6735b9b297078a4e085855`, tree
`4cf69282720e29728151d8553bff899b9fc4a538`. Backup ref
`backup/2026-11-21-livepatch-artifact-docs-pre-amend-f37451a` preserves that
exact head. Only `docs/os/livepatches/6.12.113.md` changed. The final amended
head is `72aa80b9b9b7d865e7ca416d5022d71e88724799`, tree
`9553c3433bdc6832aac893bc0cc4aa12f1c08d8e`, with unchanged parent
`7d2876225447b09b83520d9a78914b7da1df52a5`. The old-to-new package delta is
38 insertions and 31 deletions in that one page. Range-diff leaves the first 11
commits byte-identical and changes only the final docs owner; its SHA-256 is
`b55754698e1ee0bfc0e84a7fa51c7e79fd5255642299c79697b403d15d98b574`.

The page now records successful configured producer and structured artifact
inspection for releases 1 through 4 while retaining the historical release-1
runtime qualification boundary. It records the current release-1 3/9/1
function/import/relocation result and 39 ordinary CRCs, the accepted release-3
and release-4 artifacts, release 4's two redirects, two framework imports, one
relocation section, six relocation records and 22 ordinary CRCs. Capture,
ordinary target-kernel CI, final source review, AMD and Intel/KVM qualification,
runtime qualification, activation and rollout remain pending where previously
required. The historical cf062 capture and 252b compatibility paragraphs,
maximum qualified depth one, pivot-root in-flight-call limit, CVE-2026-99298
state precondition, release-3/release-4 forward and reverse ordering, and all
activation, refusal, rollback and recovery contracts remain unchanged. All
issue IDs, source links, CVEs and function tuples are unchanged.

The commit keeps subject `docs: record livepatch artifact inspection` and uses
a temporary `-F` message describing the current four accepted artifacts and
the retained runtime limits. Every message line is at most 80 columns. The
declared pre-commit and commit-msg hooks ran without bypass. Nixfmt,
single-line subject and trailing-period checks passed; the text-width hook
reported its existing nonfatal 72-column warning for two body lines, both of
which remain within the required 80-column limit. A separate scoped
`overcommit --diff f37451a...` Nixfmt run also passed.

Strict documentation rendering used the declared direct MkDocs 1.6.1 output
and completed in 1.17 seconds. Its only additional output was the existing
informational navigation list for three pages; there was no warning or error.
The final page SHA-256 is
`4086882ba2cd46ead6c21d407e222fb1bf398fc088d0f80835e43c2415e8abdc`.
`git diff --check` passed, the changed-path set is exactly the one page, and
the protected-text checks above passed.

The clean final-head no-realization topology receipt is under
`.d5-artifact-status-docs.f37451a.eXTTt7/topology/`. It binds
`sourceRevision=72aa80b9b9b7d865e7ca416d5022d71e88724799` and the same lock and
native source. Removing only `sourceRevision` leaves plan, matrix and
path-normalized catalog semantic comparison files empty. The current raw plan,
matrix, catalog and producer SHA-256 values are
`e6601fde86d86c714c7be79746a9b31e54bcb9c59f3ffc2c5a0dfb2c4deabf2e`,
`67533feb36b72992d1f955211b2a164d1d65a10b41a050ea1c0e409fc08a499d`,
`10530e2672f51a8d06bb2d4659bb44db17a9926082334ffd6f301ba8a33957cf`
and
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
All four producer derivation JSON files and direct-input ledgers are byte-equal
to the accepted f374 receipt, so every derivation, output, module name, target,
source, config, compiler, kpatch and supporting input remains identical. No
producer or artifact rebuild is required by this docs-only amend.

The first direct-input comparison stopped because the receipt extractor added
`/nix/store/` to derivation keys but not its five source keys. The underlying
release-1 derivation JSON and producer table were already byte-identical. The
four ledgers were regenerated from those already evaluated JSON files with the
same prefix normalization; no evaluation, build or input changed, and all four
then compared byte-for-byte. This is an evidence-format correction, not an
application or producer discrepancy.

The package receipt is
`.d5-artifact-status-docs.f37451a.eXTTt7/`. The main worktree and index are
clean. No compiler, CDO, module audit, inventory, producer, capture, prebuild,
VM, CI, push, integration, deployment, cleanup or lifecycle action ran. The
affected documentation review remains lead-owned and pending.

### Prepared review correction

Reviewer0's affected General review found one Important documentation issue:
the coverage summary still named final source review as a future availability
gate after that review had already passed. The accepted narrow correction was
prepared without moving the frozen main head
`72aa80b9b9b7d865e7ca416d5022d71e88724799`, tree
`9553c3433bdc6832aac893bc0cc4aa12f1c08d8e`.

Backup ref
`backup/2026-11-21-livepatch-artifact-docs-review-pre-fix-72aa80b` preserves
that exact head. Isolated topic
`2026-11-21-livepatch-artifact-docs-review-fix` in worktree
`.vpsadminos-doc-review-fix.DkDXZs` contains prepared head
`abc86902f487e385f8194654d2632ed4c0a13052`, tree
`a64e709121c0d139b2e60c5ddc0433c4cf5789d1`, with unchanged parent
`7d2876225447b09b83520d9a78914b7da1df52a5`.

The old-to-prepared delta is exactly two removed and two added lines in
`docs/os/livepatches/6.12.113.md`. It removes only `final source review` from
the pending-gate sentence and reflows the same sentence. Transforming those
two exact H72aa lines produces a byte-identical page; no other page byte,
status, identifier, link, artifact fact, qualification gate or operator
contract changed. Range-diff leaves commits 1 through 11 exact and changes
only the final docs owner; its SHA-256 is
`bd77742659535aa1c68d9cd1053d6e89ac4e3b059a67ca851b3cea01a377a944`.

Strict MkDocs completed in 1.23 seconds with only the existing informational
navigation list. Scoped Overcommit Nixfmt passed, as did the normal amend's
pre-commit hook and subject/trailing-period commit-message hooks. The two
nonfatal 72-column warnings remain within the required 80 columns. Whitespace,
one-path, two-line and stale-text checks passed. The prepared page SHA-256 is
`f56602377185a67072c3c3a8411c474fd03b3236117dee7f993471885b52f8e8`.

The receipt is `.d5-doc-review-fix.72aa80b.C8XmuE/`. Main and topic worktrees
and indexes are clean. No final topology evaluation ran while owner1 held the
long-check utility, and the main feature ref remains at H72aa pending the
lead's explicit guarded-transfer release. No build, capture, prebuild, VM, CI,
push, integration, deployment, cleanup or lifecycle action ran.

#### Guarded transfer and final binding

After owner1 terminally released the utility slot, the accepted prepared head
was transferred to the main feature ref with the exact-old-H guard. The main
worktree was detached at
`72aa80b9b9b7d865e7ca416d5022d71e88724799`, the branch ref was updated only
when that old value matched, and the worktree was reattached normally. Main and
the retained topic now both point to
`abc86902f487e385f8194654d2632ed4c0a13052`, tree
`a64e709121c0d139b2e60c5ddc0433c4cf5789d1`, with unchanged parent
`7d2876225447b09b83520d9a78914b7da1df52a5`. Both worktrees and indexes are
clean, and the exact H72aa backup remains unchanged.

A fresh installed-policy Luna/low watcher evaluated the final clean head
without realization. The first preflight stopped before commands after treating
unrelated dirt in the shared tracking checkout as source dirt; clarification
restored the app worktree as the sole source-cleanliness authority. The first
batch then completed discovery, catalog and all four producer-path evaluations
but stopped on a jq precedence error that sent the top-level numeric derivation
schema version into `.inputs`. No producer mismatch occurred. Its continuation
reused those retained outputs, ran only the missing derivation-show reads for
releases 2 through 4, and used the already-proven canonical extraction. The
initial command error is preserved separately; no evaluation was repeated and
no owned process remains.

The final receipt is
`.d5-doc-review-fix.72aa80b.C8XmuE/final-topology/`. It binds application head
`abc86902f487e385f8194654d2632ed4c0a13052`, tree
`a64e709121c0d139b2e60c5ddc0433c4cf5789d1`, lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`
and native source `1dfea587406b7dd79973831d1677fb2418e5e9aa`, with a clean source flag.
Deleting only `sourceRevision` yields the same plan SHA-256
`d95bbe288f7628b72fbaf5f11a574372840c66e214addfcb9ab377e2dc1c71ac`;
the sorted matrix remains
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`
and the normalized catalog remains
`8bb8dbb4e25d939127bca1821fefc879c8cd5a48092fd3ac9ec72d2f645ace5d`.

The producer table remains byte-identical at SHA-256
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
All four derivation JSON files and all four direct-input ledgers are byte-equal
to H72aa. Therefore the release 1 through 4 derivations, outputs, module names,
target, native source, config, compiler, kpatch and supporting inputs are
unchanged. The documentation-only correction requires no producer rebuild or
artifact reinspection and does not relabel any capture or runtime evidence.
No build, capture, prebuild, VM, CI, push, publication, integration, deployment,
cleanup or lifecycle action ran.

## Development-short feature publication

The reviewed development-short feature head was published after all local
handles were terminal. Pre-push SSH reads and an ordinary fetch confirmed
`origin/staging` at `30565844b628eda7af39e1f540dee9f05558146c` and the remote
feature ref at the authorized old lease
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. The local main branch was clean at
`abc86902f487e385f8194654d2632ed4c0a13052`, tree
`a64e709121c0d139b2e60c5ddc0433c4cf5789d1`, with canonical SSH origin
`git@github.com:vpsfreecz/vpsadminos.git` and no index lock.

The only publication command used the explicit exact-old lease and exact
feature refspec:

```text
git push \
  --force-with-lease=refs/heads/2026-11-18-livepatch-backport-process:f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c \
  origin \
  refs/heads/2026-11-18-livepatch-backport-process:refs/heads/2026-11-18-livepatch-backport-process
```

It completed successfully. A fresh SSH read and fetch proved remote feature
equality at `abc86902f487e385f8194654d2632ed4c0a13052` while staging remained
`30565844b628eda7af39e1f540dee9f05558146c`. No default branch, Linux ref, tag
or other source ref moved.

The final immediate GitHub snapshot for that exact head was:

| Workflow | Run / attempt | Status | URL |
| --- | --- | --- | --- |
| Livepatch documentation | `44868528935` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44868528935> |
| RSpec | `44868528995` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44868528995> |
| CI | `44868528999` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44868528999> |
| Livepatch qualification | `44868529062` / 1 | completed: failure | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44868529062> |

All four are push-triggered and bind exact head `abc86902`. No queued,
requested, waiting, pending or in-progress run for a superseded head remained
on this branch, so nothing was canceled. The failed qualification run was not
rerun or diagnosed in this package; runtime-CI registration and the first-failure
decision remain lead-owned. No local capture, duplicate workflow dispatch,
build, VM, manual CI, integration, deployment, cleanup or lifecycle action ran.

The publication receipt is
`.d5-development-short-publication.abc86902.nnNzJi/`, including pre/post SSH
refs, fetch and push logs, and the exact-head run snapshot. The feature branch
is published but not integrated or approved for rollout.

## Development-short qualification repair publication

The reviewed E2 repair was republished after its focused checks, normal hooks,
exact qualification check and four-lane affected review passed. The local
feature branch was clean at
`5c2bf6bee1b81326236e6a201a58002e19ed52a3`, tree
`cb1f9b37c2dea96748ad2585f4782c653291f757`, on base
`30565844b628eda7af39e1f540dee9f05558146c`. The canonical SSH origin remained
`git@github.com:vpsfreecz/vpsadminos.git`, and no index lock was present.

Fresh SSH reads and an ordinary fetch confirmed `origin/staging` at
`30565844b628eda7af39e1f540dee9f05558146c` and the remote feature ref at the
authorized old lease `abc86902f487e385f8194654d2632ed4c0a13052`. The only
publication command used the explicit exact-old lease and exact feature
refspec:

```text
git push \
  --force-with-lease=refs/heads/2026-11-18-livepatch-backport-process:abc86902f487e385f8194654d2632ed4c0a13052 \
  origin \
  refs/heads/2026-11-18-livepatch-backport-process:refs/heads/2026-11-18-livepatch-backport-process
```

The push completed successfully under the declared Ruby 3.4.12, Overcommit
0.76.0 and Git 2.54.0 environment. A fresh SSH read and fetch proved remote
feature equality at `5c2bf6bee1b81326236e6a201a58002e19ed52a3` while staging
remained `30565844b628eda7af39e1f540dee9f05558146c`. No default branch, Linux
ref, tag or other source ref moved.

The final immediate GitHub snapshot for that exact head was:

| Workflow | Run / attempt | Status | URL |
| --- | --- | --- | --- |
| Livepatch documentation | `44873114122` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44873114122> |
| RSpec | `44873114100` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44873114100> |
| CI | `44873114083` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44873114083> |
| Livepatch qualification | `44873114136` / 1 | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44873114136> |

All four are push-triggered and bind exact head `5c2bf6be`. The only active
superseded-head run was ordinary CI `44868528999` at `abc86902`; GitHub
accepted the cancellation request. Its immediate post-request read still
reported `in_progress`, so the existing lead-owned runtime observer remains
the authority for the final canceled outcome. No second watcher was created.
Completed old-head runs and all current-head and other-branch runs were
preserved.

The publication receipt is
`.d5-development-short-republish.5c2bf6be.aSxw3Z/`. Its push-log SHA-256 is
`056d9c8cf5b8f95fd9a83a4de6fc06c2307e25094361f9b7125332d5526f82e1`,
post-push SSH-ref SHA-256 is
`843adb1afe7b38e8a18209ff69416835adc46421457d6aef5c7d23ee1ce110cf`, and
current-head run-table SHA-256 is
`6ac0f5f333eba3c9d2bd48ff0622a9f533f53bc0ed87ba1125ab335e41f062b9`.
No local capture, manual dispatch, rerun, build, VM, integration, deployment,
activation, cleanup or lifecycle action ran. The feature branch is published
but not integrated or approved for rollout.

## E3 producer-transport publication

The reviewed E3 repair was published after its source-bound 33-test check,
normal hooks and four-lane affected review passed. The local feature branch
was clean at `0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449`, on base
`30565844b628eda7af39e1f540dee9f05558146c`. The canonical SSH origin remained
`git@github.com:vpsfreecz/vpsadminos.git`, no index lock was present, and the
dated pre-E3 backup
`refs/heads/2026-11-21-livepatch-backport-process-pre-e3-store-transport`
remained at `5c2bf6bee1b81326236e6a201a58002e19ed52a3`.

A first local-only backup assertion expected an unrelated backup namespace and
stopped before any remote read or mutation. The corrected check used the actual
dated backup above. Fresh SSH reads and an ordinary fetch then confirmed
`origin/staging` at `30565844b628eda7af39e1f540dee9f05558146c` and the remote
feature ref at the authorized old lease
`5c2bf6bee1b81326236e6a201a58002e19ed52a3`. The only publication command used
the explicit exact-old lease and exact feature refspec:

```text
git push \
  --force-with-lease=refs/heads/2026-11-18-livepatch-backport-process:5c2bf6bee1b81326236e6a201a58002e19ed52a3 \
  origin \
  refs/heads/2026-11-18-livepatch-backport-process:refs/heads/2026-11-18-livepatch-backport-process
```

The push completed successfully under the declared Ruby 3.4.12, Overcommit
0.76.0 and Git 2.54.0 environment. A fresh SSH read and fetch proved remote
feature equality at `0091e151a68006100e5db3d129db838a03645b1b` while staging
remained `30565844b628eda7af39e1f540dee9f05558146c`. No default branch, Linux
ref, tag or other source ref moved.

The final immediate GitHub snapshot for that exact head was:

| Workflow | Run / attempt | Event | Status | URL |
| --- | --- | --- | --- | --- |
| Livepatch documentation | `44889191317` / 1 | push | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44889191317> |
| RSpec | `44889191354` / 1 | push | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44889191354> |
| CI | `44889191328` / 1 | push | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44889191328> |
| Livepatch qualification | `44889191388` / 1 | push | in progress | <https://github.com/vpsfreecz/vpsadminos/actions/runs/44889191388> |

The only active superseded-head run was ordinary CI `44873114083` at
`5c2bf6be`; GitHub accepted the cancellation request. Its immediate final
bounded read still reported `in_progress`, so the existing lead-owned runtime
observer remains the authority for the final canceled outcome. No second
watcher was created. The new-head qualification run was preserved for the
lead's planned replacement, and no current-head, completed or other-branch run
was canceled.

The publication receipt is `.d5-e3-publication.0091e151.alB8eH/`. Its push-log
SHA-256 is
`7968ac77ebb7f43b81bc565021a261cf4ece5f0a6805e2ac358e51e931684a9b`,
post-push SSH-ref SHA-256 is
`3d49732cb19a59339cb449f1c6701d4bf6b125738dceceaae82e8d88b30d53c2`, and
current-head run-table SHA-256 is
`93e0d4ce585de21a92f1e83da26c1f2943f5c3b38ca2ac33ee8e601c87623094`.
All local commands are terminal. No local capture, store copy, manual dispatch,
rerun, build, VM, integration, deployment, activation, cleanup or lifecycle
action ran. The feature branch is published but not integrated or approved for
rollout.

## Actual capture and public-cache reconciliation

Manual combined run `44889580909`, attempt 1, workflow `418457006`, binds the
reviewed published head `0091e151a68006100e5db3d129db838a03645b1b`.
Capture job `136802353821` completed successfully from
2026-11-21 09:26:41 UTC through 10:33:01 UTC. Its capture, closure-publication,
ordinary-coverage, artifact-upload and cleanup steps all passed.

The downloaded artifact `livepatch-capture-44889580909-1`, ID `14703586960`,
was 25,554,115 bytes as uploaded and expands to 95 files and 338,460,873
bytes. Its local receipt is
`.ci-0091e151/capture-reconciliation.18CADO/`; the deterministic extracted-tree
SHA-256 is
`e6e3d678997181df8da2fcc4bdb72d646ff1d821b9da9b07b2e1d85648656a5f`.
The successful capture-job log SHA-256 is
`63854f8361ce75fd84fa05cb93bb2d9eb76a2926c1d8c439cecab641de205d41`.
The first high-level log request produced no log because the overall workflow
was still running, and the first direct API attempt stopped at the client's
binary-output guard. The same immutable completed-job endpoint then returned
the complete raw log once; no workflow or store operation was repeated.

The capture records one selected set and four planned/captured members. It
binds exact source `0091e151a68006100e5db3d129db838a03645b1b`, lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`,
target `configured-6-12-113-94a59bbed3e8`, native kernel `6.12.113` and
vermagic `6.12.113 SMP preempt mod_unload modversions`. The application
`flake.lock` at that head has the same digest. The plan is source-bound to the
same head and has four members, 38 active oracles, 76 coverage tuples, eight
profile/platform tuples and 84 dedicated rows. The ordinary workload matrix
contains exactly set `6.12.113.4`, four members, native `6.12.113` and tip
`6.12.113.4`.

The captured `.1` through `.4` lineage, producers and immutable identities are
exactly the accepted installed-artifact authority:

| Release | Producer / deriver | Input digest | Module SHA-256 |
| --- | --- | --- | --- |
| `.1` | `z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds` / `q8vwflswg6znhnzap5s971h07dy6k2b6` | `c7a5b8bcc826a71006135b2e8dab0c3e7944cdb03b5d7b4e3a69c2866ac9e5da` | `1ed64e9a22979939ca5fbef57706ac735c20e6750564f463a274ae6cdfc9b0aa` |
| `.2` | `h7xmysc1mr0rpcwy6cd3asjhzsap9k81` / `0rac61yr3i29c7walla99jm4kiwdfxs1` | `e41012242cd9597421dc1328730438c5438fa2acb36e0b49989ca7be9699bf21` | `2904a090781209243722fbe1dda267540ae867daf3e2752902b81b1560c9c705` |
| `.3` | `zac31g0ps1i54ky9gz137gwwjvc3k1j4` / `xlhjmgpnvg32sa89vqkavgmbrd4a512y` | `4186dda8b96495f10b0abb8431ca59179d9332f8125f1ac7a2b3a2346e3bc440` | `fbdbbb41405a7e4d5e11df5f529ab61fa4198980a68580e70e456bb6b196b8e1` |
| `.4` | `8b414vv64im8lkbjwm9ib7yms2ihhkf6` / `d6z6pxj12f7n0f467qq7aghp375936dh` | `dd20ad533d84649b46ca1062ff112b553f8f032855b1ec3f928d1007e0566b9a` | `262059fabcb387c10b75da4133fb8dad6a2784471fc563ce9def5d072d201cad` |

All captured manifest, inspection, closure, expected-inspection, framework,
generated-header, changed-object and build-log hashes match their capture
record. The manifest and inspection hashes equal the four accepted artifact
receipts, and every member's closure SHA-256 is
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
The capture's `verification.json` is `verified: true`, binding plan SHA-256
`844d7b6a29fa7b5c689f4bc8ba566ca1d9a9426f0dda528f77f61f8cfc6f5ee9`
and capture SHA-256
`a4d4a0ab943b00d1be141592550f0bace0ede3f4295fff3e3f65675080546e43`.

The SSH copy received all four producer paths. It transferred the five paths
that were absent at the remote store: the four producers and the common
`grrnnk74fmc4qqn7pya4md59vr3smyk9-kpatch-build`; the remaining requisites
were already present. Four successful `push-ci-generation` calls used the same
feature `-livepatch` profile, one for each producer. Under the existing helper
contract they create successive profile generations, leaving `.4` current and
the earlier producer generations retained by the feature-profile policy. The
job does not include a separate remote profile-generation listing, so this
retention conclusion is bound to the four zero-exit helper calls and the
existing helper/GC contract rather than an independent server-state snapshot.

The capture-recorded, local and public requisite unions are byte-identical:
119 paths, SHA-256
`548cd44ae406ba373fac58e63f1cd5927c3f1108c54e19cd36738e19e206a36c`.
The local and public path-info key sets also contain those same 119 paths.
Their expected transport metadata differs in URL, compression and registration
time, plus signature/ultimate fields for five newly transferred paths. For
each of the four top producers, local and public `narHash`, `narSize`, sorted
references and deriver are equal. Recursive public verification with one
trusted signature completed successfully for the whole 119-path union.

Complete local and public `dump-path` byte streams match for each top producer:

| Release | NAR size | Dumped NAR SHA-256 |
| --- | ---: | --- |
| `.1` | 80,563,576 | `b5460ce84bc5e41e1011c55917b4f046bd78bab42b4c1191561b25d298afc6b3` |
| `.2` | 114,671,600 | `7d06c087e00d7e0ee9c0412e0dcbdd6f3f80c175caad1ae813790e7fa9ab6365` |
| `.3` | 82,953,744 | `6eac976872a3bf754514f346436053459b34220f388169f67f2fae5530d4936a` |
| `.4` | 80,697,304 | `89597d113263ba786c5192128bfd745f65c0d9d7149eb999fe0d4ff2751c9ade` |

The NAR receipt SHA-256 is
`79bed5edbacf24eccc9997d42fc4b2cfb46510aa0f310614055a959921ad4706`.
This proves capture-time public availability, signatures for the recursive
closure and complete byte equality for the four top producer NARs. It does not
prove later cache availability, runtime loading or qualification.

One bounded consumer snapshot, SHA-256
`76d1a58d92680b34a6480c76c6699df7f98e248404bd1036614db8abb0fedf1c`,
shows ordinary job `136818265705` passed `Verify capture and count-close
ordinary CI` before entering its still-running workload step. Dedicated AMD
row `136818266713` completed successfully, including its combined verify/run
and result upload. These are valid consumer-admission and one-row receipts,
not an ordinary-workload, 84-row campaign or whole-run success claim. Runtime
observer `18d77a45` remains the sole authority for terminal run monitoring.

No captured identity differed and no old failed capture was relabeled. All
local reads and downloads are terminal and no owned process remains. This
package performed no store realization, substitution, evaluation, capture,
verification execution, build, VM, prebuild, production-cache write, source or
history edit, CI cancellation, dispatch, rerun, push, deployment or lifecycle
action.

## BPF socket-filter test-run framing correction

The failed AMD BPF atomic-fetch row at published head
`0091e151a68006100e5db3d129db838a03645b1b` was diagnosed before this
package. The failure happened in prepare after the test program had loaded and
returned 64, while only release 1 was active. Socket-filter test-run rebuilt a
14-byte zero Ethernet header, so the old 64-byte whole-buffer comparison was an
oracle defect rather than BPF payload, load or transition evidence. The accepted
diagnosis is `.ci-0091e151/bpf-atomic-diagnosis/diagnosis.md`, SHA-256
`328f42f0c4ddb55722d5d216b2d3ae4e1c65555fa9327a46ff5b6a0fe4d88946`.

The correction was prepared in the registered isolated worktree
`vpsadminos-bpf-atomic-framing` on branch
`2026-11-21-livepatch-bpf-atomic-framing`. The exact published head is retained
at local backup `2026-11-21-livepatch-bpf-atomic-framing-published`; canonical
main stayed clean and frozen at that same published head. The final topic is
`d615c839ecb1e3d9077b031ff05bea85752a8be0`, tree
`51d0c9882ebb74de2d6b253aaa05a246550bae58`. Its only delta is
`os/livepatches/batches/6.12.113/2/qualification/helpers/bpf-atomic-fetch-precision.nix`,
36 insertions and 19 deletions, file SHA-256
`e7a32ae522be06533d3a3497c6cd40bab74738fdf6b140d328fe2f2a2012c476`.

The shared runner now supplies a 78-byte `ETH_HLEN + 64` test frame, requires
return value 64 and output length 78, rejects any nonzero reconstructed header,
and compares the following 64 bytes with the submitted payload. Its real socket
path still sends, receives and compares a separate 64-byte packet. The exact
success contract is `result=ok retval=64 test-bytes=78 socket-bytes=64` in both
the operation tool and Ruby prepare assertion. Reload, background workload,
noise refusal, stack transitions, convergence, capture binding, cleanup and
marker logic are unchanged.

All four BPF profiles rendered from the actual final plan and captured member
shape with distinct fix/oracle/adapter/validator identities and the exact shared
78/64 contract. Their rendered receipt SHA-256 is
`52314f1a1e751672ea7b69788700b3ab2aa9c579e5aaabec49064b32ae911703`.
The generated atomic runner source was taken directly from its Nix derivation;
its comparison function accepted the exact zero-header/unchanged-payload case
and refused a nonzero header, changed payload, wrong return value and wrong
output size. That five-case log SHA-256 is
`5599649e1bab1c835dca9503a38f4260be436da1644475768653bf296352ce8e`.
Nixfmt 1.5.0 check, `nix-instantiate --parse`, Ruby syntax for all four rendered
scripts and `git diff --check` passed.

The source-rooted dry graph admitted the four operation-tool derivations plus
the final qualification check. It contained the existing synthetic livepatch
and kernel fixtures but no real kernel, kpatch/livepatch producer, QEMU or VM
derivation. The dry-run JSON and diagnostic stream SHA-256 values are
`784929b7a11f45a175c12dba46c9348c8d4d76ad419c7bde6e689bcadfeb8579`
and `654263815394f70ce7533234cd19fc80232dd897450309e6ab2a894908885c2b`.
A fresh Luna/low watcher ran the one admitted batch under original exec session
`49312`. It built all four operation tools and
`fdsrn17pq4mixs1ha78wr4p8q963mv05-livepatch-qualification-check.drv`;
the stack-manager component passed all 33 tests in 134.907 seconds. The batch
completed with exit 0 in about 173 seconds, no unexpected graph member and no
surviving process. Build-log SHA-256 is
`28125a8789dc74ec24213bdd5fd184d9f74bf362ba05a9ff2df3dd16cc3f5de4`.
No helper or BPF program was executed at runtime.

The final plan is source-bound to `d615c839...`; after removing only
`sourceRevision`, it is byte-equivalent to the published `0091e151...` plan.
The matrix is unchanged at SHA-256
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`.
All four producer drv/out tuples and normalized derivation JSON inputs are
byte-identical to the published baseline; producer-table SHA-256 remains
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
The helper-only source change therefore changes the qualification derivation,
not any kernel module producer or captured module identity.

Mandatory Nixfmt/RuboCop pre-commit hooks and all commit-message hooks passed
using the declared Ruby 3.4.12, Overcommit 0.76.0, Git 2.54.0 and Nixfmt 1.5.0
tools. An initial clean-B4 shell attempt was stopped before hooks after it began
realizing an unrelated large closure; two direct-PATH setup attempts stopped
before hooks for missing `tee` and `overcommit`. Their effects were reconciled
before the single successful hook/commit path. The correction is folded into
the BPF logical owner as `d817ee2390aec55117b87a51caf087c3e898d327`.
Ten other commits are ordinary range-diff equals. The stacked-qualification
commit appears changed only because the already-corrected success literal is
hunk context; zero-context stable patch IDs for old `6542c2ce...` and new
`9fd9df207...` are both
`34a9a91614dcdf7512350d604e1625d5d56356b6`, proving its actual added/removed
lines are equivalent. Final docs remain last. No fixup/WIP commit remains.

Raw receipts are in ignored directory `.bpf-atomic-framing.EWZVm1/`.
Application topic, canonical main and indexes are clean, every owned process is
terminal, and no remote ref moved. Runtime discrimination for the two affected
AMD semantic rows, review, main transfer, publication and any resumed campaign
remain separate lead-owned gates. This package performed no capture, cache
write, CI control, push, integration, deployment, activation, cleanup or
lifecycle action.

## Combined BPF framing and owning-kernel selftest head

The accepted BPF framing correction and the accepted owning-kernel selftest
correction are combined at clean application head
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`. Dated backup
`2026-11-21-livepatch-combined-pre-transfer-main` retains published head
`0091e151a68006100e5db3d129db838a03645b1b`; backup
`2026-11-21-livepatch-bpf-framing-before-selftest` retains the accepted BPF
topic `d615c839ecb1e3d9077b031ff05bea85752a8be0`. The canonical main ref was
moved with an exact-old `update-ref` guard, then reattached normally. Both the
canonical and isolated worktrees are clean; no remote ref moved.

The published-to-final delta contains exactly two paths, 42 insertions and 19
deletions:

- `os/livepatches/batches/6.12.113/2/qualification/helpers/bpf-atomic-fetch-precision.nix`,
  SHA-256
  `e7a32ae522be06533d3a3497c6cd40bab74738fdf6b140d328fe2f2a2012c476`,
  byte-identical to the accepted BPF candidate;
- `tests/suite/kernel/vpsadminos-selftests.nix`, SHA-256
  `5586eb175075bbb707dad3530f07f49df2537015ec9ea5972d70fe7e67487683`,
  byte-identical to accepted owner4 commit `a7e0c3df6ce601b52a85befa6fd712ff192ec0fb`
  with stable patch ID
  `0e1225d7dc3dddde3fef3e33852934b62dcd143b`.

The selftest correction is folded into the logical E2 CI owner at
`f7b1a065e3e25fc7e7b36d7c8e52fbf1a6833a5f`; the BPF correction remains in
the BPF owner at `d817ee2390aec55117b87a51caf087c3e898d327`. The final series
has the same 12 logical topics and no fixup/WIP residue. Nine other topics are
ordinary range-diff equals. The stacked-qualification topic differs only
because the corrected BPF success literal is hunk context: its old and new
zero-context stable patch IDs both equal
`34a9a91614dcdf7512350d604e1625d5d56356b6`. The final documentation owner
remains last. The range-diff receipt SHA-256 is
`b707a71877840aa9e1631a42d9239ce2c281e3b94d55bf24d8fdca1b50b0cd13`.
There is no migration, schema, persisted-state, lock, native-pin, generated
dependency or repeated update stream in this two-path correction.

The selftest fixup commit used a temporary `-F` message and the declared Ruby
3.4.12, Overcommit 0.76.0, Git 2.54.0 and Nixfmt 1.5.0 environment. Nixfmt
pre-commit and all text-width, subject, trailing-period commit-message hooks
passed before autosquash. An initial detached-main command stopped before the
guarded ref update because the worktree's Overcommit signature was absent; an
initial direct sign attempt stopped before mutation because its single GEM
path lacked `rexml`. The existing declared topic and main GEM paths then signed
the unchanged configuration, after which the one guarded transfer completed.
No uncertain ref effect or surviving process remains.

The clean-head plan is source-bound to `d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`.
After deleting only `sourceRevision`, it is byte-identical to the accepted
`0091e151...` plan. The matrix is unchanged at SHA-256
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`.
The normalized catalog is unchanged; the exact catalog-source interface is
also unchanged from the accepted baseline. The four producer drv/out tuples
and four normalized derivation JSON/direct-input records are byte-identical;
their producer table remains SHA-256
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
The four generated BPF operation-tool derivations and outputs are likewise
identical to the accepted BPF package; their table SHA-256 is
`bc9dedc0c68fdd35bc46ef0413e1d48d44668b3ca194be5f83b810a4a254ef1f`.
No producer or helper-tool realization was repeated.

The source-bound qualification derivation changed to
`d1n5gkiwwdyz1zhx9fdc3f0nrny2vd84-livepatch-qualification-check.drv`.
Its dry graph contained 54 synthetic/static derivations and five small fetches,
with no real kernel, kpatch/livepatch producer, QEMU or VM. A fresh Luna/low
watcher ran exactly that admitted derivation once. The stack-manager component
passed all 33 tests in 138.923 seconds; the complete command exited 0 after
about 146 seconds. Build-log SHA-256 is
`2396fdd49bf70a352870b2fa0cd030332421a1d19c6b1a1ae906ab525c2e6960`.
The original watcher handle is terminal and no owned process remains.

Raw receipts are in ignored directory `.bpf-selftest-combine.IYhSel/`.
The complete final series, two-path hashes, guarded transfer, normalized
plan/catalog/matrix, all four producer comparisons, BPF operation-tool
comparison, dry graph and qualification log are retained there. The final
324-row ordinary inventory, mandatory affected review, publication and any
runtime or campaign activity remain lead/owner4 sequenced gates. This package
performed no capture, runtime oracle, VM, CI control, push, integration,
deployment, activation, cleanup or lifecycle action.

## Focused AMD BPF runtime admission

This focused runtime package is bound to clean application head
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`, and final plan SHA-256
`61bfc8d5890061fb88dd9d049f7056f342b4e9c4956322bce7d4f62a3ba3f6aa`.
The local host passed the planned AMD/KVM admission: x86_64
`AuthenticAMD`, AMD EPYC 7551, AMD-V/SVM and KVM hypervisor flags, and
read/write `/dev/kvm`. At preflight it had 64 GiB available memory and 79 GiB
free on the store filesystem. No package-owned TestRunner, QEMU or livepatch
operation was active.

A fresh canonical capture was created from the exact d74 plan and the four
accepted producer outputs. Capture SHA-256 is
`082cf53f5382d7ced098d5b4418f02b24c58e52a6db993f5e25d030d6711f861`;
its verification receipt SHA-256 is
`458721a469222d5be98f163969c0cb5c5da390f3f4d8ca3f8ac0be4dfab3d65e`.
It binds source d74, lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`,
four planned/captured members and the accepted `.1` through `.4` producer,
module, module-hash and input-digest identities. All four outputs were already
valid and remain protected by their accepted artifact result roots; no kernel,
kpatch or producer was rebuilt or substituted.

Runtime stopped at the first exact TestRunner prebuild-graph admission. Both
requested rows select one `kernel/livepatch-fix` configuration, the
`amd-livepatch` runner class and release set `6.12.113.4`. Their dry graphs
contain the expected test system, QEMU tool, operation helper and existing
livepatch-module inputs. The base kernel outputs
`pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113` and
`hncj0a1kppfjfjb60k8b9iv2as5402v1-linux-6.12.113-dev` are valid. However,
the exact kernel-module prerequisite
`qa4za7dcih42skahjm5ygg5rpy72ig8v-zfs`, deriver
`bm9p26q796dvmrgfz78ya1db17z0321q-zfs.drv`, is absent and Nix classifies it
as a local build. Consequently the dependent
`sr4k2mmvsfymghslf5z2c9xmrn16amnw-linux-6.12.113-modules` output is also
absent. Building the ZFS kernel module would violate this package's
cached-kernel/module-only boundary, so no TestRunner prebuild, guest, row or
Luna watcher was started. Row-1 and row-2 dry-graph diagnostic SHA-256 values
are `58e2d7d9b7a3671b5e46c58fe5620cc8c5689af6026063785b024737df3cab0d`
and `0838c24d7f5d021933e257982d9531cf8fb0d1947b7d51b43cf44fa65561ab50`.

The smallest continuation is to publish or otherwise make the exact signed
`qa4za7d...-zfs` output available through the configured cache, then confirm
the unchanged dry graph substitutes that output and resume the original serial
atomic-fetch then NULL-argument rows. An equivalent module, alternate kernel,
local ZFS build, runner-label change or retry was not used. A read-only
`nix-store --query --roots` invocation reported and removed three already-stale
unrelated notification-root symlinks while confirming the four accepted
producer roots; it removed no store object or initiative producer root.

Raw receipts are retained in ignored directory
`.focused-amd-bpf-runtime.d74.fXkb3D/`. The fresh capture is evidence only and
does not establish runtime qualification. This package performed no guest
launch, livepatch insertion, host module load, source/index/history edit,
capture publication, remote CI control, fetch/push, deployment, integration or
session lifecycle action. No package-owned process or watcher remains.

### Focused AMD dependency continuation

The lead subsequently authorized exact realization of the unchanged ZFS
prerequisite and its kernel-modules aggregate, while retaining the prohibition
on a Linux kernel, kpatch or livepatch-producer build. A bounded query reported
the exact ZFS output as available from each configured trusted cache; the query
receipt SHA-256 is
`64da98bba0e1e1fcf8e2ccf89f2cb68c34ae0b86aff27112b35dfe719582ba60`.
Normal realization nevertheless fetched only three small tool inputs and built
the exact `bm9p26q796dvmrgfz78ya1db17z0321q-zfs.drv`. It then built the exact
`rs3xij1xfw4f6rb12lp85jds25s5mx64-linux-6.12.113-modules.drv`, together with
its small builder input. The resulting roots point to the required
`qa4za7dcih42skahjm5ygg5rpy72ig8v-zfs` and
`sr4k2mmvsfymghslf5z2c9xmrn16amnw-linux-6.12.113-modules` outputs. Both paths
are valid. The already-valid Linux and development outputs, four livepatch
producers and fresh capture identities did not change.

The single Luna/low watcher then reverified the capture and stopped at the
first post-dependency graph admission, before TestRunner or QEMU. The dry graph
contained four expected generated runtime-manifest derivations named
`lp_612113_{1,2,3,4}_*-runtime-manifest.json.drv`. The conservative admission
guard matched those names with its broad `lp_612113_[1-4].*.drv` producer
pattern and reported a forbidden producer dependency. It did not report an
actual `lp_612113_*` module producer, kpatch or Linux-kernel derivation. The row
1 post-dependency graph receipt SHA-256 is
`9ef74ff81106bb51cc2a74fdf8dac3e635553deeadd6746036f217b4d3a8bfd7`.
Under the package's first-failure rule, row 2 admission and both runtime rows
were not started. No guest existed, so there was no guest cleanup operation.

The watcher exited 1 after about 22 seconds and is terminal. Its complete log
SHA-256 is
`8ea5575c83b5743db990c276a23357c1e5f4d87748eaea0d609a0f6bdfd1c0cd`;
the exact driver SHA-256 is
`eca275395309a85839a011a4a65dd71f3b6a3709b2f58e43cb50c80b7f14df60`.
There was no retry, source or metadata change, host module load, producer or
kernel build, VM execution, remote action, deployment or lifecycle action. The
focused atomic-fetch and NULL-argument runtime outcomes therefore remain
unproven.

## K1 AMD KVM source and payload package

This source-only package uses selection packet
`selection-approval-kvm.md` at SHA-256
`3c114bb187f9e697f15ab01b023001b2e548913c21698198e91043b4465972e2`,
the accepted implementation brief in `design.md` at SHA-256
`2a71f26eccaeb3cd8cbe7a64a13abebca5a1cb699a1aa2bcc2fa344063a7cb94`
and state-contract amendment SHA-256
`acf9a5503b06920fb834be19c33151036e9bd1fa2ea3ea8b12e85ad3dea21583`.
The amendment changes later operational qualification, not the four selected
sources or their ordering. This package adds no customer VM reset,
recreation, device-denial, quiescence or historical-clean-state gate.

The registered Linux worktree
`worktrees/2026-11-18-livepatch-backport-process/linux-k1-amd` starts at exact
target `1dfea587406b7dd79973831d1677fb2418e5e9aa`. Its clean source head is
`a872c1e2813b1f70065bf76cfdf07498689cb847`, tree
`b6fe63e3539c57c2ec9989e10f02b7380bba454e`. The four commits and intermediate
trees, in stable source order, are:

1. stable `25c85d5831201391fb920d51067c6d93cce55348`, upstream
   `b6408b6cec5df76a165575777800ef2aba12b109`, carried as
   `267f3807faf87e652e8b0544dbede9fbe1dd8e60`, tree
   `63ae8539980cc58f5e98f874a8a2304ee8d1febd`;
2. stable `f9197a9dd1408e203147326139122f9c5312ce9c`, upstream
   `8d397582f6b5e9fbcf09781c7c934b4910e94a50`, carried as
   `2d24ccae4a9b11a48159f5d5d9dade1a441975cb`, tree
   `2534ff1eb9f6bb71c7fa21d3b081fd96e4e6ef1d`;
3. stable `11d347b7edf5093d69aca72317300798a32bfd6b`, upstream
   `b53ab5167a81537777ac780bbd93d32613aa3bda`, carried as
   `55cee89e1eb27e24f1c7964edda02e3ae6ebb09b`, tree
   `a2dc2c016ead5f7f9a5faf11370448a275e0a39d`;
4. stable `af79992ecdb6817970d757fb5d853b8d9b55a0d6`, upstream
   `5d291ef0585ed880ed4dd71ea1a5965e0a65fb53`, carried as
   `a872c1e2813b1f70065bf76cfdf07498689cb847`, final tree
   `b6fe63e3539c57c2ec9989e10f02b7380bba454e`.

The SEV port moves `kvm->lock` before the target's `sev_guest()` check while
retaining the target's selected `sev_pin_memory(..., 1)` pin policy. The
NextRIP port uses the target's pre-rename `guest_can_use()` helper. The LBR
port preserves the stable helper/caller dirty-bit split. The final CR3 port is
the unchanged stable correction and composes with the LBR change in
`nested_svm_vmexit()`: failed host-CR3 restoration requests a triple fault and
continues the corrected cleanup path. No prerequisite or unrelated refactor
was added. The complete source delta is confined to
`arch/x86/kvm/svm/{nested.c,sev.c,svm.c}`, 27 insertions and 21 deletions, and
`git diff --check` passes.

The registered application worktree
`worktrees/2026-11-18-livepatch-backport-process/vpsadminos-k1-amd` starts at
`c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`. Clean topic commit
`471fe68cde9a7079064d1a3d7d6d8895f8598b00`, tree
`cf4b9dc6595bc8a8699ded5dcf93f24903cc196b`, adds exactly these four canonical
`git format-patch` payloads:

| Payload | SHA-256 | Git blob | Stable patch ID | Carried patch ID |
| --- | --- | --- | --- | --- |
| `kvm-sev-lock-register-region.patch` | `db613d67a4fa8b7a237e7366014c2ba619a084ed97f83f6772c1e90e479bc7d7` | `14fd8342e9e85c99b0b7ce60d3e3c73caf727f91` | `555d8d45f268d70471e5393e7a7e441b09ff6b06` | `25b9e2b0255169cfdd76c2c4ffa41675c964215d` |
| `kvm-nsvm-use-saved-nextrip.patch` | `0cab45c1c1afc5f111317a4b1a0419632e9a58f9489b9ab88f148381ebd1f591` | `97caf4e486f3862c49c9587a2ea52e2b6e8e1874` | `fde9ce54cf316931c8e974b94569fec6c48fc3df` | `bde3a2e49207e535fb3f4fdbbc44c2e680661f88` |
| `kvm-nsvm-preserve-guest-lbr-clean-bits.patch` | `f0142813363041336d1b5aa7c58b0bab258304e67d13d13d353103d8f22faaf8` | `1764e300fbe176964041829dc9c80ef94bc57737` | `bf23ff633dc664730a4c0abeb7f00937396a7c9d` | `63c70b592d4d07159a377401b46fc58e6255b7ae` |
| `kvm-nsvm-continue-vmexit-after-cr3-failure.patch` | `889be29bb6bf90b4a1eccc638d8385152cc390878e81ee241b3750ca65df9769` | `48f2150f40d3107286a777c8cc7c393799e1931c` | `eab33f295b5f8f22406083cc8c0d833dd8e478e4` | `eab33f295b5f8f22406083cc8c0d833dd8e478e4` |

The corresponding stable format-patch SHA-256 values are, in the same order,
`6365d087dcdf003029a4858707c257bd65e92593200fc0e532bc73ba7f7714a0`,
`5cc2303c45ff5e07b5eec988c60e64329b66c90c9741e16ef87abb6454934579`,
`480645085d1aa4c4e18a12aecf808dcad060b6c42bcfa793041886a2b8163e97`
and `765ad3c5e82a772f22f3faa5ee7f5596336c7d882b9899499b7e7f39c8689fdf`.
The CR3 payload is stable patch-ID equivalent. The other three patch-ID
differences are exactly the documented target-context adaptations. Every
payload retains the original author, date, complete stable sign-off chain and
upstream commit identity; only the adapted payloads add a bounded
`[vpsAdminOS: ...]` context note.

An alternate index based on exact target `1dfea587...` applied the four stored
payloads in order with `git apply --cached --whitespace=error-all --verbose`.
Every affected file applied cleanly with no rejection or whitespace failure.
The intermediate trees are the four source trees above, and final replay tree
`b6fe63e3539c57c2ec9989e10f02b7380bba454e` is byte-identical to the Linux
source head. Full replay-log SHA-256 is
`52db2a8475e131acca3f09c1072972c9139337783a1458ad6ebfd8caa6be55c4`.
An LBR-only half ended at `a2dc2c016ead5f7f9a5faf11370448a275e0a39d`
and retained the old CR3 early return. A CR3-only half ended at
`3bc48c2b6298f828feb024cb344bf82c795a03f6` and retained the old LBR dirty-bit
placement. Both differ from the full union; negative-union receipt SHA-256 is
`e51405897c3ce081bfc0efe86619feef47e83e82801cc75289a4659762265bcb`.

The unchanged Overcommit configuration was installed and signed normally in
the isolated application worktree. The authoritative commit invocation used
declared Ruby 3.4.12, Overcommit 0.76.0, Git 2.54.0 and Nixfmt 1.5.0; Nixfmt
pre-commit and all commit-message hooks passed. TextWidth emitted only the
accepted warning for 73--80-column message lines. The cached and committed
four-path whitespace checks pass. A preceding explicit hook run reached its
terminal state with an unchanged index, but its yielded output was not
retained and is therefore not counted as a check receipt.

Raw replay, stable-format-patch and patch-ID receipts are retained in ignored
directory `.k1-amd-source.nh51ga/`; `patch-ids.txt` has SHA-256
`6734aa9746a265626f36736721bbfd40313b4dd44b40459b8ad2bd5f0b984250`.
Both topic worktrees are clean and no source was published. This unit creates
no release-5 catalog, descriptor, oracle, qualification entry or target-page
claim. It ran no Nix kernel, kpatch, producer, CDO, module, capture or runtime
command. Emitted-function/closure discovery, artifact inspection,
qualification and runtime operation evidence remain later packages.

## K4a shared KVM continuity operation

The initial K4a interface review established that the repository's one-shot
KVM smoke program could not truthfully provide the earlier specialized
nested-SVM/VMX, SEV, LBR, SMM or guest-memfd operation claims. No application
file had been edited at that stop boundary; the owned untracked validator draft
had SHA-256
`b3ce36c05deda5a816c229e91edcebf21c6d2cd624d8a7066544c9a2aece8d8b`.
It is retained only as superseded diagnostic history. The implemented contract
is the corrected design at SHA-256
`6474d556caa856c40c0c936069eb15445990c379a463deb8e3ec60994c1d3c18`:
all ten fix-local identities use only `persistent KVM_RUN VM continuity`.

The registered application topic retained accepted K1 commit
`471fe68cde9a7079064d1a3d7d6d8895f8598b00`, tree
`cf4b9dc6595bc8a8699ded5dcf93f24903cc196b`, as its exact parent. Logical K4a
commit `f078ad7c23f24600ad40fc35d64af9b7ec6f42b6`, tree
`200bfdc758f8e9a8c2a35acc8826404a5eaf358e`, changes only:

- `os/livepatches/batches/6.12.113/5/qualification/helpers/kvm-operation-safety.nix`,
  SHA-256
  `4acf3fd4f0e4fb3cdaaf6381498f4d1d81d835a829a0c284281eb6b15dc31504`;
- `os/livepatches/batches/6.12.113/5/qualification/validators/kvm-operation-safety.sh`,
  SHA-256
  `768fbf5d3da105a80b1e468d9bdbcc5e47ef7ed794db5cfccdfccd701b08f41e`;
- `tests/suite/kernel/livepatch-lifecycle/kvm_smoke.c`, SHA-256
  `af0d6eb1f3ed1b28fd2204dc95159e08a8042b2698eadfe1a3f53ea22aca32c6`.

The C tool preserves the existing no-argument setup, one `KVM_RUN`, exit-reason
check and exact `kvm smoke passed` output. Its opt-in
`--loop COUNT_FILE STOP_FILE` mode retains the same KVM, VM and vCPU file
descriptors, executes an HLT/back-jump guest without vCPU reinitialization,
atomically replaces a non-symlink counter after successful `KVM_RUN`, refuses
non-monotonic or invalid state and exits zero only through its owned regular
stop file. Invalid CLI forms were exercised against the built binary and all
exited before `/dev/kvm` access. No one-shot or loop VM operation was executed.

The shared adapter imports the existing release-2 lifecycle and starts this one
owned process on native. PID plus `/proc` start-time identity and monotonic
progress are checked at every inherited forward and reverse checkpoint; only
the owned stop file, process and state are removed. The shared validator maps
the exact fix, oracle, platform, adapter and validator identities, then
delegates the existing schema-1 marker checks. It adds no marker schema,
`fixedScript`, phase-specific assertion, optional capability result or
specialized-operation claim.

The actual adapter signature rendered all ten profiles and thirteen AMD/Intel
rows. Every render retained an empty inherited `fixedScript`, one lifecycle
module and the generic operation label. Unknown-profile and unsupported-platform
adapter evaluations both refused. The validator passed one exact-interface
positive fixture and refused unsupported profile, wrong platform, missing
marker, non-increasing progress and non-converged boundary fixtures. The first
disposable validator fixture stopped because its synthetic marker was
pretty-printed over multiple lines; it is retained as a setup failure and was
corrected to the real compact single-line marker before the one focused run.

The only realized checks were bounded tools. The source-rooted smoke derivation
was
`/nix/store/xz10790jwhwadkz3pi8ysmq71ajh9yw3-livepatch-kvm-smoke.drv`;
its admitted graph contained only the source derivation, this C compilation and
a small stdenv cache input. The rooted executable is
`/nix/store/1xy3bmi2x5iks6djpzr63p98nfw848rn-livepatch-kvm-smoke/bin/kvm-smoke`,
SHA-256
`cfb1ae3c1873238ada5aa90842cd5e1235e2ff9764a8de63b25b98d75c42d6ef`,
compiled with `-std=gnu11 -O2 -Wall -Wextra -Werror`. ShellCheck 0.11.0 was
obtained from its exact signed-cache output after a two-node dry graph and
passed the shared validator. Nixfmt 1.5.0, `bash -n`, `git diff --check`, exact
ten-profile/thirteen-row counts and absence of new capability, fixed-result or
marker-schema fields also passed.

Raw fixtures and rooted bounded outputs are retained in ignored directory
`.k4a-shared-kvm-operation/`. The render fixture and validator-driver SHA-256
values are respectively
`e9f3c6082eec445cc4aeefd8d1bd7f3f7ab8c54b8a1e7a34e82e2a24bf2db3a9`
and
`6e7f8f7b033cbaada175cff9ba5e9810853fc9ef4fecf290c0234b0cc38eda6c`.
An explicit pre-commit invocation reached a terminal state with an unchanged
index, but its yielded output was not retained and is not counted. The
authoritative commit invocation used declared Ruby 3.4.12, Overcommit 0.76.0,
Git 2.54.0 and Nixfmt 1.5.0; Nixfmt and all commit-message hooks passed.
TextWidth emitted only accepted warnings for 73--80-column body lines. The
topic and index are clean and no owned process remains.

This package supplies only the stable shared import/validator contract and the
bounded opt-in smoke loop. It creates no thin fix-local wrapper, oracle,
descriptor, catalog, target-page or producer input; K1 payload bytes remain
unchanged. Same-VM progress on AMD and Intel, transition behavior, emitted
object closure, artifact inspection and qualification remain post-commit review
and later-package evidence. No kernel, kpatch, producer, CDO, capture, QEMU,
VM, CI, cache publication, push or deployment action ran.

## K4b combined KVM affected-object discovery stop

The accepted corrected discovery contract is design SHA-256
`5bae695f1bbb0a5ca033309e2f1a50cc2dd88ada8b3a3a5fd7dec9cda650f6d4`.
Its source preflight replayed the eleven accepted K1--K3 payloads with zero
fuzz onto native `1dfea587406b7dd79973831d1677fb2418e5e9aa`; combined tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98` changes eight direct objects and
two headers. The evaluated configured constituent set remains 49 unique
individual goals: 31 `kvm`, eight `kvm_amd` and ten `kvm_intel`. Preflight
script, payload-order and log SHA-256 values are respectively
`40dd4ea7868f79fa6017342e17c587edaddd2156465c1be3dcc33d3390cf1967`,
`06af7d42ff5b941d3aa925a32cc949d3ed938906519d9a6857f13f0d03899dfa`
and `9c69fd303fa11569e471bb3037004d65c3286329dfa8a550bb993c65e1f717c4`.

Five terminal disposable-driver attempts exposed setup boundaries before any
KVM constituent or CDO comparison. Their exact object-batch log SHA-256 values
are, in order, `4a85aa5923ea5c14c0f9fe848d42b39acd2b95d4fb1be3854232084f16aca624`,
`8ec18ec1c501e8ae7d6f9472852f1cf8c44559bd57382ae7cb13c3fe9a03f3b5`,
`0244711275dce1ba540571a0cc6a058aac6b822bf66c22663a6146aaeaba3257`,
`ac3e0c64a5c183464864bace6b3d875f352dd8486f3c43c9d65fb930be7b715d`
and `419d61b7cf3710cf7bea3d36acb225295ee0dabfcd4dc65c3ce159ae8664fb15`.
They preserve, respectively, the read-only retained-tool copy, read-only
configuration copy, imported `out` collision, absent exact `flex`, and missing
configured ZFS/unsupported direct-header-goal failures. Exact signed-cache
substitution then restored nine declared native build inputs plus the retained
stdenv without local or remote build; materialization and identity receipt
SHA-256 values are
`9aa8cbf5dccd3c32f8d36cf1f9ec6f64509ece247db6a6ac6a9a374e437b1fcb`
and `6f4720824bd6bcc790ce5db5b0c1dad395c47c7b4f68e06e29d44568575bb5e3`.

Attempt 6 used driver SHA-256
`6e278d1b4760dba271b4fbdb2ce5d176b265717ec15869ab49190f371c9c4334`.
Bash syntax and exact locked ShellCheck 0.11.0 at error severity passed. The
driver reconstructs the retained producer ordering with exact target-dev,
configuration, `Module.symvers`, `scripts/module.lds`, script-shebang and
ZFS-builtin inputs. It gates native and combined-patched `syncconfig` before
the source-supported single goal `arch/x86/kvm/vmx/vmenter.o`; the remaining
48 goals and carrier/CDO comparison are unreachable until those stages pass.

The fresh Luna/low watcher ran attempt 6 once and observed terminal status 127
after 97.1 seconds. Native preparation completed the exact shebang and ZFS
integration, with log SHA-256 values
`e041813677ceeb636b5858a3459e4ed64137ea0ec3378ddf262c5d09d7924c2b`
and `53f3484bd30cf4fa6b608be14800d9a09490131a137614eb11ac8a9bf19cca9e`.
The next receipt-only NAR query used unqualified `nix-store` after importing
the retained producer `PATH`, where that command is absent. It failed before
patched preparation or either `syncconfig`; attempt log SHA-256 is
`7b88c124ef5f215900fa100f6de6356bb8d122331ddf6c3b5fbf6fc51480bf45`.
Post-stop inspection found zero KVM `.o`, `.cmd` or dependency files and no
owned process. The prepared native `.config`, `Module.symvers`,
`scripts/module.lds` and `copy-builtin` retain their pinned hashes. Application
head `5338a562254d3d53df55993b49231412639a6ef3` remains clean.

This stop establishes no changed-object, emitted-function, import, relocation,
artifact or runtime result. No composite object, module, modpost, kernel link,
producer, capture or VM command ran. Attempts 1--6 and their roots remain
preserved; correcting or rerunning the receipt boundary requires a new lead
release under the first-failure contract.

The released command-resolution correction preserved attempt 6 and resolved
receipt-only Git and Nix commands before importing the exact producer
environment. Its final driver SHA-256 is
`5067c30476718578be871d76c4b8ec44734429dee36e29faf293a4ac8a24d2c4`;
the attempt-6-to-7 diff SHA-256 is
`0737d85dd8eac6a3c36e5735bc6a6d7298bdfacdeaa6d45804480537f76157a3`.
The bounded no-build check ran the actual immutable Git/source/config receipt,
the exact stdenv shebang function, synthetic carrier selection, ELF/import and
configured-versus-built-in symbol collectors, and expected non-zero `cmp` and
`grep` status paths after importing the producer environment. It verified that
Git and `nix-store` remain absent from producer `PATH`, while the exact producer
make, GCC, flex, bison, bc, pahole, Python and analysis tools resolve unchanged.
It also matched ZFS source NAR
`sha256-yjo5FO1zJhLDx/i0pFi7w6cTojDrxkmtu337JcEpGLM=` and target-dev NAR
`sha256-szyD9cLkquqE61SZmpmOKXfD5gNFzzfLpkHttysFzDY=`. The no-build log and
complete receipt-manifest SHA-256 values are
`ec0c106637a8d250897e7064614aa33842ff1a9a44c25bdcf9f56d391b348416`
and `ca54e0c89294840187577a33850c26e761967fe25a9406cf914d65c6c6a17655`.
No source tree or build command ran in that check.

Attempt 7 then ran once under a fresh Luna/low watcher. Both exact native and
combined-patched `syncconfig` stages completed. Native and patched `.config`,
`auto.conf`, `autoconf.h` and `rustc_cfg` remained byte-identical to configured
authority, with respective SHA-256 values
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`,
`e1356fbb77c19dfe5fe705f926871fc9dee05b8aa1d5d801ea658634b871ce3e`,
`79b97409de819697db6910ef607d194dcf19665c86e892668692261712f29a0a`
and `7641d1e41b63551ac89122124b0d39688f8197416f724e2fe609e1d9feb6ba8f`;
full stage-1 identity receipt SHA-256 is
`d2587fea85c4fd560035977a1f0934ffa4b45213c203dc46be2df77c49daee13`.
Native and patched sync logs have SHA-256 values
`cb74b1e7069bec85b6ec6dda869aef3effa5eaceba6474516c1be8774afd1947`
and `500a1c443aba0fa1fd2680eae64566e71b80b7b8e16973c4d0913aa828103075`.

The source-supported `arch/x86/kvm/vmx/vmenter.o` stage used the literal pinned
make, `ARCH=x86_64`, `kpatch-cc gcc`, wrapper `HOSTCC` and exact `KCFLAGS`;
command receipt SHA-256 is
`61ac8fbaab183adbde8e1833a6cb5ab20dbfe2cc5f6feeb42d382cb669b72365`.
Kbuild's prerequisite preparation nevertheless entered `tools/objtool` and
attempted to link its `fixdep` helper in the owned session path. The exact Nix
GCC wrapper refused that output as an impure path. Attempt 7 exited 2 after
about 4 minutes 31 seconds; representative and top-level log SHA-256 values are
`7b03ff040183a466404a57ae2ea84ccaeee675f20939d7804b165166301a5439`
and `70028856b393eb9499310f2c0892d640350583c1488944a81e6826a52a36f6e5`.

This is a target host-tool/preparation stop after successful configuration,
not a KVM source or CDO result. No KVM asm-offset header, constituent `.o`,
KVM `.cmd`, composite object, `.ko`, modpost, kernel link or CDO output was
created. The remaining 48-object stage was unreachable. Attempts 1--7, both
command-resolution receipts and all roots remain preserved; no process remains
and application head `5338a562254d3d53df55993b49231412639a6ef3` is clean.

### K4b corrected host context and attempt 8 stop

The corrected disposable driver has SHA-256
`079226185ac06620683ec01f5e56b015267003d28e7a956f0fc05a65c71d88c2`.
Its attempt-7-to-8 diff SHA-256 is
`601bb9221bdc21d5b033c23b80a9f99f0de8059a3fba46b01eacf28ee0b692ee`.
The complete no-build command-resolution check imported the retained producer
environment, observed its original `NIX_BUILD_TOP=/build`, and rebound only
the build top and four temporary-directory roles beneath its owned receipt
root while preserving `NIX_ENFORCE_PURITY=1`. It exercised the immutable
source, NAR, command and collector routes after import. Its final manifest,
top-level log and environment-role receipt have respective SHA-256 values
`895109112c315ec1b9a0ce1b21c29721a7687b6ce9cb962b0c297553192ca03c`,
`fab22c3608e40061751a69ae1bd7123f816e7c9ed6d6d0b29c4a33a6154327d0`
and `a1c09aa67e050d7acc013a70e48244a35bb141189e6900cc21d4a0b892d68544`.
Bash syntax, whitespace and ShellCheck 0.11.0 at error severity passed. The
check ran no preparation, compiler or CDO command.

A fresh Luna/low watcher then ran attempt 8 exactly once. It exited 1 after
about 5 minutes 25 seconds, with top-level log SHA-256
`aa2306519b562eab3faa7d21fe07638c9b029c04ba35ec71c00b38b5771d6de6`.
Native and combined-patched `syncconfig` again preserved the configured
`.config`, `auto.conf`, `autoconf.h` and `rustc_cfg` hashes
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`,
`e1356fbb77c19dfe5fe705f926871fc9dee05b8aa1d5d801ea658634b871ce3e`,
`79b97409de819697db6910ef607d194dcf19665c86e892668692261712f29a0a`
and `7641d1e41b63551ac89122124b0d39688f8197416f724e2fe609e1d9feb6ba8f`.
The complete native top-level `prepare` also passed. Its command and log
SHA-256 values are
`0878e1d57712c7a56718d21bdc6c56c6aa6d911b74c054b47da7c18bd81f31d2`
and `bb055368d862cd5dcc2522c2d47602e6662f5c0f8ead819bd430ee686ee46558`.
After preparation, the retained objtool and both reinstalled stackleak plugins
matched the pinned hashes
`c4c57487a7db827dfe1abbe784105c442c729fc7f7fab8df368022369bffc571`
and `030e27ddcd50841bfc0921b2c3bcb32d4c33ccbb0faa0d5d897394e40e4ffa73`;
the full receipt has SHA-256
`79228b65028bf9d64931fa1e86bed9d91a97bf102699abece70be750a444d952`.

The representative command then requested only
`arch/x86/kvm/vmx/vmenter.o`, with the exact `ARCH`, `CC`, `HOSTCC`, `KCFLAGS`
and command-line pinned `objtool=`. Its command and log SHA-256 values are
`7d8a1e172e449bf341e678ef614775adecb6e47bdeb43f2e095c3b348cdb8ded`
and `8df11c7c36ce312bf5307a024a6c18b9c2419232ce32536076b1e9baba459ec8`.
Kbuild entered `scripts/gcc-plugins` before generating the natural KVM offset
dependency and rebuilt `stackleak_plugin.so`; the generated command receipt
has SHA-256
`a31575fb8747fed1aa0c34c79bf9ce1a00bdef9abfe2bffd9b84aac39bc3429f`.
The native plugin consequently changed from pinned
`030e27ddcd50841bfc0921b2c3bcb32d4c33ccbb0faa0d5d897394e40e4ffa73`
to `2551bfb62a89289088bcaa15fd770b1a089d8df64e63530db784613ff6c5e4cd`;
the patched tree's copy remained pinned.

The command emitted `vmenter.o`, `.vmenter.o.cmd`, `kvm-asm-offsets.s` and
`kvm-asm-offsets.h`, with respective SHA-256 values
`f15fccb412dacb98ee4382faa3beb2bfbb1fe12d14f24dd21f347a5934264c54`,
`46b0f2962047f0a875d6a25cc5b1a09a63ba85a4c04484f7db14d6d8b4af01c4`,
`df05d2df8046083d410054663aa1aa1260429b778e2d78096a9df13b17bc8d88`
and `c073c0a1105f025eb568f0ae3c42f343ecb5ad083428ecea6de19552813c5f32`.
They are retained diagnostics, not accepted constituent or descriptor
evidence: the mandatory post-command tool check failed before the
representative-object milestone. The other 48 constituents, patched objects,
carrier selection and CDO comparisons were never started. No composite KVM
object, `.ko`, modpost, kernel link, producer, capture or VM command ran.
Attempts 1--8 and all receipts remain preserved, all owned commands and the
watcher are terminal, and no KVM inventory or runtime claim follows from this
stop.

### K4b owning-Makefile correction and patched-input stop

The accepted owning-Makefile clarification is design SHA-256
`498d2ad69b7591c0f527cc6af63f1100a6de13e06c2e7cc2a7f01363b260a7d2`.
The held, unexecuted 39/10 exemption driver remains byte-identical at SHA-256
`970ef6ca1672e7c5835a7bbbcd0086495999f7873ba3498b578d2da5a2a67fdf`.
Its direct `virt/kvm/*.o` commands were rejected: they lacked `-DMODULE`,
identified each basename as a separate `KBUILD_MODNAME`, recorded a
`KBUILD_MODFILE` and did not run objtool.  The corrected driver instead used
the literal owning goals
`arch/x86/kvm/../../../virt/kvm/<member>.o` from the included
`virt/kvm/Makefile.kvm` list.

The no-build owner audit covered the other 39 configured objects and passed
with receipt SHA-256
`ffb3bdf841434cb4bd138aa3bd43010c8d54223376cd0d2a9e0d6594a548af6d`.
The first corrected watcher then rebuilt only the ten rejected shared objects.
Every saved command has `-DMODULE`, module name `kvm`, no `KBUILD_MODFILE`,
the external pinned plugin arguments and pinned objtool.  The ten-row
lexical-to-physical map, ten-row shared audit and complete 49-object audit have
respective SHA-256 values
`0db7d6244aa78d0c63d900f15ead864376fb0fa37f74a265ceaacbce1ed0d2ef`,
`5a6690148cc4defeb658518ae3d20ce95301f582d26e7fc583278a389874e32b`
and `76e2eea05bc6489ee4f711f39c64d82532d90e08027d667785612862c358fa0f`.
The selected native carrier inventory contains 37 unique rows.  The batch then
stopped before patched compilation because the disposable collector checked
`patched/$stem.c` without the object's directory and misclassified
`virt/kvm/kvm_main.c` as assembly.  Its terminal log SHA-256 is
`6e0d08fda5ac710a0592e5357f2dfcceba6f3a36aa7fe9d80a677ab2cde04d4f`.

The bounded collector correction preserved that native computation and changed
only the source-type lookup to include the canonical directory.  Driver and
no-build 49-object preflight receipt SHA-256 values are
`c1a6bd2ed9e757b135c473b2336bfc432eb2b0a44c7677f6282f219ab64d9d38`
and `5567d90c87f107458c1e53163e9097142ebfb9a111b9e4dfe2d95530f4867f34`.
The next watcher reused the native owner receipts but the first patched compile
failed before objtool or CDO: the combined-patched tree lacked
`arch/x86/include/generated/asm/rwonce.h`, while the accepted native tree had
that file and 20 generated asm entries.  The exact owning compiler command and
stderr have SHA-256 values
`d8532cda871b3edfba6d6a5bebe4ba1022b057f37214fb80dc9891fad75d4b70`
and `468c640436be4bfe795c98a8ca6e06345d8c1d677c15dd5ae60d56fe40544290`;
the terminal batch log is
`f3272a3dfd804d33efd4cba5500fa85c4700b0fe1c40be921fc6d545c3530fbb`.

No patched KVM object, objtool pass, CDO output, composite object, module,
modpost, kernel link, producer, capture or VM result is accepted from these
continuations.  Both watchers and every owned command are terminal.  Further
work requires a source-grounded decision about the prepared generated-header
authority for the combined-patched comparison tree; the native 49-object
inventory remains preserved but is not a linked livepatch artifact.

### K4b patched generated inputs and modular-parent stop

Design SHA-256
`9d2d28a546ca751bb3040f3f47c04cce8208d35c7830ac2ea9aff2a2a253505a`
resolved the incomplete patched input tree without another preparation.  The
37 frozen carrier dependency records rederived exactly 24 generated headers.
Their list and complete source/destination hash-and-mode table have SHA-256
values
`32a803a49f12cf170c997da7c967f6d7046db1dba46c3bee0dcd1f3d8f31bc37`
and `968c09105f8a3de9a99011e32b4846e3b59764cfa5993e26d597eb4e3a59c55b`.
The transfer retained only the two existing generated configuration files plus
those 24 headers; final file-list and complete no-compile receipt SHA-256 values
are
`d140527b9ceb2167d7c531969dd541b1a239430fd5b97d1562f0491081406db8`
and `1ba5458939164f22bba4cb911f755ae3d601525102450f3e70e8b43ad1b441e7`.
No command/dependency file, tool, object, source, configuration or
`kvm-asm-offsets.h` entered the patched tree.

The fresh watcher then replayed only `virt/kvm/kvm_main.o`.  The exact owning
compiler command and pinned objtool returned zero with empty logs; the compile
result is `0/0`.  Its fresh object/command receipt has SHA-256
`9e570738641b8ae2807e7cc9c0cb0f2446845be893eee34a3dc25477afbba92b`.
The first CDO invocation nevertheless returned 1 and emitted no object:
`find_local_syms` could not find matching `kvm_main.c` local symbols in the
parent vmlinux symbol table.  The CDO and terminal batch logs have SHA-256
values
`a1c28981c63803fa59830a3bffe51c2a1993e0d9eb6116cdc365f20089d5cbfa`
and `45c6c80172f7b34aed8748ad3119fd64cafdfab2a40ef6dcf463da10b5896411`.

Both original and patched objects contain a local `FILE` symbol named
`kvm_main.c`, but the pinned parent `vmlinux.symtab` contains no such row.  The
target configuration builds `KVM`, `KVM_X86`, `KVM_AMD` and `KVM_INTEL` as
modules, while the retained producer cache has no `kvm.ko.symtab`.  The
remaining 36 patched carriers and all later CDO/ELF inspection stayed
unreached.  Resolving the correct configured KVM module-parent symbol authority
may require changing the current no-composite/no-module-link boundary; no
substitute symbol table, module link or retry was attempted.  The watcher and
all owned commands are terminal, and this remains provisional object evidence,
not a livepatch artifact or runtime result.

### K4b grouped module-parent native modpost stop

The accepted module-parent authority is design SHA-256
`292cf64283045c712e8d41a83a77551935428834a396218fe2a1fd35036c1a8c`.
The corrected disposable driver, complete no-build command/containment
preflight receipt and preflight log have SHA-256 values
`807dee8bb2fd7238a3844ed9fe60a0ab26d96cadd0756d3696b1bda50d5b9b75`,
`d1aace9ce53d633f11dcc5c34ed21bc9d97a9b63212116da3e1835bf08c83a85`
and
`bb87e7109464a7041261498923a5e747fe688ce9382354eed07cfee8cc4180b5`.
Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity passed.
The no-build boundary rechecked all 49 native owner commands, the accepted
direct patched `kvm_main.o` and `.d`, absent patched `.cmd`, exact module-goal
destinations and the imported producer command paths.  An earlier preflight
mistook the real target of the saved-PATH `ld` symlink for the path returned by
`command -v`; its preserved log SHA-256 is
`da284dc8bcb63043802b174bd1ce353b4782c66f0152c70818f93a44f64a2275`.
The correction kept the exact GCC/binutils wrapper and changed no compiler or
linker input.

One fresh Luna/low watcher then invoked the grouped native goals
`arch/x86/kvm/{kvm,kvm-amd,kvm-intel}.ko` together.  The exact command and log
SHA-256 values are
`dac69ae24a9b16ecd1dbd9b4da9b86a85993a42876e3612eaa25362f91619c13`
and
`2986054db2542a7479fe676b9a86f77b94be959a8275fe47cf3777403dda6776`.
Kbuild reused all 49 accepted constituent objects and command bytes, generated
the three composites and `.mod` lists, then entered `single_modules`.  Because
this bounded diagnostic tree has no `vmlinux.o`, `Makefile.modpost` selected
`modules-only.symvers`.  The native invocation did not set
`KBUILD_MODPOST_WARN=1`, so modpost stopped after reporting unresolved ordinary
vmlinux imports (706 additional warnings were suppressed).  Top-level make
returned 2 and the watcher returned the same terminal status.

All 49 constituent object and `.cmd` hashes remain unchanged.  Configuration,
`auto.conf`, `autoconf.h`, `rustc_cfg`, natural `kvm-asm-offsets.h`, pinned
objtool and pinned stackleak hashes remain respectively
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`,
`e1356fbb77c19dfe5fe705f926871fc9dee05b8aa1d5d801ea658634b871ce3e`,
`79b97409de819697db6910ef607d194dcf19665c86e892668692261712f29a0a`,
`7641d1e41b63551ac89122124b0d39688f8197416f724e2fe609e1d9feb6ba8f`,
`c073c0a1105f025eb568f0ae3c42f343ecb5ad083428ecea6de19552813c5f32`,
`c4c57487a7db827dfe1abbe784105c442c729fc7f7fab8df368022369bffc571`
and
`030e27ddcd50841bfc0921b2c3bcb32d4c33ccbb0faa0d5d897394e40e4ffa73`.
No `.ko`, patched grouped build, CDO output, livepatch module, kernel link,
producer, capture or VM was reached.  The watcher and every owned command are
terminal.  The next source-grounded decision is the native diagnostic modpost
interface when `vmlinux.o` is deliberately outside this bounded package; no
warning-mode retry or substitute symbol table was attempted.

### K4b bounded modpost admission and patched host-preparation stop

Design SHA-256
`3a52d1edc714b3d6fefb291e9ff127e24e646158e430f9861f0cc0fc807d51ca`
settled the bounded warning-mode module-parent contract.  Two early normal-mode
continuations stopped before `make` because their receipt checks counted or
forbade the three already accepted native composites.  Their terminal log
SHA-256 values are
`b387ff912223161968a5491b6110f861ed8757760351d356e34ed3055f1d9b73`
and
`79f8da26d26ecfc1650d2fb6bd3af32c4381b961b2156704abc4a8f17cc74384`.
They produced no compiler, modpost, patched-build or CDO effect.

The corrected grouped native invocation completed under
`KBUILD_MODPOST_WARN=1`.  Its batch and complete Kbuild log SHA-256 values are
`b5aaa8a708133d8958ab00499acdf6a0feea85fd60e25721dfbd9d2475081431`
and
`ffd3f171c6859f09bb95da6218b9c7cac742e4f12028c9f24f2fdb81700ed420`.
All 49 constituent objects and the three composites remained unchanged.  The
three diagnostic modules were emitted only as local FILE/sympos parents.  Their
`modules-only.symvers` contains 362 KVM-family rows, and its normalized rows are
byte-identical to the configured target subset at SHA-256
`230ed6974199eb0a9886f0c00d80575c2033540b4573f97cb94efbaa2c2e5eb5`.
The complete native import table has 1,126 data rows and SHA-256
`5854d9f0312014a54fa1d1cbf6bdf79bf9b31b8d9a994e52dc18a18dec2be500`;
every strong import resolves in the grouped family or immutable configured
authority, and there are no absent weak rows.

The first post-build collector accidentally included the V=1 shell command
that prints the warning text.  Anchoring collection to actual warning/error
lines was a receipt-only correction.  The required complete normal-mode
reuse/collector preflight then returned zero without running `make`.  Its log
and receipt-manifest SHA-256 values are
`5dee74d888566fd104893122c0bd778ff63da781a9c58ac639e862d2bd6e0013`
and
`ee94413ff2e11c76ef33bc8fd67e2ad16b4fb414461f147e4d0bc6ca1bfc05ce`.
Missing, extra and unrelated generated export rows and unexpected diagnostics
are all empty.  This establishes the native diagnostic parent admission; it
does not make those modules loadable or establish a livepatch artifact.

The subsequent patched grouped invocation stopped during natural Kbuild host
preparation, before any patched KVM constituent, module, modpost or CDO.  The
batch, expanded command and Kbuild log SHA-256 values are
`3b885868b16cac527daef0f5a887ba118298551600113ed9d34e219797e390d5`,
`30f9b4e572aa3ef000374e8f32a3f0a22e75811194bb90d1f25225f2395e7f49`
and
`792151236efff2716f5ead03027dc429141748560ebb6bfd758d8bda59380911`.
The pinned Nix compiler wrapper rejected the new
`tools/{objtool,bpf/resolve_btfids}/fixdep` link outputs as impure paths because
the accepted patched tree is outside the rebound `NIX_BUILD_TOP`; neither host
output exists.  The patched tree still has only the preserved direct
`kvm_main.o`, with no Kbuild `.cmd`, module or `modules-only.symvers` result.
The packaged configuration, `auto.conf`, `autoconf.h`, `rustc_cfg` and seeded
`Module.symvers` retain their accepted hashes.  No purity-scope broadening,
host-output transfer, extra preparation or retry was attempted.  A
source-grounded patched host-preparation context is required before the paired
parent proof can continue.  All watchers and owned processes are terminal.

### K4b exact build-root correction and x86 CDO stop

The r4 purity failure was an implementation role mismatch: the compiler's
`NIX_BUILD_TOP` named the fresh receipt directory instead of the accepted tree
that contains the actual native and patched outputs.  The corrected driver is
SHA-256
`92887aea6aaf5d9faf964c99718bfc5d55d3177044ae6d5905f84b6b4bbb396c`;
the r4 driver is preserved byte-exact at SHA-256
`8b280452676dee3f4168c4d79f14f349c381f6d8ab513fb7d00112dfb093a505`.
The corrected role binds `NIX_BUILD_TOP` to the exact physical
`object-batch-attempt8` tree, keeps the receipt root separate and places all
four fresh temporary roles below that build root.  The pinned GCC wrapper's
own `badPath` predicate admits the native and patched roots, host-tool outputs,
six module outputs and temporary paths.  The role table is SHA-256
`74d6a028848f1f3fd1b2a988f2d23c58e4a9b0405f7ca138fd597c45399ca190`.

The complete real-role, no-build preflight returned zero after traversing the
actual reuse and native collector path through the patched-make boundary.  Its
log and complete receipt-manifest SHA-256 values are
`8ff27e1139fa8e128363aa4cfc9c4f4c5104b57d5ee0509cb85b440295ee79f1`
and
`93a1f3b4563c161d4a918027be8042a80c620aab9c47b6cf7ee97650918f4bec`.
It preserved the r4 partial natural generated state, whose 48-file path/hash/
mode table is SHA-256
`61be1f39fd57cf014c6beb33ae969819402e938aac745283ced0b18cb622e562`;
none of the 26 prior generated authorities is missing.  The source,
configuration, seeded symvers and external analysis tools remained exact.

The fresh continuation completed the patched grouped warning-mode build and
the paired module-parent admission.  The terminal batch and patched Kbuild log
SHA-256 values are
`0d82dda484464bc154e1f6e8509c8bdc453bfb6be6a34113ea0408e0b935e8b2`
and
`11384b10d0ff17b4c99bea40d592cdf19afd705cfd3ccc1b99dc23d6e97835ea`.
Native and patched normalized KVM exports are identical at SHA-256
`230ed6974199eb0a9886f0c00d80575c2033540b4573f97cb94efbaa2c2e5eb5`
(362 rows); their complete import tables are identical at SHA-256
`5854d9f0312014a54fa1d1cbf6bdf79bf9b31b8d9a994e52dc18a18dec2be500`
(1,126 data rows).  Both absent-weak tables contain only their header at
SHA-256
`6d09521e70aea9ad42ba9f458de565485ae5993284380bfccf5e4783c1f50c7c`,
and both generated `modules-only.symvers` files are identical at SHA-256
`509bcab29fe772fbb126fda1c46cf3f48dfa5bd1308ffb440fff09c53d6acd62`.
Missing, extra and unrelated export rows and unexpected modpost diagnostics
are empty in both modes.  This proves the diagnostic parent/table/import
authority only; the modules are not loadable deliverables.

CDO accepted three no-difference comparisons (`kvm_main`, `dirty_ring` and
`pfncache`, status 3) and emitted the `guest_memfd` comparison at SHA-256
`6a5f63cd0e2b3d9b2ad33751177cf5fc24b92348536bb31211afb5682a928dc2`.
The next carrier, `arch/x86/kvm/x86.o`, returned status 1.  Its CDO log SHA-256
is
`e7848e91438ddbb9f096327b3e0843dd44f83d5203f035bd611671f460b8adef`:
21 jump labels in the patched functions use module-defined static keys
`kvm_has_noapic_vcpu`, `apic_hw_disabled` or `apic_sw_disabled`, which CDO
rejects unless the source uses `static_key_enabled()`.  This is a substantive
patchability/source-adaptation boundary, not a receipt failure.  No retry was
attempted; 32 selected carriers remain unreached.  No livepatch module,
producer, capture or runtime result was created.  The watcher and all owned
commands are terminal.

## K4b static-key source adaptation package

This source-only package implements the accepted
`K4b-MODULE-STATIC-KEY-R1` design at design SHA-256
`96e54e793d6a99a4bf0769e30ceb4359ed43faa3bf60d402a3991e9e353cb174`.
It does not compile a kernel object, diagnostic module or livepatch module, and
does not establish CDO, producer, capture, transition or runtime acceptance.

The registered Linux topic is `linux-kvm-adaptation`, branch
`2026-11-22-livepatch-kvm-adaptation`. It starts at native source
`1dfea587406b7dd79973831d1677fb2418e5e9aa` / tree
`98b471c891dfbc27ef5dcd9d1149f01564bd65b1`. The exact eleven accepted K1,
K2 and K3 payloads replay in their settled order as commits
`9f56ded37af8038d9c4d0327f0aa4799cb522e9d`,
`789b47ef9c5f67c0ae6ba9299078a8352ae93395`,
`ffbf64b4be1dde027082459f2f96151fe9402ebf`,
`db5384ecfe6a76a77efee0da0f889faf864389c4`,
`328ca6c0f26247d3914c051faca6defc0a61fbf4`,
`33cd0b21591dcde3dd0d353e545199ea3d7284df`,
`58f7532568983b4dcbfeaf7392c16489070c4496`,
`ff309e0bdf0bb5b8c60d058d32872749ab091b9c`,
`7894e480e69f3b443a6588768b0905ed8bdc1a08`,
`9e9f23ca6eaee6b451e4619e4e80a824ea765080` and
`334b80ff27c98dc9f005296608fa0befa25e682a`. The last of these has the
required pre-adaptation tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`. Their eleven payload SHA-256
values are byte-identical to the accepted K4b payload manifest; the fresh
comparison table has SHA-256
`a88ea88d73026c41728393e4dca49307d3f8df2a6e5a18b80d0bb378c5355a47`.

The genuine downstream adaptation is commit
`05151d3f92652d1c1a4bdd50c8d769d9967dec46`, parent `334b80ff...`, tree
`e5c0e5f1164e2901a8ceb571a941244914944301`, subject
`[vpsAdminOS] KVM: avoid modular jump labels in livepatch`. Its complete
source delta is 19 insertions and seven deletions in exactly:

- `arch/x86/kvm/x86.c`;
- `arch/x86/kvm/regs.c`;
- `arch/x86/kvm/svm/nested.c`; and
- `arch/x86/kvm/vmx/nested.c`.

The source checks preserve the mandatory post-`KVM_SET_LAPIC` PPR/CR8 update;
use the exact false-key predicate
`!static_key_enabled(&kvm_has_noapic_vcpu) || vcpu->arch.apic` once in
`kvm_set_cr8` and twice in the named nested-VMX entry tests; and re-pend
`KVM_REQ_GET_NESTED_STATE_PAGES` immediately before all three SVM and both VMX
false returns. The only common source caller remains the existing
`vcpu_enter_guest` request consumer and no common re-pend remains. The
adaptation adds no `apic_hw_disabled` or `apic_sw_disabled` reference, changes
no `lapic.c`, `lapic.h`, key writer, configuration, Kbuild or unrelated source,
and preserves the accepted 64513, 98863, 68081 and 99176 semantics.

The application topic starts at accepted K2 head
`89073e9a8d72d51334c8b975e2469af3f5d423dc` / tree
`a311048853c2f3b1a44083b53711193636909866`. Its sole new commit is
`cc83416e6057a1c7357b5360aec03dbf8d4199d6` / tree
`d180d5605d3bb5f7775c823701c540a2a1888188`, adding only
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-apic-key-reads-for-livepatch.patch`.
That file is the unmodified canonical `git format-patch` of `05151d3f...`:
SHA-256 `3bd24b4fccee37cc3bccaa220f011fa7f1806e7a1666fd33acbaa6828b749ad9`,
Git blob `d1bc9079a0d4f44a63e2ff85f9ac281ff33df7fb`, stable patch ID
`9e38bca48ad6eb01a207584c17bb968924a99073`. A detached zero-fuzz replay of
all eleven payload objects reaches tree `fd2c828...`; adding this payload
reaches tree `e5c0e5f...` exactly. The replay log SHA-256 is
`a79dc74a7a52dc874ce580fbfdaf48ef6e616aa3ba9de6c7f08c1f9f6c9cab1f`.

The application commit used a temporary `-F` message and the declared Ruby
3.4.12, Overcommit 0.76.0, Git 2.54.0 and Nixfmt 1.5.0 environment. Nixfmt and
all commit-message hooks passed; TextWidth emitted only two non-blocking
73--80-column warnings. An initial clean-B4 shell attempt was stopped before
Git or hooks after it began materializing the unrelated full development
closure; its process and an earlier broad read-only store search were
reconciled before the successful direct declared hook run. The Linux
repository declares no non-sample hook framework; its adaptation used a
temporary `-F` message and a signed-off downstream commit. Both registered
topics and indexes are clean, and neither was pushed.

This isolated application topic is intentionally the accepted `c15`-era K2
source context, not a transplant onto the corrected canonical `5338` line.
It adds no descriptor, series, default, catalog, target-page or oracle wiring,
and leaves the old K1/K2/K3 topics and histories unchanged. There is no
migration, persisted-state or obsolete/fixup history. Later object discovery
must retain the unchanged native 49 and original diagnostic parents, but must
refresh the four patched constituents (`x86.o`, `regs.o`, `svm/nested.o` and
`vmx/nested.o`), patched parent/table/import evidence and all 37 CDO decisions.
The anticipated import delta is `static_key_count` in `kvm` and `kvm_intel`;
this source package does not claim that emitted result or transition safety.

Ignored raw receipts are under
`.k4b-kvm-object-discovery/static-key-source-r1/`. The source-contract and
hook logs have SHA-256
`7d19e9ddf105dcb6689d2ade992ca0006bc12069cddbcb8c9885d807d1d83cec` and
`1976499dcca058ac7c50310730ea2e24d9934d2dce10e3f99dc0ed5d0e933ff9`.

### Static-key source review remediation

Mandatory affected review report `df326bf0-a349-47b8-9b8f-05151d3f9265`
found no Blocking or source defect. Its one Important finding was that both
permanent commit descriptions omitted the validation required by the downstream
patch-series policy. The source package above remains the historical receipt
for reviewed Linux head `05151d3f92652d1c1a4bdd50c8d769d9967dec46`
and application head `cc83416e6057a1c7357b5360aec03dbf8d4199d6`.
Those results are not relabelled as results of the amended heads.

Before amendment, the exact reviewed heads were preserved as dated refs:

- Linux
  `refs/backup/2026-11-22-k4b-static-key-source-reviewed-05151d3f` ->
  `05151d3f92652d1c1a4bdd50c8d769d9967dec46`;
- application
  `refs/backup/2026-11-22-k4b-static-key-payload-reviewed-cc83416e` ->
  `cc83416e6057a1c7357b5360aec03dbf8d4199d6`.

The amended Linux owner is
`08a3ebc6c3bc373a4078e37ce196ae28862126d1`, with unchanged parent
`334b80ff27c98dc9f005296608fa0befa25e682a` and unchanged tree
`e5c0e5f1164e2901a8ceb571a941244914944301`. Its message retains all original
rationale, provenance and sign-off and now records the completed source-contract,
zero-fuzz, scope, predicate and retry-path checks plus the pending compilation,
CDO, module and runtime validation. The old and new Linux trees are identical;
there is no source or hunk change and the stable patch ID remains
`9e38bca48ad6eb01a207584c17bb968924a99073`.

Canonical `format-patch` output was regenerated from `08a3ebc6...`. The amended
application owner is `fca02364d25a7d520c5574ee58939e8213d28f5f` / tree
`36fad7e77001743e59bb8b065a5c972872d53682`, with unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`. Its only path remains
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-apic-key-reads-for-livepatch.patch`.
The old-to-new file delta is six insertions and one deletion: the canonical
`From` identity changed and the supplied validation paragraph was added. The
complete `diff --git` source section is byte-identical. The new payload has
SHA-256 `e8ae5f0e6a690899246888ed0ccac7cb03fb2cba094b4ec4300731281dd43e6b`,
Git blob `36a705b9a3cd0076a087eb4d3734f4708dd4dffb` and unchanged stable patch ID
`9e38bca48ad6eb01a207584c17bb968924a99073`.

Fresh current-head checks passed: canonical payload byte equality, old/new
source-hunk equality, the exact four-file negative and predicate/retry contract,
whitespace, commit-message width, and zero-fuzz replay of the unchanged eleven
payloads plus the amended canonical payload. Replay again reached pre-adaptation
tree `fd2c828f636bb247b12ff1047df4021c09b7ea98` and final tree
`e5c0e5f1164e2901a8ceb571a941244914944301`. The replay and source-contract
logs have SHA-256
`d7ee35874138d5e85bd23464bf348366f1df28bac4697a318456fe9381142f9f` and
`c77c49c2b98524b1cb70d5431e90b7c00158c7f51c3e49d992d6b47515a53da1`.

The amended application commit used the declared Ruby 3.4.12, Overcommit
0.76.0, Git 2.54.0 and Nixfmt 1.5.0 environment. Nixfmt and all commit-message
hooks passed, with only four non-blocking 73--80-column TextWidth warnings. Its
hook log SHA-256 is
`8ee1d6b30187954a1a0a20cc1b8c92abfee4d3e6f74b5b92b0c1545cf52a383f`.
The Linux repository still declares no non-sample hook framework. Both topics
and indexes are clean, the disposable replay worktree was removed, and no
owned process remains. No compiler, prepare, diagnostic module, CDO, producer,
capture, VM or runtime operation ran during this review remediation.

## K4b adapted-source diagnostic stop

The post-review diagnostic used accepted design SHA-256
`96e54e793d6a99a4bf0769e30ceb4359ed43faa3bf60d402a3991e9e353cb174`,
reviewed Linux `08a3ebc6c3bc373a4078e37ce196ae28862126d1` / tree
`e5c0e5f1164e2901a8ceb571a941244914944301`, and canonical payload SHA-256
`e8ae5f0e6a690899246888ed0ccac7cb03fb2cba094b4ec4300731281dd43e6b`.
The payload applied at fuzz zero only to the disposable attempt-8 patched
tree. All ten approved changed paths and all 49 configured constituent sources
then matched the reviewed Linux tree byte for byte. The application and Linux
topics remained clean.

Driver SHA-256
`c123a8a523d42df8c2235ab7e45ddca8dd707785d53833fab2f7d208e8bd6dd6`
passed Bash syntax and locked ShellCheck 0.11.0 at error severity. Its complete
normal resume/native collector preflight exited zero with receipt SHA-256
`165546eb546666102b8d8095f1f04f499455a1faa967654113e0bce2bc710fba`.
That preflight re-admitted the exact native 49 objects, diagnostic parents,
configured inputs, physical build-root/purity boundary, and 1,126 native
module-import rows. The pre-build patched object and command hashes were
identical to retained r5 authority.

The single watched grouped patched build recompiled exactly the four authorized
constituents and left the other 45 object and command hashes unchanged:

- `x86.o`: `c7e927f186d8f21c3d37b3f0fcd60bd9abb96b500d047f102a224c7dcc39c9bf`
  -> `4fcfae132e16f9858223f10313281c5659e994ed355a9b8f62cdf7a5ad7e8d24`;
- `regs.o`: `039f1a284b4173665073524bad6358bb977c5ac9fcc1c74f9a223c57341fdd1a`
  -> `4e81494175d9c15392fa5be2d23f4a47e84eba37eb0b5eec62e5e86efc3e2c40`;
- `svm/nested.o`:
  `a2347336003633feae2a52e918a395a66ff14392d3d27003e7cfec360134f036`
  -> `47c3a09e414d280f876e4cf75abf3cbd96e931a61da0f579894571820691e776`;
  and
- `vmx/nested.o`:
  `9082102e27cf050f30687b66fad1ead6206e850b5757c314fda70e3bb4f8e9ad`
  -> `60f6946b49f0f7a15e362631adb9cd6d3e4d27f309cb1e7c2b5cbd048498f1fe`.

The refreshed non-loadable diagnostic parents completed. Their SHA-256 values
are `8f347eff0ad7d895950ab9318764ca7554be105c29b3fedc5857ff84f26615a9`
(`kvm.ko`),
`c29e1c8858bcd0c8c0ab32ec732253d750fbfdc24314b7d57374a85ec464c704`
(`kvm-amd.ko`) and
`cc7372f9836cde67a757d8fe2a20e6afbb89ed6209f9736f0918d1224febbd6c`
(`kvm-intel.ko`). Native and patched generated KVM export tables
remain byte-identical at 362 rows, generated `modules-only.symvers` remains
`509bcab29fe772fbb126fda1c46cf3f48dfa5bd1308ffb440fff09c53d6acd62`,
no generated export is outside configured authority, and no
unexpected modpost diagnostic or absent weak import appeared. Patched imports
are the 1,126 native rows plus exactly two configured
`static_key_count`/`0x389b64a2` rows, one each in `kvm` and `kvm_intel`.
There is no removed import, and the existing
`kvm_has_noapic_vcpu`/`0x3f510ff5` rows are unchanged. The patched-parent log,
import table and module-identity receipts have SHA-256
`6381b4a0ca258b05e82cb14a273228874c164f5d4a3c1d88174ae8a4ceb08603`,
`cb20904a3261ed010c38729559bea79b56f7b32f437e90f3ca657d0b65281d35`
and `c32f2df78c77a17484a45e63a2c1b9fda2567b44db8b30776a8ebcfbb4a87d4c`.

The first required CDO gate then stopped substantively. `x86.o` returned status
1 and emitted no diff object. The CDO reported 15 unsupported modular static
call sites across `emulator_read_write_onepage()` and `kvm_vcpu_reset()`, using
nine `__SCK__kvm_x86_*` keys: `get_cpl`, `get_rflags`, `set_msr`,
`vcpu_reset`, `set_cr0`, `set_cr4`, `set_efer`,
`update_exception_bitmap`, and `cache_reg`. It requires source-side
`KPATCH_STATIC_CALL()` handling. This is distinct from the reviewed jump-label
adaptation and is not a receipt, build-root, import-table or modpost failure.
The exact CDO log is under
`.k4b-kvm-object-discovery/object-batch-static-key-r1/commands/kvm/arch/x86/kvm/`
and the complete batch log has SHA-256
`e1b5c6e7d14816a8226f9e964776b175fc6bbb0cf5fbc7f474e2a3e566e116bc`.
The terminal 136-file receipt manifest has SHA-256
`cb4ffed5e921107d024aec7a91971749de1e3c598f0dd6d1f1c6aa6bcf924e2c`.

Only the first of 37 fresh comparisons ran; the remaining 36 are unexecuted and
there is no count-closed CDO inventory. The Luna/low watcher ran the exact
command once, returned exit 1, and is terminal. No retry, native rebuild,
descriptor, livepatch module, producer, capture, VM, runtime, CI, publication
or lifecycle action followed. The diagnostic parents remain analysis inputs,
not loadable modules or artifact evidence.

## K4b consolidated module-dispatch source package

The source-only correction follows final design SHA-256
`b02a5ddb1b051b01325ecc944e3b4a4dd818d33b926ff948a4b0a65bfc201650`.
The eleven canonical source commits remain byte-identical and ordered after
native base `1dfea587406b7dd79973831d1677fb2418e5e9aa`; their final parent is
`334b80ff27c98dc9f005296608fa0befa25e682a` / tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`. No approved security source was
changed or added.

The one downstream Linux owner was consolidated in place as version 2. Its
final identity is `53caf067b665183e229d8558486c7b82486da1a1` / tree
`c5f016339872b0367e187690076d68b718fbc2ea`, with the same parent above. The
reviewed predecessor is retained at
`refs/backup/2026-11-22-k4b-static-call-source-pre-08a3ebc6` ->
`08a3ebc6c3bc373a4078e37ce196ae28862126d1`. The exact source boundary is:

- `arch/x86/kvm/mmu.h`;
- `arch/x86/kvm/regs.c`;
- `arch/x86/kvm/svm/nested.c`;
- `arch/x86/kvm/vmx/nested.c`; and
- `arch/x86/kvm/x86.c`.

The source contract maps all 33 retained emitted/candidate entries: 32
mandatory KVM operations and one NULL-safe optional `post_set_cr3` operation.
Source-local helper reuse accounts for 26 literal `KPATCH_STATIC_CALL`
expressions; 33 is not a literal-expression golden. The optional key is queried
exactly once into a typed pointer and called only when non-NULL. The ordinary
permission-fault wrapper remains for all other callers, APIC and nested retry
placement remains intact, and no shared dispatch, operation key/writer, ops
table, layout or workload-transition contract changed. The source-contract log
has SHA-256
`f4fe6aff7a6285cc86bc0748accacad290665979b0f87686f8e02b39545e1b4f`.

Retained native dependency records identify 16 `mmu.h` carriers. All 16 are
already members of the original 37-object comparison set, so this source pass
adds no provisional carrier. The dependency summary and carrier list have
SHA-256
`324611f8c20ab48971ed50b4ea12c6e683d4ecf64b49782ad100752b9256b216`
and `dfb2f368b44e676adaa2015fe7f1cd582cba45ebc8d806c56927b6255a2b19fa`.
This is source/dependency evidence only; emitted closure remains a post-review
compiler/CDO gate.

The application owner was likewise amended in place after unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`. Its final identity is
`8f296d19963997e69a70ee11d26479ab08d88fd0` / tree
`16223a1864ac50519b770bc1dd2854483aa956db`; the prior owner remains at
`refs/backup/2026-11-22-k4b-static-call-payload-pre-fca02364` ->
`fca02364d25a7d520c5574ee58939e8213d28f5f`. Parent-to-head adds exactly one
canonical payload,
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-module-dispatch-for-livepatch.patch`.
The obsolete unpublished APIC-key payload is absent. The final payload has
SHA-256 `19e58ac96f405d4709bfd9b6d672e60c8c22c687382b40f8b6e40fbf27229fad`,
Git blob `0975f3e01071930f2e73290652dcbb71f32a84f8`, and stable patch ID
`6037658d0eafa6b4766884509fc95cb869a52123`. It is byte-identical to canonical
`format-patch` output from the Linux owner.

Zero-fuzz replay of the unchanged eleven sources reached the exact
pre-adaptation tree and the final canonical payload reached Linux tree
`c5f01633...`. The final canonical replay log has SHA-256
`e8c324b5c2f5c5d9fa4e70962f0d7a9118ff2613e3ca47bf4640227e89cefe12`.
An initial parent-owned replay command hit its 30-second execution boundary
during the second canonical patch and left only a disposable partial index in
`replay.aoqakM`; it changed no repository. A fresh installed-policy Luna/low
watcher ran the unchanged complete replay once, exited zero after about six and
a half minutes, and terminated all owned command sessions. Its complete replay
log SHA-256 is
`4b89f5f2670a708aad2d842f977c7dd6b2473bfc6b0880e01b2b5a97023b6960`.

Final strict `checkpatch` reported 0 errors, 0 warnings and 0 checks; its log
SHA-256 is
`a4ff0dc538423fa1e6a541c479c245849ea0b75cac2f63a615df8d0b9f015325`.
Whitespace, changed-path, message-width, stable patch-ID and canonical-byte
checks passed. The application commit ran mandatory Overcommit 0.76.0 under
Ruby 3.4.12 with RuboCop 1.75.8, Git 2.54.0 and pinned Nixfmt 1.5.0. Nixfmt and
all commit-message hooks passed; only non-blocking 73--80-column TextWidth
warnings remain. The final hook log has SHA-256
`f9e52050353f6948af8a4ddf228494034ca7ec4612d1c92f363f8321c38ae094`.
The Linux repository declares no non-sample hook framework. The aggregate
final-source check receipt has SHA-256
`3228805e4192f4e3daf91041fedafb3da75cf90c768a51c1dfb585b2b56697b4`.

Both isolated topics and indexes are clean. No compile, prepare, object/module
link, CDO, descriptor, producer, capture, VM, runtime, CI, publication or
lifecycle action ran in this source package. The existing native 49-object and
parent evidence remains historical authority; all adapted patched objects,
parents and 37 CDO decisions require fresh post-review validation.

## K4b consolidated module-dispatch diagnostic stop

The post-review diagnostic was bound to final design SHA-256
`b02a5ddb1b051b01325ecc944e3b4a4dd818d33b926ff948a4b0a65bfc201650`,
reviewed Linux `53caf067b665183e229d8558486c7b82486da1a1` / tree
`c5f016339872b0367e187690076d68b718fbc2ea`, application
`8f296d19963997e69a70ee11d26479ab08d88fd0` / tree
`16223a1864ac50519b770bc1dd2854483aa956db`, and payload SHA-256
`19e58ac96f405d4709bfd9b6d672e60c8c22c687382b40f8b6e40fbf27229fad`.
The five reviewed files were materialized only in the disposable attempt-8
patched tree. All eleven approved changed paths then matched the reviewed Linux
tree. The old five source files, all 16 affected objects and commands, and the
three prior diagnostic parents and metadata were preserved before mutation;
the historical output manifest has SHA-256
`6bb5b3486f4860dddffd00cb5f681f3bc41c6ca3a243b3638446e7cc63377d76`.

Diagnostic driver SHA-256
`9eeb67bdbecd853fc1cf595284a23dd6b281340f71cd57f15b0cb10384a522b3`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.
Its complete normal reuse/native collector path exited zero before the patched
make boundary. It re-derived exactly 16 `mmu.h` carriers, all inside the fixed
37-object set, and admitted native49, parent/import authority, physical paths,
purity, configuration, generated inputs and tools. The receipt manifest has
SHA-256
`5512cf19d884221d30a6052ae74ba794ac52458c545626c4da52cf320464b0b8`.
An earlier no-build attempt compared current static-key objects with the older
r5 predecessor manifest and stopped before make. That input-selection error is
preserved separately; the corrected preflight binds the accepted current
static-key object authority and changes no computation.

The one fresh Luna/low watcher ran the exact normal driver once and is
terminal. Native reuse and admission passed, but the grouped patched make
stopped with exit 2 before any patched parent or CDO result. Both
`arch/x86/kvm/svm/nested.c` and `arch/x86/kvm/vmx/nested.c` failed with
`fatal error: kpatch-macros.h: No such file or directory`. The batch and grouped
make logs have SHA-256
`a9ce5a434de27cc5d4f7be3c1513d8c4ed54b0dafa99639c4d259d17aa80d681`
and
`2bd5263177804c1cc9e95714de741f9f86e45920bbf97b2e6f275eccff402fc1`.

The header itself remains present and readable at the pinned SHA-256
`e3deff4215087088e5a37f6078e7c6d8d948f33da21b17759266baccbdab20fd`.
The literal Kbuild command retains the accepted `-I` path below the old retained
`/nix/var/nix/builds/.../build`, but the producer environment is rebound to the
physical attempt-8 tree as `NIX_BUILD_TOP` with purity enabled. The pinned GCC
wrapper's path filter removes absolute include paths outside `NIX_STORE` and
the rebound `NIX_BUILD_TOP`. Thus the accepted retained-header path and the
accepted purity/build-root boundary are incompatible in this execution. No
alternate copy, store substitution, path relaxation, compiler probe or retry
was attempted.

The parallel failed make left 13 of the 16 invalidated objects absent.
`svm/svm.o` was freshly re-emitted byte-identically, while `svm/sev.o` and
`vmx/vmx.o` were freshly emitted with changed bytes before the fatal include
error. Their command hashes are unchanged. The other 33 constituent objects
were not invalidated. The old three composites and diagnostic parents remain
byte-identical, seeded `Module.symvers` remains
`fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`,
and the exact config, `autoconf.h`, `rustc_cfg` and KVM offsets header retain
their accepted hashes. No parent/table/import refresh or one of the 37 CDO
comparisons ran, so there is no emitted-function or descriptor conclusion.

The Linux, application and canonical main worktrees and indexes remain clean at
their recorded heads. The watcher exec, both parent preflight commands and all
owned diagnostic processes are terminal. No loadable module, producer,
capture, VM, runtime, CI, publication, deployment or lifecycle action followed.
Continuation requires a source-grounded header authority/path correction that
preserves the accepted purity boundary; this packet does not select one.

## K4b diagnostic kpatch-header effective-path preflight

The header-only correction is bound to accepted design SHA-256
`4d7c67cdf265c1886cbfcdb200f06cc97fab986e626536228e48333e95db97fb`,
reviewed Linux `53caf067b665183e229d8558486c7b82486da1a1` / tree
`c5f016339872b0367e187690076d68b718fbc2ea`, application
`8f296d19963997e69a70ee11d26479ab08d88fd0` / tree
`16223a1864ac50519b770bc1dd2854483aa956db`, and payload SHA-256
`19e58ac96f405d4709bfd9b6d672e60c8c22c687382b40f8b6e40fbf27229fad`.
It staged diagnostic inputs only; it changed no reviewed source or canonical
payload.

The first staging wrapper, SHA-256
`f1760567acb4c38f1e896c95fe1b875b9f2f1c68cac8fd4dece46462ee5ea149`,
stopped under `set -u` while opening its pre-stage manifest, before either
header was copied. Its partial-state receipt is preserved at SHA-256
`19392656d39ecb544cd6e6179933fd6649641f13eef0e2345b5144957ece1efd`.
The corrected bounded driver has SHA-256
`684df6de6c68d10ea08368c3d18250f7c4b94a99e2498f832dcdef9e9a1ce04a`.
It passed Bash syntax, scoped whitespace and locked ShellCheck 0.11.0 at error
severity.

The immutable store, retained producer copy and staged copy of
`kpatch-macros.h` agree at SHA-256
`e3deff4215087088e5a37f6078e7c6d8d948f33da21b17759266baccbdab20fd`;
the corresponding three `kpatch-syscall.h` files agree at SHA-256
`a61c8a4cdaf339662f5a20cb71e6bad17677b8b953420a8e3c377b1f12eff296`.
The two staged files are regular nonsymlink files at mode `0644` under the
disposable patched `arch/x86/kvm/` directory. No `kpatch.h` or other kpatch
input was staged. The common pre/post staging manifest is literal-equal; its
only added paths are these two headers. The stage receipt and post-stage
manifest have SHA-256
`c62595195c87fda109afda05f5791f9c2ed40d66e72b7e618d5eee24d55728ff`
and
`13d4891e485a5633b0670cefb272c5c00f140d026b8c6256c64e2f0e36ec2d94`.
The exact three partial emitted objects and their available commands were
copied into the ignored historical receipt; the 13 object absences and the
unchanged old composites, diagnostic parents and module table were rechecked.

The complete no-execution branch derived four preprocessor commands from the
accepted historical `.cmd` authority. It retained the exact kpatch/GCC chain,
defines, forced headers, plugin, literal KCFLAGS and existing relative
`-I ./arch/x86/kvm`; it removed only MMD, compile and object-output arguments
and added `-M -H`. Its before and after manifests both have SHA-256
`13d4891e485a5633b0670cefb272c5c00f140d026b8c6256c64e2f0e36ec2d94`.
The admission receipt has SHA-256
`bececdef60a48d6b4a826b0adfe8448135ae8b73659063974635de7fd5165cb7`.

One fresh installed-policy Luna/low watcher then ran the admitted four-probe
batch once. It exited zero after 73.9 seconds; its execution session `42367`
is terminal. `x86.c`, `regs.c`, `svm/nested.c` and `vmx/nested.c` each returned
zero. Their exact command SHA-256 values are, respectively,
`f33c2f45046143ae173451d1b4f07a20b26cdc7ee29086652166365bc641f308`,
`b9289f491714aacd19fabfc7610d7f016145577aa67c527aa5f98f450bb16fc5`,
`1d85a43661631a04aa0b6439ac78605c5cc0b6eba2239c3c40cf55e2317a2b3d`
and
`0f0435f8073fff0fa9d8e550d5fa807419679553d67c6f8e902e7bf29447a65c`.
The wrapper's effective-argument receipts have SHA-256
`dcdbb34bcf1e9adcd1ada7d04135f3158a8e53089a911ee4b8f5acba5c328a3f`,
`47abe8ed35fe1788e7a1ce8d294d93c1a84f7674f56f25d2c1fdb9770f515618`,
`31e339599ddbdc5d3e4fe67a4aaefffc5ac44ada6a440794666f811fac721683`
and
`3b11dcddbbefbe924ef304d4a54096fb91c65312c35ba46137134eaa714def38`.
Each records the old retained absolute include being skipped by the purity
wrapper and the existing relative KVM include remaining effective.

The four dependency closures contain 870, 765, 780 and 804 unique headers.
Every dependency is a regular file below the frozen patched kernel tree and
has an exact hash receipt. The only kpatch-named headers in every closure are
the staged `kpatch-macros.h` and `kpatch-syscall.h`; each also resolves
`include/linux/livepatch.h`, and none resolves `kpatch.h`. The run receipt has
SHA-256
`9d113d11cf0830e1a4d6ffe6ab79d4d83cd90f195d0da1068749f12e5f427115`.
Its before and after manifests are literal-equal at SHA-256
`13d4891e485a5633b0670cefb272c5c00f140d026b8c6256c64e2f0e36ec2d94`,
covering all native and patched KVM source, objects, `.cmd`, `.d`, composites,
module parents and tables plus the frozen configuration, generated inputs and
tools.

No make, object compilation/removal/restoration, parent refresh or CDO ran.
The partial failed state remains preserved and is not accepted object evidence.
Linux, application and canonical main remain clean at their recorded heads;
all package-owned commands, the watcher and its execution session are terminal.
Object rebuild and CDO continuation still require a separate root release.

## K4b consolidated module-dispatch diagnostic R2 stop

The separately released object/CDO continuation remained bound to design
SHA-256
`4d7c67cdf265c1886cbfcdb200f06cc97fab986e626536228e48333e95db97fb`,
reviewed Linux `53caf067b665183e229d8558486c7b82486da1a1` / tree
`c5f016339872b0367e187690076d68b718fbc2ea`, application
`8f296d19963997e69a70ee11d26479ab08d88fd0` / tree
`16223a1864ac50519b770bc1dd2854483aa956db`, and payload SHA-256
`19e58ac96f405d4709bfd9b6d672e60c8c22c687382b40f8b6e40fbf27229fad`.
The two staged diagnostic headers retained their accepted hashes and modes.

Disposable driver SHA-256
`9b8f387f67a9cfd91f14bb454547211d758b297c9b1c79a317ae1907e0c9dc2e`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.
An initial no-build branch stopped before make because it compared current
unaffected inode and timestamp fields with an older static-key receipt. Its log
SHA-256 is
`6d1a7baa9e54c9318d75c7e6d9cfeab2389138b4964555677d9e15e60321d3ba`.
Object and command bytes were exact. The corrected receipt-only branch
snapshotted the current 33 unaffected files while retaining the accepted hash
authority. It exercised the complete normal reuse path through native parent
and import admission and stopped immediately before patched make with exit 0.
Its log and receipt-manifest SHA-256 values are
`d1d58e9f5e15b308bc4ed1f5ecbeb4668fe50d2d7dbf60a6b11b3d15345d97ae`
and
`18e549e4c24a5b8f202ed13034487168c41751fe1a84bec3248d2b46491dce4e`.
Neither no-build branch changed an object, module or parent.

One fresh Luna/low watcher then ran the exact normal driver once. Its unified
exec session `49051` is terminal at exit 1 after 4 minutes 50 seconds. The
grouped patched Kbuild operation itself completed under warning-mode modpost;
its log SHA-256 is
`a66c634cf804a593a61683db9bef9db88bf2d2911f2b2e63e461ee38cc14087e`.
The exact 16 invalidated objects were rebuilt and all four directly adapted
commands recorded dependencies on the staged header pair. The other 12 did not
acquire either dependency. The pre- and post-build constituent manifests have
SHA-256
`d5bb2369e9baebefbe13991c7f7dadadd78b099dfdb8d5bd0597dea8cabdcc4e`
and
`297c70da2b4f4990fa82a707f4c3eb2164874a07882f9fec83c032715ac4d4b5`.

The fixed invalidation and no-collateral contract did not hold. Twelve of the
16 rebuilt objects changed bytes: the four reviewed direct objects plus
`emulate.o`, `debugfs.o`, `mmu/mmu.o`, `mmu/page_track.o`, `mmu/tdp_mmu.o`,
`hyperv.o`, `svm/sev.o` and `vmx/vmx.o`. Only `cpuid.o`, `mmu/spte.o`,
`mmu/tdp_iter.o` and `svm/svm.o` remained byte-identical. The 12 indirect
command files stayed byte-identical; only the four direct command files changed
as expected. The driver stopped at the first path-only collateral change,
`emulate.o`, so the partial delta receipt contains 11 rows and has SHA-256
`30d1fbdf82e7d788d6189ff1f03d34f93ff7b7070d84444895d89d4293eb6775`.

Kbuild also recompiled three objects outside the fixed 16:
`vmx/posted_intr.o`, `vmx/main.o` and `vmx/hyperv.o`. Their object and complete
command bytes remained exact, but their inode/timestamp receipts changed and
the make log contains their compiler invocations. Their current command
metadata names neither `mmu.h` nor either staged diagnostic header, and they
are absent from the frozen 16-object dependency ledger. The other 30
unaffected objects were not recompiled. This violates the separately released
requirement that all 33 remain byte-identical and uncompiled.

The grouped operation emitted refreshed disposable composites and diagnostic
module files, but the driver stopped before their parent, export, import, CRC,
FILE, local-symbol or sympos admission. They are unaccepted effects, not
diagnostic parent authority. No `cdo-results.tsv` or output object exists; x86
CDO and all other 36 comparisons did not run. There is no descriptor, artifact
or runtime conclusion.

Native 49-object and original-parent authority was reused without native
compilation or relink. The Linux, application and canonical main worktrees and
indexes remain clean at their recorded heads. The watcher, its unified exec
command and all package-owned processes are terminal. No loadable producer,
capture, VM, runtime, CI, publication, deployment or lifecycle action followed.
Continuation requires a source-grounded decision about the eight indirect byte
changes and three extra Kbuild recompilations; this packet does not weaken the
fixed carrier or no-collateral rules.

## K4b current-parent admission stop

The reuse-only continuation remained bound to reviewed Linux
`53caf067b665183e229d8558486c7b82486da1a1` / tree
`c5f016339872b0367e187690076d68b718fbc2ea`, application
`8f296d19963997e69a70ee11d26479ab08d88fd0` / tree
`16223a1864ac50519b770bc1dd2854483aa956db`, payload SHA-256
`19e58ac96f405d4709bfd9b6d672e60c8c22c687382b40f8b6e40fbf27229fad`
and collateral-disposition design SHA-256
`caec3d41189c7ed6d67bd03928bc185a2d15d08727c48e9d650bbb3e6fc73b7e`.
No reviewed source, object, command, module parent or prior receipt was changed.

Disposable driver SHA-256
`3896bc8d3e208eb08796692f8c532e91f5ca047140ffb29db1ee9e0147f2936d`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.
The complete no-execution path normalized source and header dependencies to
exactly 20 carriers and 29 noncarriers. Their receipt SHA-256 values are
`33da46383a70015fe84d08649b85a7474285e315ec51f81ae99e7a7f67d7942b`
and
`76e5bbb40dad051f71e7aef36687bb8b6b6b0e208e5e16cc892aec1af3e97189`.
It reconciled exactly 19 R2 compiler invocations at receipt SHA-256
`31c36b3ddcfc061dc264a113cc25b23e7c240bb6a1e54bc8f74bf8637fe2345a`.
The 49-row collateral classification has SHA-256
`0ec6c46e43dd2823f7a952cd1b32b783019c40170a7e9d25dd8b59d17abf9739`.

The same terminal admission run reused the exact attempt8 trees, admitted all
49 native owning-context objects and admitted the native diagnostic parent and
import authority. It then stopped before patched-parent admission and before
CDO because `arch/x86/kvm/regs.o` added the undefined symbol
`__x86_indirect_thunk_rax`, which was not in the accepted import-delta gate.
The immutable configured symbol table contains that symbol as provider
`vmlinux`, CRC `0x65487097`, class `EXPORT_SYMBOL`. The terminal run log has
SHA-256
`67f62ef842db8a719f91a45a269f709be70a4131e372d1ff4116db22568f6145`.
This is an unresolved current-parent interface question, not an accepted
dispatch import.

Unified execution session `75902` is terminal at exit 1. No make, compiler,
preprocessor, module link or CDO ran; no watcher was launched. Linux,
application and canonical main remain clean at their recorded heads. The next
step requires architect/root reconciliation of the exact reviewed dispatch
source and this family-bound thunk import before any new admission or CDO run.

### Corrected thunk-matrix admission refusal

Design SHA-256
`dccb1e877e76267b39b0e69b2e2dc31c142dfad03fc8620752413a1f6e8b2041`
resolved the first `regs.o` refusal and released a full 49-object relocation
scan. Disposable driver SHA-256
`00c225090f1119996b105895990394040b088df91920d092e43b6707f6b96a05`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.

The fresh no-execution admission reused the exact attempt8 identity, admitted
all 49 native owning-context objects and admitted native parent/import
authority. It then stopped before patched-parent admission because the
configured expected thunk matrix is incomplete. The exact native-versus-current
scan found 29 added `R_X86_64_PLT32` thunk relocations and no removals. Eighteen
match the accepted `regs.o`, `svm/nested.o` and `vmx/nested.o` matrix. Eleven
additional `__x86_indirect_thunk_rax` relocations are in `x86.o`: two in
`.rela.text.emulator_read_write_onepage` and nine in
`.rela.text.kvm_vcpu_reset`. These rows contradict the design statement that
current `x86.o` adds no thunk relative to native, so they were not admitted.

The added-relocation receipt and terminal log have SHA-256 values
`934672a458ba93b8ba129ca2a7a04cb0e2d8eb697e0c3290a5cdc4589c0edb13`
and
`692b8f1e7d18cb2930a21d181ecdf547a330375fcbb2bc1ecd754e2b70a48e91`.
Unified execution session `82549` is terminal at exit 1. No make, compiler,
preprocessor, relink or CDO ran, and no verification watcher was started.
Reviewed source, current objects and both native and patched parents remain
unchanged. A source-grounded governing matrix correction is required before a
new admission or CDO run; this receipt does not widen the whitelist.

### Narrowed current-parent admission and CDO launcher stop

Corrected design SHA-256
`5bedffccad5805196a875bb80a60a92b49be0b8308e8d574ad0555c6869b7531`
closed the native-versus-current matrix at 29 added PLT32 thunk rows and no
removals. The broad r3 admission was stopped read-only at exit 130 before
native-parent, patched-parent or CDO work after the lead accepted the replay
concern. Its partial outputs remain preserved.

Focused assertion driver SHA-256
`c6d8a60c2329da92737cd5205a1f83c70185ded45f962f8fb55a995fff7d8e33`
completed in 5.2 seconds. It proved the exact five sections, register counts
`rax=27`, `rcx=1`, `rdx=1`, zero removals, approved key pairings, three
configured provider/CRC rows, all 49 current and native object/command
identities, and hashes of the bound native-parent receipts. Its log and receipt
manifest have SHA-256 values
`942f3b5da7bdd0ce9948e935d9c8376812cf6806e1dfd67ff615ed213e0138cd`
and
`1d88ff0138cf936c2153f70a9ac5792c6e525bd8eca54cec2dc20dccf526d314`.

The narrowed r4 continuation reused those native receipts and admitted the
existing current parents without make, compiler, preprocessor, relink or CDO.
Its admission receipt and log have SHA-256 values
`8f01d7a4f47b534ca90c9f149faa0f2e3e48b9100a580e1fda77b1c053982d5b`
and
`3201ac6f89835f83dd80df71e9ac1e000e7d32987da040cbae7a0899a34e5733`.
It retained exactly 362 configured KVM exports, no removed import and the
three accepted added parent rows.

One fresh Luna/low watcher then ran CDO-only driver SHA-256
`8d3fc5be489c345b88d2823a7855ef2c10f9284c3ae57ee4499162820352aed1`
once. The first x86 comparison terminated at status 1 before producing output:
`BUG_STRUCT_SIZE` was unset. The CDO log and result table have SHA-256 values
`060e4fa652624706e28b9fd95e333f6d8adf8b9b9ca49b68824e247e556207d2`
and
`eace56f04669c67acdaeeffda2f4b2eb5244dbc73fbe57ef8aa5a6b407d9674c`.
The accepted full driver sources the exact saved producer environment, whose
line 6 exports `BUG_STRUCT_SIZE=12`; the narrowed launcher omitted that import.
This is a terminal launcher-environment failure, not a CDO source/object
refusal. No later comparison ran, no output exists, and no source, object or
parent changed. The watcher and all package-owned processes are terminal. A
retry requires an explicit root release for the exact saved-environment
correction.

#### Saved-environment correction and first substantive CDO refusal

The failed launcher was preserved byte-for-byte at SHA-256
`8d3fc5be489c345b88d2823a7855ef2c10f9284c3ae57ee4499162820352aed1`.
Corrected CDO-only driver SHA-256
`8564761cf88eab88716ed6cf4b4e0f1a2dfe661dc093ae328e041d7bc5216ff3`
sources saved environment SHA-256
`440d62c80e23af1c04b3a41a4b5ba7954d7f95b6211566dfbe4a63262939573c`
and then reasserts every admitted diagnostic path, tool, object, command and
parent identity. Its no-CDO prelaunch completed in 4.2 seconds with
`BUG_STRUCT_SIZE=12` and `ALT_STRUCT_SIZE=14`; environment, current-37 and
combined receipt hashes are
`f60eb76f4dd2fe907cb3445d7f681b3e5ff11eeefff087708cfa63d5678728bc`,
`9ed18e057d46ac1de5f2a2c3564054891a2603ff9a587a4e1e5c950e40841c24`
and
`794f2ae65b27d3edc8df1336fd837a3bc3815191b25c0e991657bc61e396d60f`.
It did not repeat native, focused-matrix or parent admission work.

One fresh Luna/low watcher ran the corrected CDO-only command once. The first
`x86.o` comparison returned status 1 with no output. CDO found an unsupported
module static call at `prepare_emulation_failure_exit()+0x6f` using
`__SCK__kvm_x86_get_exit_info`. Its exact log has SHA-256
`9c5f8bf3b9ccef42fcec02da2907a11395cc7cb5182b484dd5854d9ddeb25f1f`;
the result table remains SHA-256
`eace56f04669c67acdaeeffda2f4b2eb5244dbc73fbe57ef8aa5a6b407d9674c`.
This is the first substantive current-source CDO refusal, not a launcher or
receipt failure. `regs.o`, both nested vendor objects and the remaining 33
objects did not run. No output, source, object or parent changed. The watcher
and every package-owned process are terminal; no retry or source adaptation
follows from this diagnostic receipt.

## K4b x86 emulation-failure static-call source package

This source-only correction follows accepted design SHA-256
`e3214cf8f353c558ae6ba0d46b4dcedac90d93c086e68e78ed7c014dca7f295b`.
It folds the diagnostic `prepare_emulation_failure_exit()` carrier into the
existing unpublished shared KVM dispatch adaptation. No compiler, make,
object, module, CDO, producer, capture, VM, runtime or CI operation ran.

The reviewed inputs were preserved before rewriting at:

- Linux
  `refs/backup/2026-11-22-k4b-x86-emulation-static-call-source-r1-reviewed-linux`
  -> `53caf067b665183e229d8558486c7b82486da1a1`; and
- application
  `refs/backup/2026-11-22-k4b-x86-emulation-static-call-source-r1-reviewed-app`
  -> `8f296d19963997e69a70ee11d26479ab08d88fd0`.

The final Linux owner is
`bd84d5863b054a78e5e89eccf4c2261f9c434697` / tree
`130c7de40d10be5bffca565a5363a94794483175`, with unchanged parent
`334b80ff27c98dc9f005296608fa0befa25e682a`. Its version-3 description
preserves the earlier rationale, provenance and validation limits. Relative to
the reviewed head, the only source path is `arch/x86/kvm/x86.c`: three
insertions and two deletions replace the mandatory six-argument
`kvm_x86_call(get_exit_info)` call with
`KPATCH_STATIC_CALL(kvm_x86_get_exit_info)`. The old-to-new diff SHA-256 is
`e6cd4561d29be7c41c039eb4823076499dd6bbd846d44c07728cd04c0e37346f`.
The other four adaptation files are byte-identical. The complete adaptation
still contains exactly five files and follows the same eleven canonical source
commits. Source mapping now covers six functions, 34 sites and 15 keys: 33
mandatory-operation sites and the existing one NULL-safe optional site.

The final application owner is
`76e2e7017d25321cb0c221ef33785af8cc5612f5` / tree
`5bee720139164572bfbfd5513a874757b0835d34`, with unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`. Its only path remains
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-module-dispatch-for-livepatch.patch`.
That file is byte-identical to canonical `format-patch` output from the Linux
owner: SHA-256
`e2428f06e56316e96bae32da9b05a5c53feda8e5a523509993e1061bf193767e`,
Git blob `f5cd0b28f01805e801f391734f8fa9628200591b`, and stable patch ID
`b7287becfc89bfa0f489bf40e38fe130ef5f2acc`.

Exact source-call, prototype, six-argument/cast, negative-scope, five-file,
message-width and whitespace checks passed. Strict kernel `checkpatch` reported
zero errors, warnings and checks over 537 lines. The application commit used
the declared Ruby 3.4.12, Overcommit 0.76.0, Git 2.54.0 and Nixfmt 1.5.0
environment. Nixfmt and all commit-message hooks passed without bypass; only
the repository's non-blocking 73--80-column warnings remain. An initial commit
attempt under ambient Overcommit 0.71 was refused by its configuration-signature
gate before mutation and was replaced by the normal declared hook environment.

One fresh Luna/low watcher replayed the exact eleven canonical source commits
from native `1dfea587406b7dd79973831d1677fb2418e5e9aa` to tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`, then applied the revised
canonical payload with whitespace errors refused and no fuzz or offset. The
resulting tree is exactly `130c7de4...`; the watcher exited zero after about
four minutes and 18 seconds and left no process running. Replay log SHA-256 is
`5bb6398f9ad3d8fa1d910e20d42f6260e0118d4d831658942ae3e1015a6f42b2`.
Source-contract and aggregate check receipts have SHA-256 values
`55f38a41a018c0e06cdea941181a001fd8d3558216d96e8bbe026684c47d5234`
and
`f3f927f2166e473724f930fe151abd24338ae02715f014125d9e04fedf432d1f`.
They are retained under
`.k4b-kvm-object-discovery/x86-emulation-static-call-source-r1/`.

Both isolated topics and indexes are clean. Canonical application main remains
clean at `5338a562254d3d53df55993b49231412639a6ef3` / tree
`d1ae521d9ff720fbdc6ebac1973c6b0efab8cf4c`. History contains the same
eleven canonical sources and one consolidated downstream owner, with no fixup,
obsolete payload, migration, lock update or runtime-consumed revision. The
other four adaptation files retain their prior review scope; root-owned
affected x86 review remains required before any refreshed compiler, parent or
CDO work.

### X86 emulation source-review step-9 remediation

Reviewer report `4a66d2e8-9b45-46fc-a1d9-bd84d5863b05` found no source
defect and one Important permanent-message issue. Before rewriting, the exact
reviewed heads were retained as:

- `refs/backup/2026-11-22-k4b-x86-emulation-static-call-source-step9-reviewed-linux`
  -> `bd84d5863b054a78e5e89eccf4c2261f9c434697`; and
- `refs/backup/2026-11-22-k4b-x86-emulation-static-call-source-step9-reviewed-app`
  -> `76e2e7017d25321cb0c221ef33785af8cc5612f5`.

The final Linux owner is
`29240d0b99924377c71d1412e1a0e25c365c4355`, with unchanged parent
`334b80ff27c98dc9f005296608fa0befa25e682a` and unchanged tree
`130c7de40d10be5bffca565a5363a94794483175`. The superseded development
history bullets were removed. The final-state rationale now records that CDO
selected `prepare_emulation_failure_exit()` through its changed function-owned
fortify source-line string despite identical function text and ordinary
relocations, then encountered the module-owned `get_exit_info` static-call key.
It explains that hiding this dependency with source-line/layout choreography,
or removing the conversion, would make patchability depend on incidental layout
and leave the real compiler-selected dependency unsafe or unpatchable. All
other rationale, provenance, sign-off and source-only validation limits remain.

Canonical `format-patch` output was regenerated without changing source bytes.
The final application owner is
`ca5bcb474f3f2d912dd9a6084a1cee8e49b86e71` / tree
`53fe5f87eaed2cddc579740e81e05c6cd291436e`, with unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc` and the same sole payload path.
The payload now has SHA-256
`591d546115223d876a1c73ac24a01d861f70584ec8a2f479acf92638bb52082f`,
Git blob `4d6424039c1d832c153fdd66b980001af024f7b3`, and unchanged stable
patch ID `b7287becfc89bfa0f489bf40e38fe130ef5f2acc`.

The reviewed and final payload sections beginning at `diff --git` are
byte-identical, with SHA-256
`e6acbc8ae78be2fcaaf95a54b4d3e7f995685af9faa9b181e5498daa5e2f63a4`.
Linux old/new tree equality, exact parent, five-file boundary, one application
path, one consolidated Linux owner, one application payload owner, whitespace,
80-column message width and absence of development-history/fixup residue all
pass. The normal declared Ruby 3.4.12, Overcommit 0.76.0, Git 2.54.0 and
Nixfmt 1.5.0 hooks passed without bypass; only the repository's existing
non-blocking TextWidth warnings remain. The focused final receipt under
`.k4b-kvm-object-discovery/x86-emulation-static-call-source-step9/` has
SHA-256
`35cb145ce84c23ceb664f288b9acd6354177e00c4815f94c8c2c591a2ed5a214`.

Both topics and indexes are clean and every command is terminal. This step
changed only permanent message/canonical patch metadata. It did not run a
source replay, preprocessor, compiler, make, build, module, CDO, producer,
capture, VM, runtime or CI operation, and it did not mutate canonical main.

### X86 emulation CDO prelaunch identity stop

The post-review diagnostic package stopped before mutation because the exact
accepted native49 state is no longer present in the retained attempt8 tree.
Against accepted native manifest SHA-256
`df1d53f9e12978308a09e220aad211f6ed50daa11647066b2a45e932601e1c91`
and current patched manifest SHA-256
`297c70da2b4f4990fa82a707f4c3eb2164874a07882f9fec83c032715ac4d4b5`,
the only mismatches are the two `arch/x86/kvm/x86.o` object bytes. Native
changed from `34f6f3dcd2ebf71aa10e1f89db05a0d9a6377814ecabd0bb8d051d2804876be8`
to `1aed1748c891f92fef541c87b5c36f64d87c8a15bc2f8ff1db5a8cdb6debcff9`;
patched changed from
`c86316e4ae4f875e2a16f676edd626ec07fa432b04cad6ee28c650214fe4ffb3`
to `b4984f801aaec383c0766ddd915fe9f96ccfd883d0584825c8f90830b6f1a366`.
Their accepted `.cmd` hashes remain exact. Both object mtimes are
`2026-11-22 11:53:44 +0100`, later than the retained commands; their sizes also
decreased from 5,112,240 to 5,087,376 bytes and from 5,110,552 to 5,085,696
bytes, respectively.

All other 48 native and 48 patched object/command pairs match their accepted
manifests. Original native parents and all three current patched parents retain
their accepted hashes. The disposable patched `x86.c` still matches the prior
reviewed source at SHA-256 `fd5a836c...`; final reviewed source
`29240d0b...` was not materialized. No source, object, parent or output was
changed, no driver/compiler/make/CDO command ran, and no watcher started. The
exact ignored receipt is under
`.k4b-kvm-object-discovery/x86-emulation-cdo-r1-preflight-stop/`. Restoring or
rebuilding the admitted native `x86.o` is outside this package, so diagnostic
execution remains blocked pending root disposition.

### Exact native x86 recovery command-record stop

Root removed exactly the reported 18-directory superseded K4b allowlist before
this continuation. Available space increased to approximately 61.6 GB. The
cleanup-safe no-build preflight then passed against design SHA-256
`225acbaa3b04b54b7177895acbbcef0b92fe6a3ced538d4bb942e27e57f3bc4b`:
attempt8, every current focused/admission/header/source/step-9/CDO receipt,
retained tool and compacted object remained exact. Disposable driver SHA-256
`28ba499554b79e54417f31230abdfd0d610ece71a389c7f22926a71d18044713`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.

One fresh Luna/low watcher ran the staged command once. The natural owning
native `arch/x86/kvm/x86.o` target completed at make status zero and emitted
the exact accepted 5,112,240-byte object, SHA-256
`34f6f3dcd2ebf71aa10e1f89db05a0d9a6377814ecabd0bb8d051d2804876be8`,
and exact dependency SHA-256
`5e0ffcd1c91306d0de6154e0e7039f1b73593ea54cf5cde5205904c6bf72e111`.
Its generated `.cmd`, however, had SHA-256
`36cba742037a84c1a68fce91f4a6ca424ce0a3e77c1f609976151e517e9c122b`
instead of accepted `42249699...`. The sole diff is the KCFLAGS include path:
the accepted command records the retained absolute kpatch-header path, while
the driver passed the saved environment's `/build/kpatch-build/kmod/patch`.
All other command text is identical.

The hard gate preserved the exact candidate and restored the compacted native
forensic state `1aed1748...` with its accepted `.cmd` and `.d`. Other48,
config/generated/tools and original parents passed their post-command gates.
The patched source remains old SHA-256 `fd5a836c...`, the compacted patched
object remains `b4984f80...`, and all patched parents remain unchanged. Final
source materialization, patched compilation, parent refresh and CDO never ran.
The watcher exited 1 after about 55 seconds and no package-owned process remains.
Execution and native logs have SHA-256 values
`0a06860a15c98da3cebcd3aa332a898878ebcf47a85acc04a81a79acda627fd9`
and `762a8fd0962b6586150c854972cdc0403a04edd1ee6358f6731aa4621af3e56a`.
The compact terminal receipt is retained under
`.k4b-kvm-object-discovery/native-x86-recovery-and-cdo-r1/`.

### Exact native x86 recovery and x86-only CDO

The bounded R2 correction retained design SHA-256
`225acbaa3b04b54b7177895acbbcef0b92fe6a3ced538d4bb942e27e57f3bc4b`
and changed only the ignored launcher specialization. Driver SHA-256
`2043104a8302640b8e7e85855569f1d20c9862803ec48d6701db142f23c051e7`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.
Its complete no-build path rendered the native command record with the retained
absolute kpatch-header path and proved exact accepted SHA-256
`422496992fcafc001efa3687da396c327a7a3f2623bac139ff8244deb59ffa11`.
The preflight log has SHA-256
`ee4be9ce147d654b2c03378c27b57b24612a529a72390d8755064cbc446e3ef3`.
The cleanup-safe attempt8, R1 candidate and receipts, other 48 objects and
commands, six parents, source heads, config, generated inputs and tools were
all exact before execution; 53,320,986,624 bytes were available.

One fresh Luna/low watcher ran the normal driver once and exited zero. The
natural owning native target recovered the exact 5,112,240-byte `x86.o`,
SHA-256
`34f6f3dcd2ebf71aa10e1f89db05a0d9a6377814ecabd0bb8d051d2804876be8`,
with exact command SHA-256 `42249699...` and dependency SHA-256
`5e0ffcd1c91306d0de6154e0e7039f1b73593ea54cf5cde5205904c6bf72e111`.
The other 48 native rows and all three original native parents remained exact.

Only final reviewed `x86.c` from Linux
`29240d0b99924377c71d1412e1a0e25c365c4355` was materialized in the disposable
patched tree. The owning Kbuild route emitted patched `x86.o` SHA-256
`8b6ffa75d4a7a8c365b4e703c5f755d361fbe1a8b4c491d856f1d22d9c2d2630`
with command SHA-256
`3945b064f8ca3ddf972256d2abc294390053ae5ad9839880ff7278ede1dc9e4a`.
The other 48 current rows were byte-identical and uncompiled. Only the patched
`kvm.ko` diagnostic parent changed, to SHA-256
`eee304814221fd8c2b0f0a5d310fd2c2a7f5576887154d54f4d6db3b19124b6b`;
patched AMD and Intel parents remained exact at `d415f7ac...` and
`fee55317...`. All 362 generated KVM exports exactly matched configured
authority (table SHA-256 `230ed697...`). There were no removed imports. The
three additions were `static_key_count` in `kvm`, and `static_key_count` plus
`__x86_indirect_thunk_rcx` in `kvm-intel`, each resolving to the frozen
configured provider/CRC row. Warning-mode modpost produced only the admitted
missing-vmlinux/unresolved-import diagnostics; the unexpected-diagnostic file
is empty.

The x86-only CDO returned status zero and emitted a 3,041,280-byte object,
SHA-256
`579e327f8f559ffd5679b58f10f73d0ea06e163ecfd91d691c30a0b48d3e0d62`.
Its exact changed-function closure is
`emulator_read_write_onepage`, `kvm_vcpu_reset`,
`prepare_emulation_failure_exit` and `vcpu_is_mmio_gpa`; each has one parent
row, one prefix row, one original function and prefix, and one patchable entry.
Structured inspection found no `__jump_table` or `static_call_sites` section,
no unsupported static-call/jump-label/sibling refusal, and no unexplained
function. This closes only the reviewed native recovery, current kvm parent
and first x86 CDO gate. The remaining 36 comparisons, descriptors, producer,
artifact and runtime qualification were not run or inferred.

Execution, native-build and patched-parent logs have SHA-256 values
`db6516416bf0164c86b37d7a17ebe1c2020da5fc3800c2439819fcdfa96d23d9`,
`cb5a121b39705f3a4b36eb43b0f6187459801ec7b5499c69b48ad9c50109e926`
and `b0db01f09f6686414a047c5b250e60034f6375bc14a360634758f49289f3bec9`.
The bounded receipt manifest has SHA-256
`9b143e39fae20049b86de26d7b21730f7fefc614d2eb43dfd54539c5fd27c087`.
Reviewed Linux/application topics and canonical application main remain clean
at `29240d0b...`, `ca5bcb47...` and `5338a562...`. The watcher and every owned
command are terminal; no package-owned process remains.

### Remaining CDO closure first substantive stop

The read/diagnostic continuation retained the accepted R2 state without build,
relink, preparation or source mutation. Disposable driver SHA-256
`4fd19622e9ddb4b38a17503928052eff0428b83ca5e6ee91ad84a9897ab66b18`
passed Bash syntax, whitespace and locked ShellCheck 0.11.0 at error severity.
Its complete no-execution admission rechecked the exact R2 terminal receipt,
all 49 native and current object-command rows, all six parents, configured
symvers, tools/environment, accepted x86 output and frozen 37-carrier order.
It references only retained attempt8, current-parent admission and R2 receipt
roots. Prelaunch log and manifest SHA-256 values are
`c2832d46598c3b1c3d176f58a431a7133b14eb2eee0ed54905cf7d1aa693b094`
and `01f4da00039dd831cf3669cd214d831a762e46815c46559245530b9bcaa65371`.
Admission saw 67,527,233,536 bytes of available memory and
116,731,023,360 bytes of available disk.

One fresh Luna/low watcher ran the remaining sequence once. The first new
comparison, `arch/x86/kvm/regs.o`, returned status zero and emitted a
533,512-byte output at SHA-256
`8fae8a8e51e010426610d4f8754e1357969c6ffebfb67aa4f870c880c62f2e80`.
Its exact changed functions are local sympos 1
`__set_sregs_common.constprop.0` and global `kvm_set_cr8`, both owned by
`regs.c`. Their parent/prefix/original/patchable-entry gates are all one.
Imports resolve through the exact parent or configured authority, including
`__x86_indirect_thunk_rax`, `__x86_indirect_thunk_rdx` and
`static_key_count`; the admitted thunk rows use only PLT32 relocations. No
module jump/static-call special section or unsupported-section diagnostic was
emitted. The regs CDO log has SHA-256
`3172eeb799ee9987a41f515bcb3ebcf7c688625f54bd7075468c9c453ac9bbbf`.

The next ordered comparison, `arch/x86/kvm/svm/nested.o`, returned status one
with no output and stopped the batch. Exact log SHA-256
`8f8babca6c117d5f4a39c95e30f17cb299f9463b0a3a45098ef8ae48f7ddff45`
reports one unsupported module jump label at
`enter_svm_guest_mode()+0x312`, using module-defined key
`kvm_has_noapic_vcpu`, and requests an ordinary `static_key_enabled()` read.
This is a substantive source/patchability boundary, not a launcher, receipt or
input failure. `vmx/nested.o` and the remaining 33 comparisons were not run;
there is no count-closed 37-row closure.

The unified execution log and partial result table have SHA-256 values
`d3378aaa6fbcfd4d756c2531855e8ed7b546b8f50d05370d03aa98640fd500f5`
and `d8013b167d1c8af7e440314e86a94dfe55856d83174714f1db3d20dfd6f4e5a7`.
Post-stop checks reconfirmed every native/current object-command row and all
parents at their admitted identities. Linux, application and canonical main
remain clean at `29240d0b...`, `ca5bcb47...` and `5338a562...`. The watcher
exited one, every owned command is terminal, and no retry, source adaptation,
descriptor widening or downstream diagnostic followed. Architect/root source
disposition is the next dependency.

### SVM emitted jump-label source consolidation

The source-only correction follows final design SHA-256
`daea3c091d0bf0cce7353d5c5aa9ae0daa63a06e4c143d0dca35895cee86ab04`.
Exact dated backup refs preserve reviewed Linux
`29240d0b99924377c71d1412e1a0e25c365c4355` and application
`ca5bcb474f3f2d912dd9a6084a1cee8e49b86e71`. The consolidated Linux owner is
now `15fb9def15406f868cb3192120548615b7c1d62c`, tree
`8641a259e5d35e7241d9b723d282ff6e5e02ed9b`, on unchanged parent
`334b80ff27c98dc9f005296608fa0befa25e682a`. Its reviewed-to-final delta is
only `arch/x86/kvm/svm/nested.c`: the one APICv test in
`enter_svm_guest_mode()` now uses the ordinary
`kvm_has_noapic_vcpu` count with the accepted false-key polarity and APIC
short circuit. The other helper call remains native, and `x86.c`, `regs.c`,
`vmx/nested.c` and `mmu.h` are byte-identical to the reviewed tree. This
retains the approved 46059, 46071, 46032 and 98863 source and assigns the
translation to the existing 46071 owner; no VMX/MMU or shared-header source
was added.

The application owner is now
`71d3e57c7d38ac014ec2b05b39c79bd2e666d267`, tree
`60dccfe48a8b893840d75644d5426cd614c91f34`, on unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`. It still owns exactly one path,
`kvm-use-ordinary-module-dispatch-for-livepatch.patch`. The payload is exact
canonical format-patch output: SHA-256
`1602ec6a644bad18d7bbc1b2631d67ef43659d5d8e1bda9786d3767d898ab56f`,
Git blob `323364e7e6b3bdb9d81008d77d162cac739c78dd` and stable patch ID
`48aa49f85d949dd1f48218b296328414c6266c6a`. The unchanged eleven canonical
source commits replay to pre-adaptation tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`; the amended payload then applies
with whitespace errors refused and no fuzz or offset to the exact final Linux
tree above.

Source-contract, one-file reviewed delta, five-file adaptation whitelist,
canonical-byte, patch-ID, whitespace and 80-column message checks passed.
Strict kernel checkpatch reported zero errors, warnings and checks over 546
lines. The aggregate source/replay and checkpatch receipts have SHA-256 values
`9e9520cf7f2e58cf6d612e52c12201535b154b5bda8de9624261989b9532a01c`
and `4171e09569564b5477bdc3f13c6aea840319104c0d2c769f95aba70570e3282b`.
The application amend used the declared Ruby 3.4.12, Overcommit 0.76.0, Git
2.54.0 and Nixfmt 1.5.0 environment; Nixfmt and all commit-message hooks
passed without bypass. Its hook log SHA-256 is
`1b726eec9770ad54b3e61c7741b0e639c8ce5e7c76194bf693cdbe403fecd80a`.
An initial hook signature attempt through the full development shell was
stopped after it began materializing unrelated development dependencies; it
made no source, index or history change. The retained direct declared
environment then signed the unchanged hook configuration and completed the
normal amend.

Both topics and indexes are clean. This package ran no preprocessor, compiler,
make, object, parent, CDO, producer, capture, VM, runtime or CI command and made
no descriptor, series, catalog, page or oracle change. No source publication,
push, integration, deployment or lifecycle action occurred. Refreshed SVM
object/parent/CDO evidence remains pending affected review and a separate root
release.

### SVM source mandatory-review metadata correction

Mandatory-review report `d61fc8d4-51c4-4ac2-9d4e-15fb9def1540` required only
removal of the obsolete Development history paragraph. Dated backup refs retain
the reviewed Linux head
`15fb9def15406f868cb3192120548615b7c1d62c` and application head
`71d3e57c7d38ac014ec2b05b39c79bd2e666d267`. The final Linux head is
`f0a006350ad2b16b1ccb084710b1beefb31a74b8`, with the same tree
`8641a259e5d35e7241d9b723d282ff6e5e02ed9b` and parent
`334b80ff27c98dc9f005296608fa0befa25e682a`. Its five-file adaptation and every
source hunk are therefore identical to the reviewed commit. The adjacent SVM
final-state rationale, source-only validation boundary, provenance and sign-off
remain present; the complete v1-v4 history paragraph is absent.

The regenerated sole application payload is committed at
`b2eaae5c0cf8157c836d4376cb65d77e96274435`, tree
`b3e98d46a81469b948572ff1decca426bfc5a406`, on unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`. Its SHA-256 is
`7156e6f7098af88fa81a80d886f9e15c09da5d47ef4dbfe6d840aa331e19d0bc`,
Git blob is `8df89a3edd84f68e35ae458e4040d86ce83dfde3` and stable patch ID remains
`48aa49f85d949dd1f48218b296328414c6266c6a`. Reviewed and final payload bytes
from the first `diff --git` line are byte-identical at SHA-256
`8dda874d1f0c03b2a53f0845cfc8e9a54d551f0cc995295a41d2f56abdb1cb09`.
The application base-to-head range still contains one logical owner and one
changed path.

Focused tree/parent/path/source-section equality, canonical format-patch,
stable patch-ID, whitespace, 80-column message and clean-index checks passed.
Receipt SHA-256 is
`837383572497cac6ecc116fe06697c4c67eb745f954bc21185aa0ec36b4a7346`.
The application amend reused the declared Ruby 3.4.12, Overcommit 0.76.0, Git
2.54.0 and Nixfmt 1.5.0 environment; all mandatory hooks passed without bypass,
with log SHA-256
`5451d25152ff7a0d38aa23ccbf5b28c51d26d64caa305eb79d99d68f2c052373`.
Both topics are clean. The accepted 11-patch replay was not repeated because
the Linux tree is exact. No preprocessor, compiler, build, object, parent, CDO,
producer, runtime, publication, integration or lifecycle action ran.

### Refreshed SVM diagnostic: receipt-only stop after compilation

K4b-SVM-CDO-R1 used final design SHA-256
`daea3c091d0bf0cce7353d5c5aa9ae0daa63a06e4c143d0dca35895cee86ab04`
and the clean reviewed Linux/application heads above. The complete
no-execution admission passed with driver SHA-256
`896d6eac8497027335aec22a61f6d4ef6d41abda96a234a950854d55e211741f`;
its log and manifest SHA-256 values are
`b9edd2e7ac2730908b0b26422d5109921692869ec5a52753e2ba83e109edb569`
and `cb6d3d4ed5756c54f7ee9029af2d8301363045e7a428ca61004e0f55308249f2`.
An earlier no-build admission stopped because the producer environment
overwrote the generic receipt variable `out`; log SHA-256
`95470baa38ca9da8bb102e242212f9c53e46e0cb2e5926c84e37ce22a412f28b`
preserves that setup-only failure. Restoring the task-specific receipt path
after environment import fixed it without touching build inputs or outputs.

The sole watched execution ran the accepted grouped diagnostic module goals
successfully. Exactly `arch/x86/kvm/svm/nested.o` compiled. Its refreshed
SHA-256 is
`6368ae033cbffba3586272a3d2c84234ae85fc803af20f7cbb09c3e4ceaa2c91`;
the owning command remains exact at
`e64926ec5758d2f606f5b4bcb0ad9902ec2cf6f63a40b346ec50ad8e4b494a42`.
Every other current object/command hash and every native object/command hash
remains exact. Native parents remain `b6d908aa...`, `2508162f...` and
`832faaec...`; patched `kvm.ko` and `kvm-intel.ko` remain `eee30481...` and
`fee55317...`. The refreshed patched `kvm-amd.ko` SHA-256 is
`96686c3658da865f01282938ccb8ede736d2c861a9016f7abcd75d3792a8f157`.
The grouped-build log SHA-256 is
`d2d1d2770cd653688b7f6da7cfc4630841428fdd94a6c4fe5772905f0f4d185b`.

The driver then stopped before parent admission and before CDO because its
before/after manifest included `stat %y`: the saved producer environment
changed `TZ`, so identical native timestamps rendered once as `+0100` and once
as `+0000`. Object and command hashes, sizes and inodes are unchanged. This is
a receipt representation error after successful computation, not native
mutation or a source/compiler/input failure. Execution-log SHA-256 is
`21ecea01b9eb4e7879c866caf6a6ed0976c5034237acfe2a6b00475d03edc3a1`.
The watcher exited one after 22.7 seconds; all owned commands are terminal.
No CDO command or output followed, and no automatic retry, source change,
descriptor work or later comparison was started. A reuse-only parent/import
admission and SVM CDO continuation remains pending root release.

### Refreshed SVM diagnostic closure

The root-released reuse-only continuation preserved the first watcher and
successful build outputs. Driver SHA-256
`d78fd1bcca337574b8485ee0319880e8271cdc4a63786007db10ad0673f21f5b`
uses epoch `stat %Y`. It proves all 49 native before/after object and command
hashes from the first run are exact and parses both timezone-rendered `stat
%y` fields to the same epochs, sizes and inodes. The complete no-execution
admission log and manifest SHA-256 values are
`4f15a25b9cc4547cd6bb99feab183dad9b15db056376326873d775e85fba46e1`
and `a1896cdb7c5745ba05da4678aeb6246733f66be15da7e7a6c792ff93d3af5a94`.
It ran no make, compiler, preprocessor, source materialization or parent link.

Admission retained the refreshed patched `svm/nested.o` SHA-256
`6368ae033cbffba3586272a3d2c84234ae85fc803af20f7cbb09c3e4ceaa2c91`,
owning command
`e64926ec5758d2f606f5b4bcb0ad9902ec2cf6f63a40b346ec50ad8e4b494a42`
and patched `kvm-amd.ko`
`96686c3658da865f01282938ccb8ede736d2c861a9016f7abcd75d3792a8f157`.
Patched `kvm.ko` and `kvm-intel.ko` remain `eee30481...` and `fee55317...`;
the three native parents remain `b6d908aa...`, `2508162f...` and
`832faaec...`. Exact 362-row export equality passed. Relative to native, the
complete added-import set is the accepted `static_key_count` row in `kvm`,
the new source-explained `static_key_count` row in `kvm_amd`, and
`static_key_count` plus `__x86_indirect_thunk_rcx` in `kvm_intel`. There are
no removals, absent weak rows or unresolved configured providers. The new AMD
row resolves to vmlinux CRC `0x389b64a2`; the retained
`kvm_has_noapic_vcpu` row resolves to the `kvm` provider at CRC `0x3f510ff5`.

The single SVM comparison returned status zero and produced output SHA-256
`4c4ebd86922bcd3430692403e251378e096bfcd1c98d3fe4665af1fb95c0434f`.
Its exact emitted function set is `nested_vmcb02_prepare_control`,
`svm_get_nested_state_pages`, `enter_svm_guest_mode` and
`nested_svm_vmexit`. Each has one original function, one prefix, one parent
row and one patchable entry. The first two are local and the latter two are
global in the AMD parent. Output imports resolve through that parent or the
configured table; `static_key_count` is the only new global provider and the
ordinary calls use the configured `__x86_indirect_thunk_rax` provider.

The output contains no `kvm_has_noapic_vcpu` relocation, no
`__SCK__kvm_x86_*` relocation and no unsupported jump/static-call/sibling
diagnostic. It has no jump-label section. Its four static-call records use
only `__SCT__preempt_schedule_notrace`; the remaining regenerated special
state is the expected bug table and ORC unwind state for the same four
functions. Section, symbol, relocation and undefined-symbol receipt SHA-256
values are `49ad2257...`, `bc436895...`, `2bf48083...` and `ffa6f4c0...`.
The CDO command and log SHA-256 values are
`6d231195d7846d6d438c0f87b8dfafe38059f9668ead9ff56fa2098ef9115aa2`
and `fe65cc9deee33cf5eeeb0b20e791b4f7d97c3bd8cb0a846f1fb85f4a364a5df1`.
The complete receipt manifest SHA-256 is
`3edd9aa5562ac04e55754cdb2f26cb3e2f455a2b1289d9af6db54452439332f1`.

Epoch manifests and all six parent hashes are byte-identical before and after
CDO. The fresh watcher exited zero after 268 seconds and no owned process
remains. Linux and application stay clean at `f0a00635...`/tree `8641a259...`
and `b2eaae5c...`/tree `b3e98d46...`. VMX, MMU and the remaining comparisons
did not run. This is diagnostic function/sympos/import/relocation closure only,
not descriptor, producer, artifact or runtime acceptance.

### VMX nested CDO gate refusal

K4b-VMX-CDO-GATE-R1 reused the accepted SVM terminal receipt manifest
`3edd9aa5562ac04e55754cdb2f26cb3e2f455a2b1289d9af6db54452439332f1`,
post-CDO current49 manifest
`4613d75563b6a405b3196f0e50d015c6231f63a01bc2859db6bed7fe6785c817`
and parent manifest
`7b18682f854432780753459dcd7239867fe916dbb757adfa92062332d916c5f3`.
The narrow driver SHA-256 is
`8d31889214fda20978ba7ed343bd92bb2b66e3844662092ebabd8cc297f81b2e`.
Its syntax, locked ShellCheck, whitespace and no-execution admission passed;
the preflight log and identity manifest SHA-256 values are
`31f5a802b67854bdd86d07345cec2f5fb9f46455f9dd833d934b225628a6f85f`
and `a16b6c83ef70430c5ff068407181038f62cbe93e73cb4a3196a6b4810bc06bf6`.

Admission bound native/current `vmx/nested.o` at
`62dc3c585357f4722bc8d629098b2274b38ec2c82db0b3689176ce641a7b9838`
and `4afba9fefd48e5d7572c096cbd7d45639982188ca7f206287a05dd075ad81313`,
the current owning command at
`dc5d70569926b2146e3fb7648757d2528916877ca36dac256d839cbdd3ffc7ba`,
and native/current Intel parents at
`832faaecd2f0fac170c758bc775bba639d8f5ba2844ba45ae90bd11606e15dd0`
and `fee5531779be29fb0458b5a071f1cb04198e5264fabfeb9aeb2ff99f70b36489`.
It sourced the exact saved producer environment and verified structure sizes
ALT 14, BUG 12, EX 12, JUMP 16, ORC 6 and STATIC_CALL 8. The pinned native
Intel table SHA-256 is
`d891df3cf2ff31173597d0e6ce7f8badb22221be4c47355eacdb490cbac0f6dc`.
Accepted x86, regs and SVM CDO outputs and every object and parent remained
unchanged.

The one watched comparison returned status one with no output. It found
exactly 17 module-owned jump labels in
`nested_vmx_enter_non_root_mode`, all using `__kvm_is_using_evmcs`, at
offsets `0x177`, `0x2d9`, `0x310`, `0x37e`, `0x3a2`, `0x3ff`, `0x43d`,
`0x4de`, `0x657`, `0x69c`, `0x6d9`, `0x70c`, `0x91d`, `0xd3a`, `0xd55`,
`0xd70` and `0xd8b`. CDO refused the object with 17 unsupported jump
labels. The CDO log, status, command and result-row SHA-256 values are
`6772f606d7c0cd548b65b9c3f1644e54fa0ead71f928d53b12b38df79f108af5`,
`4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865`,
`4e4834a20a37c8ef633fa1a5621577d1f1e11e29136a4af05c082fe8a7a79809`
and `fa385e4d5028128b4e910991c6dd472c631e91ea33750c1fbe8069b663f9b506`.
The receipt manifest SHA-256 is
`deec58ef58405ff5b2249f298288e3ede7bade97662ccb21e73d91b27a6b2cca`.
The fresh watcher ran the command exactly once, exited one after about 1.57
seconds and is terminal. No source, preprocessor, compiler, make, relink,
parent/table regeneration, MMU or other CDO, descriptor, product or runtime
action followed. Linux and application remain clean at `f0a00635...` and
`b2eaae5c...`. A new bounded VMX-local design is required before any further
comparison.

### VMX enlightened-VMCS dispatch source consolidation

K4b-VMX-EVMCS-SOURCE-R1 used design SHA-256
`d787002455c79cbbf940bde7bc0fa3878d8c4a0767e22a23b5df25f64f312a72`.
The reviewed heads were preserved at
`refs/backup/2026-11-22-k4b-vmx-evmcs-source-r1-reviewed-linux` =
`f0a006350ad2b16b1ccb084710b1beefb31a74b8` and
`refs/backup/2026-11-22-k4b-vmx-evmcs-source-r1-reviewed-app` =
`b2eaae5c0cf8157c836d4376cb65d77e96274435`.

The consolidated Linux adaptation is commit
`2ae90e8d975e76bccfae0775ef2e032a240d537d`, tree
`476ade9c3dfc6c1a36054f6952d012a0d3ba01f9`, with the unchanged eleven-source
parent `334b80ff27c98dc9f005296608fa0befa25e682a`.  Relative to the reviewed
head, only `arch/x86/kvm/vmx/nested.c` changed; the complete downstream
adaptation remains the prior five-file whitelist.  Four VMX-local accessors
mirror the configured read16/read64/write64/writel behavior.  One
`__kvm_is_using_evmcs` read is cached per nested entry and is threaded through
the one private prepare caller.  The source map closes exactly 13 prepare
operations plus four enclosing APICv/RVI, debug-control, bounds and CR3
operations.  The other four adaptation files are blob-identical to the
reviewed head.  No shared header, second translation unit, payload identity,
descriptor, series or runtime contract changed.

The application owner is commit
`8bb0023ab61a291803814071c0c286bc8774017c`, tree
`7c0005398c50bf7149ba2a8fe131260a75e1fbed`, parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`.  It still owns exactly one path,
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-module-dispatch-for-livepatch.patch`.
The canonical format-patch SHA-256 is
`d1531502fc4bddbd4e056cee6eaa536dfc2cda1caf93d8433de0e0c51271e34f`, Git
blob `4f5973f1e45974759d66dface09f8e4e7aa8727e`, and stable patch ID
`4d60acc703494f85368f1706bd608e7b5f689a52`.  Fresh format-patch output and
the application payload are byte-identical.

The focused source-contract, whitespace, message and identity receipt passed
at SHA-256
`c0bd248c6264d034bb10f0ef46b4619c60143fdbc353ee6414bace4dfad47a0e`;
its driver is
`d837f0286d64f06ad5736aa1b56f8c8ae186a5dad0159e2cf51702d49e317ae3`.
Strict checkpatch reported zero errors, warnings and checks (receipt
`a91fe0c9702463e4f09ffa04a3b66e19b4cb1cf6b36c50fbbb3f8341fc98e24c`).
The exact eleven canonical commits replayed without fuzz or offset to
pre-adaptation tree `fd2c828f636bb247b12ff1047df4021c09b7ea98`, then the
consolidated payload replayed to exact final tree
`476ade9c3dfc6c1a36054f6952d012a0d3ba01f9`; replay-log SHA-256 is
`7e48afa4394f66871174cfa7ff7831f774c4b8f7c656cd5efb1f8a336eb3c134`.
Declared application pre-commit and commit-message hooks passed (receipt
`7b20a7448f88d445b68cd986c5d1c7466be321393f45d1cb57641fb8681d0d2f`).
The isolated c15-era topic cannot evaluate its incomplete release-5 flake
wiring before those hooks, so the exact declared hook executables were run
standalone; no wiring was added and no build was performed.

Both topics are clean.  History remains eleven canonical source commits plus
one unpublished consolidated downstream owner and one application payload
owner, with no obsolete repair stream, migration, lock, runtime consumer or
publication.  Compiler, module, CDO, artifact and runtime proof remain pending
affected review and a separately released diagnostic unit.

### VMX eVMCS diagnostic first-attempt stop

K4b-VMX-EVMCS-CDO-R1 used reviewed Linux
`2ae90e8d975e76bccfae0775ef2e032a240d537d`/tree
`476ade9c3dfc6c1a36054f6952d012a0d3ba01f9` and application
`8bb0023ab61a291803814071c0c286bc8774017c`/tree
`7c0005398c50bf7149ba2a8fe131260a75e1fbed`.  Driver SHA-256 is
`28bd5124d4fe488ace9d8f128fc0cfa2e753f488d338160b1049222d12aed6e8`.
Its complete no-execution admission passed at preflight-manifest SHA-256
`fa00424bc927beddddac12b665377e0c749ea4fd7515608a17054d637505db6e`.

The single watched grouped build exited zero and compiled only
`arch/x86/kvm/vmx/nested.o`.  The reviewed source was materialized at SHA-256
`56af2cda97d91a639976bc1236d64c3d329d62d52344b56ac0718d689559f6f2`;
the new object is
`c878ce8f8dabadf301e13b90820931e002470cb609e94689978be910692528a0`.
All native 49 object/command rows are byte-exact before and after (manifest
`df1d53f9e12978308a09e220aad211f6ed50daa11647066b2a45e932601e1c91`),
and all other 48 patched rows are byte-exact (manifest
`e86b36b585a67850eb37d4c836487844bc6535d2567007c6c2c3a5b9b4eeea88`).
Patched `kvm.ko` and `kvm-amd.ko` remain
`eee304814221fd8c2b0f0a5d310fd2c2a7f5576887154d54f4d6db3b19124b6b`
and `96686c3658da865f01282938ccb8ede736d2c861a9016f7abcd75d3792a8f157`;
the refreshed, not-yet-admitted Intel parent is
`15750e90a62861e57aea28ec475fc3999f1f3ed8db28bd403b15be013b0c3da4`.

The driver stopped before parent admission and before CDO because it required
the target `.nested.o.cmd` whole-file hash to remain
`dc5d70569926b2146e3fb7648757d2528916877ca36dac256d839cbdd3ffc7ba`;
Kbuild emitted
`d36b5408b3134f6f251d3a739892af9476f1f21f02b48a8203a457d5f2c7baf7`.
The actual saved compiler/objtool command is byte-identical on both sides (line
SHA-256
`6333be71944c3db854aab863e0418a90ff8fe4dcb94c405fc69ecd7b6461bec7`),
and the complete dependency multiset is byte-identical after sorting (SHA-256
`9c6235d1585254754d9bd0274be12049895f8349f6315d0e4b61f1d9131afab0`).
The sole difference is the existing `CONFIG_HYPERV` dependency moving from its
later transitive position to the direct source-dependency position introduced
by the reviewed `IS_ENABLED(CONFIG_HYPERV)` use.  This is a target command-file
ordering/assertion mismatch, not a changed flag, compiler, owner, dependency
set or additional compilation.  The exact diff SHA-256 is
`e6d8733e81b0549f946ab2541e263d84312ae017b34288089a0a2985c64fb8d2`.

The watcher exited one after 29.66 seconds, and all owned commands are
terminal.  No parent/table/import admission or CDO ran, and no VMX result is
accepted.  Execution-log, build-log and complete receipt-manifest SHA-256
values are `9735fbd008040e3faf6af4d446f23c3f2a4e45a84b1548ce873f33c12c997031`,
`8529eb6cb748d646b89a0e0b5f83f65467e8a6127a250cefd3bfed0f6e575c01`
and `136ffce152ec8a47bbd033d7ba97e814d3d3886462b6e873b8360d3fd0c57214`.
A reuse-only collector/parent-admission and VMX CDO continuation requires an
explicit release; it must not rebuild the successful object or parent.

### VMX eVMCS reuse-only admission stop

The released reuse-only continuation preserved patched `vmx/nested.o`
`c878ce8f8dabadf301e13b90820931e002470cb609e94689978be910692528a0`,
its accepted `.cmd`
`d36b5408b3134f6f251d3a739892af9476f1f21f02b48a8203a457d5f2c7baf7`
and the refreshed Intel parent
`15750e90a62861e57aea28ec475fc3999f1f3ed8db28bd403b15be013b0c3da4`.
The reuse driver SHA-256 is
`eba4c8be560a378b730220c7d54da14a34610c532df2b288852543e3341387a7`;
its syntax, scoped whitespace and locked ShellCheck checks passed.  Its focused
no-execution admission stopped before parent acceptance and before launching a
watcher or CDO because the reviewed object still has nine module-owned
`__kvm_is_using_evmcs` jump-table entries instead of the required zero.

All nine entries are source-bound to the inlined
`nested_vmx_check_vmentry_hw()` path, which was outside the accepted 13+4
source-operation map:

- `0x212 -> 0x1315`: clear `VM_EXIT_MSR_LOAD_COUNT` at `nested.c:3323`;
- `0x234 -> 0x1360`: clear `VM_ENTRY_MSR_LOAD_COUNT` at `nested.c:3325`;
- `0x25c -> 0xb3c`: write `GUEST_RFLAGS` at `nested.c:3337`;
- `0x2cb -> 0x1287`: restore `VM_EXIT_MSR_LOAD_COUNT` at `nested.c:3355`;
- `0x2ea -> 0x12ce`: restore `VM_ENTRY_MSR_LOAD_COUNT` at `nested.c:3357`;
- `0x337 -> 0x123a`: read `VM_EXIT_REASON` at `nested.c:3385`;
- `0x11e8 -> 0x1569`: read `VM_INSTRUCTION_ERROR` at `nested.c:3360`;
- `0x1876 -> 0x1b0f`: write `HOST_CR4` at `nested.c:3347`;
- `0x18b6 -> 0x1ac0`: write `HOST_CR3` at `nested.c:3341`.

Thus the reviewed conversion removed its intended source operations but did
not close the compiler-selected replacement function: the early hardware
check was inlined into `nested_vmx_enter_non_root_mode` and retains nine
unsupported module-owned jump sites.  The object also retains the expected
single direct `__kvm_is_using_evmcs` key relocation and three
`static_key_count` calls for the reviewed cached read; those do not eliminate
the nine jump-table entries.  No CDO output exists and no status can be
accepted.

The historical and current relocation receipts have SHA-256
`0a73a222b676ca5ed3812da3ff0d285d40aff2c1ca16a83468caba944c16202e`
and `a32f6d016d751119f9f117620af6a19c3b58c0a381e49ce82b5ff371596eec69`;
the current disassembly receipt is
`e9cf4d8ffbbf3350fa766ef840bee3b8b59d980297791a95d3dc7073c8a3afbf`,
and the compact nine-row source map is
`6940721381c906eceeb74f59fdd5d8dc3e3b81a185a0544ef07256e52239dc9c`.
No make, preprocessor, compiler, source materialization, relink, modpost or
CDO ran in this continuation; no object or parent changed.  All owned
processes are terminal.  A source/design decision is required before any VMX
CDO attempt; MMU and all later rows remain held.

### VMX hardware-entry eVMCS source closure

K4b-VMX-HW-CHECK-EVMCS-SOURCE-R1 used final design SHA-256
`aaae170fbcbf5b7f27daaa1abbe747bc11a255a720758cea3690280432dfdb67`.
The reviewed heads are retained at
`refs/backup/2026-11-22-k4b-vmx-hw-check-evmcs-source-r1-reviewed-linux`
= `2ae90e8d975e76bccfae0775ef2e032a240d537d` and
`refs/backup/2026-11-22-k4b-vmx-hw-check-evmcs-source-r1-reviewed-app`
= `8bb0023ab61a291803814071c0c286bc8774017c`.

The final Linux owner is
`6c9485a4d3731686dac31a21d65798bfd0e61069`, tree
`1df3c13d9ae142295e0df193db96d5e551675f90`, with unchanged eleven-source
parent `334b80ff27c98dc9f005296608fa0befa25e682a`.  Relative to the reviewed
head, only `arch/x86/kvm/vmx/nested.c` changed.  The complete downstream
adaptation remains the same five-file owner.  Two new VMX-local 32-bit
accessors mirror the configured `vmcs_check32`, eVMCS and raw VMCS behavior.
The single cached eVMCS-key result is threaded through the one private
hardware-check caller.  Its four count writes, two result reads and three
natural-width writes preserve their original order.  Together with the
accepted 13 preparation and four enclosing operations, the source map closes
at 26 operations with six accessors and one key evaluation.  The other four
adaptation files are blob-identical to the reviewed head; no shared header,
other translation unit, provider, descriptor, series or runtime contract
changed.

The final application owner is
`3d5c4e77e8349dce5df41dd1b66ecd0d82ba56d8`, tree
`bbe2c2605b817f158c194a62fa96899fc75dfee9`, with unchanged parent
`89073e9a8d72d51334c8b975e2469af3f5d423dc`.  It still owns exactly
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-module-dispatch-for-livepatch.patch`.
The canonical payload SHA-256 is
`e8be35590a06d1d41f5fa04bc1b74f891ad6c53db4ffa73aa0c89e39864d4d7e`,
Git blob `6da4ea15fe359490c7ec028c3f885c6e8d689a82`, and stable patch ID
`22f83a97c0a2d4a5d5683ac794dc5be738ee5f3e`.  Fresh format-patch output and
the application payload are byte-identical.

The focused precommit contract receipt and exact eleven-source replay have
SHA-256 values
`c2dcfe14a57be12f4d581be09d98468776b808ee169f80f850230b7a11da8b09`
and `755872f3bb0f08dcc7c9d0b8a346d9843ba316ed205d5bc609e7d2297b0e66b2`.
They reproduce pre-adaptation tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98` and final tree
`1df3c13d9ae142295e0df193db96d5e551675f90` without fuzz or offsets.  The
final canonical-payload replay receipt is
`edfa1108c465efcd799e5bb5f7f4d7fae298f9f24a8a8a4f5037f5a1ee4a6f90`.
The final source-check driver/result SHA-256 values are
`b2972b9f05b1dffe0674ee6775a7cc4e06251534621533b498101940fcf70339`
and `d22cbd206250147e54a815ad1eb145278b12935cec158046d3e1d270279515e4`.
Strict checkpatch reported zero errors, warnings and checks; its receipt is
`735c2e52393c42a7736785577f6f96c49d8ce643a61addf2dcbcb1558f011eec`.

The application amend used the repository's immutable complete-head hook
environment at `5338a562254d3d53df55993b49231412639a6ef3`.  Normal Overcommit 0.76
signature refresh and the declared Nixfmt, subject, width and trailing-period
hooks ran without bypass.  The sign and commit-hook receipts have SHA-256
`dc4f6f4c89cf267622f7a9f2120396c58d3d89c695564161c31675a196d080f1`
and `85449ada0689dd05cbc111cf3c1a51bb50f107ca1065cc46756bc8e6a7b01187`.
Both topics are clean.  History remains eleven canonical commits plus one
unpublished consolidated downstream v6 owner and one application payload
owner, with no repair stream, migration, lock, runtime consumer, publication
or integration.  No preprocessor, kernel compilation, object/module/CDO,
producer, capture, VM, CI or lifecycle action ran.  Affected source review and
the separately released VMX object/parent/CDO refresh remain pending.

### VMX hardware-entry diagnostic collector stop

K4b-VMX-HW-CHECK-EVMCS-CDO-R1 used reviewed clean Linux
`6c9485a4d3731686dac31a21d65798bfd0e61069` / tree
`1df3c13d9ae142295e0df193db96d5e551675f90`, application
`3d5c4e77e8349dce5df41dd1b66ecd0d82ba56d8` / tree
`bbe2c2605b817f158c194a62fa96899fc75dfee9`, design
`aaae170fbcbf5b7f27daaa1abbe747bc11a255a720758cea3690280432dfdb67`
and the no-findings affected review.  The disposable driver SHA-256 is
`ee1470147e4689c9cd1e7d7a08bc5b6d2302abc07dced56b4b6891711a743f72`.
Its Bash syntax, scoped whitespace and locked ShellCheck 0.11.0 checks passed.
The complete no-execution admission passed; its preflight-hash receipt is
`b580a7844717e49f703f8753d0ed3e88dd3ebefe041311ca6816020a431352e6`.

The one Luna/low watched command ran for 34.1 seconds and ended status 1 with
no surviving process.  The grouped diagnostic build itself returned 0 and
compiled only `arch/x86/kvm/vmx/nested.o`.  The saved compiler/objtool command
remained SHA-256
`6333be71944c3db854aab863e0418a90ff8fe4dcb94c405fc69ecd7b6461bec7`,
and the sorted complete dependency set remained
`0dc9c161953185a6b94960c80d50bf98669b551b2b84f8591e9de30ae34729e6`.
The reviewed object is now
`00aabfcbe25d2e3538dcb253e02f731a4cdea4d7650ab9fb73081ca774ced3ca`
and the refreshed Intel diagnostic parent is
`8357657d9ee01ce37716f3168066a5e803961065fb1348afd080d7673dee208c`.
Native49 stayed at manifest
`df1d53f9e12978308a09e220aad211f6ed50daa11647066b2a45e932601e1c91`;
the other48 current rows stayed byte-identical at
`e86b36b585a67850eb37d4c836487844bc6535d2567007c6c2c3a5b9b4eeea88`.
Patched `kvm.ko` and `kvm-amd.ko` stayed at
`eee304814221fd8c2b0f0a5d310fd2c2a7f5576887154d54f4d6db3b19124b6b`
and `96686c3658da865f01282938ccb8ede736d2c861a9016f7abcd75d3792a8f157`.

The terminal stop was the driver's post-build jump collector, not source or
compiler evidence.  It incorrectly counted every object-wide
`__kvm_is_using_evmcs` relocation row in `.rela__jump_table` and therefore
saw 209 historical rows and 200 current rows.  Restricting the already-saved
relocations to the design-owned `nested_vmx_enter_non_root_mode` and optional
`nested_vmx_check_vmentry_hw` sections closes at historical 9 and current 0;
that bounded receipt is
`6306d0df03544c4cac4a9d6ad7a2e6945e2af1b0ed31ba58d2e021449f80ebf7`.
The run stopped before parent admission and before CDO.  No CDO command,
status or output exists, and no retry was attempted.  The build log, terminal
stop and complete raw receipt index have SHA-256
`f23322157291e50eafbb0ac7d02940798824aa94e8fea84a82460f8770a63cc8`,
`92470b3a094b2145ba8a54a95fa389277bd8b16c4115f5c1eff679415ca69039`
and `7f295a699134c90bf8d045f86b16d99601cd2648c197f86732e6ef54dae6b868`.
MMU, remaining CDO rows, descriptors and every artifact/runtime action remain
held.  Root disposition is required before any reuse-only admission/CDO
continuation.

### VMX hardware-entry reuse-only CDO refusal

Root accepted the reviewed object
`00aabfcbe25d2e3538dcb253e02f731a4cdea4d7650ab9fb73081ca774ced3ca`,
Intel diagnostic parent
`8357657d9ee01ce37716f3168066a5e803961065fb1348afd080d7673dee208c`,
compiler/objtool command
`6333be71944c3db854aab863e0418a90ff8fe4dcb94c405fc69ecd7b6461bec7`,
dependency set
`0dc9c161953185a6b94960c80d50bf98669b551b2b84f8591e9de30ae34729e6`
and function-owned 9-to-0 jump closure for reuse.  The reuse-only driver has
SHA-256
`2d47c66d35267ca3a68ae606bdd482c4293bdc3d86ead39e48fea54e68cb18be`.
Its syntax, whitespace and locked ShellCheck checks passed.  The complete
read-only parent/CDO admission passed with receipt SHA-256
`1a04df69709860accc60189fe7108e1655224265b2c95e3818a916d5208cca13`.
It re-established native49/current49 manifests
`df1d53f9e12978308a09e220aad211f6ed50daa11647066b2a45e932601e1c91` /
`be0873781c5ef0efa18ea4e05fde387ec94cd517d800419618aa0bb38ffa5246`,
six-parent manifest
`60374efe66e13305519a3127757f94a91849ea4bb8257e8388387fe657567c9c`,
362 configured exports, no removed import and only the accepted Intel
`static_key_count` and `__x86_indirect_thunk_rcx` additions.  Its eVMCS
relocation and import receipts have SHA-256
`805df6a4dc2b1cf989a086edb2c1c6fc0d3f182eeeee5748ef11b498d88abe5c`
and `8d6f30e3b4f08cce9a4a9766ecbe5cef486ec42d7aea4856a389071a0bf33bb5`.

The one fresh Luna/low watcher then ran only the admitted VMX CDO.  It ended
status 1 after about 227 seconds, produced no output and left no process.  CDO
selected `load_vmcs12_host_state` and refused ten module-owned
`__kvm_is_using_evmcs` jumps at offsets `+0xed`, `+0x167`, `+0x183`, `+0x19f`,
`+0x1bb`, `+0x1d7`, `+0x1eb`, `+0x204`, `+0x22c` and `+0x251`.  This is a
substantive emitted replacement-boundary refusal beyond the accepted outer and
optional-hardware-helper source map; no retry, source inference or later CDO
row ran.  The CDO log, status, result and complete receipt index have SHA-256
`2da90a8a836e32e487a10e3ae0fdd46291e76103dcb5310901082a020952077f`,
`4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865`,
`fa385e4d5028128b4e910991c6dd472c631e91ea33750c1fbe8069b663f9b506`
and `534eb9e282eabca2bd6861449b8bc6f89911f8201ebedf87fc2b6d44eba292f1`.
No make, compiler, preprocessor, source materialization, relink or modpost ran
in the continuation.  The accepted object and Intel parent remain intact.
MMU, all remaining CDO rows, descriptors and artifact/runtime work remain held
pending a new source-grounded design decision.

### VMX host-state eVMCS final source package

K4b-VMX-LOAD-HOST-STATE-EVMCS-SOURCE-R1 used final design
`1d6866aad3d1f074b4e388e9aa8d72ee1c4f994e040b9d16ade4ecacb71ca89d`.
The reviewed Linux head
`6c9485a4d3731686dac31a21d65798bfd0e61069` / tree
`1df3c13d9ae142295e0df193db96d5e551675f90` is retained at
`refs/backup/2026-11-22-k4b-vmx-load-host-state-evmcs-source-r1-reviewed-linux`.
The reviewed application head
`3d5c4e77e8349dce5df41dd1b66ecd0d82ba56d8` / tree
`bbe2c2605b817f158c194a62fa96899fc75dfee9` is retained at
`refs/backup/2026-11-22-k4b-vmx-load-host-state-evmcs-source-r1-reviewed-app`.

The sole consolidated downstream Linux owner is now
`58e464270c5ab4737be67a6214cd4388ba38c5dc` / tree
`98a42b112cace0888b51fb868f6453803d4f0e85`, still immediately after the
unchanged eleven canonical sources at parent
`334b80ff27c98dc9f005296608fa0befa25e682a` / tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`.  The reviewed-to-final delta is
only `arch/x86/kvm/vmx/nested.c` (35 insertions, 10 deletions); the complete
adaptation remains the same five-file whitelist.  It adds the seventh local
VMCS accessor, a second per-invocation eVMCS-key evaluation in the
unchanged-signature/two-caller host-state helper, and exactly ten ordered
host-state operations.  The six-logical/four-emitted candidate boundary and
all other adaptation blobs are unchanged.

The application owner is
`48922608131a961be9ae0884312364550ec1c642` / tree
`63c1a4e7379260fa33bb31366d5407f00cdf3df8`, still the only commit after
`89073e9a8d72d51334c8b975e2469af3f5d423dc` and owning only
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-module-dispatch-for-livepatch.patch`.
The canonical payload SHA-256, Git blob and stable patch ID are
`2e20bb48dc76fe52c2c6c13abcd799c7c6589a7c6925e6bb529d84e6a034e407`,
`1590e40ed2c784eb1ee357c4a3fa6256f4891a11` and
`7bda96ed6499b965f3dcafacf030d6c170a480f1`.  Its embedded commit identity is
the final Linux head.

Focused source-contract and strict checkpatch checks passed before and after
the commits.  The final check driver/result/checkpatch SHA-256 values are
`01755299f3849d30740694ef84aa46ce43b9b1de635343fd0ac3e174ded7688d`,
`fe22664553261361943fbb50ba17afe345983da35c9502af0e0d2bb9e431f70f`
and `e3c8e042202ffd98eab835f6124471ca7fe572727a4479a7c5014dc08b716b96`.
Canonical byte equality and zero-fuzz/no-offset replay from the exact
eleven-source tree reproduced the final Linux tree; the replay receipt is
`6254f3eb5496f3df06a548b2039978f08b4d9bab49b47683ea50d70e5f54e709`.
The retained Overcommit signature refresh and normal pre-commit/commit-msg
hooks ran without bypass; their receipts are
`a3cef0c54a31f4fbeccc8d01a269b65ee022ebbaa36ada3b78c2eae348eb0d4f`
and `2b03e1c86c05a333debcd01804a091cc27cd13616ae4fc0da56634106365a9f7`.
Both topics are clean, messages are final-state prose with lines no longer
than 80 columns, and there is no repair stream, migration, lock, publication,
integration or runtime consumer.

This package performed no preprocessing, compilation, make, object/module
refresh, CDO, producer, capture, VM/runtime, CI, publication, deployment or
lifecycle action.  Mandatory affected review is the next dependency.  The
subsequent final VMX object/parent/CDO gate remains separately held and is the
last permitted supportability decision for the indivisible 68081+99176 union.

### VMX host-state eVMCS terminal diagnostic

K4b-VMX-LOAD-HOST-STATE-EVMCS-CDO-R1 used final design
`1d6866aad3d1f074b4e388e9aa8d72ee1c4f994e040b9d16ade4ecacb71ca89d`,
the no-findings mandatory review and clean reviewed Linux
`58e464270c5ab4737be67a6214cd4388ba38c5dc` / tree
`98a42b112cace0888b51fb868f6453803d4f0e85` and application
`48922608131a961be9ae0884312364550ec1c642` / tree
`63c1a4e7379260fa33bb31366d5407f00cdf3df8`.  The final disposable driver
and its no-execution admission log have SHA-256
`c1c20808a7a503ccc37a0174ef32da17f464ca855634fc6706913a520d6bc709`
and `03aaef88d24339e023cc753d8123b5d806733d977b3350f09b42a023e0024802`.
The preflight closed the six-logical/four-emitted source boundary, exact
historical 10 eVMCS jumps, accepted tracepoint/dynamic-debug/static-call
classes, saved command/dependency identities, native/current manifests,
tool/config/generated inputs and resource admission without mutation.

One fresh Luna/low watcher ran the exact normal driver once for about 231
seconds.  It left no process.  The grouped diagnostic build returned 0 and
compiled only `arch/x86/kvm/vmx/nested.o`.  The final reviewed object and Intel
diagnostic parent are
`d912c75914cb4ac301fd9b01973e62a63fd2c223805445ea3746e9c956f83ced`
and `823c9e282c0df14eb4b76ec844dddb1433fe2cd0f2730995f0f532a38343cbe4`.
The exact compiler/objtool command and complete dependency set remain
`6333be71944c3db854aab863e0418a90ff8fe4dcb94c405fc69ecd7b6461bec7`
and `0dc9c161953185a6b94960c80d50bf98669b551b2b84f8591e9de30ae34729e6`.
Native49 remained manifest
`df1d53f9e12978308a09e220aad211f6ed50daa11647066b2a45e932601e1c91`,
the other48 current object/command rows remained
`e86b36b585a67850eb37d4c836487844bc6535d2567007c6c2c3a5b9b4eeea88`,
and all parents except patched `kvm-intel.ko` stayed exact.  The final six-parent
manifest is `6add2de39f5fc8fb7379617bcd50f97539f6b0e84439d85a2cfd8175258d310b`.
The 362 configured exports, configured CRCs and accepted parent import delta
remain exact, with no removal, weak gap or unexpected modpost diagnostic.

CDO itself returned status 0 and emitted a 2,290,400-byte output with SHA-256
`13180e78afd83a00688b8e3c871aabb6b045ca38e2ba278cfc57b881c949f982`.
Its log and status receipts have SHA-256
`8e5297c1433a23019ffa7174207af47119d214018085f4c8f0cee5d349bf9b4c`
and `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa`.
The exact replacement set is local `vmx_get_nested_state_pages` sympos 1,
local `load_vmcs12_host_state` sympos 1 and global
`nested_vmx_enter_non_root_mode` sympos 0.  The optional hardware helper and
all seven accessors remain inlined.  The final object has zero candidate eVMCS
jump rows, two source/text local-key relocations, four `static_key_count` text
calls, the accepted three tracepoint jumps, eight tracepoint/preemption
static-call rows and one 98863 dynamic-debug jump.  No historical 17-, 9- or
10-site refusal, accessor symbol, unexpected function, unsupported special
site or unexplained CDO diagnostic remains.

The watched wrapper nevertheless exited 1 after successful CDO inspection at
its receipt-only assertion that `__kvm_is_using_evmcs` must appear in the
undefined-import list.  CDO correctly records that module-local key as
`kvm_intel` sympos 1 in `.kpatch.symbols` (entry `0x50`, name relocation
`0x68` to `.kpatch.strings+0x99`, object relocation `0x70` to
`.kpatch.strings+0`); only global `static_key_count` is an undefined configured
import.  The bounded terminal admission receipt has SHA-256
`b53a6536f62869a24d845e58e049aec064bd8e1ff354948d7a9f6bf0d15107b1`.
No computation was repeated to correct the receipt model.  The 106-file raw
result set has aggregate SHA-256
`d71fb2a15178425febdea4039be3e6f640fd67adaed90b61ddce9277922aff59`.

The substantive terminal result is therefore accepted diagnostic CDO closure
for the indivisible 68081+99176 carrier, with no descriptor, artifact or runtime
qualification claim.  MMU and every other CDO row remain held.  No further VMX
source correction, retry, producer, capture, VM/runtime, CI, publication,
integration, deployment or lifecycle action ran.

### VMX terminal local-symbol receipt correction

K4b-VMX-CDO-LOCAL-SYMBOL-R2 corrected only the ignored terminal collector for
the already accepted output
`13180e78afd83a00688b8e3c871aabb6b045ca38e2ba278cfc57b881c949f982`.
The corrected original driver and bounded read-only collector have SHA-256
`8067255e51f1a73fb23f7b6e46521bb49b36b73847f5ab4baf77e937afcbc897`
and `d8b0a0070e01015a33a86b19b43f5fe35ecf466c2d5b5cd289015ce189595e88`.
Both pass Bash syntax, whitespace and locked ShellCheck 0.11.0 at warning
severity.  The exact ShellCheck executable has SHA-256
`798c0ace8343f2afb07716742161e3ae0bf103b4aa7d658e15b61898b24ef60b`.
An initial collector launch stopped before its assertions because it used an
unqualified absent `nm`; its partial ignored output is retained.  The corrected
collector used the pinned binutils path and performed no source, object, parent
or CDO mutation.

The final collector closes exactly two relocation/function-scoped descriptors
for the same `kvm_intel` parent-local `__kvm_is_using_evmcs` symbol at sympos 1:
entry `0x50` maps `load_vmcs12_host_state+0x3a`, and entry `0xf78` maps
`nested_vmx_enter_non_root_mode+0x43`.  Their exact name/object relocation
pairs are `0x68/0x70` and `0xf90/0xf98`; `vmx_get_nested_state_pages` has no
descriptor.  No ordinary undefined key import exists.  Four PLT32 calls share
the sole ordinary configured `static_key_count` GPL import from `vmlinux` with
CRC `0x389b64a2`.  The descriptor and import receipts have SHA-256
`d34c6aa0d2701fab873a06f3c4a68db9c9d4fb094f5666776422fa377078ea6e`
and `c734bbf6af94af3d1e301fdd94e1d93e2e8e9f6cb359725dad148198d8e5e420`;
the complete read-only receipt index is
`4cc3c20ef346a55eaa2db21288a488f4e6b80d8d53aed70085181132a408006c`.
No prior driver or CDO was rerun, and the accepted VMX diagnostic disposition
is unchanged.

### MMU CDO gate terminal refusal

K4b-MMU-CDO-GATE-R1 reused the accepted final VMX/native authorities without
source materialization, preprocessing, compilation, make, relink or parent
mutation.  The disposable driver has SHA-256
`65bc06cc8685aa0e33064b66591c18d5f37d0900a2a2105f73f89462e64ba7c1`.
Its final no-execution admission log and receipt index have SHA-256
`4b8f08b4a01d427d2b304fee2a5d962f1d86dfa8f20dceae3d26b22971247a60`
and `00403ea799ff8d95569690d230e3e8ead40c2b22c54411cea3af800650577cd1`.
That admission bound the clean reviewed Linux/application heads, exact
native/current49 and six-parent manifests, accepted x86/regs/SVM/VMX outputs,
saved environment and tools, and the MMU native/current object/command hashes
`8446be56be295e6923f20ceab3fcaed22e0aa7659c95d487f581d9d6360943b1`,
`1a85ef3e7b60e0a28b6cc4c384558c3f1c945afe69b1e3c400fd3d71dd37f58a`
and `5c419e4d35bb87fd386d5ded57395b53ebf2dc7ac5ded37052c3b3a7d74eba29`.
The native `kvm.ko` CDO parent remained
`b6d908aa1e14d4277ae1b6b21aea7795477fd3e265d9ff85084356adc72f70bb`,
and the current diagnostic parent remained
`eee304814221fd8c2b0f0a5d310fd2c2a7f5576887154d54f4d6db3b19124b6b`.

One fresh Luna/low watcher invoked only the admitted MMU CDO command.  It
ended with status 1 after 8.979 seconds, produced no output and left no
package-owned process.  CDO selected `kvm_mmu_page_fault` and refused its
module-owned static call at `+0x4a1`, using key
`__SCK__kvm_x86_cache_reg`; it reported exactly one unsupported static call
in the patched code.  The CDO log, status and result receipts have SHA-256
`16d04f767e577fbf23bc97b84569842ad381246a633a30bd8e3b83a288e712f9`,
`4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865`
and `cdaaeab1d38db0155d54dc0dac7ec51e354bc13bee4512b49b46ea5a206f268d`.
The final receipt-hash log itself has SHA-256
`4d7eb9eeb5a9f2ba8f519f99d3aed3a084fe430c9437a8a0190e00f8bc7d0898`.
The input identity and six-parent before/after receipts remain
`d72fcd8eae0ca8be2758612fa3ed192d358c866348b633fcb939b9ef379d41e3`
and `6add2de39f5fc8fb7379617bcd50f97539f6b0e84439d85a2cfd8175258d310b`.

This is the expected substantive MMU-local module-static-call refusal, not a
launcher or receipt failure.  No retry, source inference, remaining CDO row,
descriptor work, producer, artifact or runtime action ran.  The next
dependency is a separately accepted bounded MMU-local design decision.

### MMU cache-register source adaptation

K4b-MMU-CACHE-REG-SOURCE-R1 used accepted design
`80be6f4290d62b2127cb8082c274cc56b6e7074386c187c5747ace0f45fb177f`.
The reviewed Linux head
`58e464270c5ab4737be67a6214cd4388ba38c5dc` / tree
`98a42b112cace0888b51fb868f6453803d4f0e85` is retained at
`refs/backup/2026-11-22-k4b-mmu-cache-reg-source-r1-reviewed-linux`.
The reviewed application head
`48922608131a961be9ae0884312364550ec1c642` / tree
`63c1a4e7379260fa33bb31366d5407f00cdf3df8` is retained at
`refs/backup/2026-11-22-k4b-mmu-cache-reg-source-r1-reviewed-app`.

The sole consolidated downstream Linux owner is now
`f3dedb0850c8b2b862b94e2aa4b0eb87c34f51eb` / tree
`27bd0b44732a477e0b97bd542e5377f60c4f117e`, still immediately after the
unchanged eleven canonical sources at parent
`334b80ff27c98dc9f005296608fa0befa25e682a` / tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`.  The reviewed-to-final delta is
only `arch/x86/kvm/mmu/mmu.c`; the complete adaptation is now the exact
six-file whitelist.  Version 8 adds one pinned kpatch-macros include, the two
file-local always-inline raw-register/RIP helpers and one translated
`kvm_mmu_write_protect_fault()` expression.  The helper preserves the native
bounds warning, zero return, register-availability test, `VCPU_REGS_RIP`
selection and register value, changing only the mandatory cache operation to
`KPATCH_STATIC_CALL(kvm_x86_cache_reg)`.  The other five adaptation blobs are
byte-identical to the reviewed starting head; no shared header, operation key,
writer, table or other call changed.

The application owner is
`a2643c6cbf6641ddf8a8eb2f4f763377894273f2` / tree
`a7a4a64d6499410452652d1d6bdb7f2b81ebf968`, still the only commit after
`89073e9a8d72d51334c8b975e2469af3f5d423dc` and owning only
`os/livepatches/batches/6.12.113/5/patches/kvm-use-ordinary-module-dispatch-for-livepatch.patch`.
The canonical payload SHA-256, Git blob and stable patch ID are
`00015e1e2659ea3b9d5a50158195c468d99793eaebb33c983e3daac8ed4bfc56`,
`10e3878136824a0619f812b8e489867318a3b7b6` and
`67e41ffb08f11924622fe3402ceda134119d0804`.

The pre-commit source-contract and strict checkpatch receipts have SHA-256
`5b7beefb996b87f3860d127b34c4cb89009f5dc3b51fe6cce6b531ee503ab01a`
and `76e7f9d61671231f27a27bd963ccdda0ed1e71a0c90ad275069272dafb66a0be`.
The final source-check driver is
`386550590935ec13749607332b4b95569ad8385a08f9fcb552e58f795f296488`.
One fresh Luna/low watcher ran it once, passed after about 324 seconds and left
no process.  The unchanged eleven commits replayed with zero fuzz/offset to
the exact pre-adaptation tree, and the canonical consolidated payload replayed
to the exact final Linux tree.  The replay receipt has SHA-256
`e9b3337ebb1ea7391f4ffa8e87d2fb80e3ac3f6c5c549db8089fa8fa58db857f`;
the final strict checkpatch receipt remains
`76e7f9d61671231f27a27bd963ccdda0ed1e71a0c90ad275069272dafb66a0be`.

The retained Overcommit configuration and Nixfmt-plugin signatures were
refreshed locally, then normal pre-commit and commit-msg hooks ran without
bypass.  Nixfmt passed; the commit-message hook passed with its advisory
72-column warnings, and both permanent messages satisfy the repository's
80-column limit.  The final hook receipt has SHA-256
`dfe2b46eb2fa057b1d7c697ed99b63f125e9c8a249964517629f2f71078da19a`.
Both topics are clean.  History remains one consolidated Linux adaptation
owner and one application payload owner, with no fixup/WIP stream, migration,
lock, publication, integration or runtime consumer.

This package performed no preprocessing, compilation, make, object/module
refresh, CDO, producer, capture, VM/runtime, CI, publication, deployment or
lifecycle action.  Mandatory affected review is the next dependency; refreshed
MMU object/parent/CDO execution remains separately held.

### CVE-2026-99312 reset-only source package

K4d-CVE-2026-99312-SOURCE-R1 used native Linux base
`1dfea587406b7dd79973831d1677fb2418e5e9aa` and application base
`63db98eaa34a8cbe6b65e618e382e63c8f73844d`.  The Linux topic contains the
pristine stable source as
`b9448f624243abc6dcc8dc4b1a0e09f9a1a69fa7` / tree
`ce369af303d91ecd5f031f3534a1a873ee7b1a70`, followed by the reset-only
downstream adaptation at `053dccff1a2c5f240d836579d168deb4613f3755` /
tree `63987dd9d3dfd40f56c086a25d493d535e5b1622`.  The complete Linux range
changes only `arch/x86/kvm/x86.c`.

The application owner is `c363dbbb57a4aacb8513a1fe27891c3f94ab2a94` /
tree `5643c9dd730ad0b3a0ba191cd22ac9d6177c3c08` and adds exactly
`kvm-reset-mmu-context-on-init.patch` and
`kvm-use-ordinary-module-dispatch-for-livepatch.patch`.  Their canonical
SHA-256 values are
`841d2789775c07ddc6da664f2d06eb130861a481defba90f3841f210c76cc7b9` and
`8280e5f9b0288e4722847a1d54e274f5f696943a8231b9689103c454fdeb9aae`.
Their Git blobs are `738b23f5a881813d1f7a239609906fa447d95dad` and
`a69ed33c7ebd06bf92ca292dc9786a331e3ac597`.

The pinned macro include follows `kvm_arch_vcpu_destroy()` and immediately
precedes five always-inline reset-local helpers.  The adaptation translates
exactly three cache-register reads and six reset operations, covering seven
unique keys.  The pre-include source prefix is byte-identical to the stable
tree, and `vcpu_is_mmio_gpa`, `emulator_read_write_onepage` and
`prepare_emulation_failure_exit` retain their original positions outside the
diff; no CVE-2026-99082 source or deferred KVM hunk is present.

Alternate-index replay applied both stored payloads from native with
`--whitespace=error-all` and produced the exact intermediate and final Linux
trees above.  Linux and application whitespace checks passed.  Strict source
checkpatch passed without findings; strict canonical checkpatch for the
downstream payload passed without findings.  The pristine stable message was
kept immutable: a strict canonical pass excluding only its historical
`GIT_COMMIT_ID` and `BAD_REPORTED_BY_LINK` message classes had no remaining
finding.  The declared Nix environment's explicit Overcommit pre-commit run
passed Nixfmt and RuboCop, and the application commit reran mandatory Nixfmt
and commit-message hooks successfully; only two non-blocking 73--80-column
message warnings were emitted.

Both source topics and indexes are clean.  The ignored affected-review packet
has SHA-256
`4101296a041595f7e3b4fc82514bd397056f896019248d308f884637c3252355`.
This package performed no preprocessing, compilation, make, object, parent
module, CDO, producer, capture, runtime, CI, publication, integration,
deployment or lifecycle action.  Shared catalog, descriptor, series,
qualification and target-page assembly remain outside this source package.

#### Step-9 application message remediation

The reviewed application head
`c363dbbb57a4aacb8513a1fe27891c3f94ab2a94` is retained at
`refs/backup/2026-11-22-k4d-99312-source-r1-reviewed-app`.  Its message-only
successor is `e7b4ed5ea27164e6a0561465cc83b4b25cb9f9e3`, with the same tree
`5643c9dd730ad0b3a0ba191cd22ac9d6177c3c08` and exact parent
`63db98eaa34a8cbe6b65e618e382e63c8f73844d`.  The temporary shared-window
paragraph was replaced by durable wording that defers descriptor, catalog,
qualification and target-page wiring until emitted closure is proven and
release-5 assembly is separately reviewed.

Normal declared Nixfmt and commit-message hooks passed without bypass; only
the same two non-blocking 73--80-column message warnings remain.  Tree
equality, exact parent, authorship, message width, forbidden temporary wording,
whitespace, clean index and history checks passed.  Both payload SHA-256
values, Git blobs and stable patch IDs are unchanged.  Linux remains
`053dccff1a2c5f240d836579d168deb4613f3755` / tree
`63987dd9d3dfd40f56c086a25d493d535e5b1622`.  The normalized hook receipt and
ignored remediation receipt have SHA-256 values
`39b46cf3cae46b74989451779258f8eee907fb41574dbe70e1ed0b80e3116756` and
`465295d57f4dd0a001395b40f6fd1eb6e411c74736b33c1e83cb1c1fd58950cb`.
No source, payload, replay, build, CDO, shared assembly, producer, runtime,
push, integration or lifecycle action was performed.

### CVE-2026-99312 one-build/one-CDO preflight refusal

K4d-CVE-2026-99312-CDO-R1 bound the clean reviewed Linux head
`053dccff1a2c5f240d836579d168deb4613f3755` / tree
`63987dd9d3dfd40f56c086a25d493d535e5b1622` and application head
`e7b4ed5ea27164e6a0561465cc83b4b25cb9f9e3` / tree
`5643c9dd730ad0b3a0ba191cd22ac9d6177c3c08`.  The two payload SHA-256
values remain `841d2789775c07ddc6da664f2d06eb130861a481defba90f3841f210c76cc7b9`
and `8280e5f9b0288e4722847a1d54e274f5f696943a8231b9689103c454fdeb9aae`.
The accepted attempt-8 native `x86.o`, `kvm.ko` and full configured symvers
remain respectively
`34f6f3dcd2ebf71aa10e1f89db05a0d9a6377814ecabd0bb8d051d2804876be8`,
`b6d908aa1e14d4277ae1b6b21aea7795477fd3e265d9ff85084356adc72f70bb`
and `fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`.

The ignored driver has SHA-256
`e8bb96c1a854269f21fd09bb2453cf168f76e67d8c11f4911a7d271a3ba4e6db`
and passed Bash syntax, scoped whitespace and locked ShellCheck 0.11.0 at
warning severity.  The disposable current tree staged the exact reviewed
`x86.c` and pinned `kpatch-macros.h`; its other 48 object and command pairs
matched native at manifest SHA-256
`9a94cddaa091c9015b878229ec59fb291b3f277047dbcd598547e622524b8d48`.
The accepted host-tool manifest matched at
`e8d6faf14b5eec7f28e11a04791f040b95d6f22b66ae5cd5997fc4911177ff1a`.

The required no-execution Kbuild preflight stopped with status 2 before it
could prove the single-compile plan.  Top-level Kbuild first requested
`syncconfig` and evaluated `kpatch-cc gcc` as a compiler-version command; the
wrapper refused that form as an unknown compiler.  GNU make's recursive dry
run then removed only the disposable copies of
`include/generated/autoconf.h` and `include/generated/rustc_cfg`.  The exact
dry command and log SHA-256 values are
`4bb3d0cf33fd26d3104ffd4b2ac2ce6bc37e4e5808863e941341b608c5773471`
and `e637bfbbbaf0787c7956e58c18436f80e5f0199179246958b132aa63b20ec914`.

Per the hard stopping contract, no watcher, compiler, linker, modpost, parent
build or create-diff-object command ran, and no CDO output exists.  The
disposable context is preserved without fixture repair or retry.  The compact
terminal receipt SHA-256 is
`029ec2408a949266f98fb0f9a7232fb753de035ed863341b4207ca3d6fe1787e`;
CVE-2026-99312 remains deferred and release-5 assembly remains held.

## Post-KVM non-KVM artifact refresh R1

### Fresh release-2 producer and structured inspection

The no-realization discovery used clean application head
`5338a562254d3d53df55993b49231412639a6ef3`, tree
`d1ae521d9ff720fbdc6ebac1973c6b0efab8cf4c`, lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`
and native source `1dfea587406b7dd79973831d1677fb2418e5e9aa`.
Plan, matrix, counts, member order and normalized catalog semantics match the
accepted topology after removing only `sourceRevision` and normalizing
worktree-root path strings.  The exact producer table has SHA-256
`cc4bb209a715d4e394529e69fd83c81d0db451bfd443d326388b4a35d39a232f`.
The discovery receipt is `.post-kvm-nonkvm-artifacts.5338.discovery/`; its
hash ledger has SHA-256
`e3954d3262926a5f47254ea97ead8a3c85aa281711ecd56f009979b9ce5cf200`.

The release-2 dry graph admitted only its three generated metadata inputs and
the exact producer.  It requested no separate native or configured kernel
package and no other livepatch producer.  One fresh Luna/low watcher ran the
single `nix build -L --keep-failed` operation for derivation
`/nix/store/bz6sl446973cphhs4n4icl6ddqihb9mb-lp_612113_2_c8652e524827-1.drv`.
Authoritative start/end receipts record 1,661 seconds and exit status zero;
watcher tool session 15556 is terminal and no operation-owned process remains.
The dry JSON, dry log and build log SHA-256 values are respectively
`eba142e0e8bc045424e3653f22e16c9fe682e6aa09be99272719e1393ddf92b2`,
`513c79c6a9e71c37b9b39ff918b5f35394e5f43801527ac13a4b00adbfd32cc7`
and `f3bcf4897eac02a4f7570c21a7155ef954a2e602661b2fddec8d0d19b183c740`.

The persistent result root resolves to exact output
`/nix/store/jl644yiaijfs98gax8aj0813pp6krgw4-lp_612113_2_c8652e524827-1`,
whose registered deriver is exact.  Its NAR hash is
`sha256-1VDWMdxtMXzkrtsVUAS+W3HNqai51dbr6xs8apodmXs=` and its NAR size is
114,669,664 bytes.  The 14,774,904-byte unstripped livepatch module
`lp_612113_2_c8652e524827.ko` has SHA-256
`ec9fa7de58193c1f3337a840bdf39ce25abb9ee2de0bacbb8c1c49bc4f5b780e`,
configured vermagic and no signature.  The manifest binds 34 fixes and the
corrected 39-payload series, input digest
`c8652e524827607f45922dfdf4d85864ec320ce76f121e215b4543a8496f930c`
and producer digest
`d6aa33a6d777d5ad2da368f0b3a0c3069cd2fb07b012eb0566523680d7796050`.
All 39 repository, manifest and materialized store payload hashes agree.

Structured inspection reports `matches: true` with no mismatch.  Actual and
expected inventories agree at 61 redirects (20 global position zero and 41
local position one), 359 KLP imports and seven nonempty KLP relocation
sections.  The complete 15-function BPF group, 220 ordinary CRC bindings,
three callbacks, state record and zero sentinel pass.  There are no shadow
imports or forbidden skipped objects.  Defined FUNC/OBJECT key closure across
all 30 diff objects is identical to the prior accepted release-2 closure.
Bridge and Ceph bundled helpers, both pivot-root wrappers and their internal
helper, the D17 caller-owned extack buffer/native-message imports and the
`do_wait` 16-byte jump table, two jump-table relocations and 40-byte KLP
record remain present.  The producer invokes CDO on `filter.o`, receives the
required no-functional-change status 3 and emits no diff object; the changed
GSO control receives status zero and emits `__skb_gso_segment`.  The known 11
BPF/XDP version-disagreement names are not undefined module symbols.  Repeated
Nix fixup `patchelf: wrong ELF type` notices are nonfatal and the producer and
inspection both return zero.

Manifest, inspection, expected-inspection and closure SHA-256 values are
`f988bb0c767f76d6055174ee626032e8f25c600e438c02c156645327d3b8b130`,
`77345cfbc8e30683448e3ab0887993a0597129f5737b63170fdc7bde1b95cf2f`,
`56bd7be6fc1464ed3f20c18f06f13667c8829837a7f39a788174295d200a0459`
and `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
The inspection and supplemental ledgers have SHA-256
`a943015c6536d0b54f4d8c85ded601779af99d1db95bd0283660307b26950e4e`
and `8302776966fc80b5fe4be08248d53df6af2a48d0f9e801331b978cdf4327a7ad`.
This is source-bound producer and artifact inspection evidence only.  It does
not supply capture, transition, runtime, qualification, activation or rollout
evidence.  Release 1 was not rebuilt; releases 3 and 4 remain serially gated
on their fresh producers and structured inspections.

### Fresh release-3 producer and structured inspection

Garbage collection removed the exact release-3 derivation after discovery.
Clean-head evaluation rematerialized the identical derivation and output names
without changing an input; the identity and derivation receipts have SHA-256
`5e576f1f70c576c14bcdddadfd1024a2e487ca078a9236c5435ba04a251715bd`
and `3961cfa1f8f94c73cca745ed71f0470983532d11c83357783a69daf8d5be7993`.
The admitted dry graph then contained only its three generated metadata inputs
and the exact release-3 producer, with no kernel package or other producer.
Dry JSON and log SHA-256 values are
`126391f2e79cfb1d2882a5565beb02bcfa937e65cb8f33e77e1784e0c6e54544`
and `e57d2b95eb783e1c7d78e9e1113b33d6ce7c6d2b1419a85351908f58a0799402`.

One fresh Luna/low watcher ran exact derivation
`/nix/store/60pipb1drkcw6qjjmfp1yckc9bqlwh8l-lp_612113_3_e2dc065321a2-1.drv`.
It returned zero in 1,598 seconds and has no surviving process.  The persistent
root resolves to exact output
`/nix/store/4jy2s16i4fi3f7hsbjdihxhchp5f0g6z-lp_612113_3_e2dc065321a2-1`,
with NAR hash `sha256-SqCK+IzlB3fg4wzgNYHgRpWXNGgEMxIBHf7CCgLLqdE=`
and NAR size 82,957,968 bytes.  The build log SHA-256 is
`8bbb51fbbb84b36b141fd591f02738978541c56e2259a5db592994e502fc5452`.

The 2,567,408-byte module `lp_612113_3_e2dc065321a2.ko` has SHA-256
`ba451fd9cbe6ce4e46fde99d77a02649f5d41ba1b23c5881c9186ef153b51a47`.
Its manifest binds the two unchanged payloads, current release-2 predecessor
`lp_612113_2_c8652e524827`, input digest
`e2dc065321a21277662f9660a0b876e9d467b5e41e4335396a3444f468b71ebb`
and unchanged producer digest
`f7fcd7d2c2287e55433cd1a9b4b110927f69061bcfd906f4c370bf0773fe4425`.
Both repository, manifest and materialized payload hashes agree.  Structured
inspection reports `matches: true`: the exact four global position-zero
redirects and local `reqsk_timer_handler` at position one, 13 imports, two
relocation sections, 50 ordinary CRC bindings, framework/state/callback
contracts and four diff-object defined-symbol closure all pass.  There are no
shadow imports, skipped changed objects or additional helper/data keys.

Manifest, inspection, expected-inspection and closure SHA-256 values are
`24437a1e866caa6928710c3401e19308bf96075f598e75e48334941cdfa91c39`,
`3521b3a3dd655a76131c7f8c2eff047edf2a4032771452d2995358279ac970fe`,
`c0ecaf16b7b638f147998bfd7ad00516de539e192862d69bf07ac4d33b0f8b36`
and `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
The inspection ledger SHA-256 is
`e1fee9e76698ccf433bd84a0728ef535f6fd9c566605c8996b6d155f9cabdf88`.
This is artifact evidence only; forward/reverse transitions, runtime and
qualification remain pending.  Release 4 remains gated on its own fresh
producer and inspection.

### Fresh release-4 producer and structured inspection

The exact release-4 derivation and output were absent before this gate.
Clean-head evaluation rematerialized their unchanged identities; identity and
derivation receipts have SHA-256
`651c6cb1c2587494a3b28cc2173c7cc132abde85b6358cc61935335a5c0a6c47`
and `48c4c3111326e1e54c74d4c9f665b6c7cb5401dd05d497c9f665a6814a613047`.
The admitted graph contained only the three generated metadata inputs and the
release-4 producer.  Dry JSON and log SHA-256 values are
`b262c377175b1d1bf4aa2494bec425dabbedeb97bee2d83738cabe4f6e00f63e`
and `68a8d00c85cb40216ed1d69ac73774ca8c58274f903557a9dd12b4db7970c579`.

One fresh Luna/low watcher ran exact derivation
`/nix/store/i81hh54r0vjf6mzmnlpwrv4nyvq3dbyf-lp_612113_4_44bda87793df-1.drv`.
It returned zero in 1,591 seconds and has no surviving process.  The persistent
root resolves to exact output
`/nix/store/xd554x9n4q0m3yxbcj85zki4chk4dl1g-lp_612113_4_44bda87793df-1`,
with NAR hash `sha256-X55PnITqoeQ2Qkg26LN4JXAncrhKO74nOp3N/DjqFWs=`
and NAR size 80,697,776 bytes.  The build log SHA-256 is
`bf574079688e62eb405336f29b1a4880d5b9cb7c8767068d4f1daae90e493080`.

The 1,683,024-byte module `lp_612113_4_44bda87793df.ko` has SHA-256
`80fc207c73c0ee910fd9a85ceccde2568a75c124597f421f193b560fdd8c0c95`.
Its manifest binds the unchanged lookup payload, current release-3 predecessor
`lp_612113_3_e2dc065321a2`, input digest
`44bda87793dfdbe9a559a38ef339b6f5ce69a1b1a7554f40b036caff4d0d60e3`
and unchanged producer digest
`7f8cbe46feb87aa67e99253010848116975659fe09f383efe8c7869c5fa3e01b`.
Repository, manifest and materialized payload hashes agree.

Structured inspection reports `matches: true`: both lookup redirects are
global position zero, the exact two framework imports and one KLP relocation
section are present, and all 22 ordinary CRC bindings pass.  The relocation
section contains exactly five `uts_sem` records and one `uts_proc_notify`
record.  Both lookup diff objects have no KLP imports or relocation sections;
the framework carries them.  Framework, state, callback and three-diff-object
defined-symbol closure pass with no shadow imports, skipped changed objects or
additional helper/data keys.  The release-3/release-4 redirect intersection is
empty.

Manifest, inspection, expected-inspection and closure SHA-256 values are
`e446ec3ab07432c4f4306bd7c0893e5dd7c7125668dbcdbca081775a10dfd753`,
`b3617f030635020f789460faa97eeb41aab2fe49e34be989df09e5d6d10b8e24`,
`cbc36fe422ce3592dbb2ba38b2ced056c3324e7723f3e116e4c51d12c689b181`
and `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
Inspection and supplemental ledger SHA-256 values are
`74416a6d5403584674f495d8e51bf7dedd441db152d9d8acc1b9c7d473e1a93a`
and `6cfb09cfa03806c1b4bb9296c081450f565ce2069cc8b1c220e9a4e825c0b3d4`.

The refreshed accepted physical tuple is release 1 `z8zb1whj8cv7...`
(reused, not rebuilt), release 2 `jl644yiaijfs...`, release 3
`4jy2s16i4fi3...` and release 4 `xd554x9n4q0m...`, all bound to the same
target, configuration, GCC 15.3, kpatch and native source.  This package ran
no capture, VM, runtime, CI, publication, integration, activation or rollout.
The fresh modules remain unqualified pending their separately sequenced
capture and runtime campaigns.

## Runner3 qualification hygiene and continuation boundary

Livepatch qualification run `45086108111`, attempt 1, workflow
`418457006`, is bound to exact source
`72f2173dca5997bb24b9539819a7a0bfc5cb3da9`.  Discovery and the 67-minute
capture job passed.  Capture artifact `livepatch-capture-45086108111-1` has
ZIP SHA-256
`9527e0907ce8ecc45b0e574db3b5168671da34046c8d0c946b0e3dc65b579526`;
its capture SHA-256 is
`e347895d248b1d6d30759df945d703dfd79fd0ca629b7d05a7b5576a1959ca66`.
The verification receipt has SHA-256
`834816bf9e74ab5a39bf32e846cc905a02d8a219159f41bfab9bf2cae194e37a`
and binds the exact four accepted producers, modules, target and lock.  The
recorded, local and public requisite unions contain the same 119 paths; all
four top-producer NAR receipts have byte-equal selected metadata and a public
signature.  AMD aged-transition result artifact
`livepatch-result-6.12.113.4--set-vendor-aged-transition--amd-45086108111-1`
has ZIP SHA-256
`85aec18ea28f1ecbc74f2308c3704efab45e14db782b5b0bde2c3bfdd3a132e5`
and accepted result SHA-256
`d17dfa085572191184dc8c42a34394508763deac990c8597b882ad9b8dfc35b1`.
No other row receives a runtime-success claim from this receipt.

Runner3 ordinary job `137492821602` and Intel aged job `137492823102`
both stopped in the prepare-state action before capture download or test
execution.  They found nine processes owned by completed run
`45022776552`, attempt 1.  Exact PID/start-time pairs were
`3228027/300907222`, `3228029/300907223`, `3228031/300907322`,
`3228951/300953563`, `3228953/300953564`, `3228956/300953663`,
`3229339/300974914`, `3229341/300974915` and `3229343/300975014`.
Every process had euid 995, repository `109335108`, run `45022776552`,
attempt `1`, tracking ID `github_645d0eea-c98a-4dcb-813e-a448e72cf94a`
and the exact owned state path
`/tmp/os-test-runner-109335108-45022776552-1`.  The prior job was terminal,
the state directory was already absent, `/run/github-runner/runner/job-active`
was absent and no `Runner.Worker` was active.

Cleanup acquired the runner's repository-owned lock, revalidated every PID,
start time and ownership field, and sent `TERM` only to those nine processes.
It then ran the repository prepare-state guard for current run
`45086108111/1`; the guard passed with zero conflict.  The terminal snapshot
has no exact PID, no matching test process, no active-job marker and no
`Runner.Worker`; the runner service remains active.  Cleanup script and log
SHA-256 values are
`a25d3bba44ccf96a56acf0b8d3ff1c61d0ac66747f87c84e0078737df72ffae4`
and
`5850b5fcadea8a8575ac4e0ba4c175599068d78d585af5e059dc7537596c95e1`.
No broad process kill, unrelated state deletion or source mutation occurred.

The current workflow cannot mechanically resume the incomplete rows while
reusing attempt-1 artifacts.  Artifact names include both `run_id` and
`run_attempt`; rerunning failed jobs would make consumers request
`livepatch-plan-45086108111-2` and
`livepatch-capture-45086108111-2`, while the successful discovery and capture
jobs would not create those attempt-2 artifacts.  Workflow dispatch always
runs discovery and capture and has no source-run, source-attempt or row-set
input.  Therefore no rerun or dispatch was started.  A separately reviewed
resume design must bind the immutable source run/attempt and capture hashes,
select only incomplete rows and reconcile results with the accepted
attempt-1 AMD receipt.  The full campaign remains incomplete and unqualified.

## Post-KVM four-member capture attempt at 72f2173d

The application remained clean at reviewed head
`72f2173dca5997bb24b9539819a7a0bfc5cb3da9`, tree
`32e60db4582315a433d2e8add1fa6ed94513311e`.  Fresh no-realization
discovery produced plan SHA-256
`98fc0931b9434f5137e5522aa1eb91161bb4a8999373eb28b8eb0535641f11a2`,
matrix SHA-256
`67533feb36b72992d1f955211b2a164d1d65a10b41a050ea1c0e409fc08a499d`
and the required producer table SHA-256
`cc4bb209a715d4e394529e69fd83c81d0db451bfd443d326388b4a35d39a232f`.
The four exact derivation, output, manifest and module identities matched the
accepted artifact authorities.  Their 119-path requisite union had SHA-256
`065f8d2873937bb6fca4d643d1114b53f86783ce41586e158dcb83c839ad8500`;
all paths were locally valid before capture.

One fresh Luna/low watcher ran the capture operation once.  The resulting
capture binds source revision `72f2173d`, flake lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`,
target `configured-6-12-113-94a59bbed3e8` and all four exact members.  The
module SHA-256 values, in release order, are
`1ed64e9a22979939ca5fbef57706ac735c20e6750564f463a274ae6cdfc9b0aa`,
`ec9fa7de58193c1f3337a840bdf39ce25abb9ee2de0bacbb8c1c49bc4f5b780e`,
`ba451fd9cbe6ce4e46fde99d77a02649f5d41ba1b23c5881c9186ef153b51a47`
and
`80fc207c73c0ee910fd9a85ceccde2568a75c124597f421f193b560fdd8c0c95`.
Capture SHA-256 is
`25f6c07ea3a95bd29af88df35d9c3459d33c80e0898d7b64bd85460087f6a8a9`;
the successful local verification receipt SHA-256 is
`fc021b0317cdf6768227c8a31d792fb4d5cb23c4069368c1b949c1a773ada806`.
Recorded and local requisite unions were byte-identical.

The package then stopped at its first external-proof failure.  The established
SSH credential was rejected by `cache.int.vpsadminos.org` while starting the
single `nix-copy-closure` operation.  No public generation was added, and no
public recursive closure, signature or top-producer NAR byte-equality claim was
made.  The inner operation status is exit 1 after 30 seconds; the enclosing
watcher pipeline reported `tee` status zero, so that pipeline status is not a
success receipt.  Watcher exec session `47469` is terminal and no process
survives.  The complete log SHA-256 is
`ad098ad7b40ab7512b6a7df17bfb634631427561b89743351e7ad328daf2290f`.
No retry, consumer, rebuild, realization repair, VM, source change, Git
operation, activation or rollout followed.  The verified local capture is
retained as evidence, but it is not an authoritative public-cache-qualified
capture until the signed closure and four top-NAR proofs complete.

## Final hybrid release-2 through release-4 artifact refresh

The final source remained clean at
`21042de879e9fb7bc7cc07c2500b2b5d5877e2db`, tree
`0d1c410879e179ac667cf1f321ebb101df328827`, with lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
Discovery plan, catalog and producer-table SHA-256 values are
`76fc7e1ae8fd9c8700a6f4daa65791fa5a3156e4bb38b96a1934b965a0fef322`,
`bdf869726526c36f61a44425cd1596b93d62de75e19e071a0aa8d02c50dd6ca1`
and
`06e0eaf6350199159b4d048bf9578b0313cfc22078535cd7811a7f77fac0b8d3`.
The plan has four members, 15 active oracles, 15 AMD targeted rows, no Intel
targeted rows, eight generic rows and 23 rows in total. Release 1 retained
producer `q8vwflswg6znhnzap5s971h07dy6k2b6` and output
`z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds` byte-exact and was not rebuilt.

Release 2 reused the single accepted realization
`1b05s498qrldlsvfwn4bm7b2cf9bfgkp` to
`vhx20y9vxh84jmncw7jnljd578pwd8lw`. The final collector started from
normalized script SHA-256
`c9dfeca7e1542d060657402cd8809970fb2b10f3bfff52fcce9598e2519a02f6`
and changed only command-trace authority; final script SHA-256 is
`c5b2dd0a472dd4424805901baaac7bddc4b3c29006c4b9429ce4f3acd5165c55`.
It bound NAR `sha256-oFfDzXUDzmMuePWCLxz4X2UaeQDLsii92NX2d7WjcAI=`,
outer-log SHA-256
`55943931e950142742665ee2ec848c3756c03e30c5632c8a30519ffb9069c0b7`
and inner-log SHA-256
`20dfb44caeb7d58a2b693f773a0d77d506b89618a7e9679ab6094aa9e3b2c73a`.
The outer log has exactly one complete `filter.o` CDO argv and one complete
GSO argv; both logs have exactly one GSO changed-function diagnostic. Filter
output is absent and GSO output is nonempty. The single final collector then
passed all retained assertions: 34 fixes, 39 payloads, 61 redirects, 359
imports, seven relocation sections, 220 ordinary CRCs, 30 diff objects and
closure `matches: true`. Module SHA-256 is
`14dee2a28d5df85b89e63384f11d6cec271f661cd11bab9a4e377d2ce3d9a170`.
Receipt `.hybrid-artifact-refresh.21042.release2-final.Ie5quz` has inspection
status SHA-256
`d19907eae607b327439039e39b34c61c16593953262ae42ae1688d1f8a56cf70`
and ledger SHA-256
`26ccd9ac56931a3a9735f7e6ff67b473eff615c51af2f4cfd5a046d4454e67d1`.

Release 3 freshly realized `gb3xc5kvdxizwkpz7i5lp3kwvwjkxbjl` to
`cmgxcx5a2s0w4zfd5s39xyilkcb53yzq`. Exact-head evaluation rematerialized the
garbage-collected but byte-identical derivation and its three generated inputs;
the dry graph scheduled no kernel, kpatch or other producer. Watcher session
`46679` exited zero after 1,767 seconds with no surviving process. Inspection
passed two payloads, five redirects, 13 imports, two relocation sections, 50
ordinary CRCs, exact payload bytes, four diff objects, bounded compiler data
and clean framework, state, callback, helper and data closure. Module SHA-256
is `3fc66e0d10926fcf7cac15151fc6bd03a265b1c27a89796e706bb26521c5177f`
and NAR is `sha256-DmlPduCWE1I6mlHx5xKj+Ue9lLiHOiHDduIQI6NQOy8=`.
Receipt `.hybrid-artifact-refresh.21042.release3.CatAD3` has build-log,
inspection-status and inspection-ledger SHA-256 values
`d939dc6bac00d46c25d0461dab863b72ef328da2ed000ce86cd548369763529e`,
`4b7bc56c9371d6de30123762ef231901ee2ae8191f0d10f446eb0bf78af4cc2b`
and
`a063c7763ab5715989f7cc2e72149a52b15a44ec507bd1231bc8b6e8a59ba32f`.

Release 4 freshly realized `y7agbwrlpxm85spj5griiw81ha7zjr8p` to
`ll7snz4q3lckv7xaf3q3078biz2m336b` under the same exact evaluation and dry
graph constraints. Watcher session `28686` exited zero after 1,754 seconds
with no surviving process. Inspection passed one payload, two global
redirects, two framework imports, one relocation section with six records, 22
ordinary CRCs, exact payload bytes, three diff objects, no release-3 function
overlap and clean framework, state, callback, helper and data closure. Module
SHA-256 is
`eea8f3746f25313a9818c5e328a8f50ca5dda18013c80997f7310280c3e9e6ea`
and NAR is `sha256-8p66BVmAtyhE2jsiWF/fimHr9Im+xIqvD67E14B/LKE=`.
Receipt `.hybrid-artifact-refresh.21042.release4.ucc6if` has build-log,
inspection-status and inspection-ledger SHA-256 values
`d7f834725926a377d86ce32f828ea147629d6cfa057312440da8308b3e8b1a42`,
`d3c8bf3e2e2e50ba00cea08275667eab07b2a969dc8e48766d5080ce07f5b45b`
and
`9fa4e506573911028f44596258b1afdaae3fdd740fab4a5fcea989e4dfab578b`.

All three final artifact closures report `matches: true`, and all producer,
watcher and inspection commands are terminal. This package changed no
application source, catalog, documentation or history and ran no capture, CI,
VM, runtime, publication, integration, deployment, activation or rollout.
Final hybrid capture and the 23-row campaign remain separate gates.
