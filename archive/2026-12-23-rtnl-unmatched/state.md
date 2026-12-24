---
lifecycle: complete
---

# RTNL unmatched releases

The queue already waiting on RTNL at probe attachment explains how a
capture can have dozens of unmatched releases. Reproduced on the retained
vpsAdminOS base kernel. Production lacks per-event records, so the exact
contribution in each report remains unknown. No node changes or policy
changes. Cleanup complete. No pending operator actions. See [plan](plan.md).
No environment binding, dev-session current unbound. Session preparation
rejected identity. Used worktree add under workspace administrative recovery,
separate branch 2026-12-23-rtnl-unmatched at staging 835d7c727 in
worktrees/2026-12-23-rtnl-unmatched/vpsadminos. No roster or valid lead
thread. First checkout requires Overcommit trust. No project edits or
commits. Linux at 1dfea5874 only used as reference.

- [x] Reconcile trigger, matched and unmatched counts with the logs.
- [x] Check acquisition and release paths in source and kernel disassembly.
- [x] Isolate the source of unmatched releases in a disposable guest.
- [x] Summarize evidence, attribution limits and cleanup.

Reports contained 55, 48, 26 unmatched releases and zero overwritten holds.
Prometheus confirms 6.12.113.7. Catalog base 6.12.113 and cached vmlinux
match the build timestamp. All compiled references to global rtnl_mutex
in the kernel text lead to the monitored mutex functions, a reference
count helper that calls mutex_lock, or lock state checks. Independent
per-net locks use other addresses.

## Evidence

node2.stg reported 6.12.113.7 at all three triggers on mon1. For the
December 22 12:49 CET trigger, node_processes_state{state="D"} rose
from 33 at -25 s to 115 at +5 s. The watchdog was still waiting at +5 s.
The other two intervals had multiple long RTNL waits too. Sampling every
30 seconds and aggregation across unrelated sleeps cannot establish
the exact population at probe attachment. Counts alone say nothing
about the duration of unobserved holds.

The x86-64 kernel calls the original function from its BPF trampoline,
then dispatches fexit in arch/x86/net/bpf_jit_comp.c. An existing waiter
already inside mutex_lock does not return through that new trampoline.
Its later unlock enters the instrumented function. See vpsadminos
rtnl-hold/src/hold.bpf.c and tests/suite/rtnl-watchdog/rtnl_fixture.c.
The same reasoning explains the earlier two misses with a pre-existing
owner and one blocked watchdog. No need for another RTNL acquisition API.
The reference count path calls mutex_lock through refcount_dec_and_mutex_lock.

Used the repo Nix shell, reviewed and signed Overcommit and reran post-checkout.
Compiled only the existing test module against matching published development
headers. A disposable networkless four-CPU KVM guest used the cached 6.12.113
base kernel without the site livepatch stack. Tested the original BPF source
and a private instrumented copy with a small libbpf driver in place of the
Rust wrapper. Waited for the owner and blocked callers in the guest, attached
and armed, then added 12 calls after attachment. Four additional successful
controls exercised plain, killable, trylock and refcount paths. Used both
fixture calls and the watchdog's RTM_GETLINK operation. Reversed the order
for the last two controls, attaching before queueing but enabling collection
at the same point. vm1.log records both runs. First initrd assembly retried
after skipping duplicate copies of identical read-only library dependencies.

| Setup | Matched | Unmatched |
| --- | ---: | ---: |
| Idle before attachment | 16 | 0 |
| Holder only | 16 | 1 |
| Holder plus one waiter | 16 | 2 |
| Holder plus 25 waiters | 16 | 26 |
| Holder plus 47 netlink waiters | 16 | 48 |
| Holder plus 54 netlink waiters | 16 | 55 |
| Early attachment, holder plus 54 netlink waiters | 70 | 1 |
| Early attachment, holder plus 54 fixture waiters | 70 | 1 |

All 16 cases passed. No overwritten holds. Every instrumented miss had
no active start. No invalid slot, task mismatch or backwards timestamp.
The production counts can be reproduced without claiming production had
these exact queue sizes. Current reports combine all failure reasons.
Future diagnostics could separate missing starts from other errors and
record first and last miss offsets. This investigation changes no interface
or operator workflow. Existing docs/os/rtnl-watchdog.md and docs/os/oomd.md
explain the existing counters. No product documentation edits in scope.

## Temporary test inputs

Local aitherdev Nix store, owned roots under work/2026-12-23-rtnl-unmatched/gcroots/
for the standalone guest build and execution. Local lab/ contains scratch
sources, fixture, guest files and a 6.7 MiB initrd. Release on verified poweroff
and comparison. No machine or production resources reserved.

- linux → /nix/store/4k5kg0x1msvl4kffpr2g7cidpnwbnkhk-linux-6.12.113
- vmlinux → /nix/store/hhb7dm3r3rppwgf5nc8b4d5mvmfqzx3b-linux-6.12.113-dev
- qemu → /nix/store/1ks8j5jwrv71fadh6avc1lcg8z7rnrpi-qemu-host-cpu-only-for-vm-tests-11.1.2
- busybox → /nix/store/ypi8alz3a26vcj34hv83pln7j54p2pjz-busybox-static-x86_64-unknown-linux-musl-1.37.0
- libbpf → /nix/store/awbapgbgcb31m6j8hl02gn18pbf1sbag-libbpf-1.7.0
- clang → /nix/store/7h22ni20xnhw2rmiwgp4z4lgmws8s6j9-clang-21.1.8
- headers → /nix/store/s52vdyj97g3adv6qb431v8m2kccs0bzz-linux-headers-6.18.7
- bpftool → /nix/store/58ckn96gd2s9x9qi44xfkqq93bywg722-bpftools-6.18.7
- gcc → /nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0

Guest poweroff and QEMU exit confirmed. Released all listed GC roots and
removed the initrd, unpacked guest, test binaries and generated local bundle.
Kept small reproduction sources and log. Registered vpsadminos worktree is
clean at 835d7c727583b0189e5706ae4dd082e1327db435, verified equal to remote
staging. No code delivery, release, merge, CI or deployment pending.
