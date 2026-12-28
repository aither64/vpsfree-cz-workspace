---
lifecycle: active
---
# Snajpagent room recovery

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-28-snajpagent-rooms/)

Solo operator. No current bound session, Tasks tool or roster.
Start refused a portal preparation identity. Used worktree add to
create a separate registered threadless initiative. Worktree
worktrees/2026-12-28-snajpagent-rooms/dev-workspace on the matching
dated branch at 2a49bbdd0a1b25249f2561d03a02e1ffc0545423.
Coordination master has unrelated edits and diverges. Use a scoped
tracking commit without rewriting or pushing shared history.
The reported snapshot team and three other rooms lost communication
during system activation at 19:24:48 CET. Five older room records are
closing since Dec 22. Check each group independently before recovery.

- [x] Confirm incident scope and identify live owners.
- [x] Determine the exact trigger and recovery contract.
- [x] Restore affected rooms and prevent recurrence.
- [ ] Verify native and portal behavior and finish tracking.

User approved master merges for dev-workspace, workspace and
vpsfree-cz-configuration after verification in reply to call_c95a4925252b477f9b67d75e75363002.
Aitherdev deployment already authorized. Prior roster and creation files
retained privately in the initiative administrative-recovery directory.
Activation ran update-users-groups.pl at 19:24:48 CET, refreshing home
metadata. Four shared-attribute Room fences followed at .240 to .243.
Activation also replaced snajpagent-new.json. Detached Update deliberately
runs without automatic Room recovery. The Updater expects a live JOIN at
entry. See design.md for the recovery and prevention checks.

Private checks/before verified 75 disconnected agent and operator pairs
on nine active teams using the live native state and recorded owners.
Only the four recent teams (35 seats) have drain support. NFS has one
active goal. The five older teams have no drain support.
The first watch test found that ignoring every directory metadata event
would lose the existing Team directory protection. Narrowed to higher
ancestors only. Retained leaf and parent protection, relying on existing
checks for the New declaration. No duplicate configuration checks added.
Quick checks passed. All intended changes committed, published and
captured. Review packet in checks/review and checks/ranges.
dev-workspace 2a49bbdd0a1b25249f2561d03a02e1ffc0545423..8017e357caec283039d5adc4bc26b7c607fd87fd
8017e357c snajpagent: keep rooms connected across host activation
workspace 5c7a9e52b6e3c7e23a6f597c5431f322d69a2160..01700c60964bf37c226edd38c1613ad1782f1a21
01700c609 workspace: retain Snajpagent rooms during host activation
vpsfree-cz-configuration 828330217a380d77faed8f97c309eb7956de4cfd..d657b042f1596a601abd7d0223a85e70b11e2d9b
d657b042 inputs: set devWorkspace to 8017e357
894c40ce aitherdev: allow the repaired Snajpagent room supervisor

## Reviewed recovery boundary

- [x] Local fixes and focused tests. Earlier tests established a real
  metadata change to the containing Team directory must still close
  the Room. The final watch ignores only higher ancestors.
- [x] Independent all-lane review by room_reconnect_review, gpt-6.2-sol
  xhigh, against r1/ranges. No migrations, obsolete pins, or missing
  reference docs. Blocking finding on offering a closing automatic Room
  before the preflight refusal. Moved the existing binding check into
  live admission before offer, drain and interruption. Added checks for
  closing and revoked automatic grants, joined automatic grants and a
  closing ordinary successor. Quick tests passed on the final tree.
  This was the requested scope reduction. No new behavior to re-review.
- [x] Preserve the five original pre-drain teams. The archived integration
  rollout of Dec 23 19:24 UTC and its state explicitly preserve these
  disconnected originals apart from replacement teams. No changes to
  their owners, histories, assignments or registration. No safe automatic
  in-place upgrade for their writers. The active primary retains automatic
  room recovery for new teams. The revised watch is deployed on the
  detached target. An older primary can still temporarily rejoin during
  activation. Changing the primary would break retained update ancestry.
- [x] Verify ordinary Room recovery on snapshot through reservation, Stop,
  handoff, joins and authenticated portal reads before the other teams.
- [ ] Verify remaining current rooms, integrate and release Aitherdev.

