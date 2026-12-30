---
lifecycle: active
---
# Archive and creation fixes

Current phase — verified follow-up build and rollout. Solo lead.

- [x] Repaired two independent review findings on e8eb04fbd. Only an
  advancing empty disarmed Queue qualifies for fresh passive reads.
  Final admission re-enters grace on that change. An external update
  holds reload while a submission, attachment or dialog needs the tab.
  Checks in opt13, ui13, staged11.log, simu10 and prep11.log.
- [x] Independent follow-up review by archive_upload_review passed
  e988f8488, e49bfee3b and edd8cbe38. Reviewed complete histories,
  compatibility, deployment, tests, authorization, UX and recovery.
  No migrations or repeated pins. First review kept in serving-5/round10.
  All three authenticated comparisons match. CI 52777719495 attempt 1.
- [ ] Verify rollout, ct-top update, tab-return timings and master merges.


- [x] First cutoff interrupted the lead. Implementer0 continued for another
  41 seconds. No stop was attempted. Lead ran again and encountered a
  provider failure. See checks/ct-failed1. The next attempt timed out after
  Room appends advanced the failed lead journal. A later one lost the
  Queue observation during work. All ended before Stop.
- [x] Implemented grace resampling, full-team proof renewal, a 75 second
  allowance after interruption, upgrade feedback and foreground reads.
  Browser contract, 112 JS tests, 12 CLI tests and focused restart tests
  passed. Simultaneous wake measurements showed expensive repeated
  admission checks. Optimized nested custody reads under existing locks.
- [ ] Verify runtime update, upgrade feedback, refresh performance,
  review and deploy the follow-up. See plan.md and design.md.

## Published attachment work
All branches use 2026-12-30-monitor-archive under the corresponding
worktrees/2026-12-30-monitor-archive directory. Reviewed revisions

- dev-workspace 7f7e8152b9a5efdd031bedb2d9240dcfa4a12047
- workspace b30b79f62f19465763cf0d872a50923a5680bd18
- vpsfree-cz-configuration 52e7db844604c8b6f5a6221ba2d1002a6aa4aa62
- snajpagent 06a9d06e4deda2f827c84165c1c246a1a7948b41

User replies call_3bb9a0ab3d0e430fbf14b16334f923c7 and
call_1ec67f2c711e43aeb307d3042b28bd6a authorize deployment and
verified master merges in the first three. Reply
call_c10848cabddf4e70afaf17821f5fc40a authorizes only staging and
portal in snajpagent. Its explicit review base is 8ac06ab1. It is
registered with master as default, so lifecycle stays active even
after approved publication. There is no request to publish master.
The deployed C fix is a packaged patch in dev-workspace.
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-monitor-archive/)

- [x] Both disposable archives completed. Team needed one retry at
  quiescing. Reproduced the four-attempt cutoff and added deadline,
  mismatch and delayed success cases. The original viewer returned
  409 on the archived Team and 200 on archived Solo. Cold team proof
  was comparing a paired writer with the profile. Reuse the installed
  pairing only for reads. Checks before-release and room9.
- [x] Configuration master advanced during preparation. Installed
  the new locked bundle and continued the stopped hook rebase. Both
  commits have equal patch IDs. All cards, history and deployment
  contract passed (checks/resume9.log, checks/nativecard.out).
  No migrations or duplicate pin streams. No other user session
  authorized for restart.
- [x] Independent review archive_upload_review passed all lanes for
  the final 9 + 1 + 2 commits and separate native commit. Verified
  complete histories, migration absence, approved publication targets,
  consumer pins, clean branch refs and cards. See checks/review-sixth.txt,
  review-native.txt, refs9 and resume9.log.
- [x] Viewer-9 preserved all 114 workers, 13 supervisors and 23 cohorts.
  MCP acknowledged reload. Final Aitherdev generation switched with both
  health checks passing. See checks/cut9.report and host9.report. Rollback
  and evidence retained under administrative-recovery/2026-12-30-monitor-archive
  including recovery/serving-4/final. Keep the prior reader and writer roots.
