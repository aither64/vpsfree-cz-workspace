---
lifecycle: active
---

# vpsAdminOS stable kernel 6.12.123

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-19-stable-kernel-update/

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
| Linux replay and OS catalog selection | implementer0 | Executing; at 20:57 UTC, 35/52 preserved and remaining replay moved to isolated non-promisor scratch after a Git stall; OS hook trust and independent root pin prefetch passed | Exact committed candidate and quick evidence, then independent final review |
| Verification logistics | implementer1 | Accepted; all three focused cases are selected by normal stable push CI | Prove executed cases from exact attempt logs; push CI drops successful per-test raw logs, so plan a cache-first focused `zfs/boot-modes` evidence capture if raw guest/provider provenance cannot be recovered; expand only for other uncovered proof |
| Repository registration diagnosis | implementer2 | Read-only: confirmed selected helper refuses before repository lookup, even for an existing branch | Check compatibility of serving/CLI generations before any registration mutation |

Both project worktrees are under `worktrees/2026-12-19-stable-kernel-update/`
(`linux` and `vpsadminos`), each on the eponymous dated topic from the exact
respective commit above. No source was integrated or deployed. Lead retains
final Linux publication and OS integration; publish only the Linux dated topic
for archive access before review. Legacy roster returns HTTP 409; use the native
Team room. Managed worktree admission is unavailable on this backend; lead
created exact-base worktrees via ordinary Git under administrative recovery,
verified their identity and did not edit backend metadata. OS post-checkout hook
requires trust setup in its Nix environment; no hooks may be skipped.
