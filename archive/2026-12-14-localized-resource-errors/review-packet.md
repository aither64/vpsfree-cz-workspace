# Final review of localized resource quota errors

The [plan](plan.md), [design](design.md) and [state](state.md) cover the user's
report and source trace. The scope is a Czech error banner that receives
English quota text from vpsAdmin. Reproduce the zero-remaining CPU error and
localize related quota rejections in the same API. The final patch must keep
the allocation decisions, user and admin rules, error response shape and
existing WebUI feedback.

The affected repository is `vpsfreecz/vpsadmin`, worktree
`worktrees/2026-12-14-localized-resource-errors/vpsadmin`, branch
`2026-12-14-localized-resource-errors`. Follow its AGENTS.md, routed
procedures and the workspace rules for final review.

## Complete branch history

Base `72764a5559ca20894feed89fb3252c4b4742f362`. Candidate head
`527fb78ef65121524da11dcdf68f617ececc10ab`.
Review the full diff with `git diff 72764a555..527fb78e`.

1. `c110ad754a5cfcfe44db88b82314752579e2d4ef` localizes the shared validator
   and adds model and real request regression coverage.
2. `527fb78ef65121524da11dcdf68f617ececc10ab` localizes the VPS count guard
   and tests both member actions in Czech and English.

Each commit carries the API call sites, catalogs and tests of one error
path. No superseded approach, dependency or input update stream, or migration
appears in the range. The validator patch was rebased from `d91bb745` and
`git range-diff a2c7a56f..d91bb745 72764a555..c110ad754` shows it as
equivalent. The changed API files are `api/models/cluster_resource_use.rb`,
`api/lib/vpsadmin/api/resources/vps.rb`, and the Czech and English API
catalogs. The two specs are `api/spec/models/cluster_resources_spec.rb` and
`api/spec/api/resources/vps_write_spec.rb`.

The full source range changes runtime error text and tests. The VPS action
declarations, dynamic `ClusterResources.to_params` metadata, routes and
other exported contracts are unaffected. No API schema export or Go, Rust or
TypeScript regeneration is required for this range.

## Verification

- On the original validator commit `d91bb745`, the complete three-file run
  passed 230 examples, seed `16920`. Command in `nix develop .#api`:
  `bundle exec rspec spec/models/cluster_resources_spec.rb spec/api/resources/vps_write_spec.rb spec/smoke/api_boot_spec.rb`.
  The three intervening upstream commits only changed OOM report text and its
  tests, and transaction sidebar presentation and its tests. The final focused
  run covers all changed validation and request paths.
- On the final head, in `nix develop .#api`, ran the same three files with
  `-e 'localizes the VPS count limit' -e 'localizes a rejected CPU allocation' -e 'with allocation errors' -e ApiAppHelper`.
  All 18 examples passed, seed `53836`, including all four count rejections,
  CPU and locale fallback regressions, validator branches and API boot.
- Both commits passed normal hooks. `bundle exec rake vpsadmin:i18n:update`,
  `bundle exec rake vpsadmin:i18n:health`, RuboCop over the four changed Ruby
  files and `git diff --check 72764a555..527fb78e` passed. The selector found
  24 integration cases and the mock-component check with no unmapped paths.

## Outcomes and compatibility

- The real `POST /vpses` CPU rejection reports 0 remaining and 8 maximum in
  Czech or English, with unsupported request languages using English. It keeps
  HTTP 400, a false status and no persisted VPS, allocation or chain. The
  existing maximum display formula explains the surprising value of 8.
- The same validator localizes the minimum, maximum, step size and three admin
  lock errors. Preserve combined reason order, label data, object names,
  numeric values and formatting. Retain the appropriate reconfiguration or
  support advice. Only known default English resource labels are translated.
- The existing VPS count rejection on create and clone uses a common
  translated key with the same guard, HTTP 200 and false-status envelope.
- PHP, HaveAPI, VPS policies, persistence, transactions and migrations are
  outside the change. The existing API deployment distributes code and
  catalogs as one bundle, and rollback restores the old message text.
  Staggered API deployments can serve different prose. Clients use the same
  wire format. Consumers that search for English prose in Czech messages will
  see localized text.
- Keeping the translation in the model and API avoids duplicating the detail
  in PHP. An administrator-only package assignment rejection and running-VPS
  memory safety checks are separate paths documented in the design.

## Documentation and ownership

- vpsAdmin translation reference for developers →
  `docs/i18n-cs.md` and `docs/agent-instructions/localization.md` →
  the catalog workflow already covers the new keys and writing conventions.
- vpsFree.cz member how-to and screenshots →
  `vpsfree-kb-contracts/docs/webui-change-workflow.md` at
  `80dcb9796fe94d11136646cc951420aba860178b` and the existing bilingual guides →
  the assessed content and captures show normal forms and quota policy.
  They contain neither changed error, and the API detail is outside the
  navigation fingerprints.
- vpsAdmin runtime behavior and verification evidence for maintainers →
  this session's design and state → source trace, supported locale behavior,
  test results and branch status. There is no distinct upgrade or rollout to
  document.

## Independent review

Use the retained `reviewer0`, GPT-6.2 Sol with xhigh effort. Medium risk
because the bounded fix changes human-readable API responses consumed by the
existing WebUI and clients. Use general, architecture and repetition, scope
and proportionality, and risk and compatibility lanes. Verify independently
that the intended translations cover the shared error paths, that users get
the established action feedback and that the complete branch history and
declared API contract meet the plan. Check the source-based no-export and KB
conclusions.
