# Shared scheduler implementation evidence

Owner: implementer2. Package ready for lead acceptance; no push, integration,
deployment, CI dispatch or VM integration test was performed.

## Revision and scope

- Repository/worktree: `vpsfreecz/vpsadminos`,
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos`.
- Branch: `2026-12-07-test-suite-performance`.
- Base: `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`.
- Scheduler head: `078164c443cb7014b76c84b6ac663f86c2a7aef0`.
- Commit: `test-runner: queue parents by cost with random ties`.
- One coherent commit, 17 files, 297 insertions / 9 deletions. No migrations,
  persistent formats, transitional implementations or obsolete dependency pins.
  An initial local commit-message width warning was corrected immediately by
  amend; only the final logical commit remains in the feature history.

The implementation follows current `design.md`: positive integer parent
`schedulingCost`, absent/default rank 10, descending exact-cost groups with one
uniform shuffle per group, unchanged script shuffle, and
`--test-order cost-random|random` with grouped ordering as the default. Explicit
invalid costs and unknown modes are rejected. No jitter, seed interface,
per-script cost or aggregation, selector, workflow input or runtime database.

The first-fit resource scan, reservation/release/wakeup behavior, oversized-alone
fallback, preparation batching/roots and native result callbacks were untouched.
Focused subsets keep their whole-parent rank. Old metadata defaults to 10;
old providers accept unknown test attrs but ignore them until provider adoption.

## Owned changed files

| Area | Paths |
| --- | --- |
| Nix metadata | `tests/make-test.nix`, `test-runner/nix/lib.nix` |
| Ruby model and ordering | `test-runner/lib/test-runner/test.rb`, `test-runner/lib/test-runner/test_list.rb`, `test-runner/lib/test-runner/executor.rb` |
| CLI | `test-runner/lib/test-runner/cli/app.rb`, `test-runner/lib/test-runner/cli/command.rb` |
| Specs | `test-runner/spec/support/fake_test_helpers.rb`, `test-runner/spec/test_runner/test_spec.rb`, `test-runner/spec/test_runner/test_list_spec.rb`, `test-runner/spec/test_runner/test_metadata_nix_spec.rb`, `test-runner/spec/test_runner/executor_spec.rb`, `test-runner/spec/test_runner/cli/app_spec.rb`, `test-runner/spec/test_runner/cli/command_spec.rb` |
| Documentation | `AGENTS.md`, `docs/os/testing.md`, `test-runner/man/man1/test-runner.1.md` |

Documentation explains the ordinal field, common 1/5/10/20/50 bands, evidence
and maintenance rules, focused subsets, random opt-out and resource backfill.
The testing guide also incorporates implementer1's canonical umbrella-script
diagnostic selectors. Per-run calibration remains in session records.

## Checks and results

Focused command from the OS worktree:

```sh
nix develop .#test-runner --command bundle exec rspec -I test-runner/spec \
  test-runner/spec/test_runner/test_spec.rb \
  test-runner/spec/test_runner/test_list_spec.rb \
  test-runner/spec/test_runner/test_metadata_nix_spec.rb \
  test-runner/spec/test_runner/executor_spec.rb \
  test-runner/spec/test_runner/executor_regression_spec.rb \
  test-runner/spec/test_runner/cli/app_spec.rb \
  test-runner/spec/test_runner/cli/command_spec.rb --format progress
