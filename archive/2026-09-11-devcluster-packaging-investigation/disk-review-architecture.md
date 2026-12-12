# Architecture and repetition review: per-disk preservation and test state

Reviewed these exact committed ranges using the architecture and repetition
lane of the mandatory change review:

- `vpsadminos`:
  `e6c4c5cfa27ce3b139bba6475be80cfead4b8df4..93c47378912af5955b3e0d2321ab7b7740482e72`
- `vpsfree-dev-workspace`:
  `19238ca67ad822b362ae60f0cf7e7b4b27d60397..f225b2acd95da50556afb95d7eb0223531485d7d`
- `workspace`:
  `8bce054..944d9f09bca949c18c7cf6e9846153fbc6292b68`

I also inspected the unmodified representative vpsAdmin consumer at
`8d0ccafd5b307115ddc4b1f24152ba30ed52e893`, including its test-framework
wrapper and runner extension, and the applicable workspace and repository
instructions.

## Findings

### Important: the evaluator child drops the lock for the state it is still using

Commit `93c47378912af5955b3e0d2321ab7b7740482e72` introduces the state lock in
`test-runner/lib/test-runner/test_state.rb:14-47` and acquires it in the
supervising process around an attempt in
`test-runner/lib/test-runner/executor.rb:570-584`. `TestState.fork`, however,
closes every entry in `@locks` in the evaluator child. That set includes both
locks owned by other worker threads and the lock for the current test state.

Normal completion is protected because the parent remains alive through child
reaping and result publication. If the parent exits independently while the
evaluator child continues, for example after an OOM kill, direct process kill,
or unexpected supervisor failure, the kernel releases the only remaining
flock even though the child can still be running `TestEvaluator`, cleaning up
machines, or using their disks. A second `test` or `debug` command can then
acquire the same `.lock`; `--fresh` or destructive cleanup can replace or
delete files underneath the first evaluator and its VMs.

The regression at
`test-runner/spec/test_runner/test_state_spec.rb:34-51` codifies this gap: it
leaves the `with_lock` scope and successfully reacquires the same state while
the child created inside that scope is deliberately still alive. The stated
goal is to prevent an unrelated child from retaining a completed test's lock,
but the implementation has no ownership identity with which to distinguish an
unrelated lock from the current child's active state.

Keep the current state lock inherited by its evaluator child while closing
only locks belonging to other worker threads. One direct design is to register
locks by state identity and pass the current identity to `TestState.fork`.
Extend the regression to hold two states concurrently and prove both sides of
the contract: after the parents close their descriptors, the live evaluator
still excludes access to its own state, while it does not retain the other
worker's state lock. The parent should continue holding its copy until result
publication so the existing normal-path coverage remains unchanged.

No Blocking or Advisory findings.

## Architecture assessment

The disk design otherwise has clear ownership. `MachineConfig::Disk` owns the
managed-file predicate and disk policy, `MachineConfig#all_disks` gives common
preparation and destruction one ordered view, and `NixosMachineConfig` confines
legacy `diskImage` normalization to the NixOS boundary. Root attachment remains
specialized only where its QEMU identifier and AHCI position differ. The
organization runner removes the root-specific constructor policy and checks
the generic OSVM capability before constructing either provider's machines.

The generated shell QEMU launcher necessarily implements disk preparation in
shell as well as OSVM's Ruby path. Current behavior is aligned for existence,
managed ownership, image or blank initialization, preservation, atomic rename,
permissions, and failure cleanup, and the dedicated Nix check exercises that
second implementation. This remains an explicit maintenance boundary rather
than an untested duplicate.

The test runner localizes path derivation and lock bookkeeping in `TestState`.
Test and debug therefore share the established escaped-path plus hash identity,
while fresh reset and destructive cleanup stay owned by `TestEvaluator`. The
firmware installer's intentional shared disk paths remain valid because no
machine-prefixing or global uniqueness constraint was introduced.

## Residual risks and test gaps

- The organization capability check proves the presence of `Disk#preserve`
  and `MachineConfig#all_disks`, not the complete semantics of `rootDisk`,
  defaults, preparation, and cleanup. Exact companion pins and the planned
  packaged provider and VM tests are still needed to validate the real pair.
- Ruby OSVM and the generated shell launcher cannot share one implementation.
  Their focused tests cover the current parity, but future disk fields or
  validation rules must continue to update and test both paths.
- External test-framework consumers inherit the new defaults from the pinned
  vpsAdminOS framework. The unmodified vpsAdmin wrapper does not duplicate disk
  behavior; representative vpsAdmin and vpsAdminOS VM runs remain the material
  validation for consumer-specific configuration and extension loading.
