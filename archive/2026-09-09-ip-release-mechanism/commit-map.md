# Published commit series

Branch: `2026-09-09-ip-release-mechanism`.
The vpsAdmin series is based on upstream `ced67485e` and is merged into master.
The original unsplit heads remain in local `-before-split` refs.

| Commit | Responsibility |
| --- | --- |
| [3b7584189](https://github.com/vpsfreecz/vpsadmin/commit/3b7584189) | Shared relative `adjust_resource!`; preserve the absolute setter and cover non-IP consumers |
| [10267d5cb](https://github.com/vpsfreecz/vpsadmin/commit/10267d5cb) | Record and validate the environment charged for owned IPs |
| [e6d3dfb92](https://github.com/vpsfreecz/vpsadmin/commit/e6d3dfb92) | Serialize registration with network resource-identity changes |
| [a16857858](https://github.com/vpsfreecz/vpsadmin/commit/a16857858) | Shared IP/host reservation helpers and current ownership/assignment checks |
| [1f5f764ba](https://github.com/vpsfreecz/vpsadmin/commit/1f5f764ba) | Adopt relative IP accounting and combine deltas before deferred confirmation |
| [3e7f53c40](https://github.com/vpsfreecz/vpsadmin/commit/3e7f53c40) | Keep ownership until cleanup succeeds; preserve PTR/grant rollback and existing WebUI completion handling |
| [57ba408a9](https://github.com/vpsfreecz/vpsadmin/commit/57ba408a9) | Shared IP disown helper; aggregate quota and final confirmation for ordinary disown and campaign batches |
| [cd9dc890f](https://github.com/vpsfreecz/vpsadmin/commit/cd9dc890f) | Campaign API/schema, one atomic release chain per attempt, persistent membership/outcomes, recovery guards, notices/reminders and member isolation |
| [97028bf2e](https://github.com/vpsfreecz/vpsadmin/commit/97028bf2e) | Administrator/member WebUI, campaign-level attempt outcomes and numbered chain links, sidebar actions, counts, attribution, translations and browser coverage |
| [7a07b7885](https://github.com/vpsfreecz/vpsadmin/commit/7a07b7885) | Separate test-only repair: skip occupied default IP fixture addresses after rolled-back examples advance auto-increment IDs |
| [5f123871a](https://github.com/vpsfreecz/vpsadmin/commit/5f123871a) | Separate storage export test-fixture repair: charge owned allocations and clear provenance with ownership |
| [632786cba](https://github.com/vpsfreecz/vpsadmin/commit/632786cba) | Add compatible-purpose API filtering while preserving exact purpose and permissions |
| [0d31f4ef0](https://github.com/vpsfreecz/vpsadmin/commit/0d31f4ef0) | Include any-purpose networks in Networking and DNS views and selectors |
| [b0370bf41](https://github.com/vpsfreecz/vpsadmin/commit/b0370bf41) | Separate feature, ownership, operations and supported upgrade documentation |
| [a65a4dfeb](https://github.com/vpsfreecz/vpsadmin/commit/a65a4dfeb92a59df4a80a737a20bcbf8558793ff) | Close successful release campaigns and clear retained claims with the final batch confirmation |

All fifteen patches are unchanged by the final rebase onto the upstream
packaged dependency update. The batch disown helper is
separate from campaign API and WebUI. Both independent CI fixture repairs stay
separate. The two campaign commits introduce the final schema directly,
including the review fixes; there are no legacy per-IP-attempt migrations.

The notification overlay is consolidated in
[f275bf35a](https://github.com/vpsfreecz/vpsfree-notification-templates/commit/f275bf35abc0dc501881b5af78b1e19fb98aec68).
The documentation contract pins the exact vpsAdmin head in
[aaecac90b](https://github.com/vpsfreecz/vpsfree-kb-contracts/commit/aaecac90b9b4f6403a929af774634be7056b2b77).

The API services and notification overlay pins are updated together in
configuration commit
[f01bd804](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/f01bd80413532e21d7e981ec25b3b8e4c8ed0c0c).
All four repository feature heads are integrated into their default branches.
Feature refs and the development cluster remain available.

## Locking boundaries

Both mechanisms already exist in vpsAdmin. SQL row locks provide current state
and serialize preparation until the database transaction commits. Persistent
vpsAdmin resource reservations protect an IP, its hosts and deferred quota while
node work or rollback runs. No SQL transaction stays open while a node executes
cleanup, and campaigns hold no IP lock during the notice period.

The helpers live on IP/host models; generic Lockable and TransactionChain locking
interfaces are unchanged. The generic accounting addition shares validation with
the absolute setter. Its regression checks include absolute-value behavior,
CPU/memory/swap, dataset quota/refquota and automatic disk expansion.

See [locking-refactor-audit.md](locking-refactor-audit.md) and
[review-split-results.md](review-split-results.md). Current operator contracts are
in vpsAdmin `docs/ip-locking.md`, `docs/ip-release.md`, `docs/ip-ownership-operations.md`
and `docs/upgrade-ip-ownership-reservations.md`. Individual rollout notes live
in [rollout-notes.md](rollout-notes.md).
