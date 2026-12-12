---
lifecycle: archived
---

# 2026-09-17-config-shell-ignores

## Status

Completed and merged. Remote master and the retained feature branch both point
to 4d323d24313c90992d9e5ff815ef567c1bb24b8e, verified with git ls-remote.
All seven approved configuration worktrees are clean after removing exactly
15 generated directories containing 19 files. Their branch heads, indexes and
all file metadata outside the removal set are unchanged. No session was
archived, stopped, or otherwise changed; no deployment was needed.

No process session existed initially; created this initiative with dev-session
start --no-codex --no-attach. The user authorized master integration, targeted
generated-directory removal, and one general review. All sessions remain open.

## Evidence and next actions

Planning traced the files to confctl revision
7bee58a52372b95c2198ce3f2a719807a3c2c66b, nix/flake/mk-config-devshell.nix.
All seven .bin directories contain the same Bundler-generated rubocop binstub;
all .bundle directories contain only config with BUNDLE_PATH and BUNDLE_BIN
pointing to their worktree. The one .rubocop_cache contains five empty JSON
arrays under RuboCop's cache-key directories. No tracked files or symlinks were
found in these directories. The proposed rules explain all untracked files.

Configuration commit: 4d323d24313c90992d9e5ff815ef567c1bb24b8e over base
f01bd80413532e21d7e981ec25b3b8e4c8ed0c0c. Only .gitignore changed.
The Luna/low watcher completed real Nix shell initialization in 57 seconds;
dependencies, three ignore matches, diff whitespace and tracked-change checks
passed. Unrelated, nested and tracked paths remain visible. Overcommit's
pre-commit and commit-msg hooks passed; the latter gave only a 72-column
advisory for a body line within the repository's 80-column limit.

One gpt-6-astra/xhigh general reviewer checked the committed diff and one-time
cleanup allowlist, per the user's reduced-review instruction: no findings.
Risk was low for the project change, with explicit attention to deletion scope
in the operational cleanup. No specialist passes or reruns were needed.
See review-packet.md and review-general.md.

Captured the exact portal comparison before integration. Published the feature
branch and fast-forwarded a fresh detached target worktree from f01bd804 to
4d323d24; target status and ignore checks passed before pushing master. Removed
only that newly created temporary integration worktree afterward. The separate
pre-existing temporary merge worktree remains untouched. The only configured
GitHub workflow is scheduled/manual Daily update, so these pushes start no CI.
No long integration test or host build is applicable to these ignore rules.

cleanup.py first revalidated the full allowlist, then rechecked each target
immediately before removal. cleanup-result.jsonl records the seven preserved
heads and exact file/directory names. Postchecks verified unchanged non-target
file metadata, index and HEAD plus clean Git status. There is no remaining task.

## Repositories and documentation

- vpsfree-cz-configuration: branch 2026-09-17-config-shell-ignores, planned
  worktree worktrees/2026-09-17-config-shell-ignores/vpsfree-cz-configuration;
  retained and clean, feature branch published and merged.
- Root .gitignore comment owns the lasting rationale. The reusable diagnosis
  and hook-recovery lesson is in
  notes/vpsfree-cz-configuration/2026-09-17-confctl-shell-artifacts.md.
- Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-17-config-shell-ignores/

## Operational notes

Noninteractive dev-session start without a goal file was refused before
creation. --no-codex creates tracking and a portal session without starting a
duplicate conversation. Shared master has many unrelated dirty records; stage
only this initiative's paths. Root repository declares no hook framework.

Initial worktree add created the checkout but the existing post-checkout
Overcommit hook lacked its fresh worktree's gems and exited 78. Nix shell
initialization installed the declared dependencies; retrying dev-session
worktree add recovered registration without recreating or resetting anything.
No hooks were disabled. Cleanup preflight initially assumed JSON-quoted YAML
values; it was corrected to recognize only the exact expected paths in bare,
single-quoted or double-quoted form, then passed without removing anything.

A feature push from the bare repository failed because Overcommit's pre-push
hook needs .overcommit.yml in a working directory. Retried from the initialized
configuration worktree inside nix develop; feature and integration pushes
passed with hooks enabled. Initial tracking commit: 0dd9264. Final tracking
updates and artifacts remain uncommitted under the workspace's short-session
tracking cadence; no additional tracking-only checkpoint was made.
