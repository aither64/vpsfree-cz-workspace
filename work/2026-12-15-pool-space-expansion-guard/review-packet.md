# Final review of the dataset auto-expansion pool guard

The request is to skip automatic dataset expansion and the resulting user
email when the backing ZFS pool is running out of space. The existing
administrator monitoring remains the alert path. The
[design](design.md) records the verified nested-filesystem gap and the
accepted behavior.

## Repository and complete branch

- Session `2026-12-15-pool-space-expansion-guard`, with [plan](plan.md) and
  [state](state.md).
- Repository `vpsfreecz/vpsadmin`, worktree
  `worktrees/2026-12-15-pool-space-expansion-guard/vpsadmin`, same-named branch.
- Base `d1c0441950b5e8eca20a3d8f29689af4a83d88da` on `origin/master`.
- Final head `42df34113b5c120aa78e344b2117879c1076518d`, verified source tree
  `acf245b17566f962820ba5bbccdee7ec27f6ae37`. The branch contains only
  `libnodectld: guard quota growth on the backing zpool`.
- One logical commit. Runtime changes, focused regression coverage and required
  CI routing cover the same automatic expansion behavior. The final patch and
  entire commit series are available as `git diff <base>..<head>` and
  `git log --reverse <base>..<head>`.
- No migrations, dependency updates, pin streams, generated artifacts, or
  obsolete implementation revisions in the branch series.

## Acceptance and compatibility

- Retain the current threshold and growth policy. Require the increase to fit
  the current managed filesystem and backing root. Managed filesystem
  capacity and backing root capacity can each be limiting.
- On denied expansion, leave quota, storage-status snapshot and expansion
  queue untouched. Retry as part of the next normal scan. Keep genuine
  operational error diagnostics.
- Use fresh pool data for each pass and share per-pass headroom among managed
  filesystems on the same backing root. Debit only after success.
- The supervisor consumes existing events only after a successful expansion.
  Existing API descriptions, notification templates, database schema, node
  configuration and manual operations require no update. A rolling node
  package update applies the change, and software rollback restores the old
  policy. A scan is a snapshot and cannot account for subsequent ZFS writes.

## Documentation and quick checks

- Pool headroom and the lifetime of the allowance are maintainer implementation
  details explained beside `StorageStatus#read` and
  `DatasetExpander#check`. The current storage reference and nodectld
  operations guide describe the general storage model and package restarts.
  Neither contains a conflicting expansion policy. No changes were made to
  maintained reference, how-to or upgrade material.
- `nix develop .#libnodectld` and
  `bundle exec rspec spec/nodectld/{dataset_expander,storage_status,pool_status}_spec.rb`
  passed 15 examples. This exercises the read-to-expansion path with stubbed
  ZFS, including suppression and recovery, quota and queue effects, shared
  headroom, failure and reserve boundaries.
- Root Ruby lint passed on all five touched Ruby files. Selector and
  qualification suites passed (62 runs / 831 assertions and 33 runs / 195
  assertions). Selector inventory, actionlint, exact runner listing and
  `git diff --check` passed. The two runtime paths select the existing
  expansion and supervisor integration cases.
- Package isolation evaluation and dry run completed. The evaluated
  libnodectld source matched the changed Ruby files. The dry graph had no
  kernel or livepatch build. Realization and applicable CI follow review.
- Final declared pre-commit and commit-message hooks passed with no warnings.

## Review scope

The change is high risk under the workspace classification because it affects
node storage behavior and writes made by the normal quota expansion path.
Assign general, architecture and repetition, scope and proportionality, and
risk and compatibility lanes to retained independent reviewer `reviewer0`,
whose saved settings are `gpt-6.2-sol` with `xhigh` reasoning effort.

## Follow-up fixture review

- CI run `49607813261` attempt 1 passed 39 of 40 cases. The task case
  timed out waiting for `StopOverQuota`. The diagnosis in
  `ci-49607813261-attempt-1.txt` puts a routine telemetry scan between
  synthetic usage injection and the enforcement task's completion.
- Complete final range
  `d1c0441950b5e8eca20a3d8f29689af4a83d88da..46abad420c270201c8293c00fc837694a54701b5`.
  The previously reviewed guard `42df34113b5c120aa78e344b2117879c1076518d`
  is unchanged. The only new commit is `tests: isolate synthetic dataset usage
  from telemetry`, a separate correction to pre-existing test behavior.
  Final tree `0d4bdd957a356a553acc563f3cdfb5af3f5b409b`. There are still no
  migrations, obsolete revisions, repeated streams or generated changes.
- The fixture turns off storage usage reporting on its disposable node,
  immediately asserts the synthetic value, and retains real pool readiness,
  VPS status and grow, stop and shrink assertions. Only one existing
  integration case definition changed. No product documentation applies.
- Nix parse/format and composed fixture configuration, rendered Ruby syntax,
  exact case listing, selector, qualification, inventory, diff checks and
  required hooks passed. The focused case is the one local VM still needed.
  The fixture-only test change has medium risk for end-to-end coverage. Use
  the general, architecture, and scope lanes, plus risk and compatibility to
  cover the fixture's production guarantees and complete high-risk branch.
