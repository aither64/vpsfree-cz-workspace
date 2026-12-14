---
lifecycle: archived
---

# Worker providers and compatible workspace updates

- [x] Restore live routing and browser input without restarting the shared daemon.
- [x] Implement monitor isolation, ancestry, Stop, detached terminal and helper fixes.
- [x] Complete independent review and reproduce and resolve the two races.
- [x] Publish the final runtime and both matched consumer branches.
- [x] Verify native continuity with the dispatcher.
- [x] Verify CI and the matched browser follow-up builds.
- [x] Return the worker after the requested turn and verify all live providers.
- [x] Resolve the later race between the browser's submit and status requests.
- [x] Verify implementer3 after the user-requested wait.
- [x] Activate the user profile and verify continuity after the managed restart.
- [x] Release aitherdev on explicit operator direction following verification.
- [x] Fast-forward the approved runtime and both pins and verify remote branches.
- [x] Verify the runtime master CI result.

The operator conversation created this initiative outside a roster. All three
worktrees are under `worktrees/2026-12-13-provider-fallback-blocker/` on the
same dated branch. See [plan](plan.md), [design](design.md) and
[review inventory](review-packet.md).

## Integration on 14 December

All three master branches fast-forwarded. After each normal SSH push,
git ls-remote showed the exact final commit on both master and the dated
branch. Fresh fetches and git merge-base --is-ancestor confirmed all three.
The shared workspace also published its 90 existing tracking commits.
Uncommitted files stayed local. Removed both temporary target worktrees
and verified the three feature worktrees clean. No pending work remains.
[Master CI attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49246954415)
passed on 9165a8b4. Essential application contracts and session creation
smoke succeeded. Three manual extended jobs were skipped. Neither consumer
has push CI. Verified all three remote default branches again after CI and
confirmed all four claims below remain released. No archive requested.

Each of the following repository claims was released after remote proof.
The aitherdev claim still reports released. No server restart or deployment.

- dev-workspace f15170ca-a6b6-40c0-9c55-e70afb17c42b
- vpsfree-cz-configuration ee655611-3c4c-4232-b512-e880c9e60cae
- workspace ee20746a-21bf-4f18-8d58-bbceed552436

The first configuration shell needed Gemfile in its working directory.
Its Ruby environment also loads native gems incompatible with the installed
coordinator. Checked that request 31be0198-3776-484b-8daf-f98e171454e3
had no claim. Used the normal environment for coordination and the target
worktree's nix develop for Git and Overcommit. All hooks remained enabled.

The user directed “merge it” in this operator conversation after the
three-branch handoff. This covers dev-workspace, vpsfree-cz-configuration
and workspace, each targeting master. Keep the published feature branches.
Aitherdev stays released. No further activation is involved.

Before integration I compared the complete histories and diffs with the
final review. The runtime has the same ten focused commits from 3ef0edf7 to
9165a8b4ac0b434bc058690652a243a908ccc262. No migrations, superseded
changes or duplicate pins. Both consumers still have exactly one update.
Saved each comparison before integration and retained both old consumer
heads under refs/retained/2026-12-13-provider-fallback-blocker/pre-integration.

| Repository | New base | Final head |
| --- | --- | --- |
| vpsfree-cz-configuration | 3a1fa946aed01db65d20ac7d649b626cfc111949 | ff3d977f499559f6d758a126f46fdda8f1be6958 |
| workspace | 2bd3cb22cea259e725fc65e9b16305fdb1969289 | ddd463c2afaa94b15098c66d340bf67e0440f17f |

For each pin, range-diff returned one equal patch, stable patch IDs matched
and git merge-tree reproduced the exact new tree from the old head and new
base. Prior ranges are in the release table. The workspace base adds only
90 tracking and archive commits. The configuration base changes vpsAdmin
logos, documentation and two unrelated vpsAdmin inputs. Neither affects
the runtime, shared dependencies or test workflows. The original build and
deployment evidence applies to the selected runtime, without claiming a
new host build or deployment. Rechecked the deployment contract on the
two new heads, diff whitespace on all three, and JS syntax, 119 Node tests
and focused Go web tests on the unchanged runtime. All passed.

## Deployed and released, 14 December at 00:25 CET

