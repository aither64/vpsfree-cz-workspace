# Provider switches and monitor state

Restore `codex-lb` for every worker in the nixpkgs 26.11 and Snajpagent portal
integration sessions. Fix the current provider-fork path in dev-workspace so an
independently retained monitor cannot occupy the workspace's switch slot.

Provider forks keep exact readiness, submission, and ancestry checks on the
workers they replace. Monitor utilities keep their original native threads,
provider, and receipts. Delivery or recovery tied to a replaced lead keeps its
existing identity fence. Legacy operations that stop or restart a runtime keep
their monitor checks. No change to persisted schemas is planned.

Verify ordinary fork capture, source rechecks, and recovery with a retained
unresolved monitor. Verify both live rosters through the worker-provider API.
Deploy matching workspace runtime and aitherdev configuration if needed.
