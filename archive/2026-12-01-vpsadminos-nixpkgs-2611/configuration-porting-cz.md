# CZ configuration release-porting guide

Reviewer0 found zero issues in the original published range. The operator
approved both configuration guide merges. The lead merged the refreshed feature and verified canonical master at
`be6f933def9d514deffed347113f5cd130c23545`.

## Patch-equivalent refresh, 14 December 2026

- Reviewed range `4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6..5a41a3b102783424ce49390ada9bbe7514683848`.
- Refreshed range `ff3d977f499559f6d758a126f46fdda8f1be6958..be6f933def9d514deffed347113f5cd130c23545`.
- Refreshed tree `2c50e3a0494e85b35961130306c2d1df5b5de9ab`. The original head is retained at
  `refs/session-backups/2026-12-01-vpsadminos-nixpkgs-2611/configuration-porting-cz-5a41a3b1`.
- `git range-diff` marks the one commit equivalent. The full binary diffs are
  byte-identical and have stable patch ID `f548326df4f354bce61180ce09f0d2947e65bdf5`.
  All three final docs blobs match the reviewed head. One docs commit, no migrations.
- The four incoming master commits do not touch the guide, its navigation,
  local runbook links, machine examples, repository instructions or `flake.nix`.
  The incoming lock updates the vpsAdmin service provider to `28a89129`,
  WebUI to `7d5866a2` and dev workspace to `9165a8b4`. The documented
  follows, Nixpkgs and vpsAdminOS roles, and Confctl pin are unchanged.
- Rebase used the pinned shell with normal hooks. `git diff --check`,
  the Operations index, parsed MkDocs navigation, both local runbook links,
  all four external links and all four shell examples passed.
- Native Confctl channel listing and read-only machine-key and effective-input
  evaluations passed for the Prague proxy and staging node1 on the refreshed
  lock. The proxy now selects the incoming provider revision through the same
  role. No system builds or production actions.
- Fresh canonical SSH proved master at `ff3d977f` and the feature at
  `5a41a3b1`. The pinned-shell push used an exact feature-only lease.
  Canonical SSH then verified feature `be6f933d` and master still at
  `ff3d977f`. The session portal recorded the exact refreshed range after
  the session lock cleared. This record and the backup ref preserve the
  original comparison. The lead independently reconstructed the refreshed
  tree and accepted equivalence in the session state.

[Refreshed immutable guide preview](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/be6f933def9d514deffed347113f5cd130c23545/docs/operations/porting.md)

## Original review and publication

Published for independent review in `configuration-porting-cz`, branch
`2026-12-13-configuration-porting-guide` of `vpsfreecz/vpsfree-cz-configuration`.

- Base `4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6`.
- Head `5a41a3b102783424ce49390ada9bbe7514683848`.
- Tree `7b3dc964ef12025b24df7a7595ffea088c9fc6dc`.
- One commit, `docs: document porting to a new NixOS release`. The diff adds
  `docs/operations/porting.md` and links it from `docs/operations/README.md`
  and `mkdocs.yml`. No migrations, dependency updates or intermediate commits.

The operator guide follows the existing Operations navigation. It links both
release manuals and both provider porting guides. It uses the Prague proxy and
staging node1 to explain effective inputs, reading current release branches
from `flake.nix`, targeted refresh vs. release-branch switch, and selective
evaluation, build and service checks. Rollout and recovery use existing
operations runbooks.

## Quick checks

- The pinned Confctl shell passed `bundle check`. Native channel listing and
  updater help matched the documented commands. The pinned package source and
  previous stable input update show why a changed declaration needs the
  root-input updater. Source checks cover the carrier name, `confctl build`
  selector, `confctl.toplevel.<key>.drvPath` and dry-activation semantics.
- Read-only Nix evaluation resolved both exact examples through
  `confctl.machineKeys` and `confctl.inputsInfo`. Proxy selected
  `nixpkgsStable`, `vpsadminosOsStaging`, `vpsadminServices`; node1 selected
  `nixpkgsStaging`, `vpsadminosStaging`, `vpsadminStaging`. Nested follows
  were checked in `flake.nix`.
- Both manuals and the two upstream guide contents returned HTTP 200.
  Local links, Operations index and parsed MkDocs navigation passed. All four
  shell examples passed `bash -n`. The commit's range passed
  `git diff --check` and ordinary pre-commit and commit-message hooks.
- No target-system evaluation/build, MkDocs site build, lock update, service
  operation, or deploy was run. The checks are scoped to this docs change.

Canonical SSH verified feature absence and exact master before pushing with
an absent-ref lease. Post-push SSH advertised the exact feature head and
unchanged base on master. The ambient push hook failed to find its bundle;
the guarded retry in the pinned shell succeeded with the hooks enabled.

The lead captured the exact base-to-head comparison in the session portal.

[Immutable guide preview](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/5a41a3b102783424ce49390ada9bbe7514683848/docs/operations/porting.md)
· [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
