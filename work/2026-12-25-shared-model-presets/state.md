---
lifecycle: active
---
## Incident recovery

- [x] Preview deployment verified and merged at 6b0fda2d2, ba6c4485e and 6c6bb0b6.
- [x] Reproduced the history error with the native display reader.
- [x] Repair and deploy passive selection handling in the paired viewer.
- [ ] Finish Room, action selection, provider coverage and the 6.1 Sol default.
- [ ] Verify and review the combined build, deploy and integrate.

Lead continues with administrative recovery under the existing tracking-only identity. No Tasks or bound roster. Keep the current deployment reservation during recovery. See design.md.


# Shared model presets

The original plain Send is now recorded as sent. One exact request
and one matching native receipt for 85, confirmed at 22:40 CET. The
lead is building and checking the viewer at 6b0fda2d2. GitHub run
51851765804 attempt 1 is active. No new deployment yet. The same tracking-only record, no retained roster or Tasks. Continue
under standing administrative recovery as at creation. The user added
these fixes in this same deployment and merge request. The repositories,
master targets, deployment target and withdrawal semantics remain unchanged.

- [x] Verify × dismissal, exact input handoff and citation display and copy.
- [x] Review the final ranges and pins.
- [ ] Build, reconnect the viewer, check service and remote integration.

The receipt collection can precede chat. Follow one local live receipt
at a time with backoff and expedite it when new input appears. A visible
open input with the exact event replaces a duplicate preview immediately.
A temporary unavailable response to a resolution request had disabled
explicit withdrawal after every list refresh. Keep that list grant
while the ID remains unconfirmed and keep authorization checks in place.

Chromium passed active dismissal after matching the fixture to the
resolution route (ui-active2.log), strict provisional input handoff
(ui-edge.log, passive case), public-v1 HTTP rendering and clipboard
(ui-copy.log), and withdrawal after a temporary resolution failure
(ui-verify.log, initially disabled in ui-edge.log). No customer sends.
Focused Go, read-cycle, syntax and browser contracts passed (ui-quick2.log).
Tests are folded into each change, with identical final tree verified.
The first published head 4c9baf7e3 and its temporary pins are superseded.
The installed catalog still specifies the independent review role as
gpt-6.2-sol/xhigh. Use the same independent reviewer.

Review on 340d9da54 found one Important issue. A matching Markdown
reference could turn the generated label into a link. The revised
code renders escaped brackets and returns plain text for Copy. No
Codex or protocol changes. TestSnajpagentCitationDisplay passed with
a reference definition. The review found no other issues, obsolete
history, migrations or redundant inputs. The same reviewer will review
the new scope and final series.

The user reported another Send held over a reload. Read-only inspection
of the saved receipt confirmed that the intake has
the full message. Repeated stage=pin, active worker metrics, increasing
model response count and a current working turn establish that plain
Send waits for idle. No attempt or native issue yet, no interruption
or resend. Only the sending tab held the preview in memory. Persist a
bounded display copy in its session storage, and indicate the active
turn when the Activity reading is fresh. No prior text in that tab can
be recreated from metadata. The updated Chromium durable-composer-active
case passed with same-tab refresh, mode, text and wait label (ui-plain.log).
Old pins to the intermediate 340d9da54 are superseded in both projects.

## Final verification

The same independent reviewer (/root/review, gpt-6.2-sol/xhigh)
checked all seven commits at edf5c044b and both pins in the four high
risk lanes. Citation rendering fixed. No history, migrations, UI fit,
pin stream, deployment or document placement concerns. One Important
finding remained. Optional preview storage failure could block later
messages. The new regression test failed before the fix. In 6b0fda2d2
the optional cache alone skips the fatal storage callback. Verified
failed creation and removal, accepted receipt, later Queue and unchanged
recovery storage. This direct remediation needs no new design or review.

Final checks so far passed in quota-quick.log, quota-check-pins.log and
the active Chromium case. Same-tab refresh and text survived. The public
history fixture caught a 200 response while expecting a mocked 403 in
the existing denial loop before the citation check. It waits for the
next page response regardless of which request started it. The isolated
public-v1 case passed including the denial, display and clipboard
assertions (preview-public.log). No change to production authorization. The earlier CI
observer occupied the one watcher slot when the new checks began. The
lead is observing the new checks in the active turn.

