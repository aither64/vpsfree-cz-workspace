# D14 NETWORK compiler-closure and bounded adaptation evidence

## Scope and authorities

D14 revises compiler-closure metadata for the ten already approved D4
NETWORK-BASE fixes. It does not add a CVE or corrective source. It owns the ten
fix descriptors in batch `6.12.113/2`, the two adapted payloads named below,
and this evidence. It does not own the D4 or D9 qualification files, shared
batch catalogs, target page, producer, engine, schema, native kernel pin, or
deployment state.

The packaged target is Linux
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. The retained diagnostic build is
`/nix/var/nix/builds/nix-2442574-2623988479/build`; it compiled the network
sources successfully and failed later on the unrelated pivot-root closure.
Its results are discovery input, not final emitted-module or runtime proof.

The isolated source authority is:

- worktree: `worktrees/2026-11-18-livepatch-backport-process/linux-network-closure`
- branch: `2026-11-18-livepatch-backport-process-network-closure`
- base: `1dfea587406b7dd79973831d1677fb2418e5e9aa`
- backlog adaptation: `ec9793c2279c5210a8f2d0191ef34c3891ac4e2b`, tree
  `5c9ce83f7ce74f6cbf529add7577784e8cf495bc`
- skb adaptation: `5c8e1987e80cff7ca6187c59d538a03802819334`, tree
  `dce1d4a7a505c591c0967941ab56e22b5c502441`

Linux has no active hook framework in this worktree; the commits used ordinary
`git commit -F` with their truthful downstream rationale and preserved original
authorship/date and stable/upstream provenance. No final `version-backports`
ref was created or changed.

### Source publication receipt

At `2026-11-18T22:28:14+01:00`, the clean exact tip was published over the
configured SSH remote as the new feature ref
`refs/heads/2026-11-18-livepatch-backport-process-network-closure`. Before the
push, the repository had no GitHub/GitLab/Jenkins/Cirrus/Azure automation file
and the exact remote ref was absent. The ordinary non-force push created only
that ref. A fresh `git ls-remote --heads origin` returned
`5c8e1987e80cff7ca6187c59d538a03802819334`, exactly equal to local `HEAD`.
The base remains `1dfea587406b7dd79973831d1677fb2418e5e9aa`; neither master,
a native version ref, nor a final backports ref was changed.

Publication did not alter source authority or payload bytes. The two payload
SHA-256 values remained
`ea73d05b07b042c8754b6f1cc336732534330b55c657ae96d6a067cda4bc7c44` and
`5ff5a78e2a41f160bbc27057ba1838d659de2c811af2e29f1a857e2301e7415c`.

### Application commit receipt

The lead-granted exclusive eight-path window started from vpsAdminOS parent
`67c4aa3837de6b3a3eafd741da8ab58ca9f911e8` with an empty index. Commit
`5fc9443dd552df786d2d094df2f6d818d9d41921`, tree
`7fab752a4a3f3278d8fe243c7457dcda2daad3fc`, records exactly these paths:

- `fixes/bridge-multicast-port-group-teardown.nix`;
- `fixes/ipv4-route-cwnd-zero.nix`;
- `fixes/network-backlog-unregister-serialization.nix`;
- `fixes/sctp-address-work-teardown.nix`;
- `fixes/skb-zerocopy-shared-frag.nix`;
- `fixes/tc-action-release-ordering.nix`;
- `patches/net-serialize-backlog-enqueue-on-unregister.patch`; and
- `patches/skb-propagate-shared-frag-on-zerocopy.patch`.

The clean-B4 declared toolchain ran `overcommit --run`: RuboCop and Nixfmt
passed. The same toolchain performed the commit: its Nixfmt pre-commit hook
passed; the commit-msg subject and trailing-period hooks passed; the text-width
hook passed with a non-fatal warning for two body lines over 72 characters.
Hooks changed no file. Cached and committed `diff --check` passed, the exact
path count was eight, and the index was empty after commit. The application
commit is local and unpushed pending coherent assembly/publication. Unrelated
target-page and untracked shared-catalog work remained outside the index.

## Canonical diagnostic closure and corrected descriptors

The retained canonical-payload diagnostic emitted these 23 replacement
functions. Every listed final-target symbol occurs exactly once, so every
descriptor uses `sympos = 0`. Each symbol is a `FUNC` in its retained original
translation-unit object and its text section has one linked
`__patchable_function_entries` section.

