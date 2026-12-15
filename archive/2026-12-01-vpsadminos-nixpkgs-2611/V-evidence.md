# V: release identity and source gem metadata

Owner implementer0; package V accepted under the architect's sufficient brief.
Current boundary: three V commits completed with normal active hooks; recovery
window released after exact foreign index/working-state restoration proof. No V
staged or dirty paths remain. The deferred H-dependent OS evaluation gate is
closed by the scoped result below. Global final committed-head freshness remains
whole-port evidence; this is not branch readiness or integration approval.

## Source draft

Base/current HEAD: `dbd38e95490e319f0042302c1baac101c5b490b8` in the current
session's `vpsadminos` worktree. Applied the existing version target rather than
transplanting the prior port's generated metadata:

```sh
nix develop --no-write-lock-file --command make version VERSION=26.11
```

Exited 0. Exactly 25 expected identity/man-header/example files changed. The
target made no changes in README.md, setup.md or workflows, and did not alter
historical guest examples/state defaults. The osvm man header's original date
remains as selected by the existing target; no version-target refactor is in V.

Updated all twelve `os/packages/*/Gemfile` exact local requirements from 26.05.0
to 26.11.0. Generation status below supersedes the earlier source-only draft.

PORTING.md draft corrects its source-gem procedure: local source and locked
dependency inputs, canonical Gemfile requirements, forced regeneration including
directory-named targets and osctl-env-exec, no build ID/upload, separate
subject-only metadata commit, and source/normalized-lock/gemset consistency.
The lead owns the required writing pass before commit.

Lead applied the first source-gem prose pass. Architect0 then accepted the
focused adjacent corrections: operator-selected primary branch remains selected
when a new channel appears unless the port plan changes it; branch existence
does not establish official-release/build/cache status; module exports live in
`nix/flake/outputs.nix`; stable/latest tags require official-release confirmation
and matching template builds. [V-porting-prose.patch](V-porting-prose.patch)
contains the final focused doc draft for the lead's last prose pass. PORTING.md
will remain a separate logical docs commit.
The lead applied the final prose pass and cleared it for commit; no further
writing pass is needed unless facts/prose materially change.

[V-source-draft.patch](V-source-draft.patch) captures the owned 38-path draft.
Static draft checks passed: thirteen source version.rb constants plus
osctl-env-exec's gemspec are 26.11.0, all twelve local Gemfile direct requirements
are 26.11.0, and `git diff --check` passes on V-owned paths.

## H0 receipt and generation environment

H0 handed off a settled root lock with no further writes pending: primary
`release-26.11`, locked `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`,
NAR `sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`, lastModified
`1796113894`. Independently read the lock and confirmed its SHA256
`a127b098c2b28f412722c5114e1d89f0d9295785d4acd0d9311eaa9691825a9c`.
H0's `.gems/h0-evidence/semantic-delta.json` proves only the primary node changed;
the source generator's netlinkrb/ruby-lxc inputs remain unchanged.

The candidate default-shell evaluation initially failed because G's new imported
historical input file was not Git-visible. G completed a lead-owned add-N window;
evaluation then passed, yielding
`/nix/store/jvc61vcizlvyn2di31nci8m6fdphqgk3-vpsadminos.drv`.
Its dry-run needs twelve builds (including Nix functional tests, Nix, Ruby and
LXC) and 349 fetches. No candidate shell build was launched.

For metadata tools, reused the exact P2/base declared shell
`/nix/store/da2hwv3vi1gm7wg6hy56g70mpgy3lxa4-vpsadminos.drv`. Its derivation
had been collected; exact-base `git+file:` evaluation at `dbd38e954` recreated the
same derivation without builds. Entering it succeeds with Ruby 3.4.12. This is a
metadata-generation tool environment, not target Ruby 3.4.13 runtime evidence.
The current source generator still consumes H0's settled project lock.

`V-gems.log` and `V-gems-status.json` own the single invocation:

```sh
nix develop /nix/store/da2hwv3vi1gm7wg6hy56g70mpgy3lxa4-vpsadminos.drv \
  --command make -B gems
```