- [x] Archived monitor and all four test sessions offer Revive.
  Both attachment-check transcripts and Team member history passed on viewer-9.
  Earlier pre-patch smoke transcripts still return HTTP 503 after image
  inspection because the old workers lacked coverage proof. No revival or
  replacement of historical evidence. See checks/arch9.report, closed9 and
  oldarch9.report. No new archive opportunity after the last room retry
  adjustment. Deadline, cancellation and ownership checks passed locally.
- [x] CI 52747195419 attempt 1 passed on 7f7e8152b. See checks/ci9.
- [x] Fast-forwarded all three masters, verified the remote heads, removed
  the clean detached targets and released all claims. Shared checkout and
  unrelated index unchanged. See checks/finish9.log and merged.log.
  Master push CI 52750268248 passed on 7f7e8152b (checks/master-ci9).
- [x] Native fixture suite passed across resumed groups native-check,
  native-remaining.log and native-tail.log. The final change affects just
  the compaction fixture. Rebuilt and verified from that module through
  sizecheck. Native image case passed again (native-focused-final).
  Independent review of both commits passed (review-native-final.txt).
  Refreshed snajpagent.history, no obsolete steps or migrations.
- [x] Staging then portal advanced to 06a9d06e. Verified both remote
  refs, the feature branch and unchanged master ceafcf72. See
  checks/native-remote and land-native.log. All integration claims released.
  The initial native-check stopped on a goal state socket timeout in
  test_session_view. Isolated test passed unchanged (native-goal-recheck).
  Session view passed on rerun (160 cases, one skipped). See native-remaining.log.
  Compaction test expected a contiguous answer but PTY output inserted cursor
  motion before its final word. Reproduced twice. Changed the fixture reply
  to a single word. Focused case and style passed in comp-3. Updated remote
  comparison and both history entries verified in nativecard.out. No change
  to deployed code. Ran the full native compaction module and remaining checks.
- [ ] Update 2026-12-30-ct-top-reconnect only at idle per
  call_4b6a963d42e5457d85810edbf7fc819b. Lead and implementer0 working
  at last check. Recorded model, ten session identities and old executable
  for comparison. No test messages to the user team.

## Earlier verification

Previous verification. Solo lead, standalone reviewer
archive_upload_review (catalog gpt-6.2-sol/xhigh, no eligible roster).
High risk, all four lanes. Review of fa0f26531 found a cancellation
race, caption projection error, lost submission recovery depending on
upload authority, and missing rollback guidance. Addressed in the
original Steer commit. Added selectable Solo qualification. No migrations.
Focused Go cases, JS syntax, deployment contract and authenticated
comparison cards/history passed (checks/st11, st12, update.log).
The cancellation test originally vetoed the preview and now cancels
only after dispatch wins. Final published heads are
9f7c6cf068e9f36b11aa832554e83d0cc2866455,
2507164387a6814342216b84d841c246c9288165 and
135f744d9838dcfd58e5b908d49c0c3fe1d061f7 respectively for
dev-workspace, workspace and vpsfree-cz-configuration. See checks/review.txt.
New CI run 52735263719 attempt 1. Repeat the previous viewer-only rollout
with existing workers intact. Use clean detached target for workspace
under administrative recovery because shared master diverged with
unrelated local commits and dirty paths. Preserve the shared checkout.


Solo, no current identity or Tasks. Shell-only start rejected preparation
identity. Independent tracking under administrative recovery, group
2026-12-30-monitor-archive. User approved deployment and all three master
merges for both fixes in reply call_3bb9a0ab3d0e430fbf14b16334f923c7.

- [x] Trace the existing archived session and reconcile failure reporting.
- [x] Enable initial attachments for Snajpagent.
- [ ] Check, review, deploy and verify both repairs and integrate.

- [x] Traced the completed monitor archive to an unmatched source identity
  and a Solo subscription shutdown refusal. Regression tests pass.
- [x] Paired first-turn uploads and original writer continuity pass
  focused Go tests including file-only delivery and revocation.
- [x] Added user request to support files on active-turn steering.
- [ ] Review, deploy, verify against the approved disposable sessions,
  reconcile the old receipt and integrate. The configuration checkout
  needed its hook rerun in the repository Nix environment.

