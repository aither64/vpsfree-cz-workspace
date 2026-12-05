---
lifecycle: archived
---

# Image-builder startup failure

Merged into approved remote vpsadminos staging on5December2026 at exact
`81a76e5b3c39d02a03a1c32b72e84f9d842c5202`. Fresh remote proof confirms feature
and staging equality. Normal hooks passed; repository ownership released and
verified. Partial-success upload remains unchanged. No deployment/retry or session
lifecycle action requested/performed; session remains open.

- [x] Investigation/design: bounded live-lock diagnosis and narrow guard.
- [x] Implementation/checks: two-file OS patch and focused local evidence.
- [x] Independent review: four lanes plus bounded baseline refresh, no findings.
- [x] Publication/integration: approved staging ff merge/push/remote proof.
- [ ] Deployment/usability: outside approved merge scope; full module/VM validation unperformed.

## Result

The six PID-file locks belong to the live original systemd build. A later manual
invocation shared its state/disk/socket namespace and failed to acquire those
locks. QEMU exited; the closed-stream error followed. Cleanup lacked cross-process
ownership checks. Exact historical first unlink actor and every weekly occurrence
since November14 remain unproven. User confirmed the running service was overlooked.

The existing wrapper now holds a stable nonblocking per-repository flock before
shared preparation, through synchronous osvm cleanup and the post-run hook. It
rejects a conflicting invocation before shared-resource effects. The wrapper
returns build failure first, otherwise the hook status. The site upload remains
unconditional so successful partial output is published even when a build fails.