Fresh native-only watcher uses the installed package's `gpt-6-luna`/low utility
policy (catalog `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`)
to observe that existing run. Parent owns interpretation and follow-up checks.

## Generated result and checks

The single generator batch exited 0 in 157.463 seconds. Watcher and parent tool
session joined; no command remains running. Generation included all twelve
package sets and final nixfmt. Its resolver incidentally updated exporter puma
8.1.3 to 8.1.4 and image curses 1.6.0 to 1.7.0, io-console 0.8.2 to 0.9.5,
json 2.19.8 to 3.2.0 and reline 0.6.3 to 0.7.0. None was needed for the source
version change. Restored only those current-base external spec/gemset entries
and hashes in the four affected owned output files; no generator/helper change.

Initial `V-consistency.log` retains the failed gate that caught external drift.
Final [V-check.py](V-check.py) compares actual loaded source gemspecs (14), all
canonical Gemfiles (12), normalized lock specs/sections, and evaluated structured
gemsets against `dbd38e954` with only local source versions changed. It allows
the generator's spec sorting, while preserving all section content, dependency
constraints, third-party versions/hashes/metadata, source normalization and Ruby
line. It exited 0: [V-consistency-final.log](V-consistency-final.log).

The same exact P2 tool shell passed `nixfmt --check os/packages/*/gemset.nix`.
`git diff --check` passes on all 62 owned paths. Exact patch and inventory:
[V-ready.patch](V-ready.patch), [V-ready-inventory.log](V-ready-inventory.log).
Logical split is 25 source identity/man/example files, 36 package metadata files,
and PORTING.md separately. See the later commit-window checkpoint for index state.

Prior-port provenance: reworked version owner `37459feea82bf5c0467a7cce5820747431bdbb83`,
generated owner `f32af769c45e322d33b31a941600a0da7276ca9a` and documentation owner
`003431a401ec887e197cd4a6e8e022ab659bb668` against the newer base. This is semantic
reconstruction with current dependencies/dates and corrected split-flake docs,
not a claim of patch identity or reuse of old build evidence. No migrations,
behavior change, retired path, repeated pin stream or source-generator refactor.

## First commit-window checkpoint

Lead accepted ready evidence and granted V's short staging/three-commit window
after H's explicit release. H released its add-N-only operation; V recorded all
foreign index entries including modes/OIDs/stages/flags, staged exactly its 25
source identity files, and verified the staged set and whitespace.

The exact retained declared shell/private hook commit attempt exited 1 before
checks: Overcommit could not prepare its environment because Git reported
`Entry 'image-scripts/images/nixos-26.11-impermanence/build.sh' not uptodate.
Cannot merge.` The foreign intent-to-add entries conflict with its temporary
unstaged-change handling. No bypass or repeat was attempted.

Read-only reconciliation in `.gems/V-commit-evidence/source-hook-refusal-state.json`
confirms HEAD remains `dbd38e95490e319f0042302c1baac101c5b490b8`; precisely the
25 owned source paths remain staged; all non-V index entries/OIDs/modes/stages/
flags equal the pre-window snapshot, including all nine H/G intent-to-add entries.
The retained `refs/stash` is unchanged at
`e1e5d9c877be155390bdd6c47ab508879323c815`. Full command/error is
`.gems/V-commit-evidence/source-commit.log`. No command remains running.

Lead report `e5c968b6-3d25-4120-aacd-42da04f1e7fb` requests sequencing direction
for ordinary recovery: briefly remove only foreign add-N flags without changing
bytes, run normal required hooks/commits, then restore exact flags and verify
preservation. H/G Git-flake checks needed to pause during that visibility gap.
The completed authorized recovery below supersedes this halted checkpoint.

## Completed recovery and commits

The lead paused all checkout readers/writers and granted one narrow recovery
window. Recorded 2,456 foreign logical index entries, 49 foreign working paths
including nine intent-to-add files and the untracked K patch, and the prior stash
in `.gems/V-commit-evidence/recovery-before.json`. Removed only those nine intent
entries with path-scoped `git update-index --force-remove`; working bytes were
unchanged. No manual stash, broad reset/clean or hook bypass.

Three normal commits ran in the exact retained declared shell with the accepted
private hook path. Each staged set and committed path set was verified:

