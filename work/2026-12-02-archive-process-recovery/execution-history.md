# Archive recovery execution history

Chronological evidence and superseded candidates. See [state.md](state.md) for
the final outcome and [rollout.md](rollout.md) for deployment provenance.

# Archive process recovery

- Phase: final CI and activation. All four original archives are complete and synced; all repair branches are merged.
- Initiative created by this external conversation using dev-session start --no-codex; no previous session binding exists. Team inspection reports no valid lead thread. No roster invented. Use administrative authority for external operator work while preserving this separate initiative identity.
- User authorization: “resolve the failed archive processes ... use operator access if needed ... fix the bugs + finish the failed archives ... aitherdev can be deployed using vpsfree-cz-configuration. changes can be merged when done and release aitherdev afterwards.” Applies to repair changes in dev-workspace, workspace and vpsfree-cz-configuration, default master targets.
- Shared checkout has many unrelated dirty and untracked paths; index was empty. Preserve all unrelated content.
- Selected package initially: /nix/store/c6hw3p6ikwgpcw0glsjcq1yrm9fc4n5c-dev-workspace-0.2.0.

## Phases

- [x] Read workspace procedures and create repair initiative.
- [x] Inventory failed archives and establish root causes.
- [x] Record design; implement fixes and regression checks.
- [x] Commit, quick checks and independent final review.
- [x] Integration verification and all four original archive recoveries completed.
- [ ] Merge final lineage, verify live state and release aitherdev.

Next: finish CI, activate the built system and user profile, restore the archive timer, validate smoke revival/conversation/archive, and release aitherdev.

## Diagnosis evidence

- Four failures: 2026-11-08-codex-version-update, 2026-11-18-livepatch-backport-process, 2026-11-29-worker-monitor-visibility, 2026-11-22-pi-provider-fallback. None are marked sensitive.
- Native watcher /root/archive_readiness_measurement used installed gpt-6-luna/low policy and full access; three read-only checks completed once in 37.600s, 57.017s, 7.855s. CLI invocation lacks accepted browser preparation authority, so each returned a conversation receipt refusal; this is not archive success. Raw measurements are /tmp/archive-recovery-readiness-SLUG.{out,err,result}.
- Private original receipts/journals copied to ~/.local/state/dev-workspaces/administrative-recovery/2026-12-02-archive-process-recovery before retry. Original Pi worker is failed; runtime host terminal/drained, no competing worker. Ordinary interactive retry authorized by the user is running with its original journal and has reached worktree removal.
- Configuration worktree registration succeeded but checkout hook lacked local gems. Preparing its declared Nix shell; no hook bypass.

## Recovery milestone

- Original Pi archive operation 0d28694f1056316d2d2eed05814b9751f5ad731f0224b84fc5b5f91d9d035ad2 completed via ordinary installed CLI retry. All captured checkouts removed, archive tracking retained, runtime retired. Tracking sync reports synced. Portal GET reconciled its original receipt to complete; no receipt edits.
- Runtime fixes implemented: separate filesystem/native deadlines and observe asynchronous Pi stop under the original tuple. Focused web checks passed; the first Pi check skipped without PI_PROBE_PACKAGE, so rerunning with the selected pinned SDK before accepting coverage.
- Configuration shell prepared and Overcommit installed/signed; original checkout hook failure resolved without bypass.

- Baseline verification: TestRetireSharedRuntimeAndRetry fails unchanged at 4e996b25 with “live attachment omitted” using a Go overlay for both production files. Current ensureLifecycleAttachment positively observes an existing attachment and intentionally skips the hook. Updated the obsolete test assertion to require no replacement. The new asynchronous stop suite runs against the pinned Pi 1.5.2 SDK and passed; expanded retry coverage includes InterruptLifecycle.
- Archive preparation/repair regression batch passed: web 53.875s, CLI admission 5.742s. Added a real 31-second readiness command case to cover both outer admission and subprocess deadline.

Runtime final head: 30cf0d9d1db6076443b1c8bc718e60788e9420c9. Final quick checks and exact three-repository review ranges are in review-packet.md. Independent reviewer selected from installed catalog: gpt-6.1-sol/xhigh, fresh standalone (no retained roster).

## Final review and direct remediations

