# Risk and compatibility review

Reviewed with `gpt-5.6-sol` at `xhigh` reasoning effort:

- vpsadminOS `e6c4c5cfa27ce3b139bba6475be80cfead4b8df4..93c47378912af5955b3e0d2321ab7b7740482e72`
- vpsFree.cz dev-workspace `19238ca67ad822b362ae60f0cf7e7b4b27d60397..f225b2acd95da50556afb95d7eb0223531485d7d`
- workspace `8bce054..944d9f09bca949c18c7cf6e9846153fbc6292b68`
- the unmodified vpsAdmin consumer at `8d0ccafd5b307115ddc4b1f24152ba30ed52e893`

## Findings

### Advisory: the evaluator child does not retain its own state lock

`test-runner/lib/test-runner/test_state.rb:38` closes every registered state-lock
file descriptor in the evaluator child. This correctly prevents an unrelated
worker child from extending another completed test's lock, but it also closes the
lock for the test that the child is about to run. The parent normally retains that
lock until cleanup and result publication, so ordinary completion and handled
worker errors are serialized correctly.

If the coordinator process or its worker thread is terminated independently while
the evaluator child remains alive, however, the last lock descriptor is closed
even though that child can still modify configuration, logs, and disk images. A
new `test` or `debug` invocation can then acquire the lock and operate on the same
state concurrently. Targeted process termination, a parent-side exception after
fork, or a supervisor that kills only the wrapper PID are plausible triggers.

Retain the current test's lock in its evaluator child while closing locks belonging
to other tests, or ensure that every parent-side exit path terminates and reaps the
child before releasing the lock. Add a process-level test in which the coordinator
dies while the evaluator remains active and verify that competing access is still
refused. This is Advisory because the affected state consists of test/debug VM
artifacts, and normal CLI interrupt delivery usually reaches the whole process
group.

## Compatibility and data-safety assessment

No Blocking or Important findings were found.

- Managed disks are replaced through a same-directory temporary file and rename,
  so a failed copy or truncate does not overwrite the prior disk. Destructive
  cleanup and `--fresh` still act only on managed file disks; external files and
  block devices are excluded, and `preserve=false` is rejected for them.
- Legacy `diskImage` input normalizes to the same `{machine}-root.img` path. The
  NixOS root remains attachment zero and additional disk ordering is unchanged.
  Existing complete images require no conversion.
- The new organization runner checks for the per-disk API before machine
  construction. The preceding runner checks for its removed root-specific API
  when NixOS guests are present, so both incompatible provider/OSVM directions
  reject the combination before VM or disk startup. A vpsAdminOS-only preceding
  runner remains compatible because it did not use the removed constructor
  keyword.
- The organization and workspace commits pin the reviewed OSVM/test-runner and
  consumer revisions together. Other generic runtime dependencies are unchanged.
  Rollback must use a persistence-capable pair; an older NixOS runner can replace
  a retained root on startup.
- `--fresh` resets managed disks once per evaluator attempt, including debug, and
  destructive cleanup remains independent of preservation. Tests and debug use
  the same hashed test identity. Leaving old debug directories untouched is the
  explicit accepted compatibility decision.
- There is no production authentication, authorization, tenant-isolation,
  database, protocol, kernel, or node-deployment change in the reviewed ranges.

## Residual risks and test gaps

- The packet's full VM matrix, real debug/fresh reuse, bridge development-cluster
  lifecycle checks, and candidate deployment have not run yet. Those checks are
  needed to validate actual guest behavior and retained contents beyond the quick
  unit and Nix preparation checks.
- Preservation trusts any existing path as a complete usable disk; it does not
  checksum, repair, resize, or compare it with the configured source image. This
  is consistent with the accepted existing-complete-image assumption.
- A retained NixOS root must already contain the selected closure before a changed
  direct boot. Operators must update and activate the running guest first or use
  `--fresh`; rollback to a pre-persistence runner is destructive.
- Replacement is atomic per disk, not transactional across all disks in a
  machine. A failed multi-disk preparation can leave earlier disposable disks
  recreated and later ones unchanged, although the VM is not launched and a retry
  recreates every `preserve=false` disk again.
