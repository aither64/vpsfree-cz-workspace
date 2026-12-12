# Verification watcher assignment

Read /home/aither/.codex/skills/dev-session-monitor/SKILL.md and follow watcher
instructions only. Workspace guidance: /home/aither/workspace/ai/vpsfree.cz/AGENTS.md
and docs/agent-instructions/verification.md. Repo AGENTS in each worktree under
worktrees/2026-10-14-session-slug-quality. Parent completed committed final review
for runtime1853beb, workspace99a439de, configuration886da018.

Run exactly bash /home/aither/workspace/ai/vpsfree.cz/work/2026-10-14-session-slug-quality/verification-batch.sh
from workspace root, capturing combined output and exact exit status in
work/2026-10-14-session-slug-quality/verification-batch.log and result.json.
The script builds the generic and composed packages, runs compatibility fixture,
checks live model naming in private disposable portal state with a failing
initialization helper, and builds the aitherdev configuration. It does not deploy.
No edits, diagnosis, retries, acceptance, deployment or nested agents.
Stop and report any unexpected local Linux kernel build; cancellation is
explicitly authorized for the owned command only in that case. Otherwise let the
owned command finish even if quiet. Keep output bounded, preserve full logs and
return exit status, elapsed time, tested revisions and outputs. Catalog utility
verification_watcher is gpt-6-luna/low; native config is installed
share/dev-workspace/agent-teams/utilities/verification_watcher-low.toml with
catalog digest437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd.