## Exact deliverable and remote proof

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`.
- Published ref: `refs/heads/2026-12-04-image-builder-startup-failure`.
- Originally reviewed base: `86360baac0531dc262c59108b6838f942e2b7b4f`; integrated base: `9e45da2f118d5a41dac891c6d70abb47ba6c4eef`.
- Originally reviewed head: `0d1df326a5f40719e727f79d5165b5c1552defc4`; integrated final head: `81a76e5b3c39d02a03a1c32b72e84f9d842c5202`.
- One commit, shared.nix/options.nix only,19 insertions/3 deletions; clean worktree.
- Fresh post-push proof at2026-12-04T20:12:12.659003Z: feature equals final head,
  staging remains exact base. Normal non-force SSH push; comparison captured.
- Own configuration branch/worktree remains clean at exact original
  `9d2ceab013e1e993dec13215df454cf7ae87e587`; no final diff/commits/push.

Both own worktrees/refs/registrations retained. Source session and retained
worktrees remained read-only; ordinary sensitivity verified. No resource claims,
production changes or lifecycle actions were used.

## Packages and acceptance

| Package | Owner | Result / evidence |
| --- | --- | --- |
| D: design | architect0 | Accepted corrected [brief](design.md); partial upload preserved |
| L: lock ownership | implementer0 | Accepted [findings](L-lock-owners.md); bounded reads joined |
| P/G: source/checks/history | implementer1 | Accepted [packet](P-G-evidence.md); exact source blobs, ranges and scoped results |
| R: local baseline preparation | implementer0 | Accepted exact local target availability/no overlap; no acquisition |
| Final review | reviewer0 | Accepted [record](review.md); retained Sol/xhigh/read_only; all four lanes, no findings |
| F/F2: feature publication | implementer1 | F stopped on scope correction; F2 accepted exact remote proof, all effects complete |

Initial gate950a3a1b was withdrawn on user clarification and dropped only from own
unpublished configuration branch via normal rebase. No obsolete history or
migrations/repeated streams remain. Original OS range `ae1f3aa..fccde695` and final
range are independently proven patch-equivalent; exact old/new provenance in
packet. No unnecessary unchanged-test rerun or broad CI wait.

## Verification and limits

Original actual-source literal matrix passed10 cases (~4.5s). After removing the
withdrawn gate, four changed upload cases passed: build0/17 × rsync0/23 return
0/23/17/17 with exactly one upload per attempted build and unchanged argv.
Unchanged guard/sentinel/generic/empty/argv evidence applies to exact retained
committed blobs. Syntax, formatting, parsing-only and diff checks passed.
Normal Nixfmt/KernelEntryCorrectness/commit hooks passed without bypass.

User explicitly approved only the mandatory restricted offline catalog hook
evaluation (“Allow this offline hook evaluation”). No broader module/confctl
evaluation, real VM/image build, actual upload or production verification ran.
Automatic CI was neither inspected nor claimed passed; no CI dispatch/wait.

The original unguarded builder was preserved and must drain/reconcile before any
later authorized activation/retry. New guarded wrappers cannot protect old live
wrappers/direct osvm retroactively. Rollback restores the old concurrency/status
behavior. Full source/input/pin/activation planning belongs to a separately
approved operational step; no such action is pending in this task.

## Operational notes / next

MCP member reporting rejected caller context; documented actual-sender same-session
CLI worked, no team/tool reconfiguration. Initial worktree/hook refusals reconciled
without recreation or bypass. Pre-push refused missing Overcommit config signature;
owner verified unchanged config, remote absence and normal signing before retry.
Both worktrees clean and no executing package/command remains.

Feature publication reused already-present local exact target objects and fresh
SSH metadata instead of fetching, respecting the no-source-acquisition boundary.
User approved vpsadminos/staging merge5December (“ok, merge it”); now integrated.
Configuration pin/production activation remain separate and unrequested.

Initial tracking checkpoint: `c3fb10900`; later working records follow short-task
tracking cadence. Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-image-builder-startup-failure/

## Approved integration, 5 December

Approval: current user message “ok, merge it” refers to the published/reviewed
vpsadminos patch and stated target staging. Scope: vpsadminos/staging only, no
configuration pin or deployment, no image/VM retry or session lifecycle action.
Session identity and matching environment verified again. Selected package guide
read: `/nix/store/sgif9rrq4q0ysqzaqzqaag8p7aszcjcm-dev-workspace-0.2.0`.
M owner implementer1 prepares current remote/feature proof and fresh clean target
checkout/hooks outside claims. Lead owns claim/fresh final check/ff merge/push/
remote proof/release. Stop/release on stale target or hook intervention.

M prepared one local conflict-free rebase onto already-present staging9e45da2f;
new feature81a76e5b. Reviewer0 independently accepted bounded R5 baseline/equivalence
refresh with no affected gaps/findings; exact reconstruction and old/new ranges
recorded in review.md/P-G-evidence.md. Original scoped checks retained, no new
Nix closure equality claimed. Final one-commit series/two-file diff checked by
lead against retained review before merge preparation acceptance.

Capture-comparison final range9e45..81a succeeded. Lead feature publication attempt
using owner-supplied environment was refused pre-push by missing Overcommit config
signature. No claim acquired and no default mutation; raw M-feature-push.log.
Returned exact trust gap to owner1 for normal repair, fresh remote reconciliation,
exact-lease feature update/proof and robust target hook environment. No bypass.

First integration critical section5December: claim
`662f11ee-2d16-42eb-a3e1-ee4330234531` held09:23:34Z after all preparation/review.
Fresh feature81a/remote staging9e45/clean exact target verified. Ordinary ff merge
advanced detached target from9e45 to81a, but post-merge hook reported missing
Overcommit configuration signature despite Git exit0. Lead caught hook output
and withheld push. Reconciled clean target81a and remote staging9e45/feature81a;
no default mutation. Released09:24:14Z and authoritative status verified released.
Normal hook gap returned to owner1 outside claim for actual entrypoint/context
verification; loader-only prep had been insufficient. No bypass or reset, all
sources/review unchanged. Existing detached target81a retained for recovery.

## Final integration outcome

User approval unchanged after conflict-free, independently verified equivalent
refresh. Actual integration target was the clean detached own checkout
`worktrees/2026-12-04-image-builder-startup-failure/vpsadminos-merge-target-20261205`.
First ff merge completed locally but post-merge signature failure blocked push;
all effects reconciled and first claim released before normal trust diagnosis.

Owner diagnosis/actual Git-driven hooks established matching Ruby/Overcommit
context; common signature disappearance actor remains unknown. Lead normal
`overcommit --sign` and actual post-merge/pre-push entrypoint checks passed outside
ownership in the exact lead execution environment. No hooks bypassed or policy
changed. Second claim `7f7e455b-32e5-4b94-96cf-c6a6e09b5721` held09:28:10Z only
across fresh clean feature/target and exact SSH remote checks, approved ff merge
confirmation, required post-merge hook, normal non-force staging push and fresh
remote proof. Clean target81a and feature81a verified; claim released09:28:21Z,
authoritative resulting state verified released. No unfinished command effects.

Fresh SSH remote proof: `refs/heads/staging` and
`refs/heads/2026-12-04-image-builder-startup-failure` both equal exact
`81a76e5b3c39d02a03a1c32b72e84f9d842c5202`.
See raw `M-staging-integration.log` and `M-staging-remote.txt`.
Feature refs, backup refs, worktrees/registrations retained. No PR, config merge,
CI dispatch/full wait, build/VM/upload, production deployment, peer-session or
session lifecycle action. No machine ownership acquired or required.

No remaining merge work or blocker. Existing source/operational validation limits
remain accurately disclosed; deployment is not part of this approved request.