Keep the exact supervisor revision 8017e357c. It is the immutable
consumer of the host policy's target 33jirlak. The second commit only
narrows portal admission, so the viewer uses de3b4294a with that same
target. Consolidated unapplied downstream pins with exact branch leases.
The registration's branch and worktree names match this initiative.
Use detached clean remote targets for all fast-forwards because the
shared coordination master diverges. No rebase or change to shared work.
Updated comparisons and complete commit lists follow.

dev-workspace 2a49bbdd0a1b25249f2561d03a02e1ffc0545423..de3b4294a8e62b326482867f00e4aa93ab625aba
de3b4294a portal: exclude automatic recovery before a room restart
8017e357c snajpagent: keep rooms connected across host activation
workspace 5c7a9e52b6e3c7e23a6f597c5431f322d69a2160..2fdd69be93fb3664b578b1f87a39a0f3d403eca7
2fdd69be9 workspace: retain Snajpagent rooms during host activation
vpsfree-cz-configuration 828330217a380d77faed8f97c309eb7956de4cfd..8c9991112cd056592a5ede9ff70b1559f47772ad
8c999111 inputs: set devWorkspace to de3b4294
894c40ce aitherdev: allow the repaired Snajpagent room supervisor

## First deployment and recovery

- [x] Seven-source native replay and system and viewer builds passed.
  Activated Aitherdev 2026-12-28--21-19-57 without reboot. Health and
  helper checks passed. Portal cutover kept Codex 0.180.0 and all 75
  workers. Receipts and recipes retained under administrative-recovery
  for this initiative, recovery/serving-1.
- [x] Snapshot first. Verified 8 native pairs and two authenticated
  browser reads. Cluster and NFS completed with 9 pairs each. Browser
  showed 100 rows, connected with sending allowed on all three.
  Unchanged identities, endpoints, settings and other teams verified.
  NFS goal finished naturally. No messages sent.
- [x] osctl ended before Stop, original owners and files intact. Native
  observation outside drain still busy for architect0. Its journal has
  response_failed and turn_failed with provider class, then only room
  events. The old writer retains that status until another turn. See
  design for the extension needed to restore this room without new work.
- [ ] Review, verify second activation and osctl, merge and release.

## Closed provider failure

The read-only native probe rejected the first candidate on the exact
architect journal. The reverse scan had been ignoring "checkpoint" but
the native kind is "session_checkpoint". The corrected check skips the
checkpoint at sequence 1550 and Room bookkeeping after the provider
failure at sequence 1538. It succeeds on architect0 at 1568, and correctly
refuses the successful lead at 1844. The architect's written message
stream matches the lead's received messages. No extra turn needed.

- [x] Simplify the existing native check, update live admission and
  add coverage for the native error, checkpoint and eligible writer.
  Quick checks passed in both Go packages, Nix writer and verifier C
  tests, read-only native evidence, pins, Nix evaluation and diff checks.
- [x] Capture the three recovered rosters and launches before another
  host activation for comparison afterward. Codex and worker inventory
  matched. The first viewer's GitHub run 52377548227 passed.
- [ ] Independent final review, exact eight-source replay, host build
  and viewer build, osctl recovery, live verification and integration.

Branches named 2026-12-28-snajpagent-rooms, registered feature paths
worktrees/2026-12-28-snajpagent-rooms/{dev-workspace,workspace,vpsfree-cz-configuration}.
Both downstream inputs consolidated. Earlier source 8017e357c is required
by the three teams running 33jirlak. Keep it as a supported predecessor.
No migrations. Complete comparisons captured and internal references
checked manually since check-task-refs is unavailable. Second review packet
under checks/review. Current exact ranges follow.

dev-workspace 2a49bbdd0a1b25249f2561d03a02e1ffc0545423..8e74f9a49cd7325a6686f37c7afa0df74a2b1c16
8e74f9a49 snajpagent: preserve closed provider failures during room restart
de3b4294a portal: exclude automatic recovery before a room restart
8017e357c snajpagent: keep rooms connected across host activation
workspace 5c7a9e52b6e3c7e23a6f597c5431f322d69a2160..db37a80ee35b016abf2cc45cdee6260d97e9fb68
db37a80ee workspace: restore Snajpagent rooms across host activation
vpsfree-cz-configuration 828330217a380d77faed8f97c309eb7956de4cfd..05ef163434cc2b3b70806f2492713bd985926773
05ef1634 inputs: set devWorkspace to 8e74f9a4
a81ee9e0 aitherdev: allow the repaired Snajpagent room supervisor

