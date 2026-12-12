# Background handoff focused verification

Runtime candidate d6c8fae2 over9b50f357; three new logical commits after deployed
e9de129: preflight/cache recovery, unsubmitted cancellation, recipient/pickup.

- Focused integration:11 tests/107 assertions passed,10.0s; subsequent exact
  supervision finalization correction adds2 assertions. Focused affected
  supervision+pickup checks:3 tests/37 assertions passed,4.4s.
- Browser operations suite:13 tests passed. It covers pending pickup and canceled
  operation labels without changing reservation counts; cache token advanced.
- git diff --check passed. No declared runtime hook framework is present.
- Nix shell initially fetched its existing dependencies; no kernel build.
- New real-Git cache regression initially expected the mapping label
  certified_equivalent instead of the reconstruction proof label reconstructed_patch.
  Inspected the proof producer, corrected that assertion, and passed the regression
  within the broader focused set. No product failure was accepted by blind rerun.

Long package/Ruby/host checks and exact CI remain gated on independent final
review of all committed runtime and consumer sources. Existing original release
verification and deployed e9de129 evidence remain frozen, not overwritten.

Superseded CI39048761978 at6019e88 and39049019047 at1b54d88 both failed the
same packaged-layout fixture: its explicit copy list omitted the newly required
workspace-integration-handoff.rb. Retrieved and inspected both failed logs,
updated that fixture list (the actual Nix package list already included it), and
passed focused WorkspaceHostTest loading:1 test/3 assertions. Logs are
handoff-superseded-ci-failure.log and handoff-1b54-ci-failure.log. Final tipd6c8fae
contains the correction; no blind rerun, and no superseded active run to cancel.