- [x] Active-turn file steering using the existing v2 endpoint. User
  approved all three deployment and merge targets in call_1ec67f2c711e43aeb307d3042b28bd6a.
  No codex-web changes. Go tests cover the original native frame,
  lost replies and restoring the file in history. Initial checks hit
  an embedded asset edit during compilation, a Go language level mismatch
  in the fixture and a missing fixture grant. Corrected and reran.

- [x] Investigate user report of idle file Send. Initial review flagged
  file visibility on recovery and fork, and pre-issue claim lifetime.
  Fix before deployment. All three feature worktrees use the initiative
  slug under worktrees/2026-12-30-monitor-archive/{dev-workspace,workspace,vpsfree-cz-configuration}.

- [x] Reproduced the history-dependent idle file control with a delayed
  page and a simulated file. On a fresh browser load the reported session
  enabled idle Send once History arrived and exposed only plain delivery
  for its current writer. No files or messages sent to user sessions.
- [x] Addressed first review findings in the working tree. Project
  attachment metadata by exact request and event, reject file Steer
  at Fork, defer the claim until the issue wins and recover it from
  terminal proof. Allow retirement of an unissued file Steer.
  Provide idle file admission through the existing inbox selection,
  rechecking the native idle state, applied model and destination.
  The focused checks first caught the previous file lock budget assertion.

- [x] stdio quick regression set st10 passed. No migrations. Reworked
  only the unmerged initiative refs, preserving the previous review.
  The two archive repairs now have separate commits. Browser cards and
  histories match the captured bases and final heads in all repositories.
  The simulated cold page intercepted Send with one file. On the reporting
  session the isolated browser also issued the exact one-file targeted
  Steer with the updated capabilities, with all writes intercepted.
- [ ] Final review and CI on fa0f2653168498954f5049e8aa3cd42179d93ae7,
  8c736048c63febaeb0cf517ce0ff46d9fcd26b5e and c6e535cdd16ad3d772bd2c6a4110cb4da9715fee.

## Release candidate

The third independent review of 9f7c6cf06 accepted all previous fixes
and found an idle-only selection check on an active selectable Solo.
Applied the exact requested observed-selection path only on active
selectable owners. The idle check remains intact. No additional polling,
native calls, migrations or public contract. See checks/review-third.txt.
Direct narrow remediation under review step 9. Verified with the real
selectable launch fixture and changed-model refusal, Offer and Routing
(checks/activecheck). Exercise the native frame in both disposable sessions.
Operator permissions are in docs/snajpagent-runtime-host.md, archive
semantics in docs/session-archive-recovery.md and Send and Steer usage
in docs/workspace-portal.md. Existing entry points retained.

- [x] Inspected full history and range-diff. Only Steer changed.
  Five logical commits and one generated pin each, no obsolete steps.
  Authenticated cards and histories match. Final heads in the same order
  f6029ae97087bc49d3e01fe817dec9a3aa3c79ad,
  998fee6b235c22ed68a73f42c64107fd552389bc,
  c0011fc61b69de42cce2c5447e2b64c095ee35f5.
- [ ] CI 52736339084 attempt 1, portal and host builds, deploy and test.
- [ ] Verify archival and merge all three approved master targets.

## Live verification and second repair

- [x] CI 52736339084 succeeded. First viewer deployed with the original
  workers preserved. The monitor smoke archive is terminal and revivable.
- [x] Both disposable first turns read the correct text file. Both
  active Steers arrived once and the leads identified the blue square.
  See checks/new-solo4.out, steer-team5.out. The team archive finished
  on retry. The Solo archive could not render the image-bearing journal.
- [x] On 2026-12-30-ct-top-reconnect confirmed both idle Send and active
  Steer payloads with browser writes intercepted. No user worker changes.
- [x] Reproduced the writer failure after view_image. Patched both Nix
  writers and tested the original failure and subsequent turn against
  each patched package. Quick Go checks arch-go and img-go passed.
  No upstream repository change needed. No database or protocol migration.
