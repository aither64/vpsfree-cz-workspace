# vpsAdmin platform porting guide

## Final result

The operator approved integration after preview. Reviewer0 found zero issues, and canonical SSH confirmed the guide at vpsAdmin master `1f90d449d8ef5aebdbcd775ff27669bb1322d5d9`.

## Delivery

- Repository: `vpsfreecz/vpsadmin`
- Worktree: `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadmin-porting-guide`
- Branch: `2026-12-13-vpsadmin-porting-guide`
- Canonical base: `9c21bbc8c1a5905639bc5cd44c09d766a5445314`
- Documentation head: `1f90d449d8ef5aebdbcd775ff27669bb1322d5d9`
- Documentation tree: `6053681bbba1aeb0faa97831472aa32853c13d5d`
- Published ref: `refs/heads/2026-12-13-vpsadmin-porting-guide`
- Immutable URL: `https://github.com/vpsfreecz/vpsadmin/blob/1f90d449d8ef5aebdbcd775ff27669bb1322d5d9/PORTING.md#normal-port-procedure`

The final documentation range is the single commit
`9c21bbc8c1a5905639bc5cd44c09d766a5445314..1f90d449d8ef5aebdbcd775ff27669bb1322d5d9`.
It adds `PORTING.md` and links it from `README.md`, `docs/README.md` and
`AGENTS.md`. There are no migrations, generated files, pin changes, builds or
deployment effects.

The operator's preview revision adds both official release notes to the normal
procedure. It covers vpsAdmin module options, defaults and package interfaces,
and tells maintainers to evaluate and build configurations with the affected
services enabled on the target inputs. Existing vpsAdmin integration fixtures
and the deployment repository's `confctl ls` and `confctl build` own those
checks. The procedure requires reading evaluation warnings and build logs,
fixing port-related warnings and rerunning the affected checks. The pin,
fresh shell, gem metadata generation and packaged smoke steps retain their
commands. The real-consumer note remains conditional and short.

Only `PORTING.md` changed from `c73b60e`. The final range retains the three
unchanged entry-point links. Eleven Markdown targets and fragments resolved,
three unchanged shell examples passed `bash -n`, both official manuals served
their 26.11 release-note entry, and `git diff --check` passed. Ordinary commit
hooks passed with an advisory about commit-message line width. The exact
`c73b60e` lease succeeded. Canonical SSH verified the new feature head and
`master` at `9c21bbc8`, and the published Markdown bytes match the checkout.
The portal holds the final comparison. The preview awaits independent final
review and the operator's release to merge.
[Immutable preview](https://github.com/vpsfreecz/vpsadmin/blob/1f90d449d8ef5aebdbcd775ff27669bb1322d5d9/PORTING.md#normal-port-procedure)

## Earlier preview at c73b60e

The original published draft `980a1e2e46812e25ae145168652d9dd6f7a7c34b`
is retained by local branch `2026-12-13-vpsadmin-porting-guide-v1`. The final
preview at `c73b60e` was rebased onto canonical master after its dependency refresh and
published with an explicit force-with-lease requiring that exact old remote
head.

### Scope and accuracy corrections in that preview

The guide now leads with the ordinary supported procedure:

1. Select the intended upstream vpsAdminOS revision with
   `tools/update_vpsadminos_flake.sh`.
2. Leave any shell bound to the old input, clear `VPSADMINOS_PATH` and
   `VPSADMINOS_GEM_VERSION`, and enter a fresh `.#vpsadmin` shell.
3. Run the existing `nodectl` and `nodectld` metadata tasks, which also refresh
   their `libnodectld` prerequisite.
4. Review the generated locks and gemsets, then use the existing source
   isolation and focused service checks once for the final candidate.

Source inspection confirmed that the package Gemfiles pin only the vpsAdmin
application gems. The Rake tasks resolve OS gems from the selected source,
temporarily substitute path dependencies, restore each tracked Gemfile in an
`ensure` block, and normalize `Gemfile.lock` plus `gemset.nix`. The guide no
longer tells maintainers to hand-edit OS versions in package Gemfiles.

The alternate `--override-input` example, disposable checkout, artificial
mismatch matrix and expanded deployment runbook were removed. The only
consumer exception is a short note: when a real deployment intentionally uses
another vpsAdminOS or nixpkgs pin, build and check that actual locked host. Any
post-switch service, socket and RPC checks are scoped to a separately authorized
rollout and the running generation.

These changes resolve the original review's stale-shell, independent-nixpkgs
and deployment-scope findings. The updater wording also distinguishes the
single targeted flake input from its possible transitive lock-node changes.

### Verification of that preview

- All normal pre-commit hooks passed: Nixfmt, MigrationSpecs,
  VpsadminWebuiI18n and VpsadminApiI18n.
- Commit-message hooks passed with a non-blocking body-width warning.
- `git diff --check` passed for the committed range.
- All local Markdown links resolve, code fences are balanced and shell examples
  pass `bash -n`.
- The normal port procedure appears before the reference input table.
- Static source assertions confirmed the updater and Rake task names, stale
  environment behavior, tracked Gemfile restoration, application-only exact
  requirements and focused check links.
- Removed-procedure checks found no `--override-input`, disposable checkout,
  dry-activation or confctl instructions in the final guide.
- The worktree is clean, contains one documentation commit over canonical
  master, and the published remote ref resolves to the exact final head.

## Review and integration

The operator requested inspection of this revision before merge. The branch is
published for that inspection and any required documentation review. No merge,
release pin update, product test or rollout is implied by this delivery.