| Fix | Object | Canonical diagnostic functions | Corrected descriptor |
| --- | --- | --- | --- |
| `sctp-address-work-teardown` | `sctp` | `sctp_defaults_exit` | same one function; replaces the source-level name `sctp_free_addr_wq` |
| `network-backlog-unregister-serialization` | `vmlinux` | `enqueue_to_backlog`, `register_netdevice` | adapted candidate: `enqueue_to_backlog` only |
| `ipv6-multicast-unresolved-dst-lifetime` | `vmlinux` | `ip6mr_cache_report`, `ip6mr_cache_unresolved` | unchanged two-function closure |
| `tc-action-release-ordering` | `vmlinux` | `__tcf_action_put`, `tcf_idrinfo_destroy` | both functions; `CONFIG_NET_CLS_ACT=y`, so this is not module `act_api` |
| `ipv4-fib-rebalance-zero-weight` | `vmlinux` | `fib_rebalance` | unchanged one-function closure |
| `bridge-multicast-port-group-teardown` | `bridge` | `__br_multicast_del_pg`, `__br_multicast_disable_port_ctx`, `br_multicast_block.constprop.0`, `br_multicast_del_port`, `br_multicast_group_src_expired`, `br_multicast_port_group_expired`, `br_multicast_star_g_handle_mode`, `br_multicast_toin.constprop.0` | all eight redirects; new helper kept separate |
| `skb-zerocopy-shared-frag` | `vmlinux` | `skb_zerocopy`, `skb_try_coalesce` | adapted candidate: `skb_zerocopy` only |
| `ip-gso-recursion-depth` | `vmlinux` | `__skb_gso_segment`, `inet_gso_segment`, `ipv6_gso_segment` | unchanged three-function transition closure |
| `conntrack-nonclosing-rst-timeout` | `nf_conntrack` | `nf_conntrack_tcp_packet` | unchanged one-function closure |
| `ipv4-route-cwnd-zero` | `vmlinux` | `ip_fib_metrics_init` | parent function, not inlined source helper `ip_metrics_convert` |

The corrected adapted candidate is therefore exactly 21 redirects. It removes
only the two canonical diagnostic line/WARN-only entries
`register_netdevice` and `skb_try_coalesce`. Final producer output must still
match this set exactly.

The original-target audit also recorded binding and size:

- vmlinux: `__tcf_action_put` local/126,
  `tcf_idrinfo_destroy` global/201, `skb_zerocopy` global/1121,
  `skb_try_coalesce` global/1737, `enqueue_to_backlog` local/927,
  `register_netdevice` global/2014, `__skb_gso_segment` global/400,
  `inet_gso_segment` global/1000, `ipv6_gso_segment` local/1528,
  `ip6mr_cache_report` local/1426, `ip6mr_cache_unresolved` local/604,
  `fib_rebalance` local/446, and `ip_fib_metrics_init` global/645;
- bridge: `__br_multicast_del_pg` local/661,
  `__br_multicast_disable_port_ctx` local/354,
  `br_multicast_block.constprop.0` local/1111,
  `br_multicast_del_port` global/146,
  `br_multicast_group_src_expired` local/153,
  `br_multicast_port_group_expired` local/351,
  `br_multicast_star_g_handle_mode` global/801, and
  `br_multicast_toin.constprop.0` local/1456;
- `nf_conntrack_tcp_packet` is global/6659 in `nf_conntrack`; and
  `sctp_defaults_exit` is local/281 in `sctp`.

## New helper and data correlation

The bridge original object has local `FUNC br_multicast_find_del_pg` size 125.
The patched object has local `FUNC br_multicast_find_del_pg.part.0` size 125.
The latter is a new compiler clone/helper, not a function redirect. Patched
callers relocate to it from the bridge replacement closure. The final module
must retain the helper and resolve all of those relocations without adding it
to descriptor `functions`.

The metrics original object already contains local `OBJECT __msg.0`, size 54,
for an unrelated feature-mask warning. The patched object assigns name
`__msg.0`, size 36, to `Locked cwnd metric must be non zero` and renumbers the
pre-existing local strings. `ip_fib_metrics_init` relocates to the patched
`.rodata.__msg.0`. Thus the producer warning that it cannot correlate static
`__msg.0` and assumes it is new is a local-name collision/renumbering, not
proof that the original object lacked `__msg.0`. Exact final data and relocation
correlation is a hard module gate; `__msg.0` is not a function redirect.

## Bounded source adaptations

Only whitespace inside the already changed target functions differs from the
approved stable commits:

1. `ec9793c2279c5210a8f2d0191ef34c3891ac4e2b` carries every C token from
   stable `cbe10ea090ea9d6fa5ff50c9b44f2a86fe56f0b7` (upstream
   `46762cefe7f4e5bffc1eb467810a7bbb02e461d7`) and removes one existing blank
   line inside `enqueue_to_backlog`. The following `netif_get_rxqueue` begins at
   target/adapted line 5066 rather than canonical line 5067.
2. `5c8e1987e80cff7ca6187c59d538a03802819334` carries every C token from
   stable `fe8477e23dd2ee6bce231d65f2586a333b211dc0` (upstream
   `79dc34beb1fdb3da79753e51e15c68591a2561fe`) and removes two existing blank
   lines inside `skb_zerocopy`. The following `skb_copy_and_csum_dev` begins at
   target/adapted line 3878 rather than canonical line 3880.

Whitespace-stripped whole-file equality against the canonical final files was
exact. The shared token digests are:

