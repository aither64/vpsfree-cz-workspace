Fresh one-operation verification watcher, under dev-session-monitor SKILL.md.
Use same installed pinned utilities.verification_watcher and matching native config
as reporting-verification-brief.md: Luna/low, workspace_write, operation lifetime.
Do not reuse the prior utility. Do not edit source, diagnose, retry, approve,
reserve, deploy or merge, and do not delegate. Log only assigned verification.

Prerequisites for native lead to delegate: independent reporting-pins-review-report.md
accepted final one-commit consumer histories, and the existing runtime/CI watcher
is finished. Respect max_concurrent 1; do not overlap watchers.

Authorized related native/composed verification batch:
0. Cwd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-portal-untracked-files/dev-workspace/portal,
   exact runtime c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb:
   nix develop /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-portal-untracked-files/dev-workspace --command env LIVE_SWITCH_CODEX=/nix/store/jrsm1rzxm1ak23j1f2vn0lil9qgxblym-codex-package-0.163.0/bin/codex go test -mod=readonly -tags=live_switch_integration -run '^(TestNativeWorkspaceReportingWarmUpgrade|TestNativeProviderRouting)$' ./cmd/workspace-portal
   Full log reporting-native-check.log. These existing opt-in tests exercise the
   pinned actual native process and synthetic provider/member fixtures; ordinary
   package go test ./... excludes this tag. No actual live session is mutated.

Authorized related consumer build batch:
Workspace cwd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-portal-untracked-files/workspace
exact head e7ddc6d9617c4f67defc7ea73b038fb466ec6c84:
1. nix flake check --print-build-logs
   full log reporting-workspace-check.log.
2. nix build --print-build-logs --json --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-portal-untracked-files/reporting-composed-package .#default
   stdout reporting-composed-package.json, full stderr reporting-composed-package.log.

Configuration cwd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-portal-untracked-files/vpsfree-cz-configuration
exact head 4af2326ef5145ea9c0fdde26cbeb445d74b0dde4:
3. nix develop /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-portal-untracked-files/configuration-env --command env BUNDLE_PATH=/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-portal-untracked-files/vpsfree-cz-configuration/.gems confctl build cz.vpsfree/machines/aitherdev
   full log reporting-system-build.log.

These are preparation/build/check commands only; no activation, coordinator
preparation, reservation or integration is requested. No source mutations are
expected. Kernel discovery and native generated ignored build state are allowed
only as part of confctl build. Stop only the exact owned build if unexpected
local Linux kernel compilation starts and report evidence; no generic quiet
output timeout. Preserve exact command statuses, elapsed, complete logs and JSON
outputs, run identities and final store paths. Return compact status in
reporting-consumer-verification-result.json. Do not retry failures; notify parent.
