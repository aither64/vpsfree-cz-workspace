---
lifecycle: active
---

# RTNL unmatched releases

Investigating capture pairing on node2.stg. Lead handles the investigation.
No environment binding, dev-session current unbound. Session preparation
rejected identity. Used worktree add under workspace administrative recovery,
separate branch 2026-12-23-rtnl-unmatched at staging 835d7c727 in
worktrees/2026-12-23-rtnl-unmatched/vpsadminos. No roster or valid lead
thread. First checkout requires Overcommit trust. No project edits or
commits. Linux at 1dfea5874 only used as reference.

- [x] Reconcile trigger, matched and unmatched counts with the logs.
- [x] Check acquisition and release paths in source and kernel disassembly.
- [ ] Isolate the source of unmatched releases in a disposable guest.
- [ ] Summarize evidence, attribution limits and cleanup.

Reports contained 55, 48, 26 unmatched releases and zero overwritten holds.
Prometheus confirms 6.12.113.7. Catalog base 6.12.113 and cached vmlinux
match the build timestamp. All compiled references to global rtnl_mutex
in the kernel text lead to the monitored mutex functions, a reference
count helper that calls mutex_lock, or lock state checks. Independent
per-net locks use other addresses. Next measure branches in released().
