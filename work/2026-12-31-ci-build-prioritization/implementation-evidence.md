# CI split: implementation and review evidence

## Exact source and scope

- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-31-ci-build-prioritization/vpsadminos`.
- Registered branch: `2026-12-31-ci-build-prioritization`.
- Fresh staging base: `fe901826eb3dbaefdbe354491afea97a68790d4d` (fetched December 31, 2026).
- Final head: `39e5773f23621a8f59be9dd217106105fac1cbda`; source worktree clean.
- **Complete feature series: one commit**, `ci: move preliminary Nix checks off the OS build path`.
- Full-range files: `.github/workflows/ci.yml` (21 lines removed); `.github/workflows/nix-checks.yml` (124 lines added). No other application paths changed.
- Architect's [released brief](design.md) followed without design deviations. Lead released source commits after tracking commit `ba738994113f226428d1eb4f11f947fdc2296e83`.

## Result and invariants

The critical workflow changes **only** by deleting its seven preliminary check steps. Raw diff inspection plus parsed-YAML equality confirm all remaining content is unchanged: names, events/paths, dispatch inputs, checkout configuration, branch selection, toplevel build/`BUILD_OUT`, cache secret/copy, branch-profile publication, `test.needs: build`, test options, logs and cleanup. Build/copy/profile failure still blocks tests.

The new **Nix checks** workflow preserves every original step name, command and flag once in three independent `ubuntu-latest` jobs:

| Job / distinct status | Original checks |
| --- | --- |
| `guest-compatibility` / NixOS guest compatibility | Image repository eval; guest modules/generated flakes script |
| `persistent-activation` / NixOS persistent activation | `nixos-container-persistence` |
| `image-and-package-checks` / Image and package checks | Squashfs eval; both disk-image reuse builds; ZFS parity with IFD disabled |

Each job checks out its default event revision with credential persistence disabled and installs Nix using the RSpec workflow's public cache URL/key, fallback and connection timeout. Relevant eval entry points use flake/pinned inputs; no added `NIX_PATH` is needed. The guest script's pre-existing internal repeat of the repository eval remains intentional.

Auxiliary push/ordinary-PR paths equal the original CI paths plus the new workflow file. Manual dispatch is separate. Permissions are only `contents: read`; no explicit secrets, self-hosted labels, publishing, `needs`, failure masking, shared cancellation or cross-workflow triggers were added. Manual CI alone no longer runs these auxiliary checks.

Cache/profile publication and test start intentionally no longer wait for auxiliary success. Both workflows remain needed for acceptance; no required-status configuration changed. No runner-priority or speedup claim is made.

## Action freshness

Bounded official `gh api repos/<owner>/<repo>/releases/latest` reads on December 31, 2026 found:

- [`actions/checkout` v7.0.1](https://github.com/actions/checkout/releases/tag/v7.0.1), published `2026-07-20T15:10:05Z`.
- [`cachix/install-nix-action` v32.1.1](https://github.com/cachix/install-nix-action/releases/tag/v32.1.1), published `2026-12-14T14:41:56Z`.

Neither release is draft/prerelease. Bounded reads of each exact official tag's `action.yml` confirmed checkout's event-ref/credential inputs and Node 24 runtime, and the Linux/bash Nix installer's `extra_nix_config` input. New jobs use these exact patch refs; existing critical action refs are unchanged. Hosted execution itself was not tested.

## Bounded checks — all final checks PASS

From the application worktree, with profile Git on PATH:

```sh
nix shell nixpkgs#actionlint nixpkgs#shellcheck -c \
  actionlint -oneline .github/workflows/ci.yml .github/workflows/nix-checks.yml
git diff --check fe901826eb3dbaefdbe354491afea97a68790d4d \
  39e5773f23621a8f59be9dd217106105fac1cbda
git merge-base --is-ancestor fe901826eb3dbaefdbe354491afea97a68790d4d HEAD
git rev-list --count fe901826eb3dbaefdbe354491afea97a68790d4d..HEAD
git log --reverse --format=fuller fe901826eb3dbaefdbe354491afea97a68790d4d..HEAD
git diff --name-status fe901826eb3dbaefdbe354491afea97a68790d4d HEAD
git status --porcelain=v1
```

- `actionlint` 1.7.12 with ShellCheck 0.11.0: no diagnostics, including final committed head.
- Python 3.14.10/PyYAML `BaseLoader` assertions compared base `git show` with both workflows: exact critical remainder; all seven exact step dictionaries once in assigned groups; equal trigger paths plus new file; three distinct independent hosted jobs; exact setup refs/config; read-only permissions; no secrets or masking. **PASS**. An initial missing-Git-PATH tooling error was corrected before the successful assertions; no product check was executed.
- Git: whitespace clean, base is ancestor, count one, inventory exactly two files, status empty.
- Hook executables and lack of overriding `core.hooksPath` inspected. Commit through documented `nix develop`, `git commit -F <temporary-message-file>`, and per-process `HOME=/home/aither` for existing ordinary-user identity. Enabled pre-commit `KernelEntryCorrectness` and all commit-msg hooks **PASS**. Nixfmt/RuboCop had no matching staged Nix/Ruby files. Initial local commit-message width warnings were resolved by an unpublished message-only amend; final hooks had no warnings. No bypass or global config changes.

Exact session comparison capture succeeded:

```sh
dev-session worktree capture-comparison 2026-12-31-ci-build-prioritization \
  vpsadminos --as-is \
  --base fe901826eb3dbaefdbe354491afea97a68790d4d \
  --head 39e5773f23621a8f59be9dd217106105fac1cbda
```

Returned this pair and `baseLabel: Captured comparison`.

## Setup, history, documentation and migration assessment

Initial worktree creation reached clean base HEAD but its installed checkout hook lacked Overcommit. The documented devshell installed development gems (Overcommit 0.76.0), and the retained branch was registered without inventing historical-base metadata. The exact base is established by the original creation/clean-HEAD receipts, ancestry and explicit comparison capture. A temporary project-GEM_HOME/workspace-CLI Ruby mismatch was resolved by running the CLI normally; no hooks were disabled.

This is one new first-version CI change, not a port, backport or reconstruction. No external lineage, component pin, tag or published history was rewritten; final series has no fixup/WIP/repair commits. No runtime source, API/protocol, persisted format, schema, generated metadata or deployment configuration changed. **No migration, node rollout or coordinated machine update is needed.** Revert both YAML changes together to restore serialization; existing published cache/profile generations are not undone.

No product-documentation or UI/capture update is needed for this two-workflow-only change: the workflow names, commit message, released design and this note describe the changed behavior and limits.

## Handoff and limits

Ready for lead-owned independent final review/acceptance. Lead alone owns publication and prompt cancellation of costly session-branch CI. Implementer performed **no push, dispatch, remote CI mutation, expensive Nix check build, full integration run, cache upload or test-suite execution**. No local command/service remains active.

Hosted cold-resource fit, parallel duration, actual queue behavior, cache substitution, end-to-end build/cache/profile/test results and live independent-failure behavior remain unverified. Cancellation is not a pass. These explicit user-requested limits are not grounds to extend verification.