Independent reviewer `/root/archive_final_review`, retained gpt-6.1-sol/xhigh,
reviewed all four lanes on 30cf0d9d and the two consumer pin commits. No Blocking
findings; two Important findings resolved directly: the browser cancellation
handler now cancels the exact preparation attempt after durable cancellation,
and Pi stop polling has an intrinsic three-minute native deadline. Cancellation
regression invokes the real handler during a sleeping readiness command, proves
the process joined, both locks released and cancellation state retained. Passed
0.776s. Extended Pi tests prove a deadline-free caller receives a native deadline,
and deadline/cancellation retry does not repeat Stop; passed 11.171s.
Advisory Pi documentation placement corrected to Shutdown and retained content.
These are the reviewer's requested narrow fixes, verified under skill step 9;
no new public contract or design boundary. Folded into their two owning commits:
e49f6c8bb702c35d03b6e4a5e1e8e505a4204c56 and
c3b4fac6466acbdf3cd979cc8b019b93e5566735. No migrations, obsolete approaches or
repeated pin streams are retained. Earlier profile/system builds passed but need
refresh for this source head. No activation yet.

Final consumers: workspace e334528c54eb7ff30144bbe1ef8fd4ce0fe14979,
configuration 9cec687a676a8648df5f8c2167158d8b3bc5c256. Both published and
select runtime c3b4fac6. Deployment contract passed. Final profile build passed
100.818s and system build passed 172.368s; paths are in rollout.md. Native watcher
/root/archive_integration_checks owns full Ruby + archive lifecycle batch.
CI run 46977976854 at c3b4fac6: session creation smoke passed, essential checks
pending. Superseded run 46976110847 was canceled after confirming its old SHA.
Prepared clean detached merge targets in /tmp/archive-recovery-merge; config
checkout hook's missing gems were resolved in the declared Nix shell and hooks
installed/signed. No hook bypass. Capture-comparison saved for all three heads.
No machine or repository claim has been acquired; no activation yet.

CI 46977976854 completed successfully on c3b4fac6: Essential application
contracts and Session creation smoke both passed. The local lifecycle suite
exceeded fifteen minutes; requested a bounded phase/progress checkpoint from
its owning watcher instead of polling its logs or inventing a deadline.

Watcher checkpoint confirms full Ruby groups completed without failures/errors
(expected skips); VM completed checkout-removal recovery and advanced to
registered-service cleanup/interruption cases. No kernel compilation. Parent
prepared a one-time diagnostic by evaluating the VM derivation
/nix/store/4hrxy15xg1lids3ybhiqkblgr6rw0qd3-vm-test-run-dev-workspace-session-archive-lifecycle.drv,
but did not read or poll logs once the watcher supplied forward-progress evidence.
The original watcher still owns observation; no duplicate check was launched.

Workspace tracking-only master advanced to 1f4bfc459 while tests ran. Rebased
pin commit to a216d51c9ddc390fcddafc6b1574012dac00b76e; range-diff marks the
single pin patch identical, final flake/config/bin content unchanged. Exact
profile derivation remains z4n7hspbfqziw2myj5c885mhf7acfa18-dev-workspace-0.2.0.drv.
The prior unrooted --no-link profile output disappeared before activation
(system output remains valid). Restoring the same derivation with an explicit
session candidate GC root; this is artifact retention, not a source change.

Exact profile artifact restoration completed successfully; profile-candidate now
roots /nix/store/q20ay7dmf4mwfsm0ga1i4c8m93dbczz1-dev-workspace-0.2.0. Deriver
matches the successful candidate build exactly. The clean tracking-only rebase
retains integration approval and reviewed pin content. No extra source tests
were repeated for this artifact-retention operation.

## Integration checkpoint

Full Ruby and VM archive lifecycle batch passed at c3b4fac6 (1919s overall,
1823.67s VM). See integration-checks.log.json for exact derivations and logs.
All final intended heads fast-forwarded and proved on remote master: runtime
c3b4fac6466acbdf3cd979cc8b019b93e5566735, configuration
9cec687a676a8648df5f8c2167158d8b3bc5c256, workspace
a216d51c9ddc390fcddafc6b1574012dac00b76e. Separate merge claims released.
Shared workspace merge held the tracking lock and preserved the empty index and
unrelated dirt. Acquisition first returned waiting; preflight had already begun
when the grant arrived at 22:22:12Z. Git reflog proves the actual fast-forward at
22:22:18Z, after the grant; exact local/remote SHA and held claim were reconciled
before release. Future mutation drivers must wait for observed held state.
No pending merge effects. The selected profile/system have not switched yet.

