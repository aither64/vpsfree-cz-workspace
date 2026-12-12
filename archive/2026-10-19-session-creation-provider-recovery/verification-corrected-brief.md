# Corrected verification utility

Read verification-brief.md for mandatory guidance, installed Luna/low/native
policy, ownership and constraints. This is a fresh operation; read
verification-environment.md before running. No source changed from independently
accepted runtime 3c0b459. Own only verification-corrected.log and
verification-corrected-result.json. Use Python subprocess argv with no shell;
/bin/bash is absent. Capture real exit status and elapsed time for each command,
stop at the first failure, report bounded output and keep any live work owned.

CWD runtime worktree /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-19-session-creation-provider-recovery/dev-workspace.
Ensure the path below for absent-provider-catalog.json does not exist; do not
create it. Run exactly:

1. `nix develop --command env TMPDIR=/tmp DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-session-creation-provider-recovery/absent-provider-catalog.json go -C portal test -mod=readonly ./...`
2. On success: `nix develop --command env TMPDIR=/tmp DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-session-creation-provider-recovery/absent-provider-catalog.json PORTAL_BROWSER_TEST=1 NODE_PATH=/nix/store/5cwkzbaxg65vbbnjvz05w8jm9m9kbam7-playwright-test-1.61.1/lib/node_modules PLAYWRIGHT_BROWSERS_PATH=/nix/store/bcf8w1529mgspizwjsp3iwvaq26plrgj-playwright-browsers go -C portal test -mod=readonly ./internal/web -run ^TestNewSessionSettingsBrowser$ -v -count=1`
3. On success: `nix build --json --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-session-creation-provider-recovery/candidate /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-19-session-creation-provider-recovery/workspace#packages.x86_64-linux.default`

Record exact runtime and workspace heads (workspace 0d4c31cf118cd7cae2aad02a24acf0067a67d8f1),
candidate store output and all command statuses. Unexpected local kernel build:
stop owned command and report. No retries, diagnosis, source edits, approvals,
activation/deployment or nested agents. Do not poll CI. This is local verification.
