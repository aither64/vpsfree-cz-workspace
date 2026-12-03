# Final review packet

User request: diagnose and fix failed workspace portal archives, finish them using operator recovery if needed, merge repair changes, deploy aitherdev through configuration and release its reservation afterward.

Read plan.md, design.md and state.md in this directory. The scope is two demonstrated lifecycle bugs, recovery of four original operations, and mechanical runtime pins. High risk because archival removes worktrees and deployment affects the live portal. Apply general, architecture/repetition, scope/proportionality, risk/compatibility lanes from mandatory-change-review. Local operator is trusted; preserve remote authorization, identities, journal evidence, cancellation and data safety. Do not review speculative hostile local filesystem manipulation.

No new APIs, schemas or migrations. Existing archive receipt/journal policy remains. No obsolete approaches, no repeated pin stream: one final runtime revision per workspace/configuration. Two independent functional commits keep deadline and shutdown corrections separable; accompanying tests/docs belong with each.

Acceptance: slow filesystem readiness remains cancellable without the former 30-second ceiling; native checks and lock acquisition stay bounded; Pi retirement waits for the original async stop with no duplicate Stop, refusing changed tuple/unknown outcome and requiring terminal plus current drain proof. Cancellation followed by original-journal retry must work. Original requests must finish/reconcile with branches retained and tracking synced.

Owners/consumers: dev-workspace portal web archive preparation invokes its Ruby CLI readiness and native team identity helper. Pi lifecycle CLI invokes runtime InterruptLifecycle/Retire and the host helper. Workspace nested dev-workspace selection and configuration devWorkspace channel consume the runtime. Host helper implementation/protocol stays unchanged.

Documentation inventory: archive readiness/shutdown → runtime maintainers/operators, reusable recovery/reference → dev-workspace/docs/session-archive-recovery.md, linked from README; covered by focused regression tests and live incident evidence. Concrete deployment procedure → site operators → vpsfree-cz-configuration/docs/operations/pi-runtime-aitherdev.md, checked unchanged. Exact operations/deployment revisions → incident record → this directory/state.md and rollout.md. No moved text, supported upgrade removal or changed retention policy.

Quick checks: archive preparation/repair web suite passed (53.875s), CLI admission suite passed (5.742s). New Pi asynchronous stop cases passed with selected pinned Pi 1.5.2 SDK. Existing TestRetireSharedRuntimeAndRetry failed identically on unchanged baseline; corrected its stale attachment hook expectation to match existing positive observation reuse. Final new regression checks and exact heads follow below.

Non-goals: redesign lifecycle storage, broaden recovery authority, change retained team settings, change archive retention or add deployment release receipts. Native timeout remains a refusal with original operation retryable. System/profile rollout is prepared after review; no completed-deployment claim yet. Pi failed original archive already completed with installed CLI retry and original journal; portal reconciled complete and tracking sync is synced.

Reviewer policy: no valid retained roster (external threadless repair initiative). Installed package c6hw3p6ikwgpcw0glsjcq1yrm9fc4n5c-dev-workspace-0.2.0 catalog default delegated reviewer is gpt-6.1-sol/xhigh. Use one fresh standalone reviewer and preserve identity for any material follow-up.

## Exact review ranges

