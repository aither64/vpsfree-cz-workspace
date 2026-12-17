---
lifecycle: active
---

# PXE evaluation investigation

Lead owns diagnosis and corrective changes. Compare the production and
staging inputs and find the exact warning source next. No deployment.

- [x] Isolate workspace and fetch configuration and OS defaults.
- [ ] Reproduce failures and compare selector inputs.
- [ ] Implement and run quick checks.
- [ ] Independent review, build checks and handoff.

Configuration branch 2026-12-17-pxe-package-evaluation under
worktrees/2026-12-17-pxe-package-evaluation/vpsfree-cz-configuration,
origin/master 8a9f7ec42ebc8d3269dd592d99a7315bc5333dd5.
vpsadminos upstream staging is 1557dc6f02113031a7e7605bba91b6683a92a78a.

Started an isolated no-Codex session for this external conversation. No
retained team thread. The configuration worktree exists at the intended
commit and is registered despite its ambient Overcommit checkout hook
lacking bundled gems. Use the repo shell for hooks.

Nix flake metadata --no-write-lock-file resolves production to c11a2397
despite 66c57d83 in the lock, because the lock's original ref is stale.
The two inputs expose perf 7.3.9 and 7.3.8 respectively. See the project
porting guides for lock maintenance and evaluation. Raw logs are disposable.
