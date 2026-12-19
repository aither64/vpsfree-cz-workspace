---
lifecycle: active
---

# Alertmanager shutdown silences

**Patch ready, awaiting merge approval.** The node1-only local build preflight is blocked on a provisioned build-host input. Next: verify on an authorized build host, then stage node1 and observe an already scheduled reboot after integration and rollout approval.

## Current status

- [x] Scope: the reported HTTP 401 on both Alertmanager peers during the node1.stg shutdown hook.
- [x] Investigation and design: accepted [the one-file design](design.md) from architect0. The architect reproduced the failure with the exact staging Nix package in a loopback-only fixture: implicit config got 401 under the normal XDG layout; explicit HTTP config authenticated and got 200. Missing password file failed before sending a request. See [design and evidence](design.md).
- [x] Implementation and quick checks: implementer0 committed `70abe6839ea50dd1af1398f9e9d3193bfb06b86f` (`configs/node/halt-silence.nix`, two added lines). Pinned Nix format/parse and Overcommit passed. Rendered hook and stub verified exact argv, skip, first success, failover, and double-failure status. No input changes or migrations.
- [x] Independent final review: reviewer0 (retained `gpt-6.2-sol`, xhigh) completed all four lanes on `24d5ab39..70abe683`; no Blocking or Important findings, obsolete history, migrations or repeated update streams. High risk because this changes auth in a host shutdown hook.
- [x] Published the feature ref via SSH; `ls-remote` verified `70abe6839ea50dd1af1398f9e9d3193bfb06b86f` and unchanged `master` (`24d5ab39…`). No push-triggered workflow is defined.
- [ ] Representative configuration build (blocked locally): implementer0's cache-only evaluation resolved `m_cz_vpsfree_nodes_stg_node1_cd7ccd6a`, then the toplevel derivation evaluation exited 1 because `/secrets/nodes/initrd/ssh_host_ed25519_key` is absent. This is an initrd build-host input, not the Alertmanager password file. No key material read or copied, no substitution or retry, no closure dry run or cache/kernel verdict, no build started. The evaluator exited and created no roots or generations; the reviewed head is unchanged and clean. Watcher registration unavailable in this runtime; used bounded owner-side monitoring.
- [ ] Integration and staging rollout are not part of local verification; none performed.

## Diagnosis

The staging pin changed `amtool` from 0.31.1 to 0.35.1. The newer client uses the first nonempty `XDG_CONFIG_DIRS` entry in place of `/etc`; the pinned OS profile puts `/etc/xdg` first and the halt runner preserves the caller environment. The hook passes a URL but relies on discovery for its HTTP credentials. This explains the two 401s from the normal shell environment; the exact incident process environment and deployed secret contents were not inspected.

Repository: `vpsfree-cz-configuration`, worktree `../../worktrees/2026-12-19-alertmanager-silence-fix/vpsfree-cz-configuration`, branch `2026-12-19-alertmanager-silence-fix`. Base `24d5ab39dad1cfc6e078285010e3bc639f3e7d93`. The installed legacy team-list endpoint returns HTTP 409 for this native session; team routing uses the live session-owned IRC room and preserved roles. Local Git worktree creation recovered from unavailable managed admission; ordinary Overcommit hooks passed in the pinned shell. The exact substituted staging binary was temporarily GC-rooted for the fixture; that link was removed after the fixture finished.