At release all three published branches were awaiting integration approval.
No further deployment or recovery is pending. The operator explicitly asked
for release before integration. The release response and fresh claim-status
both showed released for cf0b6efe-6a98-4080-a45c-f854834540f0 at 00:25.
A future deployment needs a fresh claim. No automatic fallback change.

| Project | Reviewed base | Verified published head |
| --- | --- | --- |
| dev-workspace | 3ef0edf7 | 9165a8b4ac0b434bc058690652a243a908ccc262 |
| workspace | cfd36b10 | d744c19862bc1a6a1bcba9918411013d92024136 |
| vpsfree-cz-configuration | 4ec75825 | 75de65c38dd65749f5ad674cb7c0fe9743244e13 |

[CI attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49176387924)
passed Essential application contracts and Session creation smoke on the
final head. Three manual extended jobs skipped. Earlier runs 49175111261
and 49175936621 also passed. Neither pin branch ran a workflow. Verified
the remote defaults and feature heads separately before release. Both
builds passed using native watcher 01a271a8-6f24-7c20-abdd-59a5ae65c1de.
The two passive deployment watchers were 01a271ab-356e-73f2-a593-38f9c331f5f5
and 01a271af-5dae-7a82-a9cb-c47c31b527bd. All three used the installed
Luna/low utility, codex-lb, full access and never approval. The latter
observer could not check maintenance status. The operator checked the
actual operation, service and command exit directly and verified the
observation loop ended. No new deployment was submitted for that observer.

First preparation cfd1a8ff-dd9b-4d71-ab0c-f07bcee389dd refused an unowned
loaded writer. Verified no operation directory, no new active pointer,
unchanged PID and no pause. The predecessor recognized current and original
parents but missed three idle verification children of an intermediate
Snajpagent implementer1 thread. Sealed evidence and native listings proved
the relationship. All three were finished without pending work, goals,
descendants or monitor records. An independent unsubscribe had no effect.
Under exclusive writer locks, backed up each before native archive and
immediate restore. Verified identical history, completed turn and unloaded
state. Backups remain in the private recovery directory identified below.
No retained member or workspace session was archived in this recovery.

The second workspace-host switch --enable-maintenance completed with
exit 0 and outcome updated, operation 5f5d2a86-f7ed-41ae-8507-537614139a5d.
All eight pause and continuation receipts were accepted. Restoration and
continuations settled. Verified eight separate working resume turns in
native history on their exact original participants. Six source turns
completed, two were interrupted at the deadline. The interrupted Snajpagent
implementer0 and implementer3 resumed, as did its lead, implementer4 and
implementer5 and the OAuth dark theme lead, implementer0 and reviewer0.
The snapshot before inventory had seven active workers. The journal
correctly captured one more worker that became active before the pause.

The user profile is generation 372, /nix/store/br1rk6yi4pqw3hmvvzf28v67lrd2zyky-dev-workspace-0.2.0.
Verified policy 5, new PID 612508, socket, registration, reporting executable
and Nix roots via profile-372-link, reporting-package and maintenance candidate-root.
Retired the redundant local profile links under gcroots/9165a8b4,
gcroots/ca868191 and gcroots/4985cf45. Kept the configuration worktree root
.confctl/generations/cz.vpsfree:machines:aitherdev/2026-12-14--00-07-13/toplevel
for /nix/store/598hsk40h3kg5hk2afjcgpac4sdrav6x-nixos-system-aitherdev-26.11.20261211.66c57d8
under ordinary generation retention. Built only. The live and boot system
remain on the same verified 26.05 generation identified below.

Portal, router, provider, naming and timers passed verification. The deployed
index and both session pages serve app.js v115. An invalid Cancel on this idle
operator record returned 409 with the expected refusal. No live archive test
on user work. Nixpkgs activity initially returned 503 during cold startup.
A fresh read succeeded on the selected lead. Both Codex sessions reported
interactive and the detached Nixpkgs pane was at its shell. No test messages
sent. All 21 selected workers were verified on codex-lb from saved and native
state. All 10 active shared threads used codex-lb at 00:24:58. The separate
stock and naming servers had no active threads. The three previously noted
Nixpkgs model mismatches still affect their settings reads. Reconfiguring
would change unrelated settings or retry state and is outside this switch.

## New work after 23:46 CET

- [x] Repair the rejected archive preparation cancellation path and test feedback.
- [x] Review the final series and build the matched deployment.
- [x] Deploy with managed resumption, verify and release aitherdev as requested.

