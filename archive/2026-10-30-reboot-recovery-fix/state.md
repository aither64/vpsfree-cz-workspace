---
lifecycle: archived
---

Phase: complete. Both recovery defects are fixed, deployed and merged.

- [x] Diagnose provider-filtered cold discovery and implement the compatible fix.
- [x] Diagnose terminal restoration incorrectly requiring retirement readiness.
- [x] Pass focused regressions, independent review, packaged builds and exact-head CI.
- [x] Deploy matching system/application packages without restarting Codex or tmux.
- [x] Restore all 15 failed sessions; audit all 113 sessions with zero failures.
- [x] Continue the three requested sessions, including OOMD's new working turn.
- [x] Integrate every exact final feature head into its remote master.
- [x] Release every claim and remove the clean temporary merge checkouts.

No remaining work or blockers. No sessions or auxiliary histories were archived,
deleted or discarded. Feature branches and source worktrees remain available.

## Result and causes

Native `thread/list` defaults to the server's model provider. Retained `codex-lb`
threads disappeared from discovery after reboot emptied loaded-thread discovery.
codex-web now exposes the optional provider filter and the runtime requests all
providers for retained discovery. Nil preserves existing native defaults.

The complete audit also found that terminal restoration used semantic inactivity
checks intended for retirement. These rejected legitimate auxiliary histories,
cold fresh team members and unresolved input receipts. Restoration now uses exact
retained root/member/project/CWD and persistence proofs, with existing tracking,
creation/lifecycle receipt, authority and post-read rechecks. It does not load
threads, send input, retire history or grant execution permission. Existing
Continue/input reconciliation and archive/auto-archive checks are unchanged.
No schema, storage, journal, receipt or native protocol/version changes.

Initial census: 113 sessions, 15 failed, 44 idle, two active, 52 stopped.
All 15 original failures were restored through the ordinary portal resume API.
Final census: 113 sessions, zero failed/recovering/unavailable, 58 idle,
three active, 52 stopped. The 14 unrequested restored sessions remain held.
Before/after row counts and digests of all submission records for the three
roots with unresolved sends match exactly. The four unresolved sends remain
under their normal original-input recovery semantics; no replay or clearing.

OOMD root `01a18d34-3f9e-7883-bcf8-ca3a000bbff3` started turn
`01a19116-8fa7-7501-909d-16c8bfb88176`, observed `inProgress`, using its original
Continue request `048d8973-4580-4109-82fd-ceaa322398c4`. HaveAPI was also observed
`inProgress`; Linux CVE had completed its previously resumed turn. All three
portal recovery records report active and executionHeld=false.

## Exact integrated heads

All feature branches are `2026-10-30-reboot-recovery-fix`, with worktrees under
`worktrees/2026-10-30-reboot-recovery-fix/`. Each exact final head was proved equal
to its remote master after a fast-forward integration and SSH push:

| Repository | Final head |
| --- | --- |
| codex-web | d3a29bee90ef00a08816920408c596152339a637 |
| dev-workspace | 6f54d0c7fdb974705c120b3c1ef5372f5897d544 |
| workspace | 4737ef1449278f2b8d9b8398178008cfe401fb3c |
| vpsfree-cz-configuration | e34f08314b6db1ac38facc2386b79111daee864f |

User authorization: “Find the root cause and implement a fix. aitherdev can be
deployed using vpsfree-cz-configuration. Once verified, you can merge it.”
Concrete target set is the four masters above. Subsequent messages directed
continuing HaveAPI, Linux CVE and OOMD, then fixing all broken sessions.
The auxiliary-history archival proposal was superseded; it was never executed.

## Verification and deployment

[Initial review](review.md) and [follow-up review](followup-review.md): independent
standalone `/root/final_review`, gpt-6.1-sol/xhigh, no findings in all four lanes.
High risk; no retained roster, so installed catalog fallback used. Complete
branch histories, final diffs, compatibility and update streams reviewed; no
obsolete unmerged history or migrations. The follow-up has one behavior commit
and one final pin per consumer. Already merged initial history is preserved.
Exact ranges were rechecked immediately before integration; no intervening edits.

[Quick checks](quick-checks.md), [follow-up commands](followup-review-packet.md),
[initial builds](verification-result.md), [follow-up builds](followup-verification-result.md).
Follow-up Ruby: 8 tests/165 assertions; Go native recovery, retained identity and
receipt/context regressions passed. Final composed package and aitherdev builds
passed; exact-head runtime CI 41183453387 passed. Earlier provider boot VM and
library CI passed. No redundant boot VM rerun for unchanged provider/boot logic.

[Initial rollout](rollout.md), [executed follow-up](followup-rollout.md).
Current system and persistent system profile both select
`/nix/store/hsci7shrxm3a5gy642jzhp7yd54adgni-nixos-system-aitherdev-26.05.20261026.718f670`.
Application generation 216 selects
`/nix/store/sj07yk7l85j01h2z2qr3nqi2rdljnlds-dev-workspace-0.2.0`.
System dry activation, no-reboot switch and health checks passed with normal
automatic rollback; application switch passed its compatibility checks.
Portal/router/coordinator/Codex/tmux are active; Codex PID 1906 and tmux PID 1917
are unchanged. All repository claims released. Machine claim
`39514b5c-54d0-4786-a951-bdf488752e47` released and verified at 08:34:57 UTC,
2026-10-31 after deployment verification and complete integrated-lineage proof.

## Ownership and documentation

This conversation created this independent threadless maintenance initiative
with `start --no-attach --no-codex` after current found no bound session.
No team was invented. Fresh Luna/low utilities handled each build/deployment
batch with verified full-access launches. Configuration hooks passed in its
Nix environment; no hooks bypassed. The initial ambient-gem hook failure was
repaired before integration. Unrelated shared files/index remain untouched.
The daily tracking checkpoint already exists at 9e0118189; these final records
remain in the working tree under the normal tracking cadence. No archive planned.

Lasting behavior: codex-web `docs/reference.md` and dev-workspace
`docs/workspace-portal.md`. Operational evidence remains here. Reusable initial
diagnosis: `notes/dev-workspace/2026-10-30-retained-discovery-provider-filter.md`.
Portal manifest still registers all four repositories and retains their bases.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-30-reboot-recovery-fix/
