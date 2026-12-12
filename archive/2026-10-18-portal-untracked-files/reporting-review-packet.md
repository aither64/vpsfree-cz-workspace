# Final review: reporting live-switch regression

User: "ok, so we must fix that regression and make sure it doesn't happen again".
Original file-access feature is merged/deployed/accepted and reservation released;
see finish-result.json. This is related follow-up final review, not a rubber stamp.

Read mandatory-change-review SKILL.md and all four lane references in full;
read applicable workspace/repository guidance and owning docs. Same independent
reviewer /root/final_review, retained Astra/xhigh. High risk: host live package
transitions and mixed-generation daemon contracts. Trusted local operator boundary
per repo AGENTS.md; remote caller identity and tool-policy checks remain important.

Exact full new branch range in /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-portal-untracked-files/dev-workspace:
c1c620f91a04a70d599d208953b412a466981999..cf1b328a4e45733d54a93423c48a17ce54b67e8c
One commit "host: preserve Codex across reporting package updates". Its parent is
already merged/deployed file-access head, so preserve that supported history.
No migrations, pin update streams, abandoned approaches or generated dependencies
in this new range. Companion consumer pins are currently still original merged
runtime; later mechanical updates are expected. Workspace/config unchanged here.

Design brief: appended section in design.md. Host owns classification of running
startup semantics. Exact argv equality incorrectly classifies the application
store path in policy-1 reporting command as restart. Both policy-1 MCP processes
already resolve selected profile dev-session per report. New code permits only
this path difference after validating both complete argv against own package and
the same authorities/tool settings. Other args/policy/capacity/native executable
and live-switch checks remain. Actual launch marker is preserved; only inventory
refreshes. No serialized format, schema or RPC changes. Rollback remains readable,
but an old host can again require idle. Initial reporting installation still
requires ordinary restart. Selected predecessor host still has strict comparison;
assess supported candidate upgrade/recovery route before any deployment claims.
Do not design a bypass around coordinator or active-session checks.

New full-switch test uses realistic per-package MCP argv with active lead/member
fixtures, verifies no quiescence/restart/restoration and unchanged launch marker.
Negative tests cover state/workspace/profile, required flag, enabled tool,
approval mode, reporting-policy change. Existing tests cover initial reporting,
changed native executable/capacity, missing marker and legacy policy. Focused
checks passed: reporting-quick-checks.log (11 tests /124 assertions), ruby syntax,
git diff --check. Full packaged suite follows accepted final review.

Documentation changed: docs/workspace-portal.md and docs/team-reporting-upgrade.md.
README links already expose both. Technical changes/documentation/tests belong
with their inseparable fix. No new process/protocol/launcher abstraction added.
The source contract provider is generic dev-workspace; consumers are workspace
nested runtime and configuration devWorkspace host module pin. Evaluate all four
lanes, whole new branch history and migration lineage. Write independent findings
and final conclusion to reporting-review-report.md. Do not edit source.

The final head also updates the Go registration comment and tests rejection of
a foreign reporting command path. reporting-negative-checks.log: 2/19 passed.