Dry activation completed exit 0 for generation 2026-12-02--22-51-02. Started
lead-owned deployment batch /tmp/archive-recovery-deploy.py, PID 1532650,
exec session 59636. It deploys that exact generation, proves /run/current-system,
then calls workspace-host switch with the held machine claim and repair identity.
Durable phase logs/result: deployment/{system.log,profile.log,result.json}.

## Live validation and additional receipt bug

Initial deployment completed exit 0: exact system ny2k91... (47.503s), profile
q20ay7... (286.116s), portal health true and original native identities retained.
All three original portal retries accepted as attempt 2 with unchanged IDs.
Worker-monitor is complete and tracking synced; Pi remains archived/synced.
The two large original archives progressed past readiness into capture/removal;
Git tree/object inspection accounts for their longer runtime.

Dedicated CLI smoke 2026-12-02-archive-recovery-smoke proved initial and follow-up
native replies, then exposed a preexisting discovered-receipt bug at tracking_saved:
portal creates a journal-target receipt for CLI work, but native validation uses
its absent browser target. Original journal
9d5585ef435281d8a7419c569ed6b3df576ca5244df09a9788572aa8ffb09b7c
and receipt 3f1a0e71c67dd48302c5c82cfea01aa5dc7961f293e4588d1bc57adfc8588eee
retained; originals backed up privately. No state was edited.

Follow-up runtime commit 4e5bacaaf5661122d869dc2817cebad3011708ba validates
only archive receipts with no browser target against their live original journal,
retained root, nonempty immutable evidence and captured journal target. Quick
web/CLI checks passed 0.860s/0.089s. Initial fixture lacked archive terminal metadata;
corrected fixture before acceptance. No schema/migrations. Owning docs updated.

Retained native reviewer transport rejects direct app-server input to multi-agent
v2 subagents. Fresh CLI reviewer fallback uses installed gpt-6.1-sol/xhigh, full
execution policy and read-only assignment; process session 89391, output
/tmp/archive-recovery-cli-review-result.md. Review still running. All tool/approval
policies preserved. Matching follow-up pins are b99002b3e (workspace) and
2e6d7540 (configuration); only runtime node changed, deployment contract passed.
Current build batch 68258 keeps profile-followup GC root. Machine claim remains
held for verified forward correction and smoke completion.


## Follow-up verification and activation preparation

Resumed external operator work under the recorded threadless repair initiative;
no environment or managed lead binding exists, and no roster is adopted.
Independent CLI reviewer completed all four lanes on 4e5bacaa with no findings.
Its report is retained as followup-review.md. Matching profile/system builds
passed (107.728s/177.011s); dry activation passed. Workspace pin rebased cleanly
onto master at 1ebd3e4f, producing 4e8662099; range-diff marks the
single patch identical. No schema or migration changes; mechanical consumers
select only this reviewed runtime and preserve all other input selections.
The original large workers remain active with observed forward progress through
checkout removal. No replacement worker or journal has been created.

CI 46987918142 passed on exact runtime 4e5bacaa. Follow-up remote masters proved
4e5bacaa / 2e6d7540 / 4e8662099, and merge claims released. Matching deployment
contract passed. Rebase baseline includes only an independently merged KB
assessment instruction change in projects.md; runtime/pin patch unchanged.
That packaged workspace source reference changes the profile derivation:
p8ja6vj0... -> zfspz12a... (postInstall changes only extensions.json and the
workspace update-codex skill source reference). Building the exact final profile
again under profile-followup-final before recovery. The system switch is waiting
for an active system-manager GC job; observed GC progress, no intervention.
The archive observer owns the original workers. Utility policy allows one watcher;
the final profile build and existing deployment handle remain parent-monitored
with bounded output while that observer is occupied.

Final profile build passed at workspace 4e8662099, output
/nix/store/pccg0nm5jl4njvwqpg2xkqw6n946z8cy-dev-workspace-0.2.0.
Candidate recover-archive launched once for original smoke journal, tool session
71042; its log is builds-cli-receipt/smoke-recovery.log. It verified the selected
native protocol and is waiting for transition-lock access behind the original
large workers. Profile selection has not changed. System switch tool session
77784 remains in progress; live system is already 4xil7iwb... and active GC
explains the system-manager wait. Portal health is true. During activation, a
worker-status read briefly failed while both exact units remained active/running;
a fresh portal read reconciled back to running with no error. No state was edited.