Host generation 2026-12-25--22-40-47 built successfully from 6c6bb0b6.
The local confctl generation in the configuration worktree roots
/nix/store/ja3v9z27m18jxvvwkwch9kfxdvq89i57-nixos-system-aitherdev-26.11.20261223.a70507a.
All six live declarations, supervisor unit, sudoers, host helper and
session entry match. No host activation or replacement of watched files.
Release the local build generation after verification and integration.
The candidate in Aitherdev's same administrative recovery root directory
will use preview-viewer for the portal and Tasks, keeping next-viewer for
rollback. No change to own or other service dependencies.

The earlier delivery report is a separate final not_sent record at 76.
The following message at 77 was delivered. No retry or change to either.

## Earlier deployments

Shared presets, the fallback removal, delivery fix and
running Direct worker compatibility are deployed and merged. The
first rollout passed at 21:34 CET, the viewer update at 21:51 and
all final remote heads at 21:58. Both machine reservations released.
The live service uses the dedicated viewer override. The shared
coordination checkout still has its pre-existing divergent master.
Use the registered workspace worktree or remote master for the source.
The lead owns the [design](design.md) and implementation. Tasks and
a retained roster are unavailable for this tracking-only record.
[Portal session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-25-shared-model-presets/)

The user clarified that a running worker should keep its launch settings
when a model list changes. The follow-up covers existing Direct Send,
Steer, Queue and same-provider selection. Fresh admission, worker restarts
and recovery continue to check current configuration. The second deployment updated only
the viewer and retained the verified primary.

The user directed "proceed with implementation. if deployment is needed,
aitherdev can be deployed using vpsfree-cz-configuration. merge when verified."
This covers the planned dev-workspace, workspace and vpsfree-cz-configuration
changes into their respective master branches after verification, and
deployment to Aitherdev as needed. Review any later scope additions against
that authorization before integration.

- [x] Compare installed presets and inspect creation and fallback behavior.
- [x] Record the proposed settings, affected components and acceptance checks.
- [x] Implement and run quick checks.
- [x] Verify paired viewer, application and host pins.
- [x] Complete independent review, integration checks and rollout verification.
- [x] Verify and release the running Direct worker follow-up.

## Evidence and scope

- The active portal service uses the paired viewer with `blue-v2` offered.
  The selected user profile still specifies `gpt-6-sol`. Compared all eight
  installed teams with `workspace-portal team-preset`. Reviewed the viewer's
  `teamruntime/daybreak_preset.go`, `pi_presets.go`, New session form,
  managed direct provider selection, CLI and receipt checks.
- Compared installed Pi direct routes and Aitherdev's direct subscription
  and gateway menus. Both need additional model support. Account entitlement
  and native launches remain unverified. The user reported the alias is
  obsolete. The installed policy matches the single rule in
  [site configuration](../../config/provider-fallback.nix).
