# Final source-deliverable review

Requested result: X dismisses the restored-session notice without continuing work.
User selected server persistence, keep queued prompts/goals paused, and a fresh
notice after a new restoration. Review the complete committed source deliverable.
Deployment selection commits follow source publication and are mechanical pins;
include their final histories in the subsequent history/pin supplement.

Workspace: /home/aither/workspace/ai/vpsfree.cz
Initiative: 2026-10-14-dismiss-recovery-banner
Tracking: work/2026-10-14-dismiss-recovery-banner/{plan,state,design}.md
Source worktree: worktrees/2026-10-14-dismiss-recovery-banner/dev-workspace
Base: 3b5550fdb8724d886a2515dd535217d98a02f2e2
Head: 8fce69b882a3977c0473e150168200d728712d4d
Complete series: one commit, 8fce69b, portal: dismiss restored-session notices without continuing work.
No superseded source approaches or follow-up commits. No migrations, with no
merged/released/deployed/externally consumed migration lineage. No repeated pin
streams in this source branch. Tests/docs stay with the behavior they support.

Quick checks passed in Nix: node syntax app.js and page_lifecycle_browser_test.cjs;
go -C portal test -mod=readonly ./internal/web -run
"TestRecovery|TestShippedBrowserClientMatchesSessionAPI" -count=1 (2.213 seconds);
git diff --check. Ambient provider defaults initially broke even preexisting
fixtures; declared README workaround DEV_WORKSPACES_CODEX_PROVIDERS points to
an absent catalog. TMPDIR=/tmp avoids preexisting Unix socket path-length errors.

Public interface: POST /api/sessions/<slug>/dismiss-recovery receives noticeId
and optional member; waiting recovery responses add noticeId/noticeDismissed.
Private preferences use existing atomic thread-record persistence separately
from strict schema-1 recovery permission. Canonical terminal identity and socket epoch identify a restoration; portal
restart preserves them. Session/socket identity binds the preference. No native
send/activation is authorized by dismissal. Failed dismissal keeps the notice.
Older packages ignore preferences, older browser clients ignore additive fields.

Owning provider is dev-workspace. Current consumers: vpsfree-dev-workspace
c697acc70b05c9bc6cf7bf53fe63700f1f6c1276 composes its package; coordination workspace
selects its nested runtime input; vpsfree-cz-configuration devWorkspace input
selects its host module/contract. codex-web remains unchanged at
5f15b9293f9b1eef7469a34d7b2044c743160283. No provider/core/schema redesign is requested.

Docs changed: docs/workspace-portal.md and docs/dev-sessions.md recovery guidance.
Individual rollout preparation/evidence stays in initiative records. Deployment
will build exact final composition then activate system and user profile through
coordinator reservation vpsfree:aitherdev. No merge or archive authorization.
Profile transitions stay forward-only; supported recovery uses same/newer package.
Trust boundary: local workspace operator is trusted; remote clients remain untrusted.

Risk: high (persisted preferences, authenticated mutation API and deployment).
Review lanes: general, architecture/repetition, scope/proportionality, risk/compatibility.
No retained roster exists (verified team list roster:null). Installed default
lead_reviewed catalog chooses reviewer purpose role reviewer: gpt-6-astra/xhigh,
read-only. Use this standalone fallback without editing source or nested agents.
Inspect all committed source, adjacent code, tests and docs; report concrete findings,
whole-branch history conclusion, migration conclusion and remaining test gaps.

## Review remediation supplement

Important reset gap from source-review-1.md is addressed by deriving noticeId from
existing canonical terminal authority, instead of a portal-wrapper reset callback.
The complete base-to-head series remains one amended unmerged unpublished commit.
Regression covers direct CLI-owner output and portal interruption after authority
publication. Focused checks passed again (2.213 seconds). Assess affected general,
architecture and risk lanes directly; previous scope review accepted the boundary
and this fix removes the additional reset mechanism. Final pin supplement follows.
