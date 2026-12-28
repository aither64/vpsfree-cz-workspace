---
lifecycle: archived
---
# Snapshot compaction

[Portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-28-snapshot-compaction/)

- [x] Locate the failed provider operation.
- [x] Reproduce the cause and verify the repair.
- [x] Review and deploy the runtime and portal on Aitherdev.
- [x] Verify the team update and live reply.
- [x] Merge all three verified heads and release the claims.
- [x] Check the dev-workspace master run.

The [snapshot team](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-23-vpsadmin-snapshot-destroy-queue-resume/)
resumed work on 6.1 Sol/xhigh after one retry. The lead completed two
compactions and a visible reply. Only this team received the updated
writer. All three default branches contain the deployed changes. No
operator action needed. The exact merged revision passed [master CI](https://github.com/aither64/dev-workspace/actions/runs/52333192995).

See the [runtime guide](https://github.com/aither64/dev-workspace/blob/c4839c05e9bf37ad7bc39e9ca566efd1139e533c/docs/snajpagent-runtime-host.md),
[design](design.md), [live verification](#live-verification) and
[delivery evidence](#delivery).

Administrative recovery for 2026-12-23-vpsadmin-snapshot-destroy-queue-resume.
No bound current session or Tasks API. Creating this separate initiative
failed on invalid portal session preparation identity. No existing records
or worktrees for this slug. Using separate administrative tracking, solo,
preserving unrelated divergent shared master and index changes. The user
approved deployment, updating this team when idle, verified master merges
in dev-workspace, workspace and vpsfree-cz-configuration, and one retry
of the still-unanswered input at idle after repair in the two replies to
call_13a082b15e41441fa357db004d0661b9.

The lead admitted input at 15:36:39 CET, began proactive compaction and
closed the turn with provider HTTP 400 at 15:36:49, without starting a
response. The last successful compaction used 6.2 Sol. The new 6.1 Sol
selection changes continuation scope. Prior context remains in the journal.

## Reproduction

Read-only native reconstruction on an isolated copy through event 3139
matched the original compact source and the model input including role
instructions. It had 1,712,307 source bytes and 455 paired calls and
results. Gateway history-only reproduction returned HTTP 400 with
responses_compact_input_too_large for input. The exact provider error
body from the original failed turn is intentionally absent. No user
message sent. A first cut to 7/8 advances through 2431 after the 2242
checkpoint. Ordinary halving would reach only 1030. See design.md and
checks/reconstruction.log.

## Committed scope for independent review

All three repositories have branch 2026-12-28-snapshot-compaction under
worktrees/2026-12-28-snapshot-compaction. Complete comparisons and
per-repository diffs are in checks/ranges-final and checks/*.diff.
dev-workspace 94c7802bcd75fb8c7d5006f363b06dc010ad605e..e1e0ff43007f0f109b9e3348221af688cb17b158
e1e0ff430 snajpagent: fit oversized compactions after a model switch
workspace d65d8fff286fd33c2f69e53863f81b76f45c9730..8a5297c994bac0a0059293e647222345e9bfdb89
8a5297c99 workspace: select the Snajpagent compaction repair
vpsfree-cz-configuration 169fdceadbb7aa34f5ef6bbfacd75032b89997a9..7dffb3432af9d4e5997c99a12ecdd29751319f3d
7dffb343 aitherdev: allow the repaired Snajpagent compact writer on update
6a366741 inputs: set devWorkspace to e1e0ff43

High risk for deployment and mixed writer versions. Standalone fallback
to installed delegated reviewer gpt-6.2-sol xhigh, all four lanes. No
registered thread or eligible retained reviewer. See plan and design.
One runtime commit because the digest and supervisor checks are needed
to use the changed writer at all. Same reader, journal and standard New.
One generated input update per consumer plus a separate host policy
commit permitting the new target and retaining the previous one. No
obsolete history, repeated pin streams, changes of extension or migrations.
The runtime-host guide under dev-workspace/docs owns durable operator
advice on changing models and retrying an oversized compact. No UI
change. The only consumers changed are the workspace flake and confctl
host module. The local operator is trusted. The remote browser, provider
errors and all request inputs still require validation. No broader
retries, provider changes, per-turn input replay or other team updates.

Before review, the shipped writer reproduced HTTP 400 in the native
fixture. The patch passes both exact input and unrelated tools controls
including the switched summary, single answer, retained suffix and resume.
Go test -mod=readonly ./cmd/workspace-portal with PortalServing and
SnajpagentPairedUpdate selectors passed. See checks/{baseline,size,
quick-go}.log. Native build produced both hashes, separately verified
after utility exit wrapper error. All locks and generated target paths
match, deployment contract passed. Configuration checkout hook initially
lacked the new gems, resolved with the new Nix shell. Overcommit active,
nonfatal width warnings. See checks/finalize.log. Browser before rollout
showed 100 chat entries, Send and 12 task states. All eight idle.

Independent review /root/review_compact (gpt-6.2-sol xhigh) on those
four commits and all four lanes found no Blocking or Important issues.
Both active and retained display readers reject non-advancing ordinary
checkpoints, so the equality guard is required. No obsolete history,
repeated streams or migrations. Verified branch and remote bases,
full diffs and deployment input contract again in checks/history.log.
The Aitherdev stable channel moved to 6aa7b2ce, so the viewer uses its
helper. Earlier and current detached application targets are independent
of the host package set. No other workspace changes.

## Rollout

Feature Check 52320775510 attempt 1 passed on e1e0ff430. No consumer
push workflows. The six retained sources and repaired target passed
the native replay suites. The packaged portal and actual target passed
the installed package checks. Site composition and team policy passed.
Aitherdev built generation 2026-12-28--16-09-56. The watcher flagged
linux-6.18.71-modules. Verified that the kernel and its modules were
fetched as binaries. The local derivation runs the buildEnv Perl linker
for the module tree. No local kernel compilation. See host.log.

Held Aitherdev claim 3c845e39-4043-4ac4-bb9d-18554025a7ee for rollout.
All installed dev-workspaces policies matched. Only the exact Update
helper path changed in sudoers. Verified this against the previous live
file and new generation, saved a root-owned backup, installed the rule,
ran visudo and verified start-update. No system generation switch.
Switched the user portal override and Tasks command with an activation
backup under administrative-recovery/2026-12-28-snapshot-compaction.
Verified socket owner 3481102, readiness, assets, MCP reload, all 75
workers and original receipts unchanged. See checks/{installed,activated}.log.
Pre-update browser comparison matched the original 100 chat entries,
lead selection, enabled Send and 12 task states. Lead still at event 3142,
all eight workers idle. Submitted only the offered target to the snapshot
session via restart-update at 16:18:58 CET, with no interrupts or goals.

First restart reached failed/not_started at 16:23:58 CET with no Stop
or input. The lead reported zero active turns and goals, but SnapshotReady
reported busy. The predecessor explicitly treats last_turn_failed as
busy until a new turn starts. The old update replay also refuses this
closed cut. Extending the same repair, see design.md. Retain the deployed
viewer and helper pair as rollback, replace both together. No session
has used the first update target.

## Recovery review

New full ranges in checks/ranges-final, complete diffs and capture logs.
Runtime 94c7802bc..c3038863f includes deployed e1e0ff430 plus the
closed-failure recovery. Workspace d65d8fff2..726b9f273 and configuration
3f7805e7..419f2b18 include one consolidated input update each and a
separate host policy commit. The controller deployment from first pins
8a5297c99 and 7dffb343 is retained for rollback in checks/first and Nix
roots. No worker took that target. Consolidated consumer feature refs
with exact leases after checking the new unrelated configuration base.
No migrations or superseded pins. Same risk, owner, reader and scope.
Keep all four review lanes. No general busy exemption, archive or manual
retry. Native verifier build including new C unit passed. Go restart,
update, evidence, serving and paired tests passed, both native size
controls passed. Original failed journal verified with failed_eof and
live_update under its current exact config and prior intervals, including
the refreshed -models.ini. First target refuses, repaired target passes.
Wrong file identity and healthy peer refused. See checks/recovery-go.log,
failed-live.log, test-live.log, final-size.log and finalize.log.

Independent review of c3038863 found one Important issue. The original
drain can also refuse an older uncertain Room send. The final verifier
therefore checks outstanding lead sends and unadmitted incoming inputs
from the journal before accepting failed_eof. It rejects a write alone,
unknown delivery, or an unmatched receipt. No new writer or journal
change from this review. Native callback checks for pending, uncertain,
written, acknowledged and unmatched receipt passed. The exact lead
has 31 pending and 31 acknowledged sends and 97 admitted inputs.
Final verifier and Go check accepted the idle lead and rejected changed
watermark, a different inode and an unrelated peer. See failed-live.log
and lead-check.log. Earlier hashes are retained under checks/interim.
The unshipped correction is folded into the recovery commit and both
consumer updates consolidated again.

Final comparisons after Room review and correction

    dev-workspace 94c7802bcd75fb8c7d5006f363b06dc010ad605e..c4839c05e9bf37ad7bc39e9ca566efd1139e533c
    c4839c05e snajpagent: allow a team update after a failed compact
    e1e0ff430 snajpagent: fit oversized compactions after a model switch
    workspace d65d8fff286fd33c2f69e53863f81b76f45c9730..b79a03ba4361865bb0dca095289b7b5fbe5d36fd
    b79a03ba4 workspace: select the Snajpagent compaction repair
    vpsfree-cz-configuration 3f7805e71e39113ff714032fcbdab1d49683aff4..72d2edaff454125be853a55695042ba35fe1592d
    72d2edaf aitherdev: allow the repaired Snajpagent compact writer on update
    6926f738 inputs: set devWorkspace to c4839c05

Final independent review by the same reviewer /root/review_compact,
gpt-6.2-sol xhigh, cleared the Room finding. All four lanes passed on
c4839c05e, b79a03ba4 and 72d2edaf. No remaining Blocking or Important
issues, migration or obsolete commits. Packaging qualification running.

## Recovery deployment

Six source replays, both active tests, both compact controls, site,
packaged admission and host configuration passed. Built generation
2026-12-28--16-46-29. Deployed the final helper and user application
together under the original held claim. Only the helper path changed
in the sudo rule. The system generation remains unchanged. Verified
all workers and delivery records, socket, assets, MCP, chat and Tasks.
Original event 3142 still failed, eight idle. Submitted the distinct
qualified replacement target at 16:55:23 CET. No interrupt or goal
action. Preserved original not_started receipt evidence under first/.

## Live verification

Update reached stopping at 16:55:51 CET and completed at 16:58:18.
Rechecked all eight native session identities, selections, journal
positions, executables and Room ownership. The 12 task IDs and states
matched. Chat loaded 100 entries with Send enabled and 6.1 Sol/xhigh,
Room loaded 152 unique entries through pagination. No browser errors.
No unrelated worker replacements. The source and target both display
0.99.9-8ac06ab1. The native executable SHA-256 is
c98d20d2a46b88271a91bfbad31c9323b4de7f0c5359fc7b4b4d65a737b2eb37.

The first disposable browser at 16:59:11 inherited a read-only network
filter. It cleared its local draft but could not submit it. The browser
closed with no delivery POST in proxy logs, no new attempt or intake and
no new worker input. Kept the original marker. Rechecked idle workers,
no answer, no queued input, original delivery 141, lead at 3168 with
only administrative Room events, unchanged selection and receipt.
Permitted exactly one matching portal admission with a fresh ID saved
before network dispatch. The portal returned HTTP 202, then marked
142 sent. Native input 3169 matches 3137 exactly. The new compaction
recognized the size rejection and started again through event 2431.
No further retry authorized.

At 17:02:55 CET the single retry reached the portal. The smaller
compaction completed at native event 3175. Response 3177 through
3189 completed on codex-lb, gpt-6.1-sol, xhigh. The lead used tools
and kept working. Browser verification found a visible agent answer
after the retry. The first check expected the idle Send header during
an active turn and the next sampled before Activity arrived. After
Activity, both Steer now and Queue next were offered. No script errors.
See checks/{response,after-proof,settled-chat,updated}.log. Checked
the original 67 other workers again, all unchanged.

## Integration preparation

Final dev-workspace branch run 52328836581 attempt 1 passed at
17:04:20. Both earlier feature runs passed. Compared the final ranges
above with the independent review packet, full history, task references,
registered portal comparisons, remote feature refs and clean targets.
No new migration, redundant dependency update or obsolete changes.
The nested runtime and host deployment contract passed. Approval
in call_13a082b15e41441fa357db004d0661b9 covers all three master
branches. Administrative recovery uses the isolated workspace target
at the remote master tip, under both the claim and tracking lock,
because shared local master is divergent with unrelated edits.

The final user portal and Tasks service use
/nix/store/fc8g48cid8fzgj8yxficljf39bzbvy9c-dev-workspace-0.2.0
(socket PID 3688699). The Update helper is
/nix/store/07f8cx4lrqxqmgglwhiygcdp2r21d8fx-workspace-snajpagent-update-host
and this team's target is
/nix/store/2rl1zs8jcnykmrfhlbrm3xswiwsp26id-dev-workspace-0.2.0.
Paired writer and verifier are pinned under the initiative's
administrative-recovery directory as pair and pair-1. Retained
first-viewer, first-pair, first-pair-1, previous compatible packages,
sudoers backups, activation-50z_c57y, operation identifiers and
receipts for recovery. No system switch or ordinary New change.

## Delivery

The next proactive compaction also completed, at 3260 through event
3169, with another response starting at 3262. The first detached
runtime merge hit a diagnostic matching the word failed in two file
names. Confirmed no push and released the claim. Prepared a fresh
clean target and repeated the same history and input checks. Used
--no-stat for the fast-forward, with the same hooks and error checks.
All master pushes and SSH reads verified. The remote proof below
includes fresh master ancestry, exact retained feature branch tips and
released repository claims. All deployed effects settled.

    dev-workspace c4839c05e9bf37ad7bc39e9ca566efd1139e533c remote master c4839c05e9bf37ad7bc39e9ca566efd1139e533c released 91bdb0d4-a774-451a-8d0a-99c897be4d7a
    workspace b79a03ba4361865bb0dca095289b7b5fbe5d36fd remote master b79a03ba4361865bb0dca095289b7b5fbe5d36fd released 29a962b7-a8d1-4624-b43d-8356f98690a9
    vpsfree-cz-configuration 72d2edaff454125be853a55695042ba35fe1592d remote master 72d2edaff454125be853a55695042ba35fe1592d released da5f6484-ec90-451e-8dd7-d3b322459548

Released the Aitherdev claim at 17:08 CET after confirming every
remote head. Removed the three clean temporary integration checkouts,
diagnostic Nix roots, native extraction and compiled probes. Retained
all feature refs and clean registered worktrees, deployment roots,
recovery records and both original and final comparisons. Portal
comparison reads passed again. No workspace or configuration push
workflows. The dev-workspace [feature check](https://github.com/aither64/dev-workspace/actions/runs/52328836581)
passed on the exact deployed runtime commit.

Master run 52333192995 attempt 1 passed on c4839c05e. Rechecked
the live lead after it had completed another compaction at 3665
and 146 tool calls. No additional copy of the input or new failed
turn through 3954. No work remains on this initiative.
