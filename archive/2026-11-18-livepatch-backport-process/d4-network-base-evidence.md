# D4 NETWORK-BASE implementation evidence

## Scope and authorities

This package owns exactly CVE-2026-72383, CVE-2026-72493,
CVE-2026-90111, CVE-2026-98853, CVE-2026-99117, CVE-2026-99121,
CVE-2026-99167, CVE-2026-99283, CVE-2026-99284 and CVE-2026-99298.
The SCTP-cookie group, CVE-2026-99270 and CVE-2026-99288 are not part of
D4. No payload or descriptor for an excluded CVE is present.

The source target is Linux
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. Source inspection and patch
generation use the isolated worktree
`2026-11-18-livepatch-backport-process-network-base`, never a moving ref.
The initial application base was vpsAdminOS
`805b72da52ddd8e01e4ef38af449c472d72deccf`; the released, clean B4
documentation ancestor for D4 is
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. Remote equality was proven by
the B4 owner, and the shared worktree moved to that head without resetting or
rebasing the preserved disjoint domain files.
The accepted D0 design has SHA-256
`c7d656798115d34fc385d90b7634b48b800c3526e420030db94c735958f78db3`.
The final local, unpushed D4 application commit is
`8373ad23abe7721f8a20bf958136c352625d87e7`, with exact parent
`a172016a56c33c90fa010b89369006a1e991be48`.

## Exact source and payload inventory

The payload byte stream for every row is exactly
`git format-patch --stdout -1 <stable-sha>`. A second fresh invocation compared
byte-for-byte equal to each stored file. `patch-id` below is the first field
from `git patch-id --stable`; the commit-like second field is deliberately not
used as provenance because stable commit messages can contain an upstream
`commit <sha> upstream` line that the parser reports instead.

