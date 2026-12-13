---
lifecycle: archived
---

# 2026-11-20-nixos-channel-fix-status

## Status

Merge paused after upstream recheck. Current `master` already uses published `nixos-26.05` revision `ab5c18fdedfc8f9bbc9d773f10a540790e2787a7` with the PHP fix. `release-26.05` moved to `9c8ac75f6a3f4d27095bdf875f7c5461cb67013b`, but still has Ruby 3.4.12. The reviewed [feature branch](https://github.com/vpsfreecz/vpsfree-cz-configuration/tree/2026-11-20-nixos-channel-fix-status) was not merged; no deployment was run. The updated `dev-session` package (`gh680l33jv55f0pxnfi4sca1nmjcavl4`) passed Pi validation and registered the worktree. The post-checkout Overcommit hook initially exited 78 because the ambient shell lacked locked Ruby gems; setup and hook replay in the repository's Nix shell passed.

- [x] Checked published `nixos-26.05`: `3457b69ac4aba6d9ea9a743370af160fb502db29` lacked both fixes.
- [x] Initial `release-26.05` check: `42c043a7e428a1f2097b62683609383288601b53` includes #590478; Ruby #590275 remained on `staging-26.05`.
- [x] Accepted the [one-time pin brief](design.md). Its shell snippets passed syntax checks; the update commands were not run.
- [x] Generated and verified the one-time confctl pin; `ff60ed75c770e896e072b6cded9ffb414a1fa69a`.
- [x] Independent final review of the exact one-commit range.
- [x] Published the reviewed feature branch over SSH and verified its remote head.
- [x] Merge approved for `vpsfree-cz-configuration:master` by user message `13ac50b7` (2026-11-20 20:43:38 UTC), “ok. merge it and tell me which systems from vpsfree-cz-configuration should be deployed”. Approval is for the reviewed branch in this repository only, not deployment.
- [x] At 20:45:47 UTC, rechecked `release-26.05` and the published channel. Both contain PHP #590478; neither contains Ruby #590275. Staging still reports Ruby 3.4.13.
- [ ] Merge withheld pending confirmation: the PHP-only purpose is already satisfied on `master`; no repository claim was acquired or default-branch mutation performed.
- [x] Identified seven managed PHP systems and verified the selector against the exact master build plan and machine inventory. The command is in [design.md](design.md#php-rollout-from-master). No deployment was run.

| Package | Owner | Dependencies / acceptance | Status |
| --- | --- | --- | --- |
| Confirm exact release target, channel mapping, and checks | architect0 | Read-only preflight | Accepted; confirmed PHP fix and pin mapping |
| Generate and verify the one-time pin | implementer0 | Initial tracking commit `70943271f`, registered worktree, accepted brief, and restored hooks | Accepted; one generated commit, clean worktree, quick checks passed |
| Independent final review | reviewer0 | Complete committed range and quick checks | Accepted; no blocking or important findings |
| Publish reviewed feature ref | implementer0 | Exact reviewed head; SSH; native hooks | Accepted; pushed at 19:47:38 UTC and independently checked remote head and unchanged `master` |
| PHP rollout inventory and selector | architect0 | Read-only; exact master `85e4667d`, patched `nixpkgsStable` | Accepted; seven matched systems, no deployments |

## Independent final review

High-risk downstream host input/security change, although the generated lock diff is mechanical. `reviewer0` (saved `gpt-6.2-sol`, `xhigh`) completed general, scope/proportionality, and risk/compatibility review on `85e4667d998192fc2565a3f3324f2be062861de9..ff60ed75c770e896e072b6cded9ffb414a1fa69a`. The reviewer confirmed one stream, one commit, no obsolete history, no migrations, and no project docs changes needed. Advisory: use these current records for handoff; when routine updates resume, the existing `--forward-only` policy should advance only once `nixos-26.05` contains the exact pin and PHP fix. Same-series pin is not PHP-only; fleet build/runtime or live rollback compatibility was not tested. Separate approval and target verification would be needed before any live rollout.

## Migration bug report

Prepared [the worktree-registration bug report](pi-worktree-registration-report.md) for `2026-11-11-pi-codex-migration`. User message `1b57aeec` explicitly requested that delivery. The supported `communication allow` command returned `workspace-portal: session has no available lead`, so no message was sent or queued. The report is available in this session's Files for manual handoff. On retry with the updated package, worktree registration completed and the read-only `communication list` command returned an empty grants list without error. Cross-session `allow` and delivery were not retried.

## Repository and scope

Only `vpsfree-cz-configuration` is in scope. Do not change `vpsadminos-org-configuration` or the normal `nixos-stable` source. Earlier exact-branch merge approval is recorded above; upstream catch-up made the branch unnecessary for PHP before any merge. Deployment is not authorized.

- Configuration branch `2026-11-20-nixos-channel-fix-status`, base `85e4667d998192fc2565a3f3324f2be062861de9` verified against fresh `origin/master`, worktree `worktrees/2026-11-20-nixos-channel-fix-status/vpsfree-cz-configuration`. Baseline `nixpkgsStable` is `ab5c18fdedfc8f9bbc9d773f10a540790e2787a7`.
- In the Nix dev shell, frozen Bundler setup, `bundle check`, and the native post-checkout hook passed. The first confctl attempt timed out while Nix ingested the GitHub archive and left the branch untouched. Read-only `nix flake prefetch` warmed the exact archive and verified the selected hash and timestamp; the generation then succeeded.
- `release-26.05` tip at generation (19:38:54 UTC): `bd60fa8834296ee6e90c96907c9a858ece91b4b7`; upstream compare verified it is 83 ahead and 0 behind the PHP #590478 merge `69467f449339164b3f036b1dfa27b1b0c5e38925`. Whole range contains one generated pin commit and no migrations, deployed revisions or superseded work.
- Quick checks passed: native post-checkout replay, Overcommit pre-commit and commit-message hooks, diff whitespace, sole commit and changed file, exact `confctl inputs ls --json nixpkgsStable` revision, unchanged original branch and complete lock graph except for the stable node's revision, hash and timestamp. No fleet build or deployment; the repo's Actions workflow is a scheduled/manual `master` updater, not feature-branch CI.
- Ambient push failed before publication because Overcommit could not load its locked gems. Push from the original dev shell pinned to base `85e4667d998192fc2565a3f3324f2be062861de9` passed with frozen Bundler and the native pre-push hook. Fresh SSH reads verified feature head `ff60ed75c770e896e072b6cded9ffb414a1fa69a` and unchanged `master` at `85e4667d998192fc2565a3f3324f2be062861de9`.
- In the configuration repository's Nix development shell, use `confctl inputs channel set --commit --no-changelog nixos-stable nixpkgs "$REV"`. The mapping is `nixos-stable` → role `nixpkgs` → `nixpkgsStable`. Only the `flake.lock` revision, hash and timestamp of that node should change; its original ref must remain `nixos-26.05`. No project documentation needs updating for a one-time pin.