- [ ] Verify Solo recovery, updated policy, independent review, CI
  52741055879 attempt 1, live rollout and all three master integrations.

## Verification follow-up

- [x] Both disposable archives have terminal portal receipts with no
  error or pending journal. Solo completed using the compatible CLI via
  the original archive operation d63e3bc2. The original executable also
  confirmed its stopped EOF. No user sessions restarted.
- [x] Fourth review flagged terminal Solo management and paired reader
  testing. Archived Delete and foreign inventory now use original
  settled journal proof for selectable Solo and preserve the scoped
  subscription refusal. Revive still needs independently proved coverage.
  The native fixture imported test_session_view, which pops argv[1].
  Both tests used the paired reader. Capture both paths before import
  and assert them. Reran successfully with the exact packaged decoder.
- [x] Corrected the test-store hash after building the actual derivation.
  The first full package check found the supervisor pair also needed
  recognition at link validation. Reused the same checks for paths and
  digests. Preserve the previous detached CLI's active/current selection
  alongside the older CLI, using separate selected paths for the new pair.
  arch7, bind8, chain8.result, writer-img7 and update-img7 passed. PNG
  idle HTTP overlay checks upload, exact native frame, loss and recovery
  once using the live sample image (checks/png-idle).
- [ ] Verify reviewed final selection, CI 52743112147 attempt 1, system,
  worker preservation, browser and all three fast-forward integrations.

- [x] Final review passed (checks/review-fifth.txt), authenticated cards
  and history verified on 52996caf7, 5b51f6c8f and f85069b15.
- [ ] User also authorized two live check sessions and their archives,
  plus the ct-top-reconnect team update at idle. Preserve existing
  settings. Native source publication only to staging and portal,
  separately from the master integration set. Worktree snajpagent on
  the initiative branch from 8ac06ab1.

## December 30 rollout

- [x] CI 52743112147 attempt 1 passed. Aitherdev and viewer-8 verified,
  114 workers preserved. Native replay passed all twelve predecessor
  paths. Native branch 5adb36e0a8dd69d4fbbdfd9298352c3345755ddb
  passed independent review. Master excluded by user. No migrations.
- [x] Both attachment-check sessions (call_c4d66e50a73f499286dfb01d3a0f0209)
  returned the original text, blue square, dimensions and both replies
  on reload. New, idle Send, active Steer and three links per session
  verified in checks/status-{team,solo}10.out. Solo upload exceeded
  the test timeout on the first attempt. Verified on its second turn.
  Both archived with terminal receipts. Team needed one retry while
  releasing the room, same behavior as the earlier Team test.
- [ ] Finish the Room contention repair under archive approval, check
  and integrate. ct-top-reconnect update authorized at idle only
  (call_4b6a963d42e5457d85810edbf7fc819b). Lead still working.

## Upgrade display and refresh
- [x] Room contention and attachments integrated. User authorized the busy
  ct-top upgrade and approved display, restart and chat changes for all
  three master branches in call_eb2feddf357248c69dc5504d5ffe03f9 and
  call_0226e8647e1f4d069cc82192f66d81ed. Reviewed in checks/review11.txt.
  Branch CI 52777719495 passed. Deployed e988f8488, e49bfee3b, edd8cbe38.
  NFS and cluster-kernel status refreshed in 1.1 to 1.2 seconds, messages
  in 2.85 seconds. Rechecked comparisons and exact refs in prepared12.log.
- [ ] Integrate on clean upstream targets. Verify ct-top after pre-stop
  cutoff refusal. One retry scheduled when implementer0 finishes.
- [x] All three upstream master refs verified at the approved heads in
  checks/close12.log. Released the Aitherdev claim. Master CI 52782058445.
  A new user send arrived during the idle check, so restart correctly
  returned 409 without accepting another operation. Continue checking.

- [x] Master CI 52782058445 passed. ct-top update 871baa04 paused
  at supervisor readiness. Retried the same receipt and confirmed complete.
  Verified all ten native IDs, running binary, room, lead model and chat.
  Transient 409 and 503 reads observed while busy. Evidence in
  ../2026-12-30-lead-messaging/checks/ct-live-proof and ctcheck3.
