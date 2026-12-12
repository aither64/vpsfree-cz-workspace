# Verification utility

One operation on committed runtime 3c0b459a4c1aee818d001c10404df121bfe27630.
Review final-review.md accepted all lanes. Read /home/aither/.codex/skills/dev-session-monitor/SKILL.md,
workspace AGENTS.md, docs/agent-instructions/verification.md and runtime AGENTS.md.
Installed full-access utility is gpt-6-luna/low, catalog digest
ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376,
native TOML share/dev-workspace/agent-teams/utilities/verification_watcher-low.toml
under selected /nix/store/a5dcgj4hxcf6q87agjnpp20ls9jn004d-dev-workspace-0.2.0.
Do not edit source, diagnose, retry, approve, deploy or spawn agents.

CWD /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-19-session-creation-provider-recovery/dev-workspace.
Execute exactly this argv through Python subprocess with no shell wrapper (this
host has no /bin/bash). Capture combined output in verification.log and preserve
real exit, elapsed seconds and exact head in verification-result.json under this
brief's tracking directory. Report a bounded failure excerpt or success. Stop
on failure; never accept a later chained command as the overall exit status.

1. `nix develop --command go -C portal test -mod=readonly ./...`
2. Only if 1 succeeds: `nix develop --command env PORTAL_BROWSER_TEST=1 NODE_PATH=/nix/store/5cwkzbaxg65vbbnjvz05w8jm9m9kbam7-playwright-test-1.61.1/lib/node_modules PLAYWRIGHT_BROWSERS_PATH=/nix/store/bcf8w1529mgspizwjsp3iwvaq26plrgj-playwright-browsers go -C portal test -mod=readonly ./internal/web -run ^TestNewSessionSettingsBrowser$ -v -count=1`

Unexpected local kernel build: stop the owned command and report. Otherwise no
timeout cancellation: keep ownership through actual completion and report status.
Do not rerun the failed earlier wrapper or change commands to work around failures.