| Order | CVE / fix ID | Stable source / first stable | Upstream | Corrected source paths and functions | Payload ID / SHA-256 / Git blob / patch-id |
| ---: | --- | --- | --- | --- | --- |
| 1 | CVE-2026-72383 / `sctp-address-work-teardown` | [`d49eff15261dd62e4fa3a316c26cb1f537a60464`](https://git.kernel.org/stable/c/d49eff15261dd62e4fa3a316c26cb1f537a60464), 6.12.114 | `976c19de0f22a857ba0112f39635f8fd7a257568` | `net/sctp/protocol.c`: `sctp_free_addr_wq` | `sctp-shutdown-address-work-timer`; `d5b592abaa5d280609146497f0072b876cbf579b31b1e8240345d71f410071bb`; `9ba92e3ac254c7df0726eb9e854783528b534444`; `65decf0f110fa87ddc2f6626c8f41134b6e8398a` |
| 2 | CVE-2026-72493 / `network-backlog-unregister-serialization` | [`cbe10ea090ea9d6fa5ff50c9b44f2a86fe56f0b7`](https://git.kernel.org/stable/c/cbe10ea090ea9d6fa5ff50c9b44f2a86fe56f0b7), 6.12.114 | `46762cefe7f4e5bffc1eb467810a7bbb02e461d7` | `net/core/dev.c`: `enqueue_to_backlog` | `net-serialize-backlog-enqueue-on-unregister`; `a564aea63ece88e8122770bc5e66cc5c1ed160b7a6400b8815165024bd25f0ce`; `cdd41f10be7fc8aa89157ad409f24cb2dd7706b9`; `1c2f6633c5701229c7ef6348f5ac915a4e77e753` |
| 3 | CVE-2026-90111 / `ipv6-multicast-unresolved-dst-lifetime` | [`42ef371466d5648f5c9e8bc219f0af0a2c2bbf8c`](https://git.kernel.org/stable/c/42ef371466d5648f5c9e8bc219f0af0a2c2bbf8c), 6.12.114 | `235b42b5860189eb8c27c36435ad932cae65a734` | `net/ipv6/ip6mr.c`: `ip6mr_cache_report`, `ip6mr_cache_unresolved` | `ipv6-drop-dst-before-multicast-resolution`; `9ea6227d732a97ffca4ad05671c9772960249b9b92f0fa10cda2ef94856b5a5a`; `90e533b6827beda40ef927d7fb618c84c70fdab8`; `a6685771889f99e7394c812597f95785319c6457` |
| 4 | CVE-2026-99167 / `tc-action-release-ordering` | [`969ad6f2b266f383b44194d50d15631969b26222`](https://git.kernel.org/stable/c/969ad6f2b266f383b44194d50d15631969b26222), 6.12.115 | `7b16eb911091aae237a8673da94e4dfb9cd21d54` | `net/sched/act_api.c`: `__tcf_action_put` | `tc-serialize-action-release-counters`; `2f697be61546e47d0a0dede04d1bbbb0cdb26f98e009b2c44b9629c3fdc983d7`; `ed81779edd54c48f1cdeaecf8325115d7383c61b`; `6c4acaaa07da06f7f8829d81e39fc1e997b7ba12` |
| 5 | CVE-2026-99121 / `ipv4-fib-rebalance-zero-weight` | [`0800c92ca5d1983df6843a5435299978901d1d02`](https://git.kernel.org/stable/c/0800c92ca5d1983df6843a5435299978901d1d02), 6.12.115 | `5046d2880fec7d49ebed2fd2866747ee1d06ad71` | `net/ipv4/fib_semantics.c`: `fib_rebalance` | `ipv4-guard-zero-weight-fib-rebalance`; `b37a8cc8bcf054f53b6d2100b94c4365312cefe5a7ddac98f089fd22403e958e`; `8fdedaf0936f30befabd6c1ff22c670307fce4f2`; `ec8b17d35e30fb59307ac424fc78436668301833` |
| 6 | CVE-2026-99117 / `bridge-multicast-port-group-teardown` | [`e69d4927dacd6ddaff09777a89efc0d3143d3b0d`](https://git.kernel.org/stable/c/e69d4927dacd6ddaff09777a89efc0d3143d3b0d), 6.12.115 | `5a3f7a683aee56e1f15c9d53041f3236767eaae7` | `net/bridge/br_multicast.c`: `__br_multicast_del_pg`, `br_multicast_find_del_pg` | `bridge-preserve-multicast-port-teardown-walk`; `36ace06715be9ddcb168a7a5e1e816d7e09e9ed96dd83d81104151a0d1d2632a`; `efac09a9fb3715f6f1d27b9d5a7f29cdaa79ae26`; `4dbd19718f12b9fdf9b3c08ea16b222b4ab0bdd1` |
| 7 | CVE-2026-99284 / `skb-zerocopy-shared-frag` | [`fe8477e23dd2ee6bce231d65f2586a333b211dc0`](https://git.kernel.org/stable/c/fe8477e23dd2ee6bce231d65f2586a333b211dc0), 6.12.117 | `79dc34beb1fdb3da79753e51e15c68591a2561fe` | `net/core/skbuff.c`: `skb_zerocopy` | `skb-propagate-shared-frag-on-zerocopy`; `0c2b6e8f276816624cf3cbaa77f4e6945c8a6d5dec83c81458ff0dae47f03310`; `4e8e363eacb84006287aa55c420ecc4ffaddd84a`; `0d657b8ed182f456885435400513e54f51da2da4` |
| 8 | CVE-2026-98853 / `ip-gso-recursion-depth` | [`cadffc83ee1a560d5cd18e6d607c1d76f6fd4bd4`](https://git.kernel.org/stable/c/cadffc83ee1a560d5cd18e6d607c1d76f6fd4bd4), 6.12.117 | `006c8b834aed8b02bd8fb9fb05e9e7ead37d1763` | `include/net/gso.h`, `net/core/gso.c`, `net/ipv4/af_inet.c`, `net/ipv6/ip6_offload.c`: `__skb_gso_segment`, `inet_gso_segment`, `ipv6_gso_segment` | `net-limit-ip-gso-recursion`; `40571fd4a23caac984ba948f79a1d4fe4ce06cb1e9cbb3a3fb2c0a9814f32e77`; `6b3d073bb7e6990ad336f84d91c2763d08ef9385`; `17e72818191ce9c8607a5e8cdee1755e2a36f2d9` |
| 9 | CVE-2026-99283 / `conntrack-nonclosing-rst-timeout` | [`4d39a039d0b7737f8475c2431f18572b3b186a3b`](https://git.kernel.org/stable/c/4d39a039d0b7737f8475c2431f18572b3b186a3b), 6.12.117 | `bf80e6802273a900311b44e47c9b1a59c6d2473c` | `net/netfilter/nf_conntrack_proto_tcp.c`: `nf_conntrack_tcp_packet` | `conntrack-use-unack-timeout-for-nonclosing-rst`; `83d0cb6a4d87582ed6e2fc835927eed4c0776572aa5c8204640712a5df1cc918`; `a9cde45c9268d256da2bbdceb9ec5457e067c7ad`; `35e074f702c7fdc1986f9a16955de9c5eab4dfad` |
| 10 | CVE-2026-99298 / `ipv4-route-cwnd-zero` | [`0a978359afe76aadfbc57acee88c08999543a7ae`](https://git.kernel.org/stable/c/0a978359afe76aadfbc57acee88c08999543a7ae), 6.12.117 | `363c8c79220d0db4d65dcd570529ddda15067cb5` | `net/ipv4/metrics.c`: `ip_metrics_convert` | `ipv4-reject-locked-zero-route-cwnd`; `d2cba8a0e4fc04b149005c14b5e4ea805313118d080da122f7ed8e0004637dfc`; `207a110c03c368150cc888aeeae616c29c018e9e`; `4c35bf62d6e4e87d5f86ac7f4913c2b7575e0d41` |

## Application and prerequisite result

The ten stored streams were applied in the table order to an alternate Git
index initialized from the exact Linux target. Every `git apply --cached
--whitespace=error-all --verbose` succeeded without fuzz; the backlog patch
had a harmless context line offset of -19. `git diff --cached --check` passed.
The resulting source delta is 13 files, 53 insertions and 16 deletions. This
does not claim emitted-object closure or a successful module build; those are
central producer gates.

Every named `Fixes:`/functional introducer is represented in the target
history. CVE-2026-99284 names upstream `f4c50a4034e62ab75f1d5cdd191dd5f9c77fdff4`,
which is not itself a target ancestor; target ancestor
`b54edf1e9a3fd3491bdcb82a21f8d21315271e0d` is the stable-equivalent change
and contains the required ESP shared-fragment checks. CVE-2026-99283's
functional predecessor `be0502a3f2e9...` is also present. Bounded source
inspection established no extra corrective source commit or payload ordering
prerequisite, so every descriptor has an empty `prerequisites` list. Producer
closure remains mandatory and can invalidate that result if it exposes an
unreviewed changed callee or generated-code dependency.

## Transition and object analysis

The descriptor object and symbol lists are the source-derived expected closure,
not final emitted-object evidence. In the target configuration IPv6, IPv6
multicast routing, INET, core networking, FIB code and traffic-control action
API code are built in; SCTP, bridge and conntrack are expected module objects
under the target's module policy. Specifically, the exact target config
`/nix/store/yw7by14bl6b89wwnh1f42107czykd20g-linux-config-6.12.113` sets
`CONFIG_NET_CLS_ACT=y`, and `net/sched/Makefile` maps that setting to
`act_api.o`, so `tc-action-release-ordering` correctly names `vmlinux` for
`__tcf_action_put`. The central target-bound producer must reconcile every
object name, compiler clone and `sympos` before assembly. A missing, extra or
ambiguous changed function blocks D4 rather than being silently dropped.

CVE-2026-98853 is a single semantic transition closure. On x86_64 the old and
new `struct skb_gso_cb` are both 16 bytes: the new `u8 recursion_level` consumes
existing tail padding and does not move an old field. `__skb_gso_segment`
initializes the counter once; the inline `gso_recursion_inc_test` is consumed
only by `inet_gso_segment` and `ipv6_gso_segment`. GRE and UDP tunnel handlers
reset `encap_level` but preserve the new counter, and nested segmentation is
synchronous. No patched-only state persists in an skb after the segmentation
call. Therefore per-task consistency is safe only as old-all or new-all when
the producer emits all three functions in the same livepatch member. There is
no source-level prerequisite ordering problem with another D4 fix.

CVE-2026-90111 likewise requires both `ip6mr_cache_report` and
`ip6mr_cache_unresolved`. Queue entries can survive across calls, but mixed
old/new execution is representation-compatible: the new producer queues a
NULL dst, and target `dst_clone(NULL)` explicitly returns NULL for an old
consumer; the new consumer never dereferences an old queued dst. Both functions
still belong to one semantic fix so the producer must not emit only one.

CVE-2026-99117 requires both bridge functions. The preserved `mglist->next`
value is used only during the lock-protected teardown walk and introduces no
persistent object layout. The remaining seven fixes change one source function
each and introduce no persistent layout or cross-call representation. No
function/object overlap was found with the existing 6.12.113.1 NFS member or
the currently assigned disjoint D4 domain sources.

Consecutive activation order remains a release invariant: ordinary-operation
qualification must activate 6.12.113.1 before 6.12.113.2, and reverse only by
disabling/removing 6.12.113.2 before 6.12.113.1. The published B4 process
wording and central plan/capture contract are the authority for this behavior.

### CVE-2026-99298 activation-state limit

The canonical change is preventive validation, not state repair.
`ip_metrics_convert` is reached from `fib_create_info` through
`ip_fib_metrics_init` while a new or replacement IPv4 FIB entry is built. The
new check rejects a locked zero `RTAX_CWND` at that boundary, but it does not
walk or normalize existing `fib_info`, destination, TCP-metrics-cache or socket
objects.

An IPv4 route accepted before activation can therefore remain relevant after
activation. Its `fib_info->fib_metrics` retains the locked zero value;
`rt_set_nexthop` calls `ip_dst_init_metrics`, which binds that refcounted metric
array into newly created `rtable` destinations. Invalidating the route cache
alone does not change the FIB metric source. The route must instead be replaced
or recreated without a locked zero cwnd (a nonzero locked value is valid), with
the normal route-cache invalidation completing that change.

Socket state has a second lifetime. `tcpm_suck_dst` copies both the cwnd lock
and value into a `tcp_metrics_block`; such a block can survive route correction
and is refreshed from a destination only after its timeout. `tcp_init_metrics`
copies a locked cached value into `tcp_sock.snd_cwnd_clamp`, and
`tcp_init_transfer` then derives the initial `snd_cwnd` using that clamp. The
patch changes none of those paths, so it neither clears a pre-existing locked
zero TCP metrics block nor repairs an already initialized socket.

Target-page eligibility must consequently describe this member as preventive
only: before activation, every relevant network namespace must be established
to have no pre-existing IPv4 route with locked `cwnd 0`, no TCP metrics-cache
entry derived from it and no socket already initialized from that state. If
such a route may have existed, the coordinated response is to replace/recreate
it with a valid metric, flush the namespace's TCP metrics cache, and
drain/recreate sockets initialized while the invalid state was present. If
that precondition and cleanup cannot be established, livepatch activation
alone is incomplete mitigation; the response must use a fixed native boot or
other coordinated state-clearing maintenance. This is a source-derived
activation condition, not a claim about current fleet state.

Required D5 target-page content, which the assembler may edit but must not
weaken, is: “CVE-2026-99298 coverage is preventive. The livepatch rejects only
new locked-zero IPv4 route cwnd metrics; it does not repair pre-existing FIB or
destination metrics, TCP metrics-cache entries, or initialized sockets. Before
activation, establish that no relevant network namespace retains this state in
any of those objects. If it may have existed, replace/recreate the route with a
valid metric, flush that namespace's TCP metrics cache, and drain/recreate
affected sockets. Until that is complete, livepatch activation alone is not
complete mitigation; use a fixed native boot or coordinated state-clearing
maintenance.”

## Ordinary-operation qualification intent

Each fix owns one AMD/Intel operation-safety oracle. Adapters exercise ordinary
supported administration, not a vulnerable reproducer: SCTP namespace/socket
lifecycle; backlog traffic with interface teardown; IPv6 multicast-router
control and multicast traffic; traffic-control action create/use/delete; ECMP
route rebalance; multicast bridge port join/leave/teardown; NFQUEUE with
ordinary XFRM traffic; bounded shallow IP tunnel traffic with GSO; normal TCP
conntrack lifecycle; and a valid nonzero locked TCP route cwnd. Each adapter
must prove operation before/after forward transition, after the 6.12.113.2 to
6.12.113.1 reverse boundary, and after return to native, while rejecting fatal
kernel/livepatch noise. It does not claim fleet exposure or reproduce a crash.

## Remaining gates

- Reconcile descriptors against target-bound producer manifest/inspection and
  closure evidence, including exact objects, compiler clones and `sympos`.
- Assemble shared series/catalog/qualification files centrally and validate
  exact ownership and consecutive-member ordering.
- Central assembly owns capture, the target-bound producer and full artifact
  closure, and the AMD/Intel VM campaign.

## Bounded D4 checks

- Fresh canonical generation compared byte-for-byte equal for all ten payloads;
  their final SHA-256 values match the inventory above.
- A fresh alternate index at Linux
  `1dfea587406b7dd79973831d1677fb2418e5e9aa` accepted the stored payloads in
  the documented order with `--whitespace=error-all`, zero fuzz and the one
  documented backlog line offset. `git diff --cached --check` passed and the
  final stat remained 13 files, 53 insertions and 16 deletions.
- Ten descriptor/oracle ownership tuples evaluated strictly and matched their
  exact CVE, payload, oracle, fix-named helper and executable validator.
- All 30 owned Nix descriptors/manifests/helpers parse and evaluate; `nixfmt
  --check` passes. All ten validators pass `bash -n` and ShellCheck 0.11.0.
- All ten rendered operation-tool derivations build and their emitted scripts
  pass `bash -n` and ShellCheck. The bounded NFQUEUE C acceptor builds with
  `-Wall -Wextra -Werror` against `libnetfilter_queue`.
- A synthetic two-member plan/capture/semantic-result fixture was accepted by
  each of the ten validators, including strictly increasing workload progress
  at native, `.1`, `.2`, reverse-to-`.1` and reverse-to-native boundaries.
- The shared-validator fixture also refused a cross-profile SCTP/backlog row
  substitution and a capture whose second member identity no longer matched
  the capture-level source revision. Neither refusal emitted a result receipt.
- A bounded source-only CVE-2026-99298 trace followed
  `ip_metrics_convert`/`ip_fib_metrics_init`/`fib_create_info`,
  `rt_set_nexthop`/`ip_dst_init_metrics`, and
  `tcpm_suck_dst`/`tcp_init_metrics`/`tcp_init_transfer`. It established the
  preventive-only activation limit above without malformed-route or crash
  reproduction.

These are source, adapter and contract checks only. No target producer, kernel,
livepatch module or VM campaign was built or run by D4, and no runtime safety or
artifact-closure claim is made.

## Network-family helper ownership

The first implementation had ten standalone helpers containing the same
capture/platform/artifact validation, two-member load/reverse lifecycle and
marker policy, and ten 264-line validator bodies (2,640 validator lines). That
made later receipt or transition fixes vulnerable to per-fix drift.

The fix-named entry points and the 50-file domain inventory are unchanged.
`network-backlog-unregister-serialization.nix` is now the private owner of the
shared operation state machine and oracle lifecycle. Its private `profile`
argument supplies a fix/oracle/tool identity, label, module/package inputs and
three shell fragments. The other nine fix-named helpers contain only their
subsystem-specific fixture cleanup/setup and ordinary operation. No SCTP,
multicast-routing, traffic-control, FIB, bridge, NFQUEUE/XFRM, GSO, conntrack
or route-metric operation body was merged with another subsystem. The ten
helpers now comprise one 365-line owner and nine 36-170-line wrappers, 1,023
lines total.

`network-backlog-unregister-serialization.sh` similarly owns the shared
validator body. Nine ten-line fix-named wrappers bind its private expected
identity arguments; the runner-facing validator paths and CLI are unchanged.
The validator source is now 304 + 90 = 394 lines. The shared body retains exact
row/profile/path binding, capture-level and member artifact identities, five
strictly increasing progress checkpoints, forward/reverse release order,
ordinary-operation label, fatal-noise checks and receipt construction.

After factoring, all ten helpers parse and evaluate, their rendered operation
tools build and pass `bash -n` and ShellCheck, and all ten rendered Ruby oracle
scripts pass `ruby -c` with their exact tool/oracle/label bindings. The NFQUEUE
acceptor derivation and all canonical payload inputs are unchanged. `nixfmt
--check`, validator `bash -n`/ShellCheck, ten valid profile fixtures and the two
negative identity fixtures pass. This is private source sharing only: no
qualification schema, registry, engine or public contract changed.

The final support correction retained that 50-file fix-domain inventory and
added the existing shared `.gitattributes` as the 51st D4 commit path. Its
numbered-batch patch-only whitespace rule now additionally disables only
`blank-at-eof`, accommodating canonical `git format-patch` trailers without
relaxing validator or ordinary-source checks. The ten validators' extra blank
EOF lines were removed without changing code or modes. Fresh generation proved
all ten payloads byte-identical with their recorded SHA-256 values;
`git check-attr` reports the narrowed exception for batch patch files and an
unspecified whitespace attribute for validators. `git diff --check` passes for
the complete parent-to-D4 range.