## Second independent review and remediation

Same standalone reviewer room_reconnect_review, gpt-6.2-sol xhigh, all
four lanes for high-risk persistent restart and mixed writers, no roster.
Reviewed the full 8e74f9a49, db37a80ee and 05ef1634 ranges above. Prior
blocking finding fixed. No obsolete history or migrations. Pin streams
consolidated. New blocking issue on detached terminal attachment loss
with the legacy busy override. Verified /attach and /receive prepare
media files. Limit the override to legacy failed turns without any
possible draft media under reservation. Focused refusal and ordinary
empty checks passed. This narrows the reviewed behavior. No revised
contract or expanded fallback. The osctl architect has no media. Native
8ac06ab1 patch and verifier unchanged from review. Important test gap
on failed peer at actual release. Cover with the real osctl team in
addition to the synthetic replay checks. Recorded a digest of its
original journal and the terminal events. Require the exact prefix,
no later turn, requests or tools at release, all native joins, and
writable browser history before accepting the result or merging.

Amended the undelivered final implementation and consolidated both
unapplied downstream pins with exact leases. Checked updated full
histories, task references and diffs in all three projects. No
migrations or superseded pins. Both deployment recipes now reproduce
their exact original paths independently of the initiative worktrees.
Latest captured ranges follow.

dev-workspace 2a49bbdd0a1b25249f2561d03a02e1ffc0545423..183a435cebbd54bf4cec590fa9824789affc2a08
183a435ce snajpagent: preserve closed provider failures during room restart
de3b4294a portal: exclude automatic recovery before a room restart
8017e357c snajpagent: keep rooms connected across host activation
workspace 5c7a9e52b6e3c7e23a6f597c5431f322d69a2160..4f66e866a9b357f9e59b916015e0acbf593482b9
4f66e866a workspace: restore Snajpagent rooms across host activation
vpsfree-cz-configuration 828330217a380d77faed8f97c309eb7956de4cfd..a2853b401464daf0746937e083bd426ed06b277d
a2853b40 inputs: set devWorkspace to 183a435c
d05f8a58 aitherdev: allow the repaired Snajpagent room supervisor

## Host deployment and chat follow-up

Both system checks and activation passed on generation 2026-12-28--21-57-24.
The second portal started on pqz9q32w. Existing 26 pairs on three rooms
retained their native sessions and joins across both changes. Codex
0.180.0 stayed running. The osctl update passed the idle checks and
the portal accepted a single retry. Its previous failed turn stayed
closed before Stop. Follow through to release and inspect live history.

User reported that two open session tabs fail until reloaded, approved
verified deployment and the same three master merges for the added
chat fix in reply to call_cc302d181229493c9fd511d35ea05fdf. The tab
can destroy its sync on recovery when the landing changes. Check
the real returns separately from simulated retirement.

The osctl update completed at 21:11:34 UTC. All four teams have 35
native agent/operator pairs and 31 ready non-leads. The old architect
journal prefix matched. No extra response, tool or turn. The first
three terminal receipts had expired, so the final check compared their
saved creation and roster records directly and checked the live pairs.
The first cluster Room check sampled the loading notice alongside the
100th row. Rechecking after the browser applied the reply passed for
all four, 100 rows, connected, writable and no warnings. No message sent.

Ordinary warm browser returns took 17.9 seconds on cluster with one 502,
12.6 on NFS. Both involved two or more HTTP steps. Reproduced the stuck
tab with simulated old scope and previous landing marker on the live
pages. Both went from 100 visible messages to zero, no retry.

CI 52383573891 attempt 1 failed only in the first deadline case of
TestSelectedStopMovesOnlyAfterFreshCompletePause. The pause fixture
sleeps until exactly the context deadline under synctest. Its wake
and the cancellation callback race at the same virtual instant. The
log shows one successful transfer before cancellation ran. Only cold
evidence changed in this package, outside StartSelected. Synchronize
with the pending timer before asserting expiry and repeat the test.

