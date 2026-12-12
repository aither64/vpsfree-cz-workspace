# Per-disk preservation and test/debug lifecycle review

Read the mandatory-change-review skill and your assigned lane reference. Perform
the review directly at gpt-5.6-sol/xhigh; do not delegate or modify project code.
Write your report to disk-review-<lane>.md in this directory.

## Accepted outcome

The user requested generic per-disk preservation instead of preserve_root_disk,
reconciled with test/debug/--fresh, with explicit vpsAdminOS regression checks.
They chose preserve=true for all managed disks, test/debug sharing existing
hashed test state, and explicitly no legacy-debug-directory migration/fallback.
User approved implementation and development user-profile deployment, keep
branches unmerged and disks retained. Password-reset session is read-only.

## Repositories and exact review ranges

All worktrees under /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-09-11-devcluster-packaging-investigation/.
- vpsadminos: e6c4c5cfa27ce3b139bba6475be80cfead4b8df4..93c47378912af5955b3e0d2321ab7b7740482e72.
  872222439 owns OSVM/Nix disk descriptors, preparation, launchers, VM/unit
  fixtures and integration docs. 93c473789 owns test/debug/fresh, locked shared
  state, fork behavior, CLI/unit coverage and lifecycle docs.
- vpsfree-dev-workspace: 19238ca67ad822b362ae60f0cf7e7b4b27d60397..f225b2acd95da50556afb95d7eb0223531485d7d.
  50c91f1 owns shared runner capability contract and tests/docs. f225b2a is
  the separate exact OS test-input pin. SSH remote vpsfreecz/dev-workspace.
- workspace: 8bce054 (rebased equivalent of previously deployed7f083fb)
  ..944d9f09bca949c18c7cf6e9846153fbc6292b68: separate extension pin. Workspace
  feature was rebased onto current shared master175313b; no other code changed.
- vpsadmin at8d0ccafd5b307115ddc4b1f24152ba30ed52e893 is an unmodified
  representative consumer/validation input. Inspect tests/make-test.nix and
  tests/runner/extensions/vpsadmin_services.rb if relevant.

Earlier branch commits were already reviewed and deployed; review the follow-up
from those deployed baselines. Legacy diskImage support is compatibility with
existing external consumers, not an abandoned unpublished iteration. The removed
constructor option was deployed in the preceding phase; old/new provider/OSVM
pairs reject incompatible combinations before VM/disk startup.

## Contract and implementation

Disk.preserve defaults true for managed file disks. false replaces every actual
start; true leaves existing contents/size untouched. Source image or blank size
initializes missing/recreated disks via same-directory temporary + rename.
rootDisk uses shared Disk descriptor and all_disks order. Legacy diskImage
normalizes to the same filename; both root fields together reject. NixOS root
attachment ID/position and extra disk order remain unchanged. destroy_disks and
destructive cleanup remove managed disks irrespective of preserve. External
files/create=false and block devices are untouched; preserve=false rejects.

Test keeps existing default destructive cleanup; debug and --no-destructive keep
files. --fresh resets all managed disks once per evaluator/attempt, also debug.
Explicit preserve=false still recreates on VM start in any mode. Test/debug now
use the executor's existing escaped-test-path + hash identity. Per-test flock
starts before config/log/disk mutations and covers VM cleanup/result publication.
TestState serializes fork against lock registration and closes parent lock FDs
in worker children, preventing an unrelated child from retaining a completed
test's lock. Workers join before propagating worker errors. No new runner modes
or overrides. Old debug directories stay untouched.

vpsAdminOS direct-boot temporary root stays temporary; attached disks retain
existing reuse behavior. Firmware installer intentionally hands off the same
disk paths to a second VM; do not introduce machine-prefixing or reject this
sharing. New RSpec VM fixture verifies root/data/scratch, pool/container contents
and temporary-root disappearance, then explicit reset.

The shell QEMU launcher still keeps its own boot/network command; it implements
the same disk settings. Its Nix check extracts just preparation, discards unused
kernel/QEMU string context and explicitly retains the source image dependency.
This avoids a local kernel build and VM startup for a disk preparation check.

Organization runner requires Disk#preserve + MachineConfig#all_disks for both
providers before machine construction; no root-specific argument. Actual OSVM
code is loaded from selected OS source via existing runner.nix RUBYLIB.

## Quick verification

- OSVM118 examples /0 failures in test-runner Nix bundle.
- test-runner235 examples /0 failures, including mode matrix, fresh aliases,
  retained state, inherited locks, lock contention and worker error cleanup.
- RuboCop clean; Nixfmt and normal commit hooks passed (no bypass).
- qemu-disk-lifecycle Nix check passed (only4 small derivations, no kernel/VM).
- NixOS and vpsAdminOS image-reuse checks passed; new VM config evaluates.
- Organization runner contract3 runs/9 assertions passed.
- Workspace deployment contract3 runs/14 assertions passed.
- OS/provider feature pushes trigger CI automatically; local long VM tests and
  candidate profile deployment have NOT started pending review.

Full flake checks, packaged eight-config/two-runner smoke, selected VM tests
(driver/nixos, driver/vpsadminos, driver/disk-preservation, system/install,
dist-config/start-stop, kernel/module-autoload), real debug/fresh reuse, and
both bridge development-cluster lifecycle/data checks follow review. Inspect
CI failures before reruns; earlier baseline livepatch/NFS/Alpine failures are
recorded in ci-investigation.md and do not authorize ignoring new failures.

## Risk, compatibility and boundaries

High risk: persisted data, destructive resets, changed public disk defaults and
cross-repository package contract. All four lanes required, sol/xhigh. No
production API/DB/protocol/kernel change, no coordinated production-node update.
No disk conversion, offline closure migration, auto-resize, legacy debug search,
new generic runtime changes, shutdown-timeout fix, merge/archive/delete or target
password-reset mutations. Retained NixOS roots need the configured closure
activated before changed boot; disposable tests use --fresh when appropriate.
Both providers now require the new disk API, intentionally raising the previous
standalone OS provider minimum. Rollback only to a persistence-capable pair.
Current installed package remains qvdcxfks49mhgpamiy07qr0h95skzpia; candidate
pins leave generic runtime bcbaf825 and other dependencies unchanged.

Tracking: plan.md accepted follow-up and state.md.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-11-devcluster-packaging-investigation/

## Remediations and final heads

All four lanes completed. The duplicate Important own-child state-lock finding
is fixed in227d590c9 and verified by the two-state fork regression plus235
runner examples. The subsequent VM test exposed only a fixture assumption
about sdX ordering. Commit ea362b3ab selects the configured SATA ports, verifies
block devices and sets the test pool's stable path; evaluation/hooks pass and
the NixOS retention/scratch example now passes. These are narrow corrections
within reviewed behavior, so focused checks suffice under the skill's rerun
rule. Final organization pin60649982, workspace pin3b729b46. Runtime behavior
is unchanged by the last fixture-only commit and mechanical pin updates.

Additional fixture-only remediation:1b6566219 uses the QEMU by-id identities
actually exposed by vpsAdminOS (by-path is absent), checks block devices before
the pool wait and reduces this single-container test to2GiB through
boot.qemu.memory. Direct guest probing verified the mapping and created the
pool/Alpine container. JSON evaluation and normal hooks pass. This correction
changes no runtime contract, so the existing review reconciliation stands;
the full corrected fixture is being rerun.
