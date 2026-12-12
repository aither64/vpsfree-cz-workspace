# Upstream refresh

Remote heads observed2026-10-15T07:28UTC: runtime832d9f1a, workspacec0d19e26,
configurationd2892618; client master unchanged5f15b929. Integration-performance
is integrated; its extension767dfd58 and integration catalog must remain selected.
Our queued jobs have never activated. Reservation is still requested; original
notifications session now holds the machine. Do not mutate its resources.

Preserve original candidate-heads.json, review-final.md, verification-final.json,
snapshots, package roots and source refs. Local backup branches ending
-before-upstream-refresh retain all three changed original heads. Runtime rebase
was clean and all three range-diff patches match exactly; new head5f70a1f7.
Workspace pin conflict resolves by retaining upstream extension, follows and
integration configuration and regenerating only runtime/client lock nodes.
Configuration pin conflict discards its superseded unmerged generated pin and
regenerates one final confctl channel update over current master. No migrations.

Compatibility: new composition retains upstream coordinator/integration support
and the unchanged naming recovery contracts. No persisted format changes from
our rebasing. Existing jobs/reservation must be refreshed, not replaced. Preserve
all existing approval scope; codex-web/master expansion remains pending.

Before long checks: focused naming/preparation and agent-team Go checks,
complete branch inventory, independently review affected composition/history
using the same final reviewer. Then normal composed package/deployment contract,
real naming canary, configuration build and exact-head CI. Existing native tests
need rerun only if affected source/tool or package identity changes justify it;
use exact retained derivation receipts where available. Build normal packages
with checks enabled. Preserve original frozen evidence and write refresh evidence
separately. Prepare/approve new snapshots and refresh same jobs using current
revisions on needs_refresh. Keep system before profile activation. Accept deployed
artifacts, refresh merge snapshots after profile selection, integrate authorized
exact heads, finish reservation, leave session open.
