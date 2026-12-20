---
lifecycle: active
---

# vpsAdminOS stable kernel 6.12.123

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-19-stable-kernel-update/

## Current gate

The canonical archive GET was rate-limited even after a five-minute and a
one-hour cooldown. Latest response: 22:17:11 UTC on December 19, 2026,
HTTP 429, zero archive bytes and no `Retry-After` header (GitHub request
`8B48:298268:3EA35F:4BCFB8:6B27024E`); see [OS evidence](os-review.md).
No catalog edit or OS commit. No substitute archive or alternate egress, and
no further retries scheduled. Resume when the normal canonical download is
available, then verify actual source bytes and continue the gated OS update.
At 00:20 UTC on December 20, architect0 found no supported in-repo recovery:
`docs/os/kernel-updates.md` requires the full-SHA archive-byte hash and source
realization, `os/packages/linux/packages.nix` fixes the URL, and the entry
checker/recipe policy do not permit an entry-specific URL override. A separate
source contract would widen this update and require its own design and checks.
Fresh SSH checks at 00:19 UTC found staging and the Linux preparation ref
unchanged, with no OS preparation push or named Linux version ref.
Runtime monitor shell rejects the native caller binding;
if no native `monitor_operation` is exposed, use single active-lead exact-attempt
observation for CI, with no duplicate watcher or assumed idle delivery.

## Status

- [x] Scope and conditional merge approval recorded in [plan.md](plan.md).
- [x] Design and upstream/downstream provenance: see [design.md](design.md).
- [ ] Source and OS candidate; quick checks (implementer0).
- [ ] Independent final review.
- [ ] Product qualification and exact Linux source publication proof.
- [ ] Fast-forward vpsAdminOS `staging` and prove remote inclusion.
- Deployment: outside scope.

vpsAdminOS origin default was verified as `staging` at
`f3f47a6fb74ac453e390240d8c70af6493448ee8`. It selects 6.12.122 build 1,
Linux `94fd94e70368d92109f5191be0ca9c37cbf208fd` (52 linear downstream patches).
Upstream final `v6.12.123` peels to `013075f5de70b3c9e3d12bd3fd15e18faad91552`;
no downstream version ref exists yet. Initial tracking commit: `2ce7005c1`.

| Package | Owner | Status | Next dependency |
| --- | --- | --- | --- |
| Design and verification brief | architect0 | Accepted | [Design](design.md) |
| Linux replay and OS catalog selection | implementer0 | Linux replay complete at 21:03 UTC: 52/52 unchanged; candidate `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df` verified on the dated preparation branch only; [correspondence](linux-review.md). OS pin in progress. | Exact committed OS candidate and quick evidence, then independent final review |
| Verification logistics | implementer1 | Accepted; all three focused cases are selected by normal stable push CI | Prove executed cases from exact attempt logs; push CI drops successful per-test raw logs, so plan a cache-first focused `zfs/boot-modes` evidence capture if raw guest/provider provenance cannot be recovered; expand only for other uncovered proof |
| Repository registration diagnosis | implementer2 | Live serving package accepts the exact session; both worktrees adopted and confirmed at their unchanged clean heads at 21:07 UTC | Confirm claim client, then no claim until final verified integration |

Both project worktrees are under `worktrees/2026-12-19-stable-kernel-update/`
(`linux` and `vpsadminos`), each on the eponymous dated topic from the exact
respective commit above. No source was integrated or deployed. Lead retains
final Linux publication and OS integration; only the dated Linux preparation
ref has been published. The profile helper refused native admission; the live
portal package's public CLI adopted both existing worktrees without changing
branches, heads, or Git status. No backend metadata was edited by hand. The OS
Overcommit trust setup passed in its Nix environment; hooks stay enabled.
