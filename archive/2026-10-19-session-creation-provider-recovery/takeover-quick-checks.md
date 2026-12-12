# Refreshed baseline quick checks

Runtime `f27925c43460066424dd8d6c4ab8ad93a267d60b` rebased over
`ff36d6153a6908751a18adfdf624c3619c1f397e` with no conflicts. The exact range
comparison in `takeover-runtime-range-diff.txt` marks all three commits equal.
No application patch changed during takeover. Incoming recovery/timestamp files
and the creation-fix files are disjoint.

- `nix develop --command ruby test/dev_session/agent_team_creation_test.rb`:
  passed, 17 tests / 208 assertions, no failures/errors/skips (1.477s).
- `nix develop --command node --check portal/internal/web/static/creation.js`:
  passed.
- In the runtime Nix shell, with `TMPDIR=/tmp` and the documented absent host
  provider catalog, focused Go browser/receipt checks passed (0.839s):
  `go -C portal test -mod=readonly ./internal/web -run
  'TestSessionPreparationShippedBrowserHTTP|TestSessionPreparation.*Ruby|TestSessionCreation.*Ruby'
  -count=1`.
- `git diff --check`: passed. All three final worktrees were clean.
- `bin/check-dev-workspace-deployment` against workspace `441e648a` and
  configuration `6a509e87`: passed, exact runtime `f27925c4` selected.
- Both regenerated pin streams passed the installed immutable `workspace-pins`
  semantic verifier; receipts retain exact selected source identity and the
  unchanged unmanaged-input digest. Configuration generation ran normal hooks
  in its Nix environment.

Original exact final CI 39217224665 at `a857242` completed successfully (fast and
archive passed, host skipped). Refreshed exact CI is 39222000822 at `f27925c4`.
No superseded queued/running runs existed at the observed branch listing.

These checks do not establish new package preparation or live deployment.
