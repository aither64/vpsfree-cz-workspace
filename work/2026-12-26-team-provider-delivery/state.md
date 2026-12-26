---
lifecycle: active
---
# Delivery recovered and merged, qualifying team provider selection

- [x] Confirm refusal from original worker. Steer was rejected on controller
  detach before admission. No replay. Prior release already integrated.
- [x] Implement and verify delivery.
- [ ] Qualify the team provider switch.
- [ ] Independent review, deployment, live verification and integration.

No bound session, Tasks or roster. dev-session current returned no session.
The profile refused start with invalid portal session preparation identity.
Used administrative recovery for an isolated tracking record under the
creation, session and tracking locks. No existing request changed. Shared
master has diverged from origin, preserve other changes and keep tracking
local. User asked to deploy and merge all verified changes to the runtime,
workspace and configuration master, including the team requirement.

## Recovery and status scope

- [x] Proved the stale creation-model comparison rejected the cluster Steer.
  The candidate read 100 rows under native verification for each affected
  lead. Steer and Queue pending tests failed on the old code and pass now.
- [x] Operator requested continuation and delivery. Original queue empty,
  no ambiguous requests. Used normal durable portal admission for one
  continuation per failed lead. NFS and cluster accepted 94 and 96 and ran
  tools before further provider failures. Sysinfo 95 used the exact refused
  text and waited on the lone stranded active goal. Paused the goal via the
  guarded directory action, Send committed and the worker ran tools.
- [x] Check provider failure recurrence and restore continuation where needed.
- [x] Show transient compaction and terminal failure in activity. The Codex
  recorder and shared snapshot live in codex-web, now registered.

## Committed release and review

- [x] Reproduced the deployed cluster HTTP 503 with live Activity. The
  candidate loaded a verified 100-row page on every worker both idle
  and active (1.65s on the active cluster). All three produced more
  responses and tool calls. NFS and cluster failed again after the first
  resumption, approximately 379s with two retries. The writer strips the
  detailed provider diagnostic. This timing is consistent with the 120s
  idle timeout, not proof of its cause. Both continued from their last
  successful step using distinct continuation requests after checking
  terminal failure. Intake 97, 98 and sysinfo 95 are all accepted.
- [x] Activity and delivery implementation, quick checks, independent review.
- [x] Viewer-only rollout with active primary, live checks and merges.
- [ ] In-place team provider selection needs a changed native contract.

The four registered worktrees are worktrees/2026-12-26-team-provider-delivery/
with codex-web, dev-workspace, workspace and vpsfree-cz-configuration each
on 2026-12-26-team-provider-delivery. Reviewed codex-web 025d8b2..52b8f96,
dev-workspace bd583a35d..74ab49ef8, workspace c004dc6ad..a726d4267,
config 3b51db5a..eefde7ef. High risk for receipts, API and mixed clients.
Solo, no retained reviewer. Catalog fallback /root/delivery_review on
gpt-6.2-sol xhigh reviewed general, architecture, scope and risk. No
migrations or redundant updates. Corrected blocking obsolete assertions
for failed turns and expired activity and important missing supersession
check on the goal hint. Reused the existing shared activity check. Added
mounted compaction and failure assertions. All 108 read-cycle cases pass,
along with browser units, 56 preparation cases and composer retries.
No protocol or design change from remediation. Folded the narrow fixes
into the status commit. Rebuilt one downstream pin per consumer and
verified the revised locks, branch comparisons and deployment contract.
Final heads 52b8f96, 14848e061, bc8b4aaf5 and e939abd0 respectively.

## Viewer activation and concurrent reads

- [x] Corrected viewer built against the unchanged primary. Site checks,
  four Chromium integration scenarios and the Aitherdev build passed.
  Activated g4h2yxmq on Aitherdev, PID 3563753. Preserved 13 cohorts, 84
  workers, all 98 intake records, primary readiness and Tasks. Confirmed
  401 before login, active presets and served assets.
- [x] Cluster HTTP 503 now 200, Chromium 100 visible messages. Another 100
  older rows returned 200. Sysinfo and NFS both returned 100 visible
  rows and Working. No outstanding delivery at activation. Codex-web
  fast-forwarded and remote master verified at 52b8f96.
- [x] The NFS tab failed while a separate authenticated read was running.
  Reproduced independently with two simultaneous reads. First request
  received 202 then 200. Second lost to reserved helper and received 503.
  Queue initial page requests before fresh admission and verify again.