- `net/core/dev.c`:
  `3bee2ef878510feea002addf4aa56e99ec19c2fb329be24a46ea30a7ebcdd5b4`;
- `net/core/skbuff.c`:
  `5930a478916d876d5dc9c91a9d36d202c8a8f41064642c5f61c0ee83c7737504`.

An affected-object-only check reused the retained exact compiler command,
configuration, generated headers, GCC wrapper, binutils, stackleak plugin,
objtool, Nix hardening flags/random seed, parent symtab, and `Module.symvers`.
It used the isolated source's ordinary headers and relative input/include paths
so `__FILE__` and local symbol identities matched the target build. The
retained build tree was not modified. `create-diff-object` reported:

```text
original dev.o -> adapted dev.o:       enqueue_to_backlog
canonical dev.o -> adapted dev.o:      register_netdevice
original skbuff.o -> adapted skbuff.o: skb_zerocopy
canonical skbuff.o -> adapted skbuff.o: skb_try_coalesce
```

All four comparisons exited zero. This proves, for the retained configured
translation-unit inputs, that the adaptations retain the semantic replacements
and remove the two line-only replacements. It is not a substitute for the next
central whole producer, final emitted-module closure, or runtime proof.

## Payload identities and application

The payloads are fresh, byte-equal `git format-patch -1 --stdout` output from
the two downstream commits:

| Payload | SHA-256 | Git blob | stable patch-id |
| --- | --- | --- | --- |
| `net-serialize-backlog-enqueue-on-unregister.patch` | `ea73d05b07b042c8754b6f1cc336732534330b55c657ae96d6a067cda4bc7c44` | `504e7d87fb7bd742e5d4526a375279321d7b58fc` | `1d279d1901d49ddfcec6064987e679e1b1b9d25e` |
| `skb-propagate-shared-frag-on-zerocopy.patch` | `5ff5a78e2a41f160bbc27057ba1838d659de2c811af2e29f1a857e2301e7415c` | `7ac2ca53c8e17792458bbf5c109883fb9e6cbef9` | `f89c2ac27dec3118d76bd2d93b88ba92f4711357` |

Both apply in order to an alternate index at exact target with
`--whitespace=error-all`, no fuzz or offset, and pass `diff --check`. The
resulting source tree is exactly
`dce1d4a7a505c591c0967941ab56e22b5c502441`, the isolated source tip tree.

## Source compatibility and transition assessment

`tcf_idrinfo_destroy` is a real compiled semantic closure of the updated
`__tcf_action_put` counter/release ordering. Both are in target `vmlinux`; no
data layout changes. They must be emitted in one fix member so per-task
livepatch consistency never mixes the old and new call universe during action
teardown.

The bridge source changes only `__br_multicast_del_pg` and static
`br_multicast_find_del_pg`. The eight redirects plus the new module-local clone
are compiler inline/clone closure. There is no object-layout change. The
lock-protected traversal state remains within the bridge module, but final
module load/unload, exact clone/constprop names, relocation resolution, and
convergence remain required gates.

The three GSO redirects remain one transition member. They share the skb GSO
control-buffer old/new invariant described in the accepted D4 evidence; no
source-level order prerequisite was found within D14. The other corrected
tuples are source-parent or compiler-closure name corrections, not a new
transition contract.

CVE-2026-99298 remains preventive for activation state: the livepatch rejects
new locked-zero cwnd route metrics entering through the patched conversion
path. It neither migrates pre-existing locked-zero route metrics nor
reinitializes already created sockets. Activation therefore requires the
accepted operational precondition/response for pre-existing route and socket
state; D14 did not reproduce malformed routes, read fleet state, or add
automatic mutation.

## Checks and remaining gates

Completed bounded checks:

- exact target ancestry, clean isolated Linux tip, source commit/tree and
  provenance inspection;
- canonical-versus-adapted whitespace/token and following-line proof;
- fresh format-patch byte equality, SHA-256, Git blob and patch-id records;
- ordered zero-fuzz/zero-offset alternate-index application and final tree
  equality;
- all 23 canonical diagnostic symbol, uniqueness/sympos, binding/size and
  original patchable-entry audits;
- affected-object-only exact-input compilation and four-way closure comparison;
- bridge helper/caller-relocation and metrics local-data correlation inspection;
- corrected descriptor formatting/parsing/evaluation for all ten files; their
  union has 21 unique tuples, ten unique fix IDs, and ten unique payload IDs;
  owned-path whitespace checks pass; and
- clean-B4 Overcommit/pre-commit/commit-msg hooks and the exact eight-path
  application commit receipt above.

Remaining central gates are the complete producer run over the assembled batch,
exact 21-function descriptor/emitted-module equality, bridge helper and metrics
data relocation proof, imports/symbol positions/patchable entries against the
final target, load/convergence/unload, and the existing ordinary-operation and
reverse-order VM qualification. No aggregate producer or VM campaign was run
by D14.