The operator authorized the shared Codex restart and asked for interrupted
sessions to resume. The separate instruction “release aitherdev when you’re
done” overrides ordinary retention through integration. Approval came later.

## Archive implementation and review

The requested NixOS upgrade session completed archival. The original POST
returned 202 at 23:43:23 CET. All 11 attempts to cancel returned 404 between
23:43:37 and 23:44:00. The exact path filter excluded the existing handler.
No revival was requested. Added full HTTP tests through the filter, including
an active subprocess, revocation and the post-handoff refusal. The browser
retires stale status reads and retains errors through elapsed time updates.

Standalone reviewer 01a26fc8-1cfb-7131-a5f1-b90ab3d69df2 used Sol/xhigh
on codex-lb. No retained roster. Four lanes at 12ea08f8 reported two
Important findings. A stale cancellation could revoke a later attempt and a
failed receipt write could leave canceled preparation showing as running.
Both reproduced. Added attempt admission under the existing locks and
reconciliation of exact durable cancellations. The general, architecture and
risk follow-up at 4edc23bb found the index row still using the old request.
Reproduced with the rendered row, shared the session client, and refreshed
the row on attempt changes. Use phase canceled for the index, preserving
the existing failed state and retry. Both session and index now report the
same result. The final general and risk follow-up found no issues. No
migration, superseded history or repeated pin stream. See [review](review-packet.md)
for full ranges and the [operating guide](https://github.com/aither64/dev-workspace/blob/9165a8b4ac0b434bc058690652a243a908ccc262/docs/session-archive-recovery.md).
The two controls revoke automatic preparation only before handoff.

All 119 browser tests in read_cycle_browser_test and codex_providers_browser_test
passed. JS syntax, focused Go web checks for archive, retry, index, lifecycle,
provider and shipped client, formatting and git diff --check passed.
Both consumers select the same runtime with hash
sha256-W3LZ3GGJ/XrXhI5IVS/jEOmeYRUSm4riQ0zvxFEdTLQ=.
Checked all three SSH branch heads and the deployment contract. The exact
aitherdev machine claim verified against 75de65c3. The host Nix module and
aitherdev configuration are unchanged from the deployed 26.05 generation.
The configuration base now carries a separate 26.11 upgrade. Use the
application-only procedure and leave that system change out of this deployment.

## Previous status at 22:52 CET

Nixpkgs implementer3 finished its turn without interruption. The original
request reached applied at 22:52:20 CET. The portal returned completed,
with codex-lb, gpt-daybreak-blue-latest and xhigh on the new native thread
01a27164-2074-7000-979d-d5a8528b2d18. Retained and native providers agree
for all 11 Nixpkgs and 10 Snajpagent workers. No active direct subscription
threads on any of the three local servers. Automatic fallback remains enabled.
Nixpkgs implementer4, implementer6 and observer0 still have the separate
worker settings mismatch below. The portal declines their settings reads.
Provider routing was verified independently. No model changes were requested.

The provider unit logged retry session is unavailable at 22:38:13 and systemd
restarted it at 22:38:19. The reason for the transient lookup failure is unknown.
The same saved operation continued and completed. No second request or
restart of the shared Codex process was needed. Portal health passed with
the same PID 274693. The fix is built, reviewed and published, awaiting the
first planned profile cutover. No live activation of the browser correction.

## Browser follow-up

After the earlier return, automatic fallback moved Nixpkgs implementer3
to openai at 22:16. The user submitted a new switch to codex-lb.
The browser received a 404 for the exact operation before the switch POST
returned 202 at 22:19:14. The saved operation then returned 200 and was
waiting for live work. Keep the accepted operation and the configured fallback.
Operation 2f86862e-ad97-442a-b144-4f8d13a2930c waited for the turn. The user
chose “Let it finish” for this one worker. No interruption or resubmission.
The [worker settings guide](https://github.com/aither64/dev-workspace/blob/ca868191bf8fd493c1bac32703eb012041ff9a59/docs/worker-provider-settings.md)
already describes the intended waiting and confirmation behavior.

The new browser test failed on the preceding code. The details refresh
looked up the ID while submission was still in progress. Both JS syntax
checks, 73 provider browser tests, and the Go web asset and worker provider
checks passed after the change. The same Sol/xhigh reviewer rechecked all
four lanes for the full series below. No findings, migrations, superseded
history or repeated pin streams. The two updated consumer pins replace
6351d5a34 and 89527baa, now retained under refs/retained/2026-12-13-provider-fallback-blocker/22844de2.
The configuration base advanced independently for blog maintenance, RabbitMQ
and the vpsAdmin services input. Its devWorkspace input was unchanged. The
first configuration push failed before publication outside the Nix shell.
The shell push ran the required hooks and the remote head was verified.

## Earlier status at 17:53 CET

All 21 requested workers are back on codex-lb. No active direct subscription
consumer was visible in the workspace or the other two native servers. The
existing automatic fallback remains enabled by explicit user choice. It can
change routing again. The runtime changes and both matching pins are published
and verified. The running profile still needs the first planned cutover.
No shared Codex pause or restart occurred.

## Published candidates

| Project | Reviewed base | Final head |
| --- | --- | --- |
| dev-workspace | 3ef0edf7 | ca868191bf8fd493c1bac32703eb012041ff9a59 |
| workspace | cfd36b10 | 7f1d6ed175f6c9a01d022ff51fda86ca1c79e86c |
| vpsfree-cz-configuration | 6dd6cb5c | db7a156025cb694d31164805941211dbb8c35318 |

All three SSH remote heads verified. Both locks select the same runtime and
content hash. The workspace deployment checker passed. Each consumer has one
pin commit. The generic runtime has nine commits. The workspace base excludes
unrelated local tracking history. Check it again before any approved integration.
For activation and recovery see the runtime's [update guide](https://github.com/aither64/dev-workspace/blob/ca868191bf8fd493c1bac32703eb012041ff9a59/docs/workspace-updates.md)
and [provider guide](https://github.com/aither64/dev-workspace/blob/ca868191bf8fd493c1bac32703eb012041ff9a59/docs/codex-providers.md).

## Live outcome

Initial native thread and retained binding checks agreed on codex-lb for all 11
nixpkgs and 10 Snajpagent workers, including the leads. Only the two approved
Snajpagent implementer turns were interrupted. Their work was not resubmitted.
Four idle nixpkgs workers (implementer3, implementer4, implementer6 and
observer0) started with gpt-6.1-sol while the roster specifies gpt-6.2-sol.
The portal refuses confirmation for these four until those settings agree.
Native routing still confirms codex-lb. Left the models intact. A detached managed
terminal on the nixpkgs lead was quiesced through dev-session. Browser input
worked again. The shared Codex daemon remained up throughout recovery.

The original refusal came from a waiting fallback in another session. An
unsubmitted utility retained a native reservation without a launch receipt.
The host serialized all provider requests behind that monitor and the browser
looked for an operation the host had refused. Canceled the unstarted request
and preserved the monitor. Additional automatic retries held the slot after
Stop or could have switched workers back. Canceled the corresponding unstarted
host requests and stopped three exact unsent source chains. The Stop API
refused even with fresh tokens after a client upgrade. Used the normal retry
store transaction, Stop and policy checkpoint under exclusive writer locks
after private backups. Verified terminal cancellation through the API. Site
fallback rules still apply to future failures.

The predecessor runtime also failed to identify idle native descendants of
unloaded original and intermediate worker threads. Backed up and unloaded
six completed temporary children by exact native archive and restore under
writer exclusion. Verified retained identity, history and unloaded state.
No development session or roster worker was archived. Original operation IDs,
metadata and backups are in the private administrative recovery directory
`stale-provider-Lz1JzCwf`. The two approved Snajpagent switches were
`a6959df8-8734-47d7-9ccd-d089b9b090b6` and
`5c54bda8-9371-4e5d-8630-3adb6a59208a`.

The workspace default remains openai. Both requested session overrides are
codex-lb. At 16:58 CET all 13 active shared-server threads used codex-lb.
A scan of recent local token-count events through 17:07 CET found no direct
openai use after 16:11:15 CET. This evidence covers local thread routing only.

At 17:03 CET a new automatic request on nixpkgs implementer2 targeted openai.
The installed worker repeatedly reported incomplete descendant ancestry.
Canceled unstarted request d37d4203-5fea-4764-8546-f4c4fde946ce before any
snapshot. The old Stop endpoint returned conversation unavailable. The first
exclusive-lock attempt timed out without writes. The second stopped the exact
unsent retry through the same guarded transaction as above and the API returned
terminal stopped. Deleted the temporary executable. The user explicitly chose
to keep automatic fallback. Both sessions retain their capacity and cybersecurity
preferences. Future qualifying failures may switch a worker to openai.

Two completed review threads still pointed to the previous nixpkgs lead. Verified
the sealed transition from that lead, the two exact completed turns, no active
descendants, queued work, goals or monitor references. Under writer exclusion,
backed up and unloaded both using the native archive and restore operation.
Both were restored with intact histories and absent from the loaded set. No
unresolved parent remained in that session. Eight temporary threads in total
were unloaded in the course of recovery.

At 17:10 CET, after the stale ancestry was cleared, a distinct new fallback
c24bab23-fc16-4fd1-b59d-48303a814bab was applied to nixpkgs implementer2.
This was not a replay of the canceled request. Native metadata, the portal
and the stored binding all reported openai with Daybreak and xhigh. The first
direct token event on that thread was at 17:13:40 CET. At 17:18 this was
the sole active subscription thread. The other 20 requested workers remained
on codex-lb. No approval to interrupt this new turn was assumed.

## Deployment and recovery

The published initial runtime 4985cf45, workspace bdaa1187c and configuration
934e382f passed matching-input checks and builds. Aitherdev's system generation
2026-12-13--15-38-55 was activated without a reboot and verified. The running
system is /nix/store/7xyjhgdca6cf9hpls0d71cxfp6mm8rpw-nixos-system-aitherdev-26.05.20261204.64ac961.
Keep claim cf0b6efe-6a98-4080-a45c-f854834540f0 until deployment and recovery
are settled and the deployed lineage integrated. The user profile remains
/nix/store/20099m0a47krb26fjv5ads45h3svyyp3-dev-workspace-0.2.0.
The attempted switch 3ade8cd7-614f-499a-99ee-265f1ed9940e stopped at inventory
before maintenance. Two idle children of an earlier lead were unclassified.
Recheck inventory under the original procedure before an approved cutover.
Do not start a replacement for an unresolved operation.

On aitherdev the local root gcroots/4985cf45/profile under this record retains
/nix/store/rwxzd4amd7pyshdnrcw7vsfz0x10y6p8-dev-workspace-0.2.0 for the
matched host generation until a replacement is verified. Removed the superseded root
gcroots/final/profile for /nix/store/00v1l0lvh242w1z8cz98kyvpabv93xay-dev-workspace-0.2.0.
Private build evidence is ignored. The temporary Stop helper binary was removed.

## Checks and review

Earlier Sol/xhigh review of 5cc477c3 identified the need to preserve utility
grants in fork-v1 and document that reports may need to retry under the
session lock. Both were addressed. Further review at 4985cf45 identified
intermediate ancestors and the missing unloaded-parent case. The new tests
cover sealed lineage and an idle leaf whose parent is absent. CI run
[49122492030](https://github.com/aither64/dev-workspace/actions/runs/49122492030)
passed at 4985cf45 only. Final evidence follows after review.

Sol/xhigh reviewer 01a26fc8-1cfb-7131-a5f1-b90ab3d69df2 used codex-lb.
Final review of 33e0caeb, 9adb954b and a109e300 covered general, architecture,
scope and compatibility. No blocking findings or obsolete history. Addressed
two important findings. Guard the target package against a retained canceled
or failed request on schema 2 or 3. Recognize saved Stop and policy disablement
explicitly, use neutral cancellation feedback and keep identity changes fenced.
Clarified that recovery is forward-only. A follow-up also handles the original
dialog's unaccepted operation after an explicit busy refusal. The user can retry
without polling an ID for which no intent was saved. Lost acknowledgements keep
their ID. The 72 browser checks, focused Go tests and Ruby host tests passed.
[CI at 33e0caeb](https://github.com/aither64/dev-workspace/actions/runs/49129098564)
passed both scheduled jobs. No VM or deployment claim follows from those tests.

The configuration base upgraded Ruby 3.4.12 to 3.4.13. Overcommit could not
load the old native JSON extension. Reinstalled the locked gems from their
local cache in the repository shell. Pre-commit and commit-msg hooks ran,
and the generated lock matched the first result byte for byte. Removed the
obsolete local gem tree. See the existing cross-project Ruby ABI note.

## Final review and verification

The same independent catalog reviewer completed all four lanes on 8e9bffc7,
e34a39f3 and 737491eb. High risk due to persisted state, execution identity,
cancellation and mixed-version deployment. No blocking findings, obsolete
approaches, remaining repeated streams or migrations. Both important findings
reproduced before correction. A host error arriving after Stop could replace
the cancellation reason, and a busy refusal could become ambiguous during
authority projection. Preserve the first cancellation under lock and read the
exact receipt independently on a confirmed refusal. Addressed the advisory
by telling users to reopen settings before another attempt. Direct remediation
checks passed for both lead and member, worker-provider behavior, Stop under
lock and passive reads. All 72 Node browser tests passed. The two updated
commits replace only the last two reviewed commits. See the [review record](review-packet.md).

[Run 49130320618](https://github.com/aither64/dev-workspace/actions/runs/49130320618)
at 8e9bffc7 failed the browser import assertion. Its failure log showed only
TestBrowserAssetVersionsForRetryAndQuestionUI expecting v11 instead of v12.
The intermediate 5fbc24d0 still had that assertion. The final change checks
all three imports against v12 and all parent entry points above v112. The
focused Go group including that test passed at 4d2d617d. Earlier failing CI
does not establish the final result.

## Native integration and matched outputs

The native and build watcher used installed utility verification_watcher,
gpt-6-luna/low on codex-lb, full access and never approval. Catalog digest
54c79c454ebaece417c854fba158866eb41fa593259c0b9e6c1c7d9c910305f1,
utility dw_0b421f696302f22a40d4903ffc492411a937c96d4f44cffc in the selected
20099m0a package. Native utilities 01a27027-a61f-7330-a380-fba106524cf8 and
01a27031-3387-7152-a32b-1632b3f7dc43 were verified in their launch records.
This standalone conversation lacks a lead monitor endpoint. Used fresh
native utilities with the parent active and read individual CI attempts.

The failed 5fbc24d0 [run](https://github.com/aither64/dev-workspace/actions/runs/49131404723)
also had only the stale asset check. The 4d2d617d [run](https://github.com/aither64/dev-workspace/actions/runs/49131641218)
passed. Both matched builds at 4d2d617d succeeded. Nix assembled modules
and initrd for the new configuration base without compiling a kernel.
Aitherdev generation 2026-12-13--17-06-49 at
/nix/store/1igs6d5848r78j4pdf1mbkh8bx8z6myr-nixos-system-aitherdev-26.11.20261211.66c57d8
was only built. The profile build produced
/nix/store/dxgrc902hmb4mm0pigbrxbl0jkq6nd98-dev-workspace-0.2.0.
The configuration base advanced from the earlier deployed 26.05 generation
to 26.11. Check its dry activation separately before any approved rollout.

The first live_switch_integration fixture kept using the old portal after
replacing the profile symlink. The native callback succeeded, then Stop was
correctly refused by the superseded portal. Switching back to an old target
cannot restore the old symlink inode. Replaced only the test portal and its
client and kept the native process running. The first attempt used symlinked
metadata, which package validation refused. Copying the fixture's package
tree fixed that without changing production validation. All four checks
passed with the pinned raw 0.175.0 binary, using a local simulated provider.
The test exercised six requests, native amendment, continuation, Stop, idle
settings, pending and Retry, with verified process cleanup. Only the tagged
test changed from 4d2d617d to 22844de2. Verified the range diff and tree
after folding it into the update commit. The final focused Go group and
72 Node tests passed.

## Prepared release

The final guarded verification script ran once on the published heads. All
four tagged Go tests passed with no skips, including production tool dispatch
after replacing the portal during a live turn. Workspace nix build and
confctl build --yes cz.vpsfree/machines/aitherdev exited 0. No final system
or application activation. The configuration worktree and workspace use
the same input hash sha256-yRN+w6ffPHrwhr4dgS5CXW1pXwjpHuC9F9qEFqJ0kEg=.

Verified registered local aitherdev roots with nix-store --query --roots.
Keep both through selection and verification or until an explicitly selected
replacement makes this candidate unnecessary.

- gcroots/22844de2/profile under this record protects
  /nix/store/q63z0c0wdvq49481dyw0v0lx5j0m2a2y-dev-workspace-0.2.0.
- The configuration worktree's
  .confctl/generations/cz.vpsfree:machines:aitherdev/2026-12-13--17-17-30/toplevel
  protects /nix/store/lxl9dmjjvw8waidwxp7sdmh1b715j4cy-nixos-system-aitherdev-26.11.20261211.66c57d8.
- Retired the superseded gcroots/4d2d617d/profile link and reduced the
  failed CI logs to the relevant failure lines. Keep the 4985cf45 matched
  package with the live system during the pending transition. Earlier
  confctl generations remain under the configuration worktree's retention.

The installed helper command comes from the original Codex launch arguments.
File reload cannot replace it. A transition from live policy 4 to 5 needs one
quiet or explicitly approved managed cutover. Under policy 5 a later update
preserves the daemon when native startup, tools and contracts agree. Check
the selected registration, goal and reporting tools, portal health, session
messaging, and the provider and model of each active worker after the cutover.


[Final CI, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49132719400)
passed at 22844de25af40454a6d2903a5fac3dde69650702. Both Essential application
contracts and Session creation smoke passed. The three manual extended jobs
were skipped. No workflow ran on the two mechanical consumer branches.
The live portal healthz check passed with the original daemon PID 274693.
No final branch has been merged. No interruption of the shared daemon was
authorized. The next operator action is to select a quiet window, recheck
the active host and current generation, run inventory and dry activation, and
use the held machine claim under the normal system and profile procedure.

## Final worker return

The user chose “When this turn finishes” for Nixpkgs implementer2. Waited for
01a2702d-5ff5-7373-9794-60fabad6a0fb to complete on the subscription without
holding the provider slot. Confirmed completed, idle, empty queue and no goal.
The portal accepted the return to session inheritance as
a84f4566-e7da-4357-ab58-0e0fee85067d. It reached applied at 17:53:14 CET.
The portal showed codex-lb, inherited, with gpt-daybreak-blue-latest and xhigh
preserved on 01a27052-1b8b-7bc3-b759-068eed238e69. Both stored and native
provider checks confirmed 11/11 and 10/10. The dialog confirmed 17/21 with
only the four known settings differences remaining. Of the 11 active native
workspace threads, all 11 used codex-lb. Six openai threads were idle, one
had a system error, and the stock and naming servers had no loaded threads.
The workspace default remains openai. Both requested sessions retained both
automatic retry settings. No claim about account-wide billing or the upstream
load balancer follows from this sample.

## Browser follow-up builds

The new publication replaces 22844de25af40454a6d2903a5fac3dde69650702,
6351d5a34227709fb29afd17c6c42f0b7a800f20 and
89527baa2d13a6c2da53bf2c48a7080d797a230a. The new input hash in both locks
is sha256-f29PE2pzMsOWYaS6uXvEoXxpUvi7uDKz/5Pm2Su+R3E=. Native continuity
evidence remains at 22844de2. The new runtime diff is limited to the browser
controller, versioned imports, templates and tests. No dispatcher or callback
code changed. The new application and configuration were both rebuilt.

The installed watcher policy and catalog were unchanged. Native watcher
01a27151-08ed-7e63-beda-8de4824f57ad used gpt-6-luna/low on codex-lb,
full access, never approval. Corrected its checkout location before the only
launch. Both exact-head builds exited 0. Confirmed the guard in the packaged
portal. Verified both local aitherdev Nix roots via nix-store --query --roots.
Keep the following outputs through selection and verification or replacement.

- gcroots/ca868191/profile retains
  /nix/store/anv3gqhp9y05bdwviw8f7847z3d8zksq-dev-workspace-0.2.0.
- The configuration worktree root at
  .confctl/generations/cz.vpsfree:machines:aitherdev/2026-12-13--22-32-19/toplevel
  retains /nix/store/66azw4cd3i5p3sxsrlyygprdagfy3xb6-nixos-system-aitherdev-26.11.20261211.66c57d8.
- Retired the superseded profile link in gcroots/22844de2 after confirming
  its replacement and no active use. Retain the earlier deployed system's
  matching 4985cf45 package. No profile switch or system activation here.

[Follow-up CI, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49166074948)
passed on ca868191bf8fd493c1bac32703eb012041ff9a59. Essential application
contracts and session creation smoke passed. The three manual extended jobs
were skipped. There were no GitHub runs on the two mechanical pin branches.
