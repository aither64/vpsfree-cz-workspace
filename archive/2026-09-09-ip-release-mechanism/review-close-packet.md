# Review packet: close campaigns after successful release

Session: 2026-09-09-ip-release-mechanism. Read plan.md and the first section of
state.md in this directory. Worktree root:
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-09-09-ip-release-mechanism.

The user released campaign #1 but it still appeared Open. Successful release
must close the campaign. Members may set/change reasons only in open campaigns.
Existing member Keep and admin exemption methods already enforce closure under
the campaign row lock; the follow-up tests those paths instead of adding a
second authorization rule.

vpsAdmin base: e305efe2d223b6371842c3ec1c2a6d3422148442.
Head: 120249b1669f31953b579c5de3a32b52fbaaec09.
KB base: 043d67e07f11fe436219effa380f0ed4dba53930; exact-pin refresh only, no
page/media changes. Templates and OS unchanged.

One vpsAdmin commit adds six runtime lines to the existing release chain,
with model/API, existing engine outcome and existing browser coverage plus
feature documentation. The owning chain adds edit-after confirmations to the
same final NoOp used for batch ownership/quota/release. It clears remaining
claims and records closed_at/closed_by_id. No migration, generic resource-lock
change, new transaction type or shared daemon change.

Success closes the entire campaign, including retained addresses. Retained
ownership/reasons remain intact. Preparation failure, rollback, or empty
attempt does not close an otherwise open campaign. Existing manual closure
while a chain runs still does not cancel it. Successful release records its
own attempt time and initiating actor as closure, even if explicitly closed
during cleanup. Repeated active Release remains idempotent. Closed campaigns
cannot be reopened. Unsuccessful campaigns are still retryable.

Compatibility: use existing columns and edit_after confirmations, understood by
current daemons and earlier API versions. Existing already-prepared chains lack
the new closure confirmations. No global data backfill: this development
cluster's completed campaign #1 will be verified and explicitly closed via the
existing API, without changing ownership or history. Old API writers can still
prepare non-closing release chains until updated; no production rollout here.
A fetched upstream package-only net-protocol update is intentionally deferred
for this bounded bugfix; no integration is requested.

Documentation: vpsAdmin docs/ip-release.md describes successful closure and
closed-campaign mutation restrictions; existing docs/ip-locking.md,
docs/ip-ownership-operations.md and docs/upgrade-ip-ownership-reservations.md
remain applicable. Session rollout-notes.md owns live update/reconciliation
steps. Preserve the cluster, user data, branch/worktree/session lifecycle.
No screenshots, production writes or merges.

Quick checks passed: API/engine-spec RuboCop, JS syntax, git diff --check, and all pre-commit/commit-msg hooks. Local API and engine specs are still running under Luna; no new browser integration has started. Required
risk classification: High (persistent closure coupled to destructive release).
Four lanes: general, architecture, risk/compatibility, scope/proportionality.
Use gpt-6-astra with xhigh, fresh read-only context, no nested agents. Read
~/.codex/skills/mandatory-change-review/SKILL.md and the assigned lane reference.
Review only the bounded committed delta, consulting surrounding code as needed.
Give concrete Blocking/Important/Advisory findings or state no findings with
residual coverage limits. Do not edit or run integration tests.
