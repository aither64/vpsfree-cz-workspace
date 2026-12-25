---
lifecycle: active
---
# Portal tasks

## Dec 25 · Rebase and Aitherdev UI review

[Session and Tasks](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-22-portal-tasks/?tab=tasks).
Lead owns the rebase, deployment and verification. Tracking-only initiative
continued by user request. The installed CLI has no retained lead here.
User confirmed both native tools are in scope. Existing workers retain
their packages. No merge approval.

- [x] Rebase and publish the four feature branches
- [x] Quick tests and qualification of the native writer and decoder
- [x] Align the site and configuration, check deployment and private references
- [ ] Independent review of final changes, full build and CI
- [ ] Claim Aitherdev, verify, reconnect and admit new sessions
- [ ] Confirm the UI and both native paths, then user review

Published c4bf0c7c..717957e30 for dev-workspace and d69bcfd8..5232b58b
on the Snajpagent portal fork. Site 1e29b0d8..810a6b631 uses public ancestry
only. Configuration 69a2ac46..ad922002 regenerated with confctl, after
restoring the locked local hook dependencies and running the checkout hook.
One final pin per consumer. No node switch. Source hash
`sha256-EIX6sLMuMeYsU2TaWCNlJ55dfBuweL8KOLHL71xFgio=` agrees on both sides.
Site contract and 17 tests with 268 assertions passed. The history check
found no internal identifiers in any proposed commit in all four ranges.

