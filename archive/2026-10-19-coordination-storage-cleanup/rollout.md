# Prepared rollout

Status: user-approved integrate-first rollout; preparing native execution.
Review and patch-equivalent refresh checks pass; refreshed builds/CI are running.
No default-branch feature integration or activation has run yet.

Candidate runtime: 7ceb6b943c7fa6e6db2b42b1fc2d9732c6413e03.
Workspace composition: de3237e8b93b2d1de8f4ee1bb6835db229be92d0.
Configuration: 3195c4451dea8ffaff17d2974a5eca67d5d829a0.

Build the composed workspace's default package with a
session-owned output root, using a fresh installed-policy verification watcher.
This workspace exports `default` and `vpsfree-dev-workspace`; it does not export
`dev-workspace`. Run the disposable native-profile exercise from the runtime's
Nix environment, retaining compact results. All three feature branches are
published. Inspect applicable CI for the exact final runtime head.

Before activation, prepare the exact aitherdev system artifact and application
profile through native coordination. Read the installed coordination/integration
guides and the configuration's aitherdev operations guide. Resolve this session's
threadless native ownership through supported commands. Current session startup
was --no-codex, so it has no managed conversation. Supported initialization may
require stopping and restarting only this empty runtime, as described in
notes/dev-workspace/2026-10-16-threadless-start-and-configuration-hooks.md.
Include that exact lifecycle action in the final rollout approval request:
ordinary completion does not authorize a session stop. Do not edit authority
metadata. A resource owned by another session must be awaited through the
coordinator.

A read-only coordinator status check during preparation found no active local or
foreign machine reservations. This is an observation, not a reservation or a
guarantee of later availability; activation must still pass native admission.

Required user direction is integration of dev-workspace, workspace and
vpsfree-cz-configuration into their respective master branches, plus activation
of the matching aitherdev system and workspace user profile. Record the exact
direction and scope before submitting any mutation. Deployment remains separate
from integration approval.

Activation order is matching system module then composed application profile,
under the same aitherdev reservation. Keep the reservation until deployment
verification and exact integration proofs are complete. Workspace selection is
forward-only; recover a failed admitted transition under its original attempt.

After activation, inspect collector dry-run output and the scheduled service's
results. Verify live references remain, complete scratch is removed, profile
selection stays unchanged, and the selected generation plus predecessor remain.
Measure available filesystem space and Nix root changes; ordinary host Nix GC
owns store deletion. Do not claim bytes freed merely from released references.
Keep compact journals, feature refs and this session's records.

## Built final artifacts

All checks passed for the exact candidates above. See verification.md and
final-artifacts.json. Application package m72n1y584cafyzi09na546ll751hwnpl;
matching system bd52dj1ba0sai0bd2w2qmhjnmzxg1p8p, confctl generation
2026-10-19--10-43-01. Native coordination preparation and admission follow the
explicitly authorized empty-runtime initialization. No reboot is requested.
This record describes prepared operations; none has been activated.

## Approved execution update

User: "aha, ok. deploy and merge" after the named three-master/aitherdev request.
Approval is recorded in rollout-approval-source.json and state.md. Empty runtime
was stopped with exact-slug confirmation and initialized through ordinary start;
retained thread is 01a153ed-e471-7010-b678-dae0a7871d90, no roster was added.
The external lead retains foreground supervision. Do not request approval again.

Current final ranges are in approved-refreshed-heads.json; review provenance is
in approved-review-reconciliation.md and accepted-*.json. Original built outputs
above remain historical verification evidence and are superseded for activation.
Use approved-verification-result.json and the artifacts built from those exact
heads when the current batch completes. Native integration may certify and
verify further mechanical tracking/pin refreshes; substantive changes return to
this lead for applicable review. Never activate a stale configuration baseline.

Storage baseline is in storage-before-rollout.json: about 47.9 GiB of source
checkouts, 37.3 GiB of integration scratch, 63 profile generations and 436 total
coordination root links. Available filesystem space was about 68.7 GiB. Measure
acceptance under the held reservation through acceptance-checklist.md, then
finish the reservation; preserve the session and feature refs.
