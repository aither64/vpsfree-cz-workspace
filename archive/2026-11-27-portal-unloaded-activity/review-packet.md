# Final review: unloaded conversation activity

User request: fix persistent Activity unavailable / Timing update unavailable;
implement, deploy aitherdev via vpsfree-cz-configuration, and merge when done.

Read the shared workspace AGENTS.md, applicable procedures, and each repository's
AGENTS.md. Apply mandatory-change-review with general, architecture, scope and
risk lanes. Review directly, read-only, without nested agents. Overall high risk
classification is for the host/profile deployment; no security or state-schema
changes are intended.

## Exact committed ranges

Worktree root: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-27-portal-unloaded-activity

- dev-workspace: bbe27c6ffb5f367e7be9a4ce45bffdf34185854f..
  907c14ca67a9f6ad10bf114b084510a3f84ae283; one behavior commit, including its
  regression tests and owning reference paragraph.
- workspace: shared master 35be004e2..
  58f9796af50b3d0c2b40aa0bc6f16f53a6db54a2; one exact runtime pin commit.
- vpsfree-cz-configuration: dc1449bd244d5c601dadf99444b56d7d1eb844b9..
  18a6854b20f91d98feb73be5d953eddd3888ae47; one confctl-generated channel commit.

Inspect the complete commit lists and final diffs, not just the last file. No
superseded approaches or repeated update commits are retained. The workspace
pin was rebased over tracking-only master changes before review. No migrations,
public protocol changes, native package changes or persistence changes.

## Acceptance and boundaries

Verified idle unloaded conversations display fresh timing. Unloaded status alone
must not establish idle. Reuse the badge's existing recovery proof and invalidate
it after new activity, selection change or failed/blocked recovery. Keep matching
thread/turn, freshness and contradictory-state protections. Reading timing or
displaying it must neither resume the thread nor change send readiness.

Implementation adds one accessor to existing proof owner, passes its value to
both display/coherence projections and accepts notLoaded only with that evidence
and aligned turn identities. Representative ordinary Codex and Pi display tests
remain in the shared browser suite; no adapter protocol or shared UI layout is
changed. Do not broaden this into a new recovery architecture or globally map
notLoaded to idle. Check consistency with the existing status badge.

## Evidence and docs

- 36 read-cycle browser tests pass, including mounted unloaded display,
  refresh, stale/foreign/missing-turn and obsolete recovery proof cases.
- JavaScript syntax passes.
- Existing Go-owned HTTP browser contract passes; browser-contract.log.
- Workspace bin/check-dev-workspace-deployment passes for both final locks.
- Configuration commit hooks (Nixfmt) pass; generated message width warning
  retained as required.
- Long package/system checks have not started and follow this final review.

Documentation routing: unloaded activity/recovery semantics → portal maintainer
and user, reference → dev-workspace/docs/workspace-portal.md (linked from README)
→ production projection and mounted tests. Current decisions and exact rollout
results → operator, execution evidence → this initiative's plan/state/rollout.
No moved text or removed compatibility guidance; no separate deployment doc or
configuration changelog is necessary for a mechanical pin.

## Deployment and source compatibility

Consumers are discovered from workspace flake nested runtime override and
configuration flake dev-workspace channel/devWorkspace role. Both select the
same published runtime revision; extension, siblings and follows paths remain
unchanged. App is installed through workspace-host user-profile switch; confctl
owns the matching aitherdev host module. Build and dry-activate the exact machine
before activation, hold its configured machine claim, preserve recovery holds,
verify health/current native identities, release when effects settle. No reboot
is requested. User approved master integration for the required repositories.

Return findings by severity and explicit conclusions on complete history,
no migrations, repeated pin streams, documentation placement/preservation and
compatibility. Do not edit product or tracking files.

## Accepted final review and delivery

/root/final_review (gpt-6.1-sol/xhigh) completed all four lanes. Its Important
pending-read stale Idle finding was fixed narrowly in final907; reviewer inspected
the remedy and accepted it. Affected scope/risk review accepted preserving the
installed394 extension in the rollout snapshot. No obsolete history, repeated pin
streams or migrations; documentation placement and compatibility preserved.

Workspace final rebase51d1588 to58f9796af changed only tracking baseline; range-diff
proved patch equivalence. Source snapshot relocation outside Git was byte-identical.
Host activation scope was reduced to the documented application-only path after
confirming all host code unchanged. Full results and source identities: rollout.md.
