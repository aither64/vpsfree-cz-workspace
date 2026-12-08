# R1 implementation evidence

Status: implementation and quick checks complete; lead owns final review and
approved integration. No lifecycle action or application deployment performed.

## Revisions and publication

- Branch: `2026-12-07-build-data-retention`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-build-data-retention/workspace`.
- Registered initial base and current shared master:
  `6d31a5b736e5e23742e2fc5269c5f9a641724277`.
- Exact final head: `91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6`.
- `git fetch origin` and `git rebase master` passed; rebase required no changes.
  Fetched origin/master: `96e311df211875837d9911b40734845aa96a3fe4`.
- SSH push to `git@github.com:aither64/vpsfree-cz-workspace.git` succeeded;
  `git ls-remote --heads origin refs/heads/2026-12-07-build-data-retention`
  returned the exact final head. Feature worktree/index are clean.
- `dev-session worktree capture-comparison ... workspace --as-is` succeeded at
  that head. Its runtime-selected comparison base is origin/master's merge base
  `96e311df211875837d9911b40734845aa96a3fe4`; that range also contains the
  pre-existing initial tracking commit `6d31a5b736e5e23742e2fc5269c5f9a641724277`.

The entire feature-base-to-head series is one logical commit:
`91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6`, “docs: protect needed build outputs
and release temporary data”. No obsolete draft/fix history remains. No migrations,
schema or persisted-state changes; no pin streams, deployed intermediate heads
or history rewrite. Final feature diff: four files, 75 additions and 7 removals.

## Documentation placement

| Topic / reader and class | Authoritative path | Evidence |
| --- | --- | --- |
| Root protection, retention and safe cleanup / building agents, operations procedure | `docs/operations/workspace-storage-retention.md#active-build-and-test-data` | Covers all six design invariants; existing archive and explicit-maintenance text retained. |
| Entry-point duty / workspace agents, instructions | `AGENTS.md` | Concise link to canonical section; no duplicated detailed procedure. |
| Build/test preparation and disposable data / verifying agents, instructions | `docs/agent-instructions/verification.md` | Both routes reach canonical section; existing disposable-data anchor and host-policy reference retained. |
| Prepared and rollback outputs / deploying agents, instructions | `docs/agent-instructions/deployment.md` | Short pointer keeps roots through consumers/recovery obligations; other deployment rules unchanged. |

No design deviations or unresolved applicability questions. These are instructions
only; no new cleanup eligibility or execution authority is conferred.

## Quick checks and limits

- `ruby test/agent_instructions_test.rb`: final head passed, 10 runs and
  234 assertions, no failures/errors/skips. An initial 18-byte AGENTS limit
  overflow was fixed by shortening its storage pointer; final size 16,317 bytes.
- `git diff --check` and final `git diff --check master..HEAD`: passed.
- Read the complete four-file diff; inventory is restricted to the accepted scope.
- Python standard-library link/anchor check: all four canonical-section links
  resolve; canonical section is unique; existing Disposable test data anchor and
  host-policy reference remain. No new test file or framework added.
- Installed Nix 2.34.9 help checked for `nix build --out-link`/`--no-link`,
  `nix-build --out-link`, `nix-store --realise --add-root` and
  `nix-store --query --roots`. Output suffix, indirect-root registration,
  stable-location and mutating-command semantics agree with the text.
- `bash -n` passed for all three new full command snippets; none was executed.
- Hook preparation: no declared repository hook framework, no `core.hooksPath`,
  and only sample files in common `.git/hooks`. No hooks bypassed.
- No `.github` workflow tree. No software build, live GC/root creation, cleanup,
  runtime suite or long integration test was run or needed for this scope.

Next dependency: lead-invoked independent whole-branch/documentation review,
then lead's approved workspace master integration. Implementer0 retains fixes.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-build-data-retention/)
