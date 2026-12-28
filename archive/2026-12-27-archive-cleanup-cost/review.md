# Final review for 2026-12-27-archive-cleanup-cost

Use the worktrees under worktrees/2026-12-27-archive-cleanup-cost and
the tracking plan, state and design here. Review all four lanes. High
risk due to destructive worktree removal, operational locks and serving
compatibility. Threadless tracking has no roster. Installed delegated
reviewer is gpt-6.2-sol xhigh. The local operator administers the trusted
host. Keep operator and current lead checks for remote callers.

The user wants the existing Team settings operation to actually switch
idle Sol 6.2 workers to Sol 6.1 on two already upgraded teams, consistent
lead settings in chat and Team and removal of repeated inventory work
throughout Archive. Use the existing authorized APIs. Preserve workers,
assignments and providers. Avoid native changes, timeout increases,
new polling, new recovery formats and loss of retained Git heads.
A legitimate interruption must still reconcile under existing policy.
No change to the lifecycle operations themselves, provider menus or wire
contracts. Keep current primary, writers and session owners. Deploy the
paired viewer on Aitherdev with rollback to the current viewer and verify
the serving CLI, real switches and native state. No system activation.

Review the complete ranges below and checks/{repository}.diff. Separate
commits for the lock, display and archive work, plus just one generated
pin in each consumer. No obsolete or repeated updates or migrations.
The workspace consumes the runtime via vpsfree-dev-workspace/dev-workspace
and config selects devWorkspace via its channel. CLI and browser share
the managed roster handler. Archive runs in the Ruby executor. No interface
changes. Confirm UI consistency with the existing settings summary.
Archive operators use docs/session-archive-recovery.md for the recovery
boundary. The existing worker instructions in docs/workspace-portal.md
and docs/snajpagent-runtime-host.md cover CLI, UI, resume and old workers.
The execution record is in state.md.

Quick checks in checks/quick.sh, js.log, quick.log, rubyquick.log and
publish.log passed. The managed configure inspection timed out on the
old handler (lock-red.log). Exclusive vs shared probes on both live teams
have matching receipts only on shared access. The earlier Ruby baseline
failed the repeated scan count. Run long checks after review.

dev-workspace 2b4556be3ef8f74683742199c02e6b568cf6367b..5c14eaede2629b46bd34ae61813915fa51766a2b
5c14eaede archive: check the whole inventory once per removal phase
119e17ef2 portal: show the current lead model in Team
f2b34c450 portal: let the supervisor inspect workers during model changes
workspace 1b4015d82254810d25a4cb0ceba2e29f67496900..dd25ab3abe743bd661ee2c6ff2dfb63012e6fcba
dd25ab3ab workspace: select worker switching and faster archive cleanup
vpsfree-cz-configuration 8c76a0f9001a2714ed70e9b843f9f6028236d227..abad9737830b1bbaa9ba66c09a61fe04bb619ebc
abad9737 inputs: set devWorkspace to 5c14eaed
