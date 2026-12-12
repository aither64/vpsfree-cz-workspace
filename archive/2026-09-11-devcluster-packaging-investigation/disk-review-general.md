# General review: per-disk preservation and test-state lifecycle

## Reviewed scope

- vpsAdminOS `e6c4c5cfa27ce3b139bba6475be80cfead4b8df4..93c47378912af5955b3e0d2321ab7b7740482e72`
- vpsfree-dev-workspace `19238ca67ad822b362ae60f0cf7e7b4b27d60397..f225b2acd95da50556afb95d7eb0223531485d7d`
- workspace `8bce054..944d9f09bca949c18c7cf6e9846153fbc6292b68`
- unmodified vpsAdmin consumer `8d0ccafd5b307115ddc4b1f24152ba30ed52e893`

The commit series is clean and follows the requested split: the generic OSVM
disk contract and its tests are separate from test/debug lifecycle changes;
the organization consumer change is separate from its exact OS input pin; and
the workspace contains only the corresponding extension/input pin. Commit
messages follow the applicable repository rules and explain both behavior and
rationale.

## Findings

### Important: the evaluator child drops its own state lock

Commit `93c47378912af5955b3e0d2321ab7b7740482e72`,
`test-runner/lib/test-runner/test_state.rb:38-45` closes every inherited state
lock in the forked evaluator, including the lock for the state that evaluator
is actively mutating. The parent normally retains that lock until the child
finishes and publishes the result. A parent-side exception can unwind
`with_lock`, and termination of only the parent closes its file descriptors.
Either path releases the last lock reference while the child may still be
running VM cleanup and writing logs or results. A new `test` or `debug` command
can then acquire the same lock and mutate the same configuration and disks
concurrently.

The new spec at `test-runner/spec/test_runner/test_state_spec.rb:34-51`
demonstrates the unsafe property using a single state: it deliberately
reacquires that state while the child is still alive. I reproduced the same
sequence with the committed helper by raising from the parent lock scope;
`with_lock` immediately succeeded again while the forked child remained alive.

Keep the current evaluator's inherited lock open in that child while closing
locks belonging to other concurrent workers. A regression should use at least
two locked state directories and prove both sides of the contract: a child does
not retain another worker's lock after its owner finishes, while its own state
refuses concurrent access until the child exits. This is part of the
accepted guarantee that the per-test lock covers VM cleanup and result
publication, including interrupted runs.

## Other review results

No other Blocking or Important findings. The final disk model preserves legacy
`diskImage` input and root filenames, keeps root and extra-disk attachment
ordering, treats external files and block devices as unmanaged, and applies
atomic same-directory replacement consistently in the Ruby and shell QEMU
launchers. Explicit disk destruction includes managed roots. The RSpec VM test
checks known contents in the NixOS root/data disks and the vpsAdminOS pool and
container, plus recreation of disposable disks and explicit reset behavior.
The organization capability check runs before machine construction, and both
dependency pin commits change only the intended OS/provider revisions.

## Residual risks and test gaps

- The packet's long VM matrix, real test/debug/`--fresh` reuse, complete flake
  checks, branch CI, and bridge development-cluster lifecycle checks had not yet
  run. Those remain necessary after the lock finding is resolved.
- Reused NixOS roots still depend on the documented operator ordering: copy and
  activate the selected closure before restarting with changed configuration,
  or use `--fresh` for disposable tests.
- Existing legacy debug directories intentionally have no migration or fallback
  and were not exercised; the review treats that as the user's accepted
  residual behavior.