- Planning references include the [team catalog](../../config/agent-teams.nix),
  [viewer policy](../../config/portal-serving-forward.nix),
  [fallback guide](../../docs/operations/provider-fallback.md) and
  [runtime selection](../../docs/agent-instructions/deployment.md#workspace-runtime-selection).
  Workspace baseline `f6cbc6ea8`, runtime pin `f7c54ce6f` and local host
  configuration reference `50809eec`. Refresh sources before implementation.
- Registered feature worktrees under `worktrees/2026-12-25-shared-model-presets/`
  are `workspace`, `dev-workspace` and `vpsfree-cz-configuration`, each on
  the initiative branch. The manifest records exact remote master bases. The host
  checkout hook reported missing gems, so use its Nix shell before committing.

## Tracking

The conversation had no current initiative or session Tasks tool. Both
public launchers rejected tracking-only creation with
`invalid portal session preparation identity`. After checking for collisions,
the lead created only this new tracking directory, its schema-1 manifest
and empty worktree group under the session creation, session and tracking
locks. No other request or session was changed. The launcher issue remains
outside this plan. No conversation, team or tmux session was started.
`dev-session list` and `dev-session url` recognized the record.

Shared master and origin/master had diverged before this work. After fetch,
`git cherry HEAD origin/master` marked all nine remote commits patch-equivalent.
Keep the tracking checkpoint local and preserve the shared history and
unrelated changes.

## Implementation and focused checks

The same conversation continues this manually registered record. No
retained lead or team is available and the session Tasks tool is absent.
The user added the stuck message delivery fix in the same runtime and
asked to find and fix the root cause. The original network or server
failure has no remaining proof. An unconfirmed Steer or Queue at the head
could have no receipt and block later sends forever. The resolution
transaction returns an existing row or closes the ID without delivery.
No live messages were sent or removed.

- Runtime 9f2cf5b86 and 9836d96a6 on origin. Go focused Daybreak,
  Snajpagent CLI, named admission, Revive, menu and durable composer tests
  passed under nix develop. The shipped browser tests passed for the
  delivery queue, model preview and preparation drafts. Ruby runner
  test/dev_session_test.rb passed 20 reservation tests with 230 assertions.
  The standalone test file lacked its NullTmux setup, and the draft
  contract requires the internal/web cwd. Used their normal entry points.
  Adjusted collection expectations for the additional terminal receipt,
  corrected test variable names and made the replaceable mock policy writable.
- Host 84b7b26f passed Nixfmt and commit hooks. Evaluated the direct
  declaration from dev-workspace-site.nix and compared both profile
  additions and unchanged gateway selection and fallback with the installed
  declaration. The workspace Codex model cache lists both targets as
  available for Daybreak Blue. No external model request or live start.
- Workspace cd3d52e4e and 1ebbd79e0. Nix catalog comparison was byte
  identical for all Standard roles. Temporary Nix fixtures confirmed a
  single Sol edit reaches both backends and a Snajpagent override stays
  independent. Pi keeps its explicit scalar. Package evaluation passed
  after correcting override parentheses. Live baseline is profile 385
  with a separate paired viewer and primary. The selected runtime,
  viewer and writer cannot be replaced independently without checking
  their installed declarations and outstanding work.
- The watcher reported the Ruby result and a browser cwd error. A second
  utility could not read its assignment and never launched. Lead observed
  the remaining focused checks directly under the monitor fallback.

All three feature branches published and exact comparisons captured. See
[review ranges](review.md). The nested workspace pin and generated confctl
channel pin both select 9836d96a6. No other lock nodes changed. Deployment
contract passed. Installed default development reviewer gpt-6.2-sol/xhigh,
all four lanes requested. Runtime CI 51839638903 attempt 1 in progress.

- [x] Matching downstream pin contract on the initial submitted heads.
- [x] Correct mixed-version launch digests, paired selection and readiness.
  Review identified that expanding the installed menu changes every direct
  launch digest. Keep that declaration intact and add a separate menu.
  A paired viewer alone also leaves the old profile settings in use.
  No host or portal change made. See the revised design.

## Revised verification

Initial independent reviewer found a blocking direct menu digest change,
an important rollout gap and an advisory label after reload. Corrected
all three. The installed base menu compares byte for byte with the revised
default. The separate role declaration adds the same model/effort rows
to both profiles. The fixed Send check and original receipt reconstruction
passed with the supplemental menu installed. The browser suite passed all
105 tests, including reload and waiting feedback. Expanded Go tests,
Ruby reservations and both creation suites passed. Reconstructed the
paired graph from the measured derivations and reproduced both exact
installed outputs at the preceding revision. No live changes yet.

- [x] Corrected and published the three updated branches. Replaced only
  initiative history with exact leases, consolidated pin updates and
  refreshed all comparisons. See [final ranges](review.md).
- [x] Both pins select 6b73e25b9. Deployment contract passed.
- [x] Independent rereview, application and host verification, runtime
  CI 51841336047 attempt 1, authorized integration and activation.

## Release verification

- [x] Third independent review cleared the entire eight-commit series
  after the runbook correction, with no remaining blocking or important
  findings. The reviewer and lead found no superseded changes, migration
  sequences or duplicate pins. Checked messages and additions for task
  references and checked the complete ranges in [review.md](review.md).
  Final heads are runtime 6b73e25b9, workspace 7def57435, configuration
  892fae669. Profile build passed. Exact isolated host retention proof
  passed after correcting the test shell's coreutils invocation.
- [x] Paired build, site composition, Aitherdev build and CI. The native
  watcher could not start, so the lead is observing the original jobs.
- [x] Integrate the reviewed heads and activate the portal. Use the clean
  detached target for workspace as an administrative recovery because
  the pre-existing divergent shared master and unrelated working edits
  cannot be fast-forwarded. Never publish or rewrite local tracking history.
- [x] User also wants existing workers to continue using launch settings
  through changes to the offered models. Separate this follow-up from
  recovery of the user-visible stuck queue.

## First deployment, 21:34 CET

- [x] Runtime run 51841336047 attempt 1 passed smoke and essential
  application contracts. Paired build passed. Site composition and team
  policy passed. The sparse workspace printed a dirty warning, but Git
  reported no edits and the exact built policies and pins were checked.
  The first confctl build needed stdin. Confirmed only the named build,
  which passed in generation 2026-12-25--21-31-26. Isolated the config
  shell's Ruby gems from the installed coordinator after a loader error.
- [x] Fast-forwarded and read back all three reviewed master heads over SSH.
  Rechecked the same remote heads after activation. Runtime
  6b73e25b955243947129082eefcf6ccb7967fcd4, workspace
  7def574354be6015aa01558d780d27bd78ec2787 and configuration
  892fae66997bdefd3a2448a7f549f44b66d5f9fc. Individual repository
  reservations released. The shared checkout was left on its pre-existing
  local line. Its history and uncommitted changes are untouched.
- [x] Verified typed Aitherdev claim 8ca09517-7c4b-499d-a9ca-919228936253.
  Installed only the new root-owned 0444 regular file, with no overwrite,
  from /nix/store/di521qv40d0iw1v9gxszb7xvr0k39sc1-nixos-system-aitherdev-26.11.20261223.a70507a.
  Compared all five original declarations and preserved their inodes.
  This scoped administrative activation avoids an unsafe replacement of
  watched files or unrelated OS changes. System 391 and profile 385 remain.
- [x] Retained the original pair and CLI. New viewer
  /nix/store/w0b3dpdwd3bf0jqy8i4raf2wldnmqk7z-dev-workspace-0.2.0
  and primary /nix/store/lvpi1nd4nc7wrqs9lsc726gcnz8ssqv9-dev-workspace-0.2.0
  use the reviewed runtime, the same native 8ac06ab1b4c867e4dbd4455118727f95ed6c833b
  and pinned readers. Keep gcroots/viewer and gcroots/own. Previous viewer
  8ldnykr8 and primary rhm7r0yf remain protected for recovery. No old
  primary owner or reservation. Serving check, Start help, paired inventory,
  locks, owner and readiness checks passed. Only portal PID 3643451 changed
  to 975005. Preserved 84 workers, 10 supervisors, rooms, 448 creation
  receipts, 205 preparation records, 357 attempts and 74 sent intake rows.
  Updated only the paired Tasks command in the Codex home. Existing server
  acknowledged reload and listed session_tasks. Original config and override
  remain private. Recover forward with existing receipts and verified owners.
- [x] Private health, exact JS, both Daybreak projections, empty fallback
  policy, affected session page and unauthenticated HTTPS 401 verified.
  No live model call, message action or replay. Refresh the original tab.

## Worker menu follow-up

After the first release, the user asked to let running workers keep their
startup settings. The same three repositories and target branches remain
in scope. The additional runtime commit edf01a26d and the matching
workspace a668be4d5 and configuration 9ab5382e pins are published and compared
from the actual first release. No changes to the host declarations.
Deployment contract passed, identical NAR hash. Focused providerconfig
and Web tests passed, including changed choices and source drift, local
enrollment and durable admission. Ran the installed menu and New authority
CLI tests separately because the first expression selected none in that
package. CI 51844973940 attempt 1 started. Same independent reviewer.
The installed app server acknowledged the first reload and listed Tasks.
Machine claim 8ca09517-7c4b-499d-a9ca-919228936253 released after proof.

Independent review of the three additions above the published release
cleared all blocking and important findings. No obsolete approaches,
repeated pins or migrations. Code and migration review covered the
complete ranges in review.md. The reviewer noted a display limitation.
After a viewer reconnect, the provider panel can omit the last completed
route for a model removed from the current list. It does not affect the
worker's original choices or message admission. Leave that optional
observation on its current contract for this delivery. The live inventory
has no Direct workers. The changed Direct behavior has local test coverage,
not a paid live provider test. Original provider sources, enrollment and
receipt checks still apply. The selected one-watcher policy was occupied
by CI, so the lead observes the paired viewer build directly.

The follow-up builds on the deployed primary. Passing viewerOnly at the
original revision reproduced the exact viewer and primary store outputs
and derivation paths. Confctl generation 2026-12-25--21-45-08 built
/nix/store/kimp568dxif50skrgqli0rdr3h544307-nixos-system-aitherdev-26.11.20261223.a70507a.
All six workspace declarations match both the live host and the earlier
build. Supervisor unit and sudoers also unchanged. No further system or
configuration activation is needed.

An additional disposable Go overlay on the final runtime constructed
private staged worker records using StageWorker and the existing retained
history writer fixture. The real supervisor reader accepted the original
choices after a simulated reconnect with the expanded list. Solo, Full,
Daybreak and fixed team selection cases passed. A changed owner PID and
modified config were rejected. No worker was launched on a live provider.
See worker-reconnect.log. No changes were made to the reviewed checkout.

## Second deployment, 21:51 CET

- [x] Rebuilt the paired viewer with edf01a26d and the original primary
  from the first deployment. Package, native startup and IRC tests, site
  composition and team policy passed. Claimed and verified Aitherdev as
  2050b0fb-427a-4c04-a46e-a15f5609d4b9 at 9ab5382e. No host files or
  primary changes. Kept the original profile, launcher and readiness.
- [x] Checked the typed binding, prepared inventory and serving selection.
  Drained only the portal under the transition and serving locks, updated
  the paired Tasks path and the viewer override, and reconnected PID
  975005 to 1120257. Verified the socket owner, new executable,
  dashboard and session asset, previews, no fallback, health and HTTPS
  challenge, and MCP reload. No restart or change to teams, workers,
  rooms, creation records, intake or attempts. The original tab still
  needs a refresh to run the new JavaScript. No evidence that it has
  reconnected yet.
- [x] CI 51844973940 attempt 1 passed creation smoke and essential
  contracts. Integrated the three reviewed additions and released the
  machine after final verification. The watcher returned nonterminal results.
  Lead continues observing the same run without starting another check.

### Aitherdev retention

The owner is 2026-12-25-shared-model-presets. On the local Aitherdev store
the directory under ~/.local/state/dev-workspaces/administrative-recovery/
with this exact slug has three verified GC roots. The original package
and viewer remain independently protected by the earlier rollout.
Keep each root until no service, reader, worker, saved launch or rollback
depends on it. Check the serving override and original launch records
before any future withdrawal.

| Name | Output | Consumer |
| --- | --- | --- |
| next-viewer | /nix/store/n8iwmgp9ja8kxlp94h184xj8w9gkgbhj-dev-workspace-0.2.0 | Active viewer and Tasks |
| own | /nix/store/lvpi1nd4nc7wrqs9lsc726gcnz8ssqv9-dev-workspace-0.2.0 | Primary for managed starts |
| viewer | /nix/store/w0b3dpdwd3bf0jqy8i4raf2wldnmqk7z-dev-workspace-0.2.0 | Previous compatible viewer for recovery |

For recovery keep the selected CLI, profile 385, primary readiness and
host declarations. Recheck all current owners and receipts and use the
same guarded reconnect procedure before selecting the prior compatible
viewer. Change the Tasks command with it and verify MCP reload. Never replay
a deployment or send against an old inventory. Keep delivery evidence in
place. The new viewer has no storage changes.

Final pre-merge verification passed. CI 51844973940 attempt 1 on
edf01a26d passed both essential application contracts and session
creation smoke. Extended workflows skipped. Rechecked the reviewed
three commits, one per deployed base, and diff checks on clean
targets. No migration or duplicated pins. No change to merge scope.

At 21:58 CET each target fast-forwarded with hooks enabled. Fresh SSH
readback confirms the retained feature branches and remote master heads
are identical to the final reviewed and verified commits.

- dev-workspace edf01a26d07de0630f9cdb48138f1bac76e2543b
- workspace a668be4d5d675f63fb482b2ee9c4da4cd22d6215
- vpsfree-cz-configuration 9ab5382e51f36e9d347807cac02df596feff9577

The running viewer, exact served JS, both presets, affected session
page, external challenge and underlying primary passed the final checks.
No remaining deployment effects require machine ownership.

## Earlier rollout cleanup

Released claim 2050b0fb-427a-4c04-a46e-a15f5609d4b9 at 21:59.
No held or queued claims. Removed the three clean disposable targets,
the temporary test executable and redundant or unused build roots after
checking the durable roots above. The unused second system build had
already been collected after comparison. Removed both session-owned local
confctl build generations, preserving their metadata privately. Neither
generation was selected as the host system. No system or service depends
on those build links. The three clean registered feature worktrees and
branches remain. No session archived or stopped. No further work pending.

## Live recovery, 23:20 CET

The paired viewer at 4b5d2d994 was reconnected after independent review.
All 84 workers unchanged, no changed delivery evidence. Three HTTPS
transcript reads returned 100 rows each and the team room returned
100 rows. The latest Send awaits the working turn. No resubmission.
Standard Sol changes to 6.1 by explicit request. The installed writer
rejects provider changes in Full. Test supported paths independently.
