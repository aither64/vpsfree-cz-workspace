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
| Design | architect0 | A/B and livepatch source contracts accepted | `design.md`, exact predecessor/resource gates |
| Fleet inventory | implementer0 | Accepted | 13/13 active production hosting nodes matched; API and both monitoring replicas agree |
| Predecessor reconciliation | implementer0 | Read-only evidence accepted; compatibility gaps parked with lead | Both loaded .113 `.1` variants (8 legacy, 2 canonical), .6/.7 and .120.1 observed; no exact qualification or production byte binding |
| A: stable Linux source | implementer2 | Committed; quick checks passed; exact comparison captured | Head `22b531a15b21fb6631fecb059e1684163570d626`; dated candidate ref SSH-verified at 12:38:51 UTC; canonical archive retry hit codeload HTTP 429 at 12:57:09 UTC; no reset advertised or archive bytes |
| B: stable build-2 catalog | implementer1 | Parked on exact flat archive and approved index window | Immutable build 1/default/ZFS; exact build-2 inputs, both ZFS modes quick checks |
| Registered worktree admission | lead | Linux registered; OS clean and unregistered | No shared trust changes; resume only with supported admission and bounded trust |
| Private validation clone | implementer1 (setup) | Isolation, pinned signatures, and actual post-checkout verified; no shared changes | Exact OS base `fd0b5d58a9f9a97dc168c6d71bde8816a269a31e`, tree `d04ed5aa30d5695a94fc3b4837807d620cc5da60`; retained ID :141; not registered |
| C: 6.12.122.1 native first patch | implementer3 | Scratch-only commit `99c4d2378c6d0d66a785b9ec2705a81197b26e70`; all four Git commit hook exits 0 | Exact-commit configured producer eval, canonical payload and strict docs checks passed; no registered handoff |
| D: 6.12.113.8 | implementer4 | Exclusive scratch window after C's release at 13:16 UTC | Existing stack compatibility additionally requires exact .113.6/.7 evidence |
| E: 6.12.120.2 | implementer0 | Draft ready; awaiting exclusive window after D | Preserve exact .120.1; compatibility additionally requires independent predecessor evidence |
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
  The prepared provider matches the installed hook bytes, but configuration
  verification also requires missing signatures in a Git common config shared
  by 45 worktree entries. Do not write common trust or replay the hook there.
- Private recovery preparation may validate the normal installed and signed
  hooks in one stand-alone exact-base clone. Setup is disposable, not canonical
  admission or delivery. Only the lead may release subsequent serialized
  candidate commit windows. No remote pushes, transfer, final review, or long
  tests from the scratch clone. Once setup is accepted, retain exact location,
  immutable base/head and receipt identifiers privately for recovery.
- The existing loadavg suite's common test module defaults to unstable. Use
  an explicit per-run stable build-2 or exact-livepatch selector and prove
  the actually booted artifact; do not alter the shared harness for this run.
- Observed loaded predecessor module names, current/booted OS source metadata,
  and both .113 `.1` variants. Neither loaded ELF bytes nor exact load-time
  generation and release qualification are proven. .113 canonical depth five
  and .120 no qualified depth remain unchanged; .113.6 historical development
  receipts do not qualify .113.7 or the deployed variant. Treat both variant
  paths separately. No production writes or test resources.

## Next

Prove private clone isolation and active hooks, then sequence scoped vpsAdminOS
candidate work when its inputs are ready. Keep canonical admission and exact
transfer gated. Require registered committed heads, quick-check evidence and
independent review before starting long builds/isolated validation.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-22-sysinfo-loadavg-backport/