The system wait was traced precisely to reloading aither's user units:
workspace-codex-reconcile.service and its pending-only sibling wait on the
transition lock held by archives. GC has finished; it was concurrent activity,
not the lasting blocker. This is expected lifecycle/package exclusion.
Codex-update worker attempt 2 completed all 49 removals and saved tracking,
then its 30-second monitor-lifecycle archive call expired while retiring 87
operations. Store inspection shows 40 archived, one archiving, 46 not yet archived.
The original journal remains tracking_saved. Ordinary CLI retry was confirmed
in PTY 18624; it is revalidating retained Git objects before native retirement.
The initial non-PTY retry refused confirmation before mutation. The smoke
candidate invocation was also non-PTY; interrupted only its exact PID 2735791
while wchan proved it waiting for the transition lock. It exited 130 with no
lifecycle mutation; rerun the same supported candidate recovery in a PTY.


## Monitor batch timeout correction

Second original-journal retry reproduced native timeout after advancing to
51/87 archived monitor operations. Runtime f806d0ffc592668cb5a2a1afb395ec8abe899a35
raises only monitor-lifecycle archive from 30 seconds to three minutes; existing
proofs and other action budgets unchanged. CLI monitor archive tests passed
6.657s, internal monitor lifecycle/retirement/quiescence tests passed 8.073s.
Retained CLI reviewer 01a238ef-a178-73b2-9663-0a1b3e088e46 completed all four
lanes with no findings; report monitor-retirement-review.md. No migrations or
schema changes. Mechanical pins change only their exact runtime node:
workspace ef3127d30, configuration 22755e04. All earlier corrections are merged;
new follow-up is one focused runtime commit and one pin per consumer.
Smoke candidate recovery is now correctly running in PTY 64173, waiting on the
same transition lock. It built the exact accepted pccg0... package before this
follow-up source change; do not start a duplicate. The non-PTY predecessor exited
130 before obtaining its transition lock. System deployment 77784 remains pending
user reconciliation behind original archive cleanup.

Final monitor-budget builds passed: profile 9qzf3bzv5vjf34f8vh7c4bjsw4r18yw1
(104.276s), system generation 2026-12-03--00-19-56 (172.309s), output
/nix/store/cxp8xm2ra6pkap9zy3hysf8xhbmrri68-nixos-system-aitherdev-26.05.20261129.9aa1957.
CI 46992902730 succeeded on f806d0ff. Native watcher /root/monitor_retirement_builds
reported all owned work ended. Recovery candidate 9qzf... now waits in PTY 90596
for the original Codex journal. Original large livepatch worker remains active;
33/43 checkouts removed at the latest bounded checkpoint.

Final runtime/config masters proved f806d0ff and 22755e04. Workspace rebased over
concurrent tracking-only bc1d1489 to d97def2844020ddb37c3d409b5db6a2268f23dcf;
range-diff identical, exact profile derivation bvz9ziqn7jg8wda4z42m3q7r7pg4mppk
unchanged, so successful build evidence remains exact. Ordinary ref claims were
released after proof. One config merge preflight refused before Git mutation
because configuration-shell GEM variables selected extensions compiled with a
different Ruby than packaged dev-session. Released its claim, removed those
variables only for packaged coordination subprocesses, verified, reacquired and
merged normally with hooks. Shared workspace preflight also refused a moved
tracking baseline before mutation; released, rebased and prepared fresh claim.

## Final CLI and candidate recovery corrections

Livepatch completed and tracking synced. Codex candidate retry refused safely
because its monitor helper required the selected predecessor generation; original
journal remains. The discovered-receipt caller and verified candidate helper
generation fixes are committed separately. Ruby caller checks pass 12 cases/194
assertions (0.48s); host recovery checks pass 15 cases/262 assertions (5.10s).
Initial direct Ruby file invocation missed shared fixtures; aggregate runner used.
Two new test fixture errors were corrected before acceptance.

Current/team checks confirm this remains the external threadless repair initiative;
no portal team is adopted. System deployment health failure is a cleanup-service
refusal caused by a GC root changing during its scan. It stopped before GC, as
documented; no ongoing cleanup process or archive-state change resulted.

