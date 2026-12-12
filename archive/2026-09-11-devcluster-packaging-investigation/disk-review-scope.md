# Scope and proportionality review: per-disk preservation

## Reviewed scope

- vpsAdminOS
  `e6c4c5cfa27ce3b139bba6475be80cfead4b8df4..93c47378912af5955b3e0d2321ab7b7740482e72`
- vpsfree-dev-workspace
  `19238ca67ad822b362ae60f0cf7e7b4b27d60397..f225b2acd95da50556afb95d7eb0223531485d7d`
- workspace
  `8bce054..944d9f09bca949c18c7cf6e9846153fbc6292b68`
- unmodified representative vpsAdmin consumer
  `8d0ccafd5b307115ddc4b1f24152ba30ed52e893`

I inspected the committed series, repository instructions, initiative plan and
state, review packet, focused tests, documentation, generated QEMU launcher,
consumer capability check, and dependency pins. This report assesses only the
packet heads. The overall change remains high risk because it controls
persisted VM disks and destructive test-runner operations.

## Findings

### Important: the evaluator child drops the lock for its active state

Commit `93c47378912af5955b3e0d2321ab7b7740482e72` adds the per-test lock in
`test-runner/lib/test-runner/test_state.rb:14-47`. Its `TestState.fork` closes
every registered lock in the evaluator child at lines 38-45. That set includes
the lock for the state which the child is about to use. The supervising parent
normally keeps another descriptor open while it waits for the evaluator and
publishes the result in `test-runner/lib/test-runner/executor.rb:570-724`, so
the ordinary completion path is serialized.

If the parent exits independently after the fork, its descriptor is released
while the evaluator child can still be running VMs, resetting or cleaning up
disks, and writing logs. A new `test` or `debug` process can then acquire the
same state lock and operate on those files concurrently. The committed
regression at `test-runner/spec/test_runner/test_state_spec.rb:34-51` directly
demonstrates the unsafe property: it leaves the parent's lock scope, reacquires
the same state successfully, and verifies that the child is still alive.

This conflicts with the accepted requirement that the state lock cover VM
cleanup and result publication. It also weakens the concrete safety reason for
adding the lock machinery. Keep the current evaluator's state-lock descriptor
open in that child while closing descriptors for other workers' states. A
focused regression should hold two state locks and prove both requirements:
the live child continues to exclude its own state after the parent releases
its descriptor, and it does not prolong an unrelated worker's lock. This is a
narrow correction within the accepted contract and does not justify a broader
process-supervision framework.

No Blocking or Advisory findings.

## Proportionality assessment

The disk implementation is the smallest credible generalization of the
accepted root-preservation behavior. `MachineConfig::Disk` owns the existing
file-disk fields plus `preserve` and `image`; `all_disks` supplies the common
preparation and destruction path without turning disk handling into a new
registry or framework. NixOS keeps only its genuinely distinct root attachment
position. Legacy `diskImage` is normalized at the NixOS configuration boundary
to the existing filename, which serves current external configurations without
adding migration, search, fallback, conversion, checksum, or resize behavior.

The Ruby OSVM launcher and generated shell QEMU launcher are existing separate
execution paths, so applying the same disk policy in both is required behavior
rather than speculative duplication. The focused Nix check exercises only the
shell preparation prefix and retains the source-image dependency. Its small
amount of extraction machinery is proportionate to avoiding a kernel closure
build and VM boot for a file-lifecycle check.

`TestState` is appropriately limited to the shared path identity and lock
ownership needed by `test` and `debug`. The escaped-path plus hash algorithm was
already used by the executor; moving it to one module avoids divergent debug
state. Tracking inherited descriptors and joining worker threads are necessary
because concurrent evaluator children otherwise retain one another's locks.
The finding above needs an ownership distinction inside this mechanism, not a
larger generic locking abstraction.

The tests cover owned behavior in proportion to its data-loss risk: focused
OSVM tests exercise both machine drivers and atomic replacement, a bounded
mode matrix covers `--fresh`, destructive cleanup, and failures, the shell
launcher has one lightweight Nix lifecycle check, and one RSpec-style VM test
checks NixOS and vpsAdminOS contents through restart and explicit reset. The
organization capability test and the two pin commits remain separate from the
implementation commits. I found no obsolete root-only mechanism, speculative
compatibility layer, legacy-debug fallback, or unrelated runtime expansion in
the reviewed series.

## Residual risks and test gaps

- The packet's full flake checks, real test/debug/`--fresh` reconciliation,
  selected VM tests, packaged smoke, CI, and bridge cluster checks remain
  necessary after resolving the Important lock finding.
- Ruby and shell disk preparation remain two maintained implementation paths;
  future disk-policy changes must continue to update and test both.
- Existing debug directories intentionally remain outside the shared hashed
  state lookup. This is the user's explicit non-goal and does not warrant a
  migration or fallback layer.
- Reused NixOS roots still require the selected closure to be copied and
  activated before booting a changed configuration. This documented operator
  ordering is narrower and safer than automatic disk conversion.