Release 1 verification uses paired overrides and Tasks reload, with
unchanged primary lrsi85bf, native 8ac06ab1 and host system. Original
viewer xgghsrfj retained. Activation evidence is under private/activation-z2lb0ojw.
Remote proof is kept in private/*.remote for each approved merge, alongside
*.release.log and the machine receipt db4a7369-929f-4030-9498-3c3a6f30363d.
The older CI failure at 51926660772 had exactly the three obsolete browser
expectations corrected after review. The live worker samples continued to
advance after the rollout. Sysinfo's exact refused text was accepted as 95.

- [x] Release 1 integration. Runtime CI 51927645838 succeeded on 14848e061.
  The four approved remote master heads match the exact SDK, runtime, site
  and configuration in the release log. Merged by fast-forward with separate
  claims and normal hooks. Shared dirty workspace master was untouched.
  Verified the Aitherdev claim mapping and released it after settling.
- [x] Initial concurrent read fix 2385b8b1d. Quick web and helper tests
  passed on the same source. Waiting uses a per-grant signal, checks up
  to the existing eight slots and starts no subprocess. It holds no
  runtime lock while waiting and performs all normal proof checks on entry.

Second review. Same independent /root/delivery_review gpt-6.2-sol xhigh
catalog fallback reviewed 14848e061..2385b8b1d, bc8b4aaf5..ab6f4b506 and
e939abd0..8dc8b0ce. High risk, general, architecture, scope and risk.
No migrations or superseded history. Important issue on read fallback
where a pending request could overtake a continuation between readers.
Held the place for the whole HTTP request including reader change and
publication, while preserving step validation. Added a strict-to-public
regression with that exact interleaving. Same design and boundaries,
focused remediation inspection, web and helper tests passed. Final heads
65b8b576, 548ef7359, b7106d4d. Lock checks proved only the intended
node changed. Deployment contract passed. Cluster completed normally
(7448 response and 7449 turn_completed). Latest and older pages returned
100 rows each again after that turn finished. No additional message needed.

- [x] Release 2 local and deployed verification. Four real-browser checks,
  both workspace checks, Aitherdev configuration build, full paired viewer
  and policy comparisons passed. Claim b22c0ba0-9159-45c5-b60f-589625d9b3d7.
  Activated vh4ji11y at PID 3796195 with 84 workers and 98 receipts intact,
  rollback g4h2yxmq under private/activation-y9vikyff. Tasks reload verified.
  Before, two concurrent NFS requests produced one 503. After, both ran
  through the native continuations to 100 verified rows with HTTP 200.
  Chrome loaded 100 messages on cluster, sysinfo and NFS, zero JS errors
  and no HTTP 503. Cold loads were 6.5s, 10.9s and 14.1s. Overlapping
  long scans can still wait on the previous reader.
- [x] Integrate after CI 51930277256 at 65b8b576, release machine.
- [ ] Native provider prototype built with Nix from 8ac06ab1. Five local
  fixed-primary tests passed against synthetic endpoints, including two
  explicit switches per lead, next request routing, original peer and
  seal/resume. The initial reverse fixture used the fixture gateway's
  deliberate timeout, corrected to use deterministic response mode for
  both providers. This is exploratory evidence, not release qualification.

Release 2 CI 51930277256 attempt 1 passed essential application contracts
and creation smoke. Rechecked complete series and final diffs at
65b8b5769005a9c67f391412848e18eac3295463,
548ef7359353863925d2be33248d369c06be05f8 and
b7106d4d17dcd5c2beaf4228b775ad5e1f9075a3. One reviewed fix, one pin
per consumer. No pending migration or redundant update. Manual added-line
and message reference check on the installed predecessor. Approval is
the user's request to deploy and merge all verified changes to the runtime,
workspace and configuration master. Rechecked cluster after completion,
two HTTP 200 pages, 100 rows each. No replay.

- [x] Release 2 fast-forwarded. Each remote master proof in
  private/*.json.remote and merge-queue.log matches the three exact
  heads above and their published branches. Deployed viewer vh4ji11y,
  primary lrsi85bf, SDK 52b8f96, previous viewer g4h2yxmq, no change to
  workers, host or receipts. Ready to release b22c0ba0.

Machine mapping verified at b7106d4d, released b22c0ba0. Portal still
running verified viewer PID 3796195. Sysinfo and NFS continue working.
Cluster idle, normal completion. No active queue. Provider testing found
that leaving a different provider selected at seal exposed a replay bug.
The live mode entered the chronological reducer where the launch mode
was required. Reproduced on both launch routes. Testing the correction
with a disposable gateway and subscription and the exact patched reader.