Independent retained reviewer completed all four lanes on f806d0ff..c6d7b9f1
with no findings. See caller-recovery-review.md. Go MonitorArchive checks passed
1.520s. Configuration af9b0ded and workspace pin select c6d7b9f1, only their
runtime nodes changed; deployment contract passed. A mistyped revision was
rejected by confctl before changes; rerun derived the exact Git HEAD.
Host cleanup refusal was verified as a concurrent GC-root change, no process
remained; cleared only that service's failed status via configured aitherdev
root SSH (sudo required password). System is running again.

Final consumer heads: configuration af9b0dede4d5690c6e1fc3d3c56ecdac593845d2; workspace bd3d05b1bd08eb7d0c4c391c84274d0b5a10e015. Workspace rebase includes only the livepatch archive tracking commit 126a8838c; range-diff marks the pin identical. The saved comparison retains the origin/master base d97def284 and includes the archive tracking commit. An attempt to narrow the same-head comparison to 126a8838c refused without changing it; preserve the saved comparison. origin/master lags the locally synced archive commit. No unmerged migrations or repeated pin stream.

Final candidate builds passed: cnhcp55745j4nz66nwp071195xizj9qy profile
(92.51s), system generation 2026-12-03--00-50-49 / ppa61y1bkg09zj3pip75gzjbf4gm8jl0
(133.06s). Native watcher final_archive_builds ended all owned work. Matching
consumer source heads unchanged. CI 46997635694 still runs essential contracts
and session smoke; no superseded active run exists. Original-journal candidate
recovery now supplies the final integration evidence before profile selection.

The c6d7b9f1 smoke retry passed native/monitor checks and then refused at
communication expiry (missing Pi writer admission), without completing the journal.
Modern candidate recovery lacked the existing borrowed transition descriptor.
Corrected in owning unmerged candidate commit 2ea2cce4: descriptor passes through
interactive execution; communication expiry uses the admitted predecessor helper.
Host 15/272, caller 12/194, real Ruby/Go admission chain (4.680s) pass. Earlier
CI 46997635694 completed success before supersession. Same retained reviewer
checks the affected final range; previous unmerged pins are being consolidated.

Retained reviewer completed all four affected lanes on f806d0ff..2ea2cce4
with no findings (admission-recovery-review.md). Final unmerged series is exactly
dbfd5e16 plus amended 2ea2cce4; no migrations or superseded commits. Configuration
pins consolidated to 67346eb769ca93b3f0b45e38615ae95dbf386f56 using confctl's
generated final message. Workspace pin is 96bea7aee40519518f35ea0995efce2c4e871977.
Only the matching runtime nodes changed; deployment contract passed.

The last build batch uses bounded parent observation: native watcher launch was
unavailable in this continuation. It is the sole batch /tmp/archive-recovery-admission-build-batch.py,
command session 70630; no duplicate watcher or build was started.

The final candidate retry waited behind the scheduled auto-archive scan's shared
transition lock. Inventory showed only the two known pending archive journals,
no new archive mutation. Temporarily stopped the active auto-archive timer and
its scan under operator recovery authority to exclude that competing writer.
Restore the originally active timer after recovery and deployment. No policy,
receipt, journal or reservation record was edited.

Final 2ea2cce4 builds passed: profile vjyhp2i70ps8n6ij26g6pphhri4bn6jv
(79.67s), system generation 2026-12-03--01-00-51 / p68z2jw8kggh1nq3zrmd6wn4jr7rdv2a
(112.88s). Smoke original journal 9d5585ef... completed exit 0 via supported
candidate recovery; thread/runtime retired and journal removed. No profile
selection changed. Original Codex candidate retry is now running, session 47314.

CI 46999176827 passed on exact runtime 2ea2cce45d79dbd05bb283090d35dcfb3f223ee2:
essential application contracts and session creation smoke succeeded. Long
archive/Ruby baseline evidence and final focused recovery checks remain scoped
as recorded; no unrun extended workflow is claimed. Final CI JSON is retained.
The old selected portal still showed the smoke receipt paused during the next
candidate transition; CLI journal completion is proved, portal reconciliation
will be verified after recovery/activation. Smoke tracking commit advanced shared
master to 7dc663d2c; preserve it in final workspace rebase.

