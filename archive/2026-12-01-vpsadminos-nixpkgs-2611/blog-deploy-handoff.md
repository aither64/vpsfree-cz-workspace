# int.blog automatic publication maintenance

## Review source

- Repository: `vpsfree-cz-configuration`
- Worktree: `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/configuration-blog-deploy`
- Branch: `2026-12-13-int-blog-deploy`
- Base: `8795177f1288d035db393cbfab558ddbfa6f0abd`
- Head: `dc9e236b20d78a53786577976dc40976348a77ad`
- Tree: `2d8a522b4e1f971a7cdb8eb0f4b7fa376c6be543`
- History: one commit, `int.blog: automate publication maintenance`

The branch was rebased cleanly after the approved PHP input update reached
`master`. That incoming commit changes `vpsadminServices`; it does not overlap
the int.blog files in this change.

The amended commit keeps the initial implementation and all three fixes in one
change. The original reviewed `d389f205` remains available as
`2026-12-13-int-blog-deploy-pre-review`, with its verification below. Neither
the lockfile nor any deployment driver changes. There are no migrations.

## Scope and behavior

The change is limited to the int.blog static publication modules, their two
helpers, focused tests and the existing operations page. It does not change
`tools/deploy-infra.sh` or any other host.

For live `switch` and `test` actions, the native pre-switch callback takes the
stable publication lock and records an automatic pause with exact source and
candidate policy/system identities. The publisher belongs to a dedicated
systemd target that stops during reconfiguration. The non-root receiver reports
ready only after it has loaded its credential, validated the active policy and
bound its listener. A root post-start action requires a successful native
activation for the matching boot, attempt, policy and selected destination
before it reconciles content and resumes.

Manual pause and rollback records replace automatic authority and remain
sticky. A failed transition stays paused. Exact transition retries are accepted;
a changed retry destination is rejected. Manual recovery cannot reopen either
the source or destination while the NixOS switch lock is held.

`boot`, `check` and dry activation do not change the running publication. At an
actual boot, recovery additionally requires `/run/booted-system`, the exact
prior resumed identity and a root-owned once-per-boot decision. Fresh installs,
manual or rollback pauses, malformed records and disabled publication stay
closed.

Control schema 2 is unchanged. The optional automatic owner appears only on a
paused record, so older readers still see a pause. Manual operations replace the
whole record. No state migration is required.

## Review corrections

- The pinned stage 2 and native switch both call the selected generation's
  `activate`. The int.blog builder uses the existing activatable-system
  builder commands to put an observer around that executable. It forwards
  arguments and returns the original status. The pre-switch callback and
  observer entry invalidate any preceding success. The root-owned `/run`
  record gains a policy digest only after the native script returns zero
  and the candidate identity is active. The token must still be the current
  attempt. A failed native script can set the symlink and leave a ready
  receiver without permitting publication. The unrelated-unit exit status
  remains under the existing NixOS switch implementation.
- Every manual maintenance exit takes the stable publication lock and tries
  the native NixOS lock without blocking. It holds a verified existing inode
  through reconciliation and state write, including ownerless manual pauses
  and rollback. Unsafe locks fail closed.
- A genuinely absent native lock can occur after boot to a retained source.
  The helper avoids creating that file or its parent. A newly starting native
  switch must pass its pre-switch check under the stable lock already held by
  manual recovery.

The amended deterministic tests simulate a live and a boot activation failure
with the current symlink selected and startup attempted. They cover stale
same-generation evidence, boot-ID mismatch, manual entry and rollback during
a switch, native-lock retention through the actual recovery transaction, and
reboot recovery before NixOS creates its lock. The upload fixtures retain the
fixture lock path when calling manual exit. The separate native fixture is
documented in [blog-native.md](blog-native.md).

## Verification at dc9e236b

- Committed `git diff --check 8795177f..HEAD` passed. The normal Nixfmt and
  commit-message hooks passed with one advisory wrapping warning. The first
  amend reached the hooks before its message file existed. The retry used the
  completed file and the same staged patch.
- In the repository's declared Nix shell, `tests/blog-static-release.py` passed
  37 of 43 tests, with the six existing subordinate-UID cases skipped.
  `tests/blog-upload.py` passed all 15 tests, including the resumed upload
  cases with the disposable switch lock. The duplicate zip member diagnostic
  is expected from the corruption test.
- Both existing Nix module projections passed on pinned `nixpkgsStable`
  `66c57d8321982360dbdfea29dc7815778ae28b97`. The generated builder commands
  include the observer only with publication enabled. The existing notify unit,
  publication target, root post-start and non-root receiver checks still pass.

[Python log](blog-review-fixes-1/final-python.log) ·
[Nix result](blog-review-fixes-1/final-nix.json) ·
[Amend hooks](blog-review-fixes-1/amend-final.log)

The source is ready for the same independent reviewer, with general,
architecture, scope and risk coverage of the three findings. This change
affects host activation and publication admission. The amended native fixture
is assigned to its existing owner after review. Publication and integration
remain lead-owned. [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

## Earlier revision verification

- Normal pre-commit Nixfmt hook: pass.
- Normal commit-message hooks: pass, including text width.
- `git diff --check origin/master..HEAD`: pass.
- `nix develop --no-write-lock-file -c python3 tests/blog-static-release.py`:
  37 tests pass; six existing subordinate-UID privilege cases are skipped in
  this environment.
- `nix develop --no-write-lock-file -c python3 tests/blog-upload.py`:
  15 tests pass. The existing duplicate `receipt.json` corruption fixture emits
  its expected Python zip warning.
- `tests/blog-static-module.nix` against the pinned `nixpkgsStable`: pass. It
  verifies the `$1` candidate and `$2` action callback, disabled mode, generated
  `blog-publication.target`, and `X-StopOnReconfiguration=true`.
- `tests/blog-upload-module.nix` against the same input: pass. It verifies the
  generated notify service, target dependencies, root `ExecStartPost`, restricted
  writable paths and unchanged non-root upload service boundary.
- The pinned NixOS switch implementation was checked at
  `/nix/store/a5i5zvgfqy8vcib1a4hx70hlyx8nacjm-source`: it supplies the documented
  pre-switch arguments, holds `/run/nixos/switch-to-configuration.lock`, stops and
  restarts active targets with `X-StopOnReconfiguration`, and sets
  `/run/booted-system` only during boot.

The generated-unit checks cover the first upgrade through the changed publisher
unit and later unrelated switches through the active publication target. No
production command, real host activation, VM, fleet check or deployment was run.
The skipped privilege tests and a real systemd activation remain native
integration coverage, not a local pass claim.

## Review focus

- automatic owner and retry validation under the stable lock;
- operator pause and rollback precedence;
- source and destination recovery while the switch lock is live;
- boot identity and once-per-boot replay protection;
- systemd target ordering, readiness timing and root/non-root separation;
- unchanged upload authentication, request handling and publication transaction
  behavior.
