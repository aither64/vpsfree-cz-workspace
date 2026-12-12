# Reservations menu refresh

Deployed, verified and merged into master in all three affected repositories.
Aitherdev is released; integration run 5410b72b-07d4-4a54-90c4-7ed50f134c71 is complete.
No remaining work, blockers or pending notifications. Session and branches retained.

The menu now polls at page load and every five seconds while visible, regardless
of the selected section. It counts distinct identity-matched held machines,
preserves the last successful count on read failure, and caches panel details.
Existing title/notification behavior is preserved.

| Repository | Integrated final head |
| --- | --- |
| dev-workspace | a6d1be855e8941a4d96edb3063c622cb0baedf97 |
| workspace | 7de36b7a0818fcc691238e06ef4b3ccdf981cab7 |
| vpsfree-cz-configuration | 12c32c68e71196617ef607f1eb6bef264b716797 |

Quick checks, independent review, runtime CI, composed builds and live browser
acceptance passed. The actual served v5 asset matched reviewed bytes; Chromium
showed Reservations (1) while Codex stayed selected and polling continued.
Managed profile/schema and isolated strict-config DeepSeek acceptance also passed.
Codex remains 0.163.0. No migrations, format changes or reboot.

The coordinator verified exact remote integration and deployed input lineage,
then released reservation 340a034c-4dc3-473f-af80-3a25344beb19 at revision 7.
The final system and application identities are retained in [rollout.md](rollout.md)
and [native completion proof](final-coordination-status.json). Later owners may
already have deployed another generation. Completion evidence formatting was
corrected before native finish; no proof or ownership check was bypassed.

Review details: frontier-review.md and composition-review.md. The existing
counter duplication Advisory remains accepted. Durable refresh behavior belongs
in dev-workspace/docs/coordination.md; deployment procedures belong in the owning
configuration repository. See [state.md](state.md) for the complete evidence index.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-16-reservations-menu-refresh/