```

Result: **110 examples, 0 failures**, 2.65 seconds, RSpec seed 1003. Log:
`/tmp/2026-12-07-test-suite-performance-scheduler-quick-final.log`.
The final subsequent edit removes only an unnecessary RSpec describe subtitle
to satisfy lint; assertions and production source are unchanged.

Coverage includes real Nix configuration and ordinary/template metadata export,
legacy default, explicit invalid values, no script-cost inheritance, seeded
within-group permutations and descending ranks, uniform opt-out, focused subset,
the existing backfill/wait/oversized cases, CLI parsing/pass-through and unchanged
prebuild options. The Nix metadata fixture has no machines and performs no builds.

`nix develop --command nixfmt --check tests/make-test.nix test-runner/nix/lib.nix`
passed. Focused `bundle exec rubocop` on the 12 owned Ruby files passed with no
offenses; full command/output is retained in
`/tmp/2026-12-07-test-suite-performance-scheduler-rubocop-final.log`.
Owned `git diff --check` and staged `git diff --cached --check` passed.

The normal hooked commit and message-only amend both ran Nixfmt, RuboCop and
required KernelEntryCorrectness successfully. The final amend also passed all
commit-message hooks without warnings. Log:
`/tmp/2026-12-07-test-suite-performance-scheduler-commit-final.log`.
Hooks were installed/signed and registration recovered by implementer1 before
project mutations; the active pre-commit entry was verified in the canonical
bare repository's hooks directory.

Initial failures and resolution:

- A fresh operation-scoped watcher ran the exact focused command once and ended
  after 28 seconds with 0 examples / 7 load errors: `libosctl/native` was absent.
  Utility `/root/scheduler_quick_checks`, `gpt-6-luna` / low, fresh context,
  installed full-access policy. Package:
  `/nix/store/2y1nzc2f48vivby90fxc7j7kjlsl3qbs-dev-workspace-0.2.0`, validated
  `utilities.verification_watcher` and matching utility TOML. Log:
  `/tmp/2026-12-07-test-suite-performance-scheduler-quick-1.log`.
  Watcher process/session completed; no operation remained running.
- Applied the existing CI prerequisite from
  `.github/workflows/scripts/run-rspec-all.sh`: in the test-runner Nix shell,
  run `ruby extconf.rb` and `make` in `libosctl/ext/libosctl`, then copy
  `native.so` to `libosctl/lib/libosctl/native.so`. These are ignored native
  outputs; no tracked dependency files or kernels changed.
- Cached quick runs exposed new-spec fixture mistakes: one valid shuffle kept
  its input order, and the CLI action stub needed a real Proc/default call-through.
  Corrected those assertions/stubs, then the focused batch passed. RuboCop-only
  regexp/describe naming corrections were made before the hooked commit.

## Coordination, remaining checks and handoff

Only the 17 owned paths were staged. The index was empty before and after the
scheduler commit; implementer1's 97 annotation/retag files remained unstaged.
No foreign source or tracking paths entered this commit.

The first Git index/commit window is released to implementer1, together with a
narrow `docs/os/testing.md` window to remove obsolete exact 2abbe host-upgrade
test claims after the user's retirement direction. General upgrade lifecycle
policy and shared impermanence/recovery contracts must remain. Those retirement
changes belong to implementer1's following commit, not this scheduler commit.

Managed full-metadata operation 71 failed on an annotation expectation
(`osctl/ct-image-fetch` default 10 versus expected 5); that result is not passing
evidence. Implementer1 owns propagation/systemd placement diagnosis, retirement
and the relevant metadata rerun. The shared schema was unchanged during that
operation. The lead reported operation 71 terminal with all sessions joined;
vpsAdmin prepin operation 79 subsequently owned the single managed utility slot.
This package launched no further watcher.

The first same-session CLI handoff exited with a superseded-package-generation
refusal (session 6889). A fresh handoff completed successfully (session 6033,
message `1dc39996-117f-479a-a6ea-cc9dbeb6b57e`, delivery turn
`01a2526f-fcf6-79e1-8ff8-d3840b7dc1ee`). Both sessions are terminal; all Git and
check effects are accounted for. The lead also relayed the window release.

The combined OS branch still needs implementer1's committed deliverable,
lead acceptance, independent final review and the authorized longer/CI checks.
The lead owns branch publication after review; vpsAdmin adoption waits for that
reviewed published provider. No migration or production node rollout is required
for this scheduler feature. Capacity is available after this delivery.

Lead accepted the scheduler package at `078164c443cb7014b76c84b6ac663f86c2a7aef0`
after reading this evidence and targeted implementation diffs. No next package
is assigned; session and team remain unchanged.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/>