At 8dbce995 standalone Sol/xhigh review25, high risk across all four lanes,
found two Important issues. Invalidate retired requests and use the paired
task helper on a retained host. Fixed in 66de1629a and bb979cd2d and tested
with mounted Chromium, focused Go and Ruby. Subsequent cd2b337f4 and
717957e30 include paired Codex registration and a qualified Snajpagent
successor. Focused serving, CLI and tool tests passed. Review25 cleared the runtime and flagged passive viewer CLI wording in
the final series. The narrow documentation correction b377283c9 is published
and inspected against the dispatch rules. Both consumer locks stay on
717957e30, the exact application being built. The prior [CI run](https://github.com/aither64/dev-workspace/actions/runs/51765625840/attempts/1)
failed the unchanged one slow page case in Codex message discovery under
load. Same backfill and one fresh check, response 503 with no submission.
Three isolated runs passed. [Replacement run](https://github.com/aither64/dev-workspace/actions/runs/51769443992/attempts/1).

The original portal package build and activation rehearsal passed without a
live change. The new build preserves 391, runtime 385, stable CLI, archive
guard and team catalog. Inputs under gcroots/pair-717957e30 use the
installed package set, paired authority, saved owners 4007e392 then
2b541f31 and their predecessors, matching readers and SDK 025d8b23.
The Linux writer and test_store in gcroots/native-5232b58b passed isolated
qualification with both readers, Direct, fallback, files, goals, fork,
room and task tests. Use the unmodified stock negative file fixture.
The earlier workaround is upstream. Keep ownership and recovery roots
through integration and while any installed pair depends on them.
The package watcher read the coordination HEAD instead of the application
SHA and stopped before execution. Lead verified the exact application
worktree and NAR and took over direct monitoring.

## Dec 23 · Initial feature branches

Lead owns design and execution. Enhancements published on the feature
branches. Portal ada29936e, site 8922b0d0e, native 9bda1549 unchanged.
Ready on the reviewed bases, awaiting merge approval.
[Check 51196445764/1](https://github.com/aither64/dev-workspace/actions/runs/51196445764/attempts/1)
passed essential application contracts and session creation smoke on ada29936e.
No merge or deployment. Recheck the combined portal and writer before
integration. [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-22-portal-tasks/).
The [extended brief](design.md) covers labels, subtasks and the pre-merge
check. No valid team thread in this tracking-only initiative. Current
combined base remains 9d3d6bf50 while the next joined app is being assembled.

- [x] Follow-up scope and design
- [x] Follow-up implementation
- [x] Follow-up local checks and independent review
- [x] Publish verified revisions
- [x] Portal CI
- [ ] Rebase onto the agreed integration inputs and land when approved

The [grouped task list](enhancements.png) and [editor with progress](subtask-editor.png)
show real local data during review. The local list now shows both milestones
and all eleven items completed. Verified the last task history and latest
note after closing it. No change to the installed package or primary writer.

### Follow-up checks

High risk for persisted state, native schemas and the merge check.
The same independent reviewer, gpt-6.2-sol xhigh /root/review from the
default delegated catalog, covers all four lanes. Review ranges
9d3d6bf50..6264a0d41, a3b672cd..9bda1549 unchanged and 8f0697ebe..e5bdbba39.
The last range is based on current shared master and must exclude
unpublished tracking history when the guidance is published.

- Kept a single migration from 1 to 2. Version 1 was used by this initiative
  for seven local items and history, never merged, released or deployed.
  Upgrade keeps their numeric IDs, populates last notes and prevents the
  prototype from discarding new fields. New databases start at version 2.
  The local CLI read the original seven items and created a new milestone
  and five more items. The parent reported two out of two complete. Both
  dependencies released the final verification task.
- Focused task, native, protected browser and CLI tests passed. Use the
  Ruby suite entry point for NullTmux. The browser test waits for the
  reopened editor before checking the saved, normalized labels. Site
  instructions passed 11 tests with 243 assertions on the shared base.
- General Important finding on priority order. Make the grouped list
  optional and preserve the ready queue by default. Mounted Chrome verifies
  both views and adding a blocker update. Blocking native reply size
  finding. Check the encoded response, shorten list previews and keep
  receipts and history when escaped metadata needs the compact reply.
  Covered large notes, labels and descriptions without losing stored text.
  The reviewer checked these corrections on 3cec84e10. No obsolete
  commits, repeated pin or generated streams, or extra migrations.
- Three additional Important findings. Reject an editor when a parent
  now belongs to a different milestone. Require the version 1 prototype
  to finish its calls and stop before upgrade, including CLI users. It
  checked the version before starting the write transaction. No concurrent
  prototype client during this local upgrade. Force Git to inspect files
  marked -diff and prove it with a disposable checked-in attribute.
  Folded the direct fixes into 151114d1b and ada29936e.
- [Final local run](enhanced-quick.log) passed the six focused Go packages,
  Chromium mobile and mounted tests, portal build, Ruby (4 tests, 68 assertions)
  and syntax checks. The [operator guide](https://github.com/aither64/dev-workspace/blob/ada29936eccbd7ed8ab19369e9bdd81f45aba9d8/docs/session-tasks.md)
  documents the upgrade, history and compact tool replies. The
  [CLI guide](https://github.com/aither64/dev-workspace/blob/ada29936eccbd7ed8ab19369e9bdd81f45aba9d8/docs/dev-sessions.md#check-for-internal-task-references)
  describes the exact-range check. Site Git instructions require it before
  merging. No hooks installed. The unchanged native writer takes the shared
  schema from its supervisor. Still no live paired qualification.
- The site guidance range-diff on 6394db464 is unchanged. The final tree
  matches the one tested against public master (11 tests, 243 assertions).
  Retained the original published first commit, excluded 72 unrelated
  local commits and fast-forwarded the feature branch only. Rebase onto
  local master again when integrating. The new reference checker passed
  on all three final ranges. SSH and portal Repositories match all heads.

### First delivery

Implementation, review and feature publication
complete. Portal e02d05519, site guidance baf5120df and native 9bda1549
are ready on their reviewed bases, awaiting merge approval. [Portal CI](https://github.com/aither64/dev-workspace/actions/runs/51175524320/attempts/1)
passed both essential application contracts and session creation smoke.
No deployment or integration authorized. Keep this initiative active.
Next, recheck and rebase on the moving Snajpagent integration before landing.
Using the native tool on the live service requires matched packages and writer
qualification. No installed-pair verification or activation was performed.
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-22-portal-tasks/).
The [local task list](tasks.png) contains one closed milestone and six completed
tasks. [During review](tasks-during-review.png), the last item waited for
the high-priority review. Accepting review made that item ready.

- [x] Scope and permission model agreed
- [x] Design and implementation
- [x] Quick checks, history and independent review
- [x] Integration checks and feature publication
- [ ] Rebase as needed and integrate when approved

This conversation runs outside a bound portal session. Created tracking for this new
initiative by administrative recovery after both installed and serving dev-session start
--no-codex rejected existing portal preparation identity. Confirmed no matching reservation,
tracking, archive, checkout or branch. No existing records, services or teams changed.

[Design and checks](design.md). Worktrees under worktrees/2026-12-22-portal-tasks on the
same dated branch. Initial bases were dev-workspace 3fd35a34c, snajpagent
0cca80ce and workspace 1abd7c084.
No retained team in this tracking-only session. Lead handles implementation.

## Implementation

- Shared per-workspace SQLite schema 1 with change history, optimistic edits,
  priorities and dependencies. No scheduler. Lead and operator manage work,
  members capture new work and update their own. Peer changes go through the
  owning lead via approved communication. Cross-session grants do not grant writes.
- On-demand Tasks in both portal layouts. Codex explicit send via Team and a
  separate silent owner change. Snajpagent initial assignment publishes Ready
  under exclusive custody. Keep that in Team, and Full-team delivery in IRC.
  The protected page and lifecycle admission both hold shared locks.
- Codex adds the optional reporting contract. Snajpagent adds an optional writer
  channel on FD 7, gated by the selected native output. No updated pins or
  Direct qualification claims. Existing users need a compatible writer and
  portal package for activation. No externally deployed migration.
- Quick checks passed for all six Go packages with focused filters, native
  installation marker, three managed provider cases, style, manual rendering,
  CLI wrapper, Ruby reporting and transition cases (113), JavaScript syntax
  and Playwright at 390px. Fixed missing fake helper dependencies by using
  the Ruby suite entry points. Gave Go fixtures a private lock directory and
  complete Codex socket identity. Native fixture used matching build flags,
  disabled optional voice/AV/PDF and built its test store. Session manifests
  validate. The CLI built here created this initiative's actual private list.

## Review and base refresh

High risk for persisted identity, caller authorization and mixed packages.
Independent standalone reviewer /root/review, gpt-6.2-sol xhigh from the default
delegated catalog. No eligible retained roster. General, Architecture and
repetition, Scope and proportionality, and Risk lanes inspected the whole
3fd35a34c..8e0938888, 0cca80ce..36326c79 and 1abd7c084..206f9b58e series.
No obsolete work, generated streams, repeated pin updates or old migrations.
New empty schema 1 only. Used locally in fixtures and this session.
No public release, default merge, activation or other consumer.

- Blocking retention finding. Move tracking-only items and notes together
  under the lifecycle lock immediately before the retained conversation
  becomes ready. Repeated adoption is safe. Go and Ruby retained cases passed.
- Blocking retry finding. Require the current ID and version for all sends,
  including the first. Save first and reopen for Codex delivery. A stale
  request cannot repeat the message. Store and browser checks passed.
- Important authority finding. Reuse package selection and transition checks,
  revalidate the Codex thread under the runtime lock and keep the managed
  Team scope open across each operation. Use regular portal mutation admission.
- Important browser finding. Use the existing protected navigation transport,
  retire the editor and clear cached tasks. Corrected the mounted fixture's
  trusted origin before server initialization. Mounted Chromium create, open
  and retirement passed, along with the mobile priority and send controls.
- Advisory provider qualification. Explicitly preserve optional fields in
  the native tool request, test reporting alongside tasks and document
  revision-specific Full and Direct checks. No change to qualification pins.

Replayed only the task commits on the reviewed combined Snajpagent viewer
9d3d6bf50, separate from the pending message-mode work. Selected app asset
1739 to avoid reusing 1738. Switched native base to the project's actual
new primary writer a3b672cd from the initial independent reader 0cca80ce.
Site guidance rebased unchanged onto 4043a8122, a tracking-only advance.
Retained original starting revisions in the manifest. Explicit review ranges
in Repositories identify the updated comparisons.

The same independent reviewer reran General, Architecture and Risk on
9d3d6bf50..4dd407e43 and a3b672cd..a62282b2 with the new lifecycle path
and writer, confirming no obsolete history, repeated inputs or migrations.
Two Important follow-ups. Hold shared Team admission during member use,
and on a subsequent start use the validated retained journal and matching
goal to recover attachment by a predecessor. Refuse colliding lists.
Document deletion with a task-aware package. The requested direct fixes
are folded into the existing commits. No new schema or external contract.
The native lead/member and reporting fixtures passed after using the
required sequenced packet socket for the second descriptor. Style passed.
The installed Full and Direct writer proofs remain separate.

After reviewing on current shared master, replayed only the single site
guidance commit onto public origin/master 6394db464 for publication.
This excludes 69 unpublished commits, including unrelated session records.
The guidance range-diff is identical. The two touched files share the
same baseline. The final site check passed 11 tests and 243 assertions.
Rebase again onto current shared master for any approved integration.

## Verification and publication

The final portal range is 9d3d6bf50..e02d05519. The [focused run](portal-verified.log)
passed the Go tests across six packages, portal build, mounted Chromium tasks
flow and Ruby retained and lifecycle checks. This includes the follow-up
Team lock and journal adoption fixes. The [browser fixture note](../../notes/dev-workspace/2026-12-22-mounted-portal-browser-origin.md)
explains the required origin setup. The site range is 6394db464..baf5120df.
Verified both remote heads by SSH. The Snajpagent session's later message
mode work remains separate. Recheck the combined portal base, asset version
and selected writer when the integration moves.

The managed IRC suite initially passed 10 of 11. Reproduced the sole
[reconnect failure](irc-reconnect.log) on the [unchanged writer](irc-baseline-build.log)
without a task channel. The mixed-provider host needed the existing tagged
login fixture to reach Ready. Its one-line test correction is separate from
the tool commit. Both focused cases and style [passed](irc-quick.log).
The same reviewer cleared General, Architecture and Scope for the fixture
and native range a3b672cd..9bda1549. No findings, migration or repeated
updates. Retain the correction independently if the writer changes.
The [rebuilt native suite](irc-verified.log) passed all 11 managed IRC tests
and style. Verified the remote head by SSH. The portal history API returns
the expected base and head for each of the three worktrees.

The [operator and agent guide](https://github.com/aither64/dev-workspace/blob/e02d0551917641baee39194229352f13a431d891/docs/session-tasks.md)
covers priority, dispatch, recovery and package compatibility. The site team
guide covers lead handoff. The native manual and changelog describe the
optional writer interface. No package activation or change to project defaults.
