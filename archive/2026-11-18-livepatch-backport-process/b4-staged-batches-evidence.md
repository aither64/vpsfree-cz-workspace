# B4 ordered fix stages evidence

Date: 2026-11-18

## Scope and result

- Repository: `vpsfreecz/vpsadminos`
- Branch: `2026-11-18-livepatch-backport-process`
- Base and merge base with `origin/staging`:
  `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`
- Superseded published head:
  `805b72da52ddd8e01e4ef38af449c472d72deccf`
- Final published head:
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`
- The final branch is one amended logical documentation commit on the base.
  Relative to the superseded head, B4 changes only:
  - `docs/os/livepatches/process.md`: 17 insertions
  - `docs/os/livepatches/security-backports.md`: 5 insertions
- The complete base-to-head commit changes four documentation/process files,
  with 345 insertions. It contains no migration, schema, runtime, template,
  payload, kernel, producer or VM change from B4.

The new `ordered-fix-stages` subsection is the final subsection of Release
model, after the module-name identity rule and before Repository unit. The
security-backport handoff links to that anchor and distinguishes partial stages
from the first complete correction. No CVE is hard-coded.

## Checks

- `git diff --check`: passed before the amend; the committed tree has no
  remaining tracked diff.
- Focused anchor/link and surrounding-heading inspection: passed.
- `nix develop .#vpsadminos --command mkdocs build --strict`: passed; output
  was written to `/tmp/vpsadminos-b4-mkdocs.DIwj9N`. MkDocs reported only the
  three pre-existing informational unlisted-page notices.
- Required amend hooks in `nix develop .#vpsadminos`: passed:
  `Nixfmt`, `TextWidth`, `SingleLineSubject` and `TrailingPeriod`.
- The first ambient amend and push attempts were rejected before mutation by
  an unrelated Overcommit 0.71 installation. The repository's declared Nix
  environment used Overcommit 0.76 and the repository-local signed approval;
  the amend and exact leased push then succeeded with hooks enabled.
- Fresh remote lease before publication matched the exact superseded head.
  The force-with-lease updated only the feature branch. A fresh `ls-remote`
  after publication matched the final local head exactly.

GitHub Actions run `44364444274` (`Livepatch documentation`) was `in_progress`
for the final head at the final bounded check. The superseded-head run
`44358398336` had already completed successfully, so no superseded active run
required cancellation. Runtime CI monitoring is left to the exact session
lead; no duplicate observer was started.

## Preservation and handoff

- Untracked domain work under `os/livepatches/batches/6.12.113/2/` remains
  present and was neither staged nor committed. The whole worktree is therefore
  intentionally not described as clean; the two owned documentation paths are
  clean.
- B4 introduced no migrations and has no migration lineage. History migration
  is the single amended documentation commit: old head `805b72da...` was
  replaced by patch-equivalent prior content plus the two-file B4 addition at
  `f44b7c0bc...`.
- No merge to a default branch was requested or performed.
- Stable session portal:
  <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/>
