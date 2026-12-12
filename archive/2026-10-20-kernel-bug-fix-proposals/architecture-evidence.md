# Architecture evidence and source applicability

Read-only source investigation on 2026-10-20, with package synthesis after
the approximately 20:08–20:19 UTC source and upstream checks.
No kernel build, source edit, worktree creation, ref change, implicit Git fetch,
runtime fault injection, production access or original-session access occurred.
These are investigation records, not accepted operational documentation.

## Identity, guidance and local reads

`dev-session current` returned `2026-10-20-kernel-bug-fix-proposals`.
Both environment values matched that slug and
`/home/aither/workspace/ai/vpsfree.cz`, as did the thread binding.
The live same-session roster confirmed architect0 Astra/xhigh and both retained
Sol/xhigh implementers with workspace-write access. Peer guidance and reports
used those addresses. Failed peer sends due to session command contention were
retried; one malformed message ID was rejected before delivery and corrected.

Read workspace AGENTS and the sessions, projects, documentation, git,
verification, lifecycle procedures; site team roles; and
`~/.codex/skills/dev-session-documentation/SKILL.md`. Read vpsAdminOS AGENTS at
both OS refs below, README, patch-series policy and kernel-development guidance.
Linux incident root has no AGENTS.md entry; read its README, admin-guide README
and livepatch guidance. Package source inspection used `git show`/`ls-tree`
against canonical bare repositories with `GIT_NO_LAZY_FETCH=1`.

The syslog and swap proposals are downstream behavior. Future changes follow
the downstream logical-owner/version policy while preserving published history.
The generic NFS fix retains upstream ownership/provenance rather than acquiring
the `[vpsAdminOS]` marker solely because it is shipped downstream. No history
rewrite, ref operation or commit is part of this work.

## What vpsAdminOS actually selects

Both incident OS `2abbe3cc1c102a4b39022d3f73ef4a432ad4d616` and local canonical
HEAD `49636f902704ce6019a7a8ae47ec0b3ca6902f68` have the following
`os/packages/linux/available-kernels.nix` entries:

| Catalog role | Version | Exact Linux revision |
| --- | --- | --- |
| Stable default | 6.12.113 | `1dfea587406b7dd79973831d1677fb2418e5e9aa` |
| Unstable default | 6.18.49 | `a770f5086fc500ca258852aea1cb3e209a342d2b` |
| Additional available package | 6.18.44 | `15f0cb69214054627f1d2b1c0d14556c15a1ace3` |
| Additional available package | 6.12.110 | `1e8231622eee447c960f75840340702a12675322` |
| Additional available package | 6.12.109 | `9ccd5d6597a6ddbe5b44fb885ddf96e4dbc332dd` |
| Historical available boot package | 6.12.95 | `a2384967b90f24d2470c9eb15f0e66d938df7e08` |
| Additional available package | 6.12.48 | `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44` |

`packages.nix` chooses unstable only when
`config.system.vpsadminos.enableUnstable` is true; otherwise stable.
`os/modules/config/kernel.nix` defaults `boot.kernelVersion` to that choice and
permits an explicit override. Linux source comes from the vpsfreecz GitHub
archive at the exact revision, hashed as archive bytes, through `fetchurl`.
`default.nix` adds bridge-STP support and a separate NFS sysfs patch only for
6.12.109; that patch is not a FREE_STATEID fix and is not applied to .113.

These are catalog and default-selection facts, not a production configuration
audit or proof of current remote HEAD. No additional maintained-line commitment
is inferred from the old catalog entries.

The common config requests `SYSLOG_NS=y`, `MEMCG=y`, `MEMCG_V1=y` on these
versions, `NFS_FS=y`, `NFS_V4_1=y`, `LIVEPATCH=y` and function tracing.
The host module list also includes NFS components. Those expressions do not
replace inspecting a future exact evaluated `.config`/binary for built-in versus
module placement. The catalog marks `.95` and `.110` with the special
`features.livepatch` build-identity contract; `.113` and `.18.49` do not carry
that entry. `default.nix` enables the explicit build-ID feature from that entry.
Generic LIVEPATCH support therefore does not make existing `.95` artifacts
valid for `.113`, or establish a supported patch pipeline for it.

## Missing local object and bounded HTTP fallback

The following read failed with exit 128, `fatal: not a tree object`:

```text
GIT_NO_LAZY_FETCH=1 git --git-dir=repos/linux.git ls-tree a770f5086fc500ca258852aea1cb3e209a342d2b kernel/syslog_namespace.c kernel/sys.c fs/proc/meminfo.c mm/swapfile.c fs/nfs/nfs4proc.c Documentation/admin-guide/README.rst
```

The unavailable exact object is
`a770f5086fc500ca258852aea1cb3e209a342d2b`. It was reported to the lead and was
not materialized. The browser tool could not access the GitHub commit API URL.
Bounded `urllib.request` reads of exact-hash raw files succeeded with HTTP 200
at approximately 20:14–20:16 UTC. No downloaded bytes were inserted into Git.

All following links are to that exact downstream revision:

| Path | Bytes | SHA-256 of HTTP response body |
| --- | ---: | --- |
| [kernel/syslog_namespace.c](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/kernel/syslog_namespace.c) | 10723 | `8f9ff7c172dbb263725c49c7d3d13d1c69af927523754157ba22e60f0e1f5341` |
| [fs/proc/meminfo.c](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/fs/proc/meminfo.c) | 9305 | `698e40dd38a99e47f0762dcde41f73f50803389562cd950218b0ed56a686b3d6` |
| [kernel/sys.c](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/kernel/sys.c) | 75025 | `9e4576bae39c231c1f82ce0980c636e1ef12307f454144d8f3e7ca5fd6453bc4` |
| [mm/swapfile.c](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/mm/swapfile.c) | 111643 | `6c1f6828578b78c2012e5bd4a585c5163e919b2f2428c992c3ae46e06734da61` |
| [fs/nfs/nfs4proc.c](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/fs/nfs/nfs4proc.c) | 305048 | `17a4d019010d1b3586206285508d8487e98f66e8bfa52c9583c6bf6aaf43daac` |
| [include/linux/vpsadminos.h](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/include/linux/vpsadminos.h) | 4592 | `966d70c4d0e90de4fc3f8fd77dd2d82eec407a40fc0d9edb87c68c1339f3995e` |
| [kernel/vpsadminos.c](https://raw.githubusercontent.com/vpsfreecz/linux/a770f5086fc500ca258852aea1cb3e209a342d2b/kernel/vpsadminos.c) | 54664 | `46540557207daa5e070161e1aff7a03b8300e65ec487d087f0dc2b1f6ae5a3aa` |

This supplies targeted source evidence; it does not prove complete object
availability, release patch lineage, binary contents or a build result.

### Newer syslog path

At a770, setup clears freed `ns->log_buf` (line 79); buffer teardown checks
`ns->prb` and clears freed fields (88–95). Clone checks name duplication
(234–238). Setup failure (251–253) goes through unregister/name/parent/user/common
metadata cleanup (275–287), without calling initialized-buffer teardown. Name
storage is freed on errors (278) and after the RCU grace period at final teardown
(131–138). Thus the reported `.113` setup-failure NULL dereference and unchecked
name lifecycle are already addressed in this newer architecture.

Use this as an existing downstream correction reference. It also has
`ns_common`, namespace trees, name registration, deferred wake handling and
different ownership machinery; importing that whole implementation into `.113`
would expand the fix substantially. No complete newer syslog audit is claimed.

### Newer swap path

At a770, `kernel/vpsadminos.c:62–85` saturates v1 limit/usage differences and
selects direct v2 counters. `include/linux/vpsadminos.h:29–39` defines saturating
subtract/add. `meminfo.c:110–126` and `kernel/sys.c:2940–2957` saturate normal
free swap and account separately for proactive swap. `swapfile.c:3143–3197`
uses KiB columns and bounds normal used swap by normal capacity.

These paths avoid the `.113` underflow witnesses, but have dual memcg ownership
and proactive-swap semantics absent from the incident patch. They are a reference
for safe arithmetic, not a drop-in stable backport or proof of every newer
reporting invariant.

### Newer NFS path

At a770, `nfs4proc.c:10677–10690` acquires the client pin and server/superblock
activation, then returns `-ENOMEM` directly if calldata allocation fails.
The later RPC path begins at 10694–10704, so no callback can release those
references on that earlier failure. This is the same leak pattern as `.113`.
The official NFS fix therefore needs a separately checked port on both selected
downstream default lines.

## Official-source recency and limits

The [kernel.org release index](https://www.kernel.org/releases.json), read on
2026-10-20, listed mainline 7.3 (2026-10-18), longterm 6.18.57 and 6.12.113
(both 2026-10-15). This bounds release recency; newer upstream version numbers
do not prove what downstream packages contain. Package-specific exact upstream
refs, fix attribution and search/access limits are in the two implementers'
evidence records linked by `design.md`.

Architect independently retrieved the official GitHub commit API for
`4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2` and confirmed its exact parent,
authorship dates and two-hunk unwind diff. The browser commit page timed out;
direct API access succeeded. See [NFS upstream evidence](evidence/nfs-upstream.md)
for the captured URL, response hash and pinned current/stable comparisons.

The [upstream livepatch documentation](https://docs.kernel.org/livepatch/livepatch.html)
was also checked. Its per-task consistency and function-entry redirection model
supports requiring exact binary/symbol eligibility and completion of transition
before claiming a livepatch effective. That mechanism does not establish the
safety of any proposed artifact or authorize a production transition.

## Verification status

Executed: identity/roster checks; required guidance reads; exact-ref tree/blob
and source inspection; OS pin/config-selection inspection; bounded official and
downstream HTTP reads; comparison of newer target control flow; assessment of
member evidence and arithmetic models. No kernel compilation, VM execution,
allocator failure injection or livepatch qualification has been performed.
Any test command discussed in proposals remains future work under a separately
authorized implementation and verification scope.
