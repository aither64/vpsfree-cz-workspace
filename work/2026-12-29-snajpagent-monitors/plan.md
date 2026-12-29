# Monitors for managed Snajpagent sessions

**Proposal.** A solo or team lead starts a long check, gets an operation ID
immediately and can keep working or end its turn. The result reaches the
same lead once, even with no browser open. The operator can see what is
running, what finished and whether the lead received the result.

## Current support

Checked the [deployed dev-workspace revision](https://github.com/aither64/dev-workspace/tree/9a27d5abacc8ec08746fcb95c3da28f68c1cdf5a)
and both the primary and updated Snajpagent packages on Aitherdev.
Both advertise host tools v2. The supervisor installs Tasks through that
interface at launch. The managed Monitors endpoint always returns
`unsupported`. The current monitor worker requires a Codex delivery client.
Its owner, send options and receipts assume Codex threads and sockets.

The work belongs primarily in dev-workspace. Start with the existing
Snajpagent host protocol. Change Snajpagent itself only if the launch
and resume tests expose a concrete gap. Keep Codex and Pi behavior intact.

## Implementation order

1. **Expose the lead tool.** Register `monitor_operation` beside Tasks in
   `portal/cmd/workspace-portal/snajpagent_team_authority_linux.go`. Pass
   the validated turn ID through the host callback for ownership. The
   model sees `host_monitor_operation`. Use the supervisor's authenticated
   worker and active turn. Derive the workspace, session incarnation and
   lead conversation from that binding. Keep peer tools unchanged.
   Share start, status, cancel, source validation and operation IDs with
   Codex. Only a trusted producer can report a result. Expose resolution
   only where external effects can actually be reconciled.
2. **Make ownership and delivery work across backends.** In
   `portal/internal/monitoroperation` separate common scheduling, event
   storage and views from backend ownership and receipts. Keep current
   records readable. Add a versioned managed recipient with the stable
   lead conversation identity and original turn. Check the current
   supervisor when sending. A resumed worker on the same verified
   conversation can receive a pending result. A replacement conversation,
   fork or revived session cannot inherit it. In `portal/internal/web/monitor.go`
   let managed jobs run without a Codex client. Reuse the existing worker
   and due-work selection. Never load the full chat to poll a monitor.
3. **Deliver GitHub CI first.** Reuse the existing `runtime-ci` observer
   for an exact repository, workflow, run, attempt and commit. Retain the
   current bounded polling and retry behavior. Persist registration before
   acknowledging start. A repeated ID with the same request returns its
   status. A changed request with that ID is rejected. Test delivery and
   automatic continuation end to end before adding local execution.
4. **Support local commands.** Proposed default is a runtime-owned runner
   for builds and tests. First verify that the existing session service
   launcher can run a one-shot command with the lead's permitted access,
   working directory, environment, process cleanup and exit reporting.
   Reuse its stable ID and systemd user unit if those checks pass. Use a
   small wrapper to record launch, exit status or signal, duration and a
   private bounded log excerpt. Keep the full log outside the conversation.
   If a service cannot preserve execution permissions or completion
   evidence, use the existing verification utility policy with a dedicated
   managed launcher. Never broaden permissions or silently rerun a command.
   Record the actual execution owner in the tool reply and status.
5. **Use managed message delivery.** Give each completion one durable
   event ID and reconcile it against the original managed input receipt.
   Start an idle lead or steer a working lead. Defer while stopped,
   awaiting user input or provider-paused. If the turn ends during a
   steer, retry as a start only after proving the steer never arrived.
   Keep the source result separate from notification acceptance and actual
   turn progress. A lost reply must never relaunch the check. Preserve
   user-message priority, history proofs, masking and compaction.
6. **Connect the existing portal.** Replace the unsupported response in
   `portal/internal/web/snajpagent_activity_routes_linux.go` with the shared
   monitor inventory for capable sessions. Reuse Resources → Monitors,
   chat and Team counts, Result ready, and Activity / All notifications.
   Show the command or CI source, elapsed time, outcome and useful failure
   detail. Keep transient refresh failures quiet and retain the last good
   rows. No new polling loop or chat banners. Update the monitor skill,
   session guide and portal reference with tool discovery, execution
   ownership, delivery, cancellation and recovery.
7. **Handle interruption and rollout.** Persist launch intent before
   execution. Reconcile the original job after a restart. Local commands
   should continue while the portal is down. CI polling and pending
   delivery resume when it returns. Cancel prevents pending launches and
   unsent notifications. It does not kill a running job or cancel GitHub.
   On archive, detach remote observations, settle local work through the
   session lifecycle and prevent late delivery. Reuse archive recovery
   after interruption. Never wait for remote CI to finish before archiving.

## Verification and release

- Run focused Go and browser tests with simulated GitHub responses and
  disposable managed sessions. Cover solo and full teams, direct and
  gateway providers, peer refusal, two sessions, and a Codex regression
  run. Confirm Tasks and team reporting still work. Check that opening
  Monitors neither starts work nor reads the full conversation.
- **Decisive test.** With the browser closed, have a lead start a local
  command that writes a unique marker and exits after the lead ends its
  turn. Restart the portal during the run. Require one marker, one result,
  one accepted input and a subsequent lead action proving it resumed.
  Repeat with a failing command and an existing CI attempt. Repeat while
  the lead is busy and verify one steer or one subsequent turn.
- Exercise lost acknowledgements, duplicate starts, cancellation before
  and after launch, denied access, provider changes, worker restart,
  archive during CI and revival. Verify recovery with no duplicate command,
  false success, stale notification or token leakage.
- Verify old records and older workers first. Qualify new readers,
  supervisor, CLI and lifecycle handlers together before writing new
  records. Keep rollback compatible with retained records. Run independent
  review after quick checks and packaged tests after review. Align the
  workspace runtime and vpsfree-cz-configuration inputs for Aitherdev.
- Test one new session and one upgraded disposable session on Aitherdev.
  Existing workers keep their launch-time tools. Verify that the normal
  per-session Update and restart action can install a supervisor-only
  change even when the Snajpagent version is unchanged. The update offer
  compares package paths. Build a distinct, compatible target and include
  the deployed packages as supported sources. Preserve history, team, model settings and
  room membership. No blanket restart.

The runtime-owned local runner is a proposed choice. It avoids spending
model time waiting for a deterministic exit. The current watcher policy
and skill must explicitly recognize that owner before enablement. A
model interpreting arbitrary logs or attaching to an unrelated process
is outside this first implementation.