- dev-workspace: `4e996b25b662259cc01f4469579bfbaceb1b9054..30cf0d9d1db6076443b1c8bc718e60788e9420c9`, worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-archive-process-recovery/dev-workspace`.
```
30cf0d9d pi: wait for the original asynchronous lifecycle stop
baf72f76 archive: separate filesystem readiness from native deadlines
```
docs/session-archive-recovery.md                |  15 +++-
 portal/internal/piruntime/lifecycle.go          |  49 +++++++++++-
 portal/internal/piruntime/lifecycle_capture.go  |   5 +-
 portal/internal/piruntime/lifecycle_test.go     | 102 +++++++++++++++++++++++-
 portal/internal/web/archive_preparation.go      |  21 +++--
 portal/internal/web/archive_preparation_test.go |  39 +++++++++
 6 files changed, 216 insertions(+), 15 deletions(-)
Working tree status: clean.
- vpsfree-cz-configuration: `47f7307f98d640dba8627b86bb09cc65a1c2b302..221d898d6129dccf9842ab47adf537fcc1fbd32e`, worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-archive-process-recovery/vpsfree-cz-configuration`.
```
221d898d inputs: set devWorkspace to 30cf0d9d
```
flake.lock | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
Working tree status: clean.
- workspace: `c9dcced13dbc5337ddc523a05b2bee5f8e556c20..60ca20f036a168df2d67fd1b1c00dce306afd52a`, worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-archive-process-recovery/workspace`.
```
60ca20f03 inputs: select archive readiness and shutdown fixes
```
flake.lock | 8 ++++----
 flake.nix  | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)
Working tree status: clean.

Final quick checks: Pi existing/new focused suite 11.823s passed; web real >30s scan/cancellation/threadless suite 31.313s passed. Matched workspace/configuration deployment contract passed. Configuration Overcommit hooks passed. All intended changes committed. No migrations or repeated update streams.

## Direct review remediation and final ranges

Reviewer report retained in state.md. Two requested narrow corrections and one
placement correction were implemented and verified directly under skill step 9.
Runtime final range is 4e996b25..c3b4fac6466acbdf3cd979cc8b019b93e5566735:
- e49f6c8b archive: separate filesystem readiness from native deadlines
- c3b4fac6 pi: wait for the original asynchronous lifecycle stop

Both corrections were folded into their owning commits. Workspace pin is
 e334528c5, configuration pin is 9cec687a676a8648df5f8c2167158d8b3bc5c256;
both select c3b4fac6. Each pin stream contains exactly one final update.
No migration or persisted schema changes. The independent final-history
conclusion is preserved; no superseded update or design is retained.

## Live validation follow-up final review

Review exact committed runtime range c3b4fac6466acbdf3cd979cc8b019b93e5566735..
4e5bacaaf5661122d869dc2817cebad3011708ba. One commit, no migrations or pin
updates yet. Earlier runtime/pins are now merged and deployed; do not rewrite
that history. Same reviewer, all applicable lanes (general, architecture,
scope, risk) focused on this receipt-validation correction.

Live CLI fixture archive 2026-12-02-archive-recovery-smoke moved tracking then
failed native retirement: accepted lifecycle command original target changed.
Portal auto-discovery had persisted a receipt with JournalTargetID and no
browser TargetID. ValidateLifecycleCommandReceipt unconditionally used the
absent browser target. The correction handles only archive receipts without
browser target, requires a live original journal, nonempty immutable evidence,
retained root equality and existing evidence match, then checks the already
captured journal target. Existing browser target never falls back.

Quick checks passed: TestLifecycleCommand, TestLifecycleCaptureEquality,
TestLifecycle.*Journal, Test.*Lifecycle.*Input across internal/web (0.860s)
and cmd/workspace-portal (0.089s); git diff --check. Tests exercise tracking move,
missing/changed journal/evidence/target, browser refusal and read-only receipt.
No new schema/API. docs/session-archive-recovery.md explains CLI-discovered
receipt semantics in its existing journal reference. Deployment remains under
held aitherdev claim; original smoke journal retained for forward retry. Two
original user archives still executing; Pi and worker-monitor recovered.


## Monitor retirement budget final review

Exact runtime range 4e5bacaaf5661122d869dc2817cebad3011708ba..f806d0ffc592668cb5a2a1afb395ec8abe899a35.
One focused commit (monitor: allow the native retirement budget for archive batches).
All earlier runtime and pin commits are merged and protected. No superseded
unmerged history, repeated update stream, migration, schema or protocol change.
Scope: repeated live monitor retirement timeout for 87 retained operations;
original worker reached 40 archived, ordinary retry 51, each exhausted the same
30-second CLI context. Change only archive action to a three-minute native batch
budget; other actions retain 30 seconds. All existing proofs and retry state remain.
Consumer: Ruby sync_monitor_lifecycle! calls the generic runtime CLI, consumed
by workspace profile and matching configuration runtime pin. No consumer API change.
Risk high because lifecycle/native retirement; general, architecture, scope, risk
lanes. Boundaries: trusted host operator, untrusted remote clients unchanged.
No generalized per-operation deadlines, bypasses, new retry driver or state edits.
Quick checks: command monitor archive tests passed 6.657s; internal monitor
lifecycle/retirement/quiescence batch passed 8.073s; diff whitespace clean.
The first internal regex selected no tests; corrected selection passed and is
its accepted evidence. No new constant-mirroring test; the live scale failure
provides reproduction, final recovery will validate it after review.
Docs: native monitor retirement budget and partial retry → runtime operators,
reusable operations/reference → README-linked docs/session-archive-recovery.md.
No guidance moved or removed. Exact incidents and deployment evidence remain
in state.md/rollout.md. Same retained CLI reviewer 01a238ef-a178-73b2-9663-0a1b3e088e46,
gpt-6.1-sol/xhigh, full execution policy, read-only assignment. Review directly,
no nested agents. Do not edit files or run long checks.

## Final CLI and candidate recovery review

Review complete runtime range f806d0ffc592668cb5a2a1afb395ec8abe899a35..c6d7b9f182c10e6f054b3fb2c6538bac0b23f1f6.
Two commits: dbfd5e16 fixes CLI receipt/monitor retry ownership and moved targets;
c6d7b9f1 supplies verified candidate helper generation while retaining selected
predecessor CLI/host guards. All earlier commits are merged and protected.
No obsolete unmerged history or migrations. Consumers will each get one mechanical
pin to this exact published final runtime; no repeated unmerged pin stream.

High risk: destructive lifecycle recovery, existing journal and generation checks.
All four lanes apply. Retain reviewer 01a238ef-a178-73b2-9663-0a1b3e088e46,
gpt-6.1-sol/xhigh, read-only assignment with full execution policy. No valid
managed lead/roster exists; same independently retained CLI reviewer continues.
User requested fixes, original archive completion, deployment, merges and release.
Scope excludes new recovery formats, receipt edits, changed archive policy or
recovery by selecting a candidate prematurely. Trust local host operator, preserve
remote request/auth boundaries. Existing helpers remain owners of journal, root,
observer-binding and inherited-lock proof.

Quick checks: Ruby monitor caller 12/194, host archive recovery 15/262, all pass.
README-linked docs/session-archive-recovery.md owns reusable operator behavior,
CLI discovered receipt semantics and candidate recovery generation explanation.
Source and tests support both changes; no moved/deleted guidance. Individual live
operations remain in state.md/rollout.md. Runtime is consumed by workspace nested
input and configuration devWorkspace channel; same matching pins and system then
profile order. Old packages read unchanged state but retain the prior refusals.

## Candidate communication correction

Final amended runtime range f806d0ffc592668cb5a2a1afb395ec8abe899a35..2ea2cce45d79dbd05bb283090d35dcfb3f223ee2.
The original smoke retry passed monitor/native work but stopped at communication
expiry: candidate recovery omitted the borrowed transition invocation. Folded
into the owning unmerged candidate commit; the CLI receipt commit is unchanged.
Modern recovery lends the host descriptor through existing --transition-lock-fd,
interactive execution preserves it, and communication expiry uses the invocation's
selected predecessor helper. Native archive work still uses the candidate.
Legacy executor path remains unchanged. No new fields, formats or migrations.

Ruby host 15/272 and monitor caller 12/194 pass. Real Go/Ruby communication
admission checks pass, covering the interactive descriptor chain and selected
helper dispatch with success/failure and retained parent EX. Same docs placement
and trust boundaries. Review affected correctness/architecture/scope/risk lanes
and final two-commit history; no other design change. Matching pins will be
consolidated into their unmerged owning updates after runtime publication.


## Final mechanical rebase and integration

Fresh upstream runtime master ed4f7c866ff1235018a9407fe1497ce73d27a7f6
adds reader-aware waiting for team assignment. The archive series rebased without
conflicts from f806d0ff..2ea2cce4 to ed4f7c86..68a6b94a. `git range-diff`
reports both patches identical: dbfd5e16 → 61e1f9ad and 2ea2cce4 → 68a6b94a.
The original final independent report remains admission-recovery-review.md,
reviewer 01a238ef-a178-73b2-9663-0a1b3e088e46, gpt-6.1-sol/xhigh, all four
lanes, no findings or migrations. No new archive behavior was introduced.
Combined focused monitor/assignment checks passed 24/316; host recovery 15/272.

Consumer pins were regenerated and consolidated to one commit each: configuration
8912a195 on 22755e04; workspace 022f17b70 on d6421a370. The workspace baseline
advanced only through archive tracking. Semantic lock comparison shows only the
intended runtime nodes changed, and the deployment contract passed. Extension
39470c64 and codex-web 3360e1bc are unchanged and equal their remote master heads.
Both final consumer commits are mechanical selections of the patch-equivalent
runtime, with no handwritten configuration, schema or migration changes.
New exact artifacts were built rather than reusing old derivations. All three
final exact feature heads are merged in remote master; short claims released.