| Logical owner | Exact head | Paths / hooks |
| --- | --- | --- |
| Source identity | `e6d6a41c564b26d57fdcfba5e3c24fefbbb926b2` | 25; KernelEntryCorrectness/RuboCop and commit-msg hooks passed |
| Generated metadata | `34474c1fb0b5551d50cabb8543175dabf7035ba7` | 36; Nixfmt/KernelEntryCorrectness/RuboCop and commit-msg hooks passed; subject-only verified |
| Porting documentation | `33869d76bc42a33fd4dbb0d745f6d5dda6d7d711` | PORTING.md only; KernelEntryCorrectness and commit-msg hooks passed |

Docs TextWidth emitted warnings for two body lines over its advisory 72 columns;
all message lines satisfy the repository's 80-column limit. No hook failed in
this recovery window. Exact command/results are in
`.gems/V-commit-evidence/{source-recovery,gems,docs}-commit.log`.

Restored the exact nine intents with path-scoped `git add -N`. Final
`.gems/V-commit-evidence/recovery-final.json` proves every foreign logical entry,
OID, mode, stage and flag equals the before snapshot; all 49 foreign working
paths, bytes and modes equal; untracked K patch SHA256 remains
`a469999ebf58f712a26759938c7893ba28b1182b765ee1a29d1e3f9f05ab8269`;
prior stash `e1e5d9c877be155390bdd6c47ab508879323c815` is unchanged. No staged
contents or V-owned dirty paths remain. All hook/tool commands completed.

Reported and released the checkout/index window immediately. The lead resumes
peers; V did not resume them. No push/rebase or other committer was used. Exact
final V head is `33869d76bc42a33fd4dbb0d745f6d5dda6d7d711`; correction report
`53e311d2-a7f5-4db4-b781-55faec9b4a2d` fixes a mistyped suffix in the first
completion message. The on-disk receipts always contain the correct SHA.

Lead accepted the exact heads, normal-hook results and restoration proof, then
released H/G/K's checkout pause. No unchanged consistency rerun is needed. V
remains behind the explicit H-dependent OS evaluation/final source receipt gate;
no branch-readiness or capacity claim is made.

### Reusable Overcommit/add-N lesson

Intent-to-add makes new files visible to Git-flake evaluation but can prevent
Overcommit's ordinary unstaged-change stash/setup from applying. An index-only
pause is insufficient: hooks temporarily stash all foreign unstaged tracked
edits, so every owner must pause checkout reads, writes and checks first.
Within the lead's exclusive recovery window, snapshot logical index entries,
working bytes/modes and prior stash; remove only known add-N entries without
changing bytes; run normal required hooks; restore the exact intents and prove
index/working/stash equality before releasing the checkout. Do not bypass hooks
or introduce broad manual stash/reset/clean operations. This is a coordination
lesson, not a source-tool or framework change.

## Final package acceptance

Lead supplied H's actual OS evaluation result, with IFD disabled, in the current
source scope:

```text
/nix/store/lsy35898s49i9ld3jjlig0zigz8714h6-vpsadminos-system-vpsadminos-26.11.git.33869d7-dirty.drv
```

The selected lock is unchanged. This is a passing evaluation against the current
dirty whole-port source at V head `33869d76bc42a33fd4dbb0d745f6d5dda6d7d711`,
not an exact final committed whole-port derivation, successful build or runtime
claim. No new run was made by V. Lead explicitly closed V's deferred OS gate and
accepted the committed source versions, generated metadata, documentation and
unchanged checks. V is accepted; capacity is available after this retention.
No next package is assigned.

## Whole-port follow-up and ownership

- Global final committed-head derivation/input freshness remains whole-port
  pre-review evidence, separate from the closed V package gate.
- Exact heads/paths/checks, prior-to-new owner provenance, no-migration conclusion
  are supplied above. Lead owns acceptance, final review packet and whole-branch
  history/order assessment after H/G/K commits.

Source edits are disjoint from G; V owns image-scripts/README.md, G owns guest
docs and paths, H owns root flake files. Source-session resources and logs remain
untouched. This package has no integration, deployment, image publication or
lifecycle authority.