## Chat changes in review

100 focused Stop deadline checks passed. Native step tests include nine
exchanges in one request, a bounded 16, refusal, changed pin and short
deadline. The original six-second reserve remains. Chromium covered
same-owner lead and member regrant, an update in another tab, 409 retry,
draft and changed session. Prior attempts, source ranges and measured
first and second deployment paths retained. Refreshed final comparisons
and diff checks passed. Both pin streams consolidated. Viewer evaluation
keeps the existing native target, helper, verifier, sources and primary.
A serving viewer change alone is planned. No new worker restarts.
All four review lanes requested again for the new work.

dev-workspace 2a49bbdd0a1b25249f2561d03a02e1ffc0545423..1672b7eb6f823ae34587652c3e2d015aeb0de07a
1672b7eb6 portal: reopen chat after a worker update in another tab
874ef797d history: finish larger live scans in the current request
ab11c005e stop: wait for cancellation in the first deadline test
183a435ce snajpagent: preserve closed provider failures during room restart
de3b4294a portal: exclude automatic recovery before a room restart
8017e357c snajpagent: keep rooms connected across host activation
workspace 5c7a9e52b6e3c7e23a6f597c5431f322d69a2160..3bc7dfa3e472e2aae872b85b8cae31d51846fa51
3bc7dfa3e workspace: select room recovery and chat refresh fixes
vpsfree-cz-configuration 828330217a380d77faed8f97c309eb7956de4cfd..8015d4fb5f1731606c2b6a41500d302c7e20514c
8015d4fb inputs: set devWorkspace to 1672b7eb
d05f8a58 aitherdev: allow the repaired Snajpagent room supervisor

## Review and corrected draft recovery

- [x] High risk due to active session recovery, history and live updates.
  Independent standalone gpt-6.2-sol xhigh room_reconnect_review reviewed
  all four lanes on the full ranges above. Prior Room and native draft
  findings resolved. No migrations, obsolete revisions or duplicated
  pin streams. One Blocking finding in the final UI review. A valid
  20,000-character editor draft may exceed the byte limit for sending.
  That could prevent all drafts from restoring after automatic navigation.
  Reuse the delivery draft validator for restoration. Send still checks
  UTF-8 bytes. Confirmed by range-diff and mounted Chromium with a Czech
  letter repeated to the editor limit. Lead, member and update passed.
  Direct requested repair within the same boundary. No lane rerun.
  Previously open tabs may need one reload to pick up the new script.
- [ ] Verify the final viewer, authenticated returns and all four rooms,
  then fast-forward the three approved masters.

Configuration master gained two unrelated commits for backuper2 and
vpsadminStaging. Rebased the host commit onto a1aef61d, with equal
patch IDs and range-diff. Generated both pin updates and confirmed
matching GitHub source identities in both locks. All three final
comparisons, histories and diff checks passed. The native target,
primary, helper, verifier and eight sources are unchanged. Serving
viewer fsslprpa is the sole new package to install if the system output
is unchanged. Final comparisons follow.

dev-workspace 2a49bbdd0a1b25249f2561d03a02e1ffc0545423..10565e7a3101979f7588fb64108cc0630c8ae996
10565e7a3 portal: reopen chat after a worker update in another tab
874ef797d history: finish larger live scans in the current request
ab11c005e stop: wait for cancellation in the first deadline test
183a435ce snajpagent: preserve closed provider failures during room restart
de3b4294a portal: exclude automatic recovery before a room restart
8017e357c snajpagent: keep rooms connected across host activation
workspace 5c7a9e52b6e3c7e23a6f597c5431f322d69a2160..274e07b75eb90a5b4bf26a17fe2cbd1d60a4a8f6
274e07b75 workspace: select room recovery and chat refresh fixes
vpsfree-cz-configuration a1aef61d919943e9fd66acae231e733269bcaa03..f89b14d3dd1c94ba4fb320805ccf4df55e8e69d1
f89b14d3 inputs: set devWorkspace to 10565e7a
0ddd3a72 aitherdev: allow the repaired Snajpagent room supervisor
