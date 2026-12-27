---
lifecycle: active
---
# Chat failures and restart repair

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-27-chat-failure-details/)

Solo, threadless recovery initiative. No current identity, Tasks tool or roster.
The worktree registrations and bases are in portal.yml. The shared checkout
has unrelated divergence. Use isolated targets for master integration.
The user approved Aitherdev deployment and verified master merges for
dev-workspace, workspace and vpsfree-cz-configuration for chat errors in
call_8866c69cecb1442a9f8846cb80907522 and explicitly included the restart
repair in call_3530d8a2171249ee85fc8f04cb2e4be3. The operator separately
asked to complete the affected update.

- [x] Check native failure recording and retry decisions.
- [x] Reproduce pre-stop failure and design a compatible repair.
- [x] Implement and check the update and chat behavior.
- [x] Verify both pins and review complete ranges.
- [ ] Run integration, build, deploy and verify the requested update.
- [ ] Integrate, release claims and confirm CI.

Inspected native source, installed deployment and read-only state. Managed
private diagnostics retain a class and sometimes an HTTP status. There is
already conditional retry with backoff before the turn closes. Do not send
a new turn on an ambiguous provider failure. No runtime changes so far.
Re-ran the checkout hook with the configured host Nix shell after initial
gem discovery failed. Bundle, Overcommit and channel lookup passed.

Read-only preflight reproduced the lead replay failure. A first failed
turn had no public projection. Both the subsequent valid private work
and the original supervisor survived. The second explicitly requested
team passed passive replay for all nine seats. Submitted the supported
update without interruption or goal options. No unrelated session changes.

Osctl update completed at 22:15 UTC. All nine native processes ran the
requested 8ac06ab1 build. The same nine session identities had fresh
instances and byte-identical journal prefixes. Room stayed enabled.
Authenticated history, activity and Team returned 200. The snapshot
prototype passed read-only replay on all eight members before Stop.

## Committed checks and review

The native record at 22:47:46 CET had request 23, a 68.944 s duration,
provider class, zero transport retries and no specific HTTP or transport
reason. The service already retries eligible failures with a cooldown.
The owner later continued. No automatic resend. A prior failure also
recorded new input. The new reader returned those records and a separate
9.061 s failure on the snapshot team. Forward transport diagnostics apply
to the repaired writer. Older binaries retain their diagnostic limits.

The final replay binary passes the live, shared-lock preflight for the
eight-seat snapshot cohort and the isolated first-turn failure test,
including an incorrect input sequence and a stopped resume. A fixture
initially compared the active goal setting with the launch capability.
Corrected it to pass the launch capability. The exact matched writer is
3751c86e8855c12979e9a378ba15977e788ae1e086c51df6a83872077ff73fc4.
Ruby dispatch (19 cases), browser read cycles (109), paired selection,
history, member, restart, activity and bounded failure tests passed.

All worktrees are worktrees/2026-12-27-chat-failure-details/<repo>,
branch 2026-12-27-chat-failure-details. Published, captured and inspected
the following clean ranges. The installed worktree command lacks the
task-reference check, so scanned changes and messages directly.

```
dev-workspace 5c14eaede2629b46bd34ae61813915fa51766a2b..635210d026d3da7a2decb535f6b42274817d1630
635210d02 portal: show recent terminal response failures in managed chat
00cdbc3c8 snajpagent: resume teams with a missing first chat projection
workspace dd25ab3abe743bd661ee2c6ff2dfb63012e6fcba..816913ad4fd76d3823189a3c749f75b219cc2fcd
816913ad4 workspace: select the Snajpagent replay and chat error repairs
vpsfree-cz-configuration abad9737830b1bbaa9ba66c09a61fe04bb619ebc..0b6234eea569b26ff13c20638397684a179892b4
0b6234ee inputs: set devWorkspace to 635210d0
218c051e aitherdev: authorize the repaired Snajpagent update target
```

One final runtime pin in each consumer. Generated locks change only the
runtime and agree across both consumers. Host hooks passed with generated
message width warnings. The native writer and new diagnostics share one
measured package. No migration or superseded pin. High-risk independent
review under all four lanes by the standalone review_replay reviewer,
installed delegated reviewer gpt-6.2-sol xhigh. No session roster.

## Review decisions and deployment boundary

All four lanes completed with no Blocking findings, no obsolete commits,
duplicate pin updates or migrations. The reviewer checked the complete
updated configuration head f38cc0a6bd7b360d1931d201a32c05e3f351597c.
The Important writer compatibility finding is addressed there in the
Aitherdev operations guide. Only predecessors sharing the primary writer
can use the append recipe. A future upgrade from the repaired writer
requires explicit compatibility for its executable and CLI. Keep this
viewer or a compatible successor after adoption.

Accepted the Important display limitation for this rollout. The affected
lead chat and publicly projected member chats get the display hint. A
member read entering the strict reader directly without a selected
projection or issued request can omit it. Keep the optional hint off
unselected reads, moving cuts and recovery. The requested lead path does
not rely on that branch. No retry or delivery decision depends on it.
The advisory on additional native wire fixtures is covered in part by
the two read-only real journal checks. The fixed entry and frame limits
were inspected and synthetic corruption and cut cases pass. A counting
fixture remains optional. The approval covers the three verified heads.