Original Codex retained-object preflight completed; its accepted interactive
confirmation was supplied and the ordinary candidate archive executor resumed
the original journal. No new operation or profile selection was created.


## Final original-journal recovery and concurrent integration

Candidate recovery session 47314 completed exit 0 for the original Codex
archive. Thread/runtime retired, archive committed locally at d6421a370,
original journal removed. All four original targets have archive tracking and
no work/worktree paths or pending archive journals. The old selected portal
still shows the old Codex failure; recheck after final profile activation.

Fresh fetch found runtime master advanced to ed4f7c86 (team-assignment shared-lock
waiting). Clean rebase produced 61e1f9ad and 68a6b94a; range-diff marks both
archive patches identical. The baseline change is confined to team assignment
and its tests/docs; no archive interface or migration change. Retain the final
independent review and merge authorization. Focused combined monitor/assignment
checks passed 24 runs/316 assertions; host recovery passed 15/272. An initial
name filter selected zero monitor tests and was corrected before acceptance.
New exact final pins/builds are required for the rebased runtime.

Final rebased consumer heads: configuration 8912a195f9f18a02a41d5c6af4db67ea80f91fd4,
workspace 022f17b708845bd3216189e86f56f96899dbd59c. Each retains exactly one
unmerged generated pin commit; only the runtime lock node changed, extension
and siblings unchanged, deployment contract passed. Workspace baseline additions
are only original archive tracking commits. Runtime and workspace remote masters
now prove their exact heads; corresponding claims released. Configuration claim
briefly waited for another merger and is now held for its final integration.
Build watcher rebased_archive_builds owns the single final profile/system batch;
installed utility gpt-6-luna/low, full-access policy. Rebased CI run 47001882818
is separately observed with bounded parent reads under this threadless initiative.


Rebased final builds passed: profile /nix/store/1yhvvp787icjd7ilf4si853kr212gc3r-dev-workspace-0.2.0
(77.409s); configuration generation 2026-12-03--01-20-31, system
/nix/store/xhn600f0ay68da3c78fw280i06n1zr45-nixos-system-aitherdev-26.05.20261129.9aa1957
(149.550s). Configuration remote master now proves 8912a195; all repository
claims are released. Fresh machine mapping verifies original held claim at
8912a195. Extension 39470c64 and codex-web 3360e1bc still equal their remote
master heads. Final original archive proof now shows all tracking synced, no
pending journals, and Codex receipt complete with its original operation ID.

Final dry activation completed exit 0. Disposable smoke revival completed exit 0
on the predecessor profile, retaining original root 01a238e5-26a7-77d2-91fb-d94d56ac9cd5
and existing conversation entries. It is idle across the upcoming profile switch;
the final marked reply and rearchive will validate the selected new package.

CI 47001882818 passed on exact rebased runtime 68a6b94a: essential application
contracts and session creation smoke succeeded; extended jobs were skipped.
Final deployment started once in tool session 46119, via
/tmp/archive-recovery-rebased-deploy.py. It switches exact system generation
2026-12-03--01-20-31 then the exact workspace profile, retaining the original
machine claim. Independent fresh Luna/low utility final_archive_deployment_watch
observes its durable deployment-rebased/result.json and logs; it does not deploy.
Disposable integration target worktrees were removed after all merge claims
were released. Final feature branches and worktrees remain.

Deployment observer reports system phase exit 0 in 37.394s at the expected
xhn600f0... system, with both confctl health checks passed. Profile compatibility
and native semantic observations passed; final profile activation is still
being observed through the single original driver.

Final deployment completed exit 0 in 222.744s (system 37.394s, profile 185.348s).
Live `/run/current-system` and the system profile both select xhn600f0...; the
workspace profile selects 1yhvvp78...; portal health is true and system state is
running. The package switch restored the previously active automatic archive
timer; verified active.

The smoke root is still 01a238e5-26a7-77d2-91fb-d94d56ac9cd5 with its four
existing entries plus the new request/reply. Turn 01a23950-6095-7971-9adc-91fb112dc593
completed with exactly ARCHIVE_SMOKE_REVIVED and idle status. The first local
POST omitted the required Origin header and was rejected before submission;
adding the canonical portal Origin accepted the original stable message ID once.
Ordinary final smoke archival is running with the selected new package.
Fresh remote evidence proves all three final feature heads integrated, with
unchanged extension and codex-web also equal to their remote master heads.
