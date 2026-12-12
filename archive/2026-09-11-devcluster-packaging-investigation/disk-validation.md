# Per-disk preservation validation

The accepted contract is implemented in vpsAdminOS and consumed by both packaged
development-cluster providers. Feature branches remain unmerged.

## Behavior

| Operation | Managed disk with `preserve=true` | Managed disk with `preserve=false` |
| --- | --- | --- |
| VM start with existing image | Reuse contents and size | Replace from source image or blank size |
| VM start with missing image | Initialize from source image or blank size | Initialize from source image or blank size |
| `test` cleanup (default) | Delete | Delete |
| `debug` / `test --no-destructive` cleanup | Retain | Retain until the next VM start |
| `--fresh` | Delete once before the evaluator/attempt | Delete once before the evaluator/attempt |
| Explicit disk destruction | Delete | Delete |

External files (`create=false`) and block devices are not managed; they are never
recreated or deleted, and cannot request `preserve=false`. All managed disks,
including NixOS roots, default to preservation. vpsAdminOS direct-boot temporary
roots remain temporary. Test/debug share the existing hashed test directory.
Old debug directories remain untouched without discovery or migration.

## Review

Four required independent lanes used gpt-5.6-sol/xhigh. The duplicate Important
finding concerned a child closing its own state lock. Commit 227d590c9 fixes
owning-child retention while releasing unrelated worker locks; the two-state
process regression and full runner suite pass. No expanded contract required
a review rerun.

The first VM fixture assumed sdX names. A live mapping showed the root on sdb,
data on sdc and scratch on sda. Commit ea362b3ab corrects only the new fixture
to use its configured AHCI paths, assert block devices and select the pool
path explicitly. The obsolete fixture was interrupted and cleaned up before
the corrected fixture ran in separate disposable state.

## Completed verification (September 12)

- OSVM:118 examples,0 failures. Test runner:235 examples,0 failures.
- Normal hooks, RuboCop, Nixfmt, shell QEMU lifecycle and image-reuse checks pass.
- Organization runner contract3/9 and workspace deployment contract3/14 pass.
- Final organization flake check, CI and eight-config/two-runner smoke pass.
- NixOS driver and Alpine start/stop pass.
- Real debug → test --no-destructive → debug retains the root marker.
- Debug --fresh resets once; a new marker survives an in-session VM restart.
  A subsequent normal test passes and removes all managed images.
- Module-autoload passes all16 examples and cleanup (791.7 seconds).
- Existing OS driver passed locally in 1725.26 seconds.
- Final disk fixture passes all three examples and normal cleanup (605.43 seconds).
- Installer prepared disks, installed the OS, booted the shared installed disk
  and initialized pool storage; rebuild also passed. Its first boot timed out
  under earlier host contention. The exact first example passed separately in
  553.93 seconds with the same ISO/config and normal timeout. The original run
  stays red; all six example behaviors have now passed across these checks.
- Final CI at OS head 1b6566219 passed both VM drivers, disk preservation,
  all distribution start/stop variants, module loading and the full installer.
  The installer passed all six examples in one run (804.72 seconds).
- The complete suite passed 78/80 tests and remains failed for the two existing
  livepatch/NFS fixture failures. Downloaded and inspected both logs/artifacts;
  exact symptoms match the earlier staging baseline. OS build/cache and both
  livepatch lifecycle jobs passed. Details are in ci-investigation.md and
  disk-ci-evidence.txt. No blind rerun was used.

## Fixture corrections and local environment

The final fixture imports with-tank.nix, supplies its pool configuration through
config and appends only the scratch disk. Initial sdX assumptions failed because
Linux reordered devices. NixOS now uses verified AHCI by-path links. vpsAdminOS
does not expose by-path links, so its final fixture uses observed QEMU by-id
links QM00005(tank) and QM00007(scratch), with a bounded block-device check.
A2GiB debug probe created the pool and started Alpine successfully. The fixture
sets boot.qemu.memory=2048; top-level machine.memory is ignored for direct OS
VMs. These are narrow test corrections after the four-lane review, with no
runtime-contract changes. Final OS commit:1b6566219.

Independent test runners plus both clusters filled the host's48GiB /dev/shm.
Stopped only owned affected disposable evaluators, recorded the failed attempts,
and bounded the remaining tests while completing/stopping the clusters. The
fixture's missing by-path links were a separate error discovered with available
memory. Interrupted/failed attempts are not counted as passing.

The plain installer flake snapshot cannot evaluate because channel.nix uses a
nullable source revision; this also fails on the previous deployed revision.
An isolated git archive plus the actual .git-revision uses the existing release
metadata contract and builds the ISO. Installer checks use that export.
No kernel was compiled locally: installation logs show cached Linux and only
module/initrd assembly. No installer or kernel code was changed.

## Retained clusters and deployment

Both providers passed bridge start, live update, full restart and original
host/container marker checks. vpsAdmin retained API VPS1 and its hostname and
passed API stop/start followed by another data check. Standalone OS retained
packaging-smoke and passed its container start/stop. Both final stops completed
normally; an earlier vpsAdmin stop used its existing DNS shutdown timeout
fallback, recorded in state.md. All five original images remain.

Initial vpsAdmin bootstrap used the previously rendered closures already on its
retained roots, with the new runner reading legacy diskImage input. The temporary
wrapper retained provider lifecycle/identity/bridge checks and the runtime
shared generation lock. Subsequent update/restart used stable commands; the
bootstrap helpers have been removed. Password-reset state was never mutated.

Final package1kvgk55zc6z0j2nabiljhxq2m0yqll7q is installed with Codex0.154.0,
generation26. Portal, router, Codex and tmux services run. The HTTP endpoint
returns401 at its authentication boundary (no credentials; local TLS trust was
not validated by that probe). A queued reconciliation correctly rejected its
superseded generation during switching; rerunning the installed unit passed.

Organization head60649982 and workspace head3b729b46 remain pushed/unmerged.
Their OS smoke pin ea362b3ab contains the final runtime behavior; subsequent OS
commits change only the independent fixture. OS CI 34648101590 has finished;
superseded 34645415490 is cancelled. No session cleanup/archive is requested.

After final fixture/package changes, a current provider evaluation produced new
NixOS closure paths. Bootstrapped the retained vpsAdmin roots using their known
configuration, then ran the final installed `vpsadmin-devcluster update <slug>
all`. It returned 0. All three guests now run their final configured closure;
`nix-store -qR` followed by `nix-store --check-validity` passed for every reference
on each guest. API VPS1 and both host/container data markers passed again.
This final pass refreshes closure availability for the next start without
another code change or disk reset.

Both clusters are now stopped. This last vpsAdmin stop used the existing
120-second fallback while the DNS primary waited for its control daemon's
systemd stop job. The runner and all four QEMU processes exited; a repeated
stable stop cleared stale readiness metadata. Both status commands report
stopped over bridge, with all five original images present. Temporary bootstrap
helpers and private captures were removed. The earlier normal-stop/full-restart
acceptance remains recorded separately from this final timeout result.
