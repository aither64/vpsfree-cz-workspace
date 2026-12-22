---
lifecycle: active
---

# 2026-12-22-sysinfo-loadavg-backport

## Status

Design and production inventory accepted on 2026-12-22. The implementation is
scoped to a one-hunk stable syscall fix, a separate 6.12.123 build 2, and additive
livepatch candidates for the three observed older cohorts below. Stable source
is committed and quick-checked; no builds, production activation, default
selection changes, or 6.18 issue.

- [x] Reassess 6.18, establish exact inventory, release stable design
- [ ] Commit and quick-check stable source, catalog and exact-target livepatches
- [ ] Independent final review of all committed changes
- [ ] Kernel/livepatch builds and isolated runtime verification
- [ ] Publish verified artifacts and report remaining qualification constraints

| Package | Owner | Status | Acceptance / next evidence |
| --- | --- | --- | --- |
| Design | architect0 | A/B and livepatch source contracts accepted | `design.md`, exact predecessor/resource gates; D/E owners pending capacity |
| Fleet inventory | implementer0 | Accepted | 13/13 active production hosting nodes matched; API and both monitoring replicas agree |
| Predecessor reconciliation | implementer0 | Assigned | Read-only proof of installed .113.6/.7 and .120.1 identities/receipts, or supported isolated qualification path |
| A: stable Linux source | implementer2 | Committed; quick checks passed; exact comparison captured | Head `22b531a15b21fb6631fecb059e1684163570d626`; dated candidate ref SSH-verified at 12:38:51 UTC; exact archive flat hash pending (HTTP 429 on first fetch) |
| B: stable build-2 catalog | implementer1 | Released; A archive and registered worktree pending | Immutable build 1/default/ZFS; exact build-2 inputs, both ZFS modes quick checks |
| Registered worktree admission | implementer4 (diagnosis delivered); architect0 (recovery decision) | Linux registered; OS partial checkout clean and unregistered | Exact checkout-hook provider or owner-approved scoped recovery; no hook bypass or shared hook changes |
| C: 6.12.122.1 native first patch | implementer3 | Canonical patch verified against exact .122 source; OS checkout pending | Batch, target page, sole nav edit, and combined clean-head discovery |
| D: 6.12.113.8 | implementer4 | Read-only prep released; OS checkout pending | Existing stack compatibility additionally requires exact .113.6/.7 evidence |
| E: 6.12.120.2 | Pending capacity (proposed implementer0) | Source contract accepted | Existing stack compatibility additionally requires exact .120.1 evidence |
| Independent final review | reviewer0 (preset) | Not released | Exact committed heads, quick checks passed, full history/diff/migration evidence |

## Accepted evidence

6.18.49 (`a770f5086fc500ca258852aea1cb3e209a342d2b`), owner `5ec7e884`
source review: `sysinfo()` already follows `/proc/loadavg` policy for tracked
containers; no 6.18 defect demonstrated. Stable must use its own tracking
helper and accept valid zero/stale samples without a global fallback. Untracked
callers retain the global behavior. See [design](design.md) for native/compat
ABI notes and test criteria. Stable build 1 remains immutable and default.

Production inventory collected 12:11:52–12:12:21 UTC from environment 1 active
node and kernel-evidence APIs, corroborated by Mon1/Mon2 x86_64 `node_uname_info`
and public status. Release suffixes below are loaded livepatch levels, not
build revisions.

| Running x86_64 release | Nodes | Exact booted kernel source | Next candidate |
| --- | ---: | --- | --- |
| 6.12.113.7 | 10 | `1dfea587406b7dd79973831d1677fb2418e5e9aa` | 6.12.113.8 |
| 6.12.120.1 | 1 | `51d3bf4c5324ac7d915770e82bba230dcd67959d` | 6.12.120.2 |
| 6.12.122 | 1 | `94fd94e70368d92109f5191be0ca9c37cbf208fd` | 6.12.122.1 |
| 6.12.48.1 | 1 | Not needed | Explicitly excluded |

## Repositories and gates

- Stable Linux: published `vpsadminos-6.12.123`, exact
  `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df`. Candidate dated branch
  `2026-12-22-sysinfo-loadavg-backport` first for the exact archive;
  version `vpsadminos-6.12.123-2` only after exact-head qualification.
- vpsAdminOS: verified remote `staging`
  `fd0b5d58a9f9a97dc168c6d71bde8816a269a31e`. Sequence shared index and
  commits; do not merge to staging/default from this session.
- The retained profile could not admit worktrees. Using the live viewer's
  documented lead-only public frontend, with `DEV_WORKSPACE_HOST_HOME` and
  unchanged `HOME`, registered Linux successfully at `worktrees/<slug>/linux`.
  The vpsAdminOS command reached its exact base then failed at the Git
  post-checkout hook (Overcommit gem unavailable in that environment, exit 64).
  The clean residual is not registered. The pinned stock Overcommit template
  does not match the installed UTF-8-patched template and would rewrite the
  shared hooks. Do not retry with stock, skip the hook, or alter shared hooks.
  Recovery design will assess an isolated compatible provider that runs the
  exact failed hook before normal reattachment; no shared updates approved.
- The existing loadavg suite's common test module defaults to unstable. Use
  an explicit per-run stable build-2 or exact-livepatch selector and prove
  the actually booted artifact; do not alter the shared harness for this run.
- .113.7 and .120.1 fleet release strings do not prove predecessor receipt
  identity/qualification. This gates successor qualification, not candidate
  authoring. No production writes or test resources.

## Next

Restore the registered trees via supported admission, release settled livepatch
briefs, and sequence vpsAdminOS writers. Require committed quick-check evidence
and independent review before starting long builds/isolated validation.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-22-sysinfo-loadavg-backport/
