# Deployment timing test corrections v2

SOURCE_READY. Only internal/core/deploy_timing_test.go changed.

The first quick-core-v2 failures are preserved. Existing deployMachineCommand
returns (status==0, exact error), and testConnectionStatus returns status0 for
transport/context errors. Tests now require true plus the exact error for
activation/profile/carried-profile, while copy still requires false plus the
exact error. Ordinary nonzero and successful tuples remain unchanged.

The prompt propagation fixture now supplies the required explicit
AutoRollbackDefault callback returning false. No production fallback or policy
change. Other timing, error-identity, input, result and effect assertions remain.

Declared gofmt, scoped Git whitespace and direct new-file byte whitespace checks
passed. Complete command/environment/status/duration/paired streams are retained.
No compile/tests/PTY/vet/race/Nix/build/network/staging/ref/lifecycle action.
Root owns the fresh rerun. Original v1 artifacts and failure evidence unchanged.

preimage.json and SOURCE_READY.json bind old/new bytes. test-fix.patch is the
bounded prior-candidate delta; new-test.patch is the full untracked test addition.
Session OPEN.
