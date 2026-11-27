# Integration evidence

## vpsAdminOS staging

- User-authorized target: `vpsfreecz/vpsadminos`, branch `staging`.
- Fresh target before merge:
  `3e12206ba49afd839ecdffce4d20219ed1fd8d6e`.
- Reviewed feature and final target:
  `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`.
- Repository claim:
  `4e209a83-1e01-4565-a485-d0de70a0ae57`, held for the fresh
  target/ref check, FF-only merge, hook-enabled SSH push, and remote proof;
  released at `2026-11-27T21:10:03Z`.
- `git merge --ff-only` advanced the disposable target checkout, and the normal
  SSH push advanced only `staging`. A subsequent `ls-remote` returned
  `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` for both `staging` and the
  retained feature branch.
- The ambient Overcommit 0.71 post-merge wrapper could not read the repository's
  trusted 0.76 signature history and printed its known signature warning. The
  merge itself was a clean FF, publication ran under the trusted 0.76 bundle,
  and `overcommit --run post_merge` was rerun successfully under that bundle
  before the claim was released. No hook was bypassed and the remote mutation
  was fully reconciled.

## vpsAdmin master

- User-authorized target: `vpsfreecz/vpsadmin`, branch `master`.
- Fresh target before merge:
  `991c455b1d515886642e680939fc2a5db8d39e87`.
- Reviewed feature and final target:
  `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`.
- Repository claim:
  `6b75e0b6-ee31-4431-9e49-f12dbc9025ef`, held for the fresh
  target/ref check, FF-only merge, hook-enabled SSH push, and remote proof;
  released at `2026-11-27T21:10:46Z`.
- The complete merge and push ran with the established repository hook
  environment. `git merge --ff-only` advanced the disposable target checkout;
  the normal SSH push advanced only `master`. A subsequent `ls-remote` returned
  `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` for both `master` and the
  retained feature branch.

Both disposable target worktrees were removed after their claims were released.
No source-repository claim remains held. These two operations integrated source
only; they did not deploy or activate machines.

## vpsfree-cz-configuration master

- User-authorized target: `vpsfreecz/vpsfree-cz-configuration`, branch `master`.
- Fresh target before merge:
  `3ddf5487d02398c90a5c2e462b380050ac24710e`.
- Reviewed generated feature and final target:
  `9b0e2f2112520ec608baf0040f26a30ba7627f2d`.
- Final history contains exactly two generated `flake.lock` commits:
  `4e9b0c3b15224dd813e6df5527249d22806fb4c0` updates
  `vpsadminosStaging` and `vpsadminosOsStaging` to `39d2ebda`; final commit
  `9b0e2f2112520ec608baf0040f26a30ba7627f2d` updates
  `vpsadminStaging` to `6c45b87a`.
- Repository claim:
  `817f3926-c8eb-41fb-9a15-fca9711c7b3b`, held for the fresh target/ref
  check, FF-only merge, required post-merge hook, normal SSH push, and remote
  proof; released at `2026-11-27T22:06:11Z`.
- A fresh `ls-remote` after release returned
  `9b0e2f2112520ec608baf0040f26a30ba7627f2d` for both `master` and the
  retained feature branch. The disposable target worktree was clean and was
  removed after claim release.
- The focused two-node staging build passed before integration. A later broad
  os-staging consumer build was stopped on the user's direction as unrelated
  oververification and is explicitly not an acceptance gate.

All three repository claims are released. The three retained feature refs equal
their intended remote defaults. No deployment, activation, or session lifecycle
action was performed.
