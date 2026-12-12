---
lifecycle: archived
---

# Aitherdev disk retention

Completed: deployed and verified on aitherdev, all three exact final feature heads
integrated into remote master, and machine reservation released. The shared
workspace remains on master. Feature branches and the open session are retained;
no archive, deletion or reboot was performed.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-15-aitherdev-disk-retention/)

## Phase checklist

- [x] Investigate disk growth and agree retention/cleanup boundaries.
- [x] Implement and publish host retention, coordinator payload GC and creator policy.
- [x] Consolidate histories and pass independent review of the final composition.
- [x] Pass focused tests, package checks, deployment contract, CI and machine build.
- [x] Remove confirmed inactive tests and old profile generations.
- [x] Activate matching system and workspace application through native jobs.
- [x] Inspect/apply live GC and verify automatic dispatch, launcher, timers/services.
- [x] Integrate exact final feature heads and record certified workspace lineage.
- [x] Declare deployment/review complete and release the reservation.

No remaining work or blockers in the authorized scope. Manual KB retirement and
active confctl fixtures remain outside this completed implementation.

## Result and limits

The configuration owns ~/bin/nix-store-cleanup, with seven-day retention, at least
two generations through current, daily cleanup and the existing >75% pressure GC.
Both paths use the same lock. The old launcher is backed up. Recognized terminal
/tmp os-test trees require inactivity, available locks, no process use and no hold.
Unknown layouts and other sessions' state are preserved.

The workspace runtime collects disposable coordination source/target checkouts and
known roots after their final reference ends. Unsubmitted preparations expire
in seven days; older unused ones receive adoption grace. Live jobs/reservations,
workers, integration dependencies, receipts and branch refs survive collection.
Scheduler dispatch after changes and every five minutes is verified. This rollout's
temporary runtime GC mask is removed. Accepted residuals: integration scratch
worktrees and owner-keyed notification roots remain retained and are not bounded.

Measured cleanup:

- Two retired ndns temporary test trees: 30,927,568,896 bytes (28.8 GiB).
- Reviewed host helper: eleven more terminal inactive test trees/root registrations
  and nineteen old profile generations removed.
- Live coordinator collector: 85 retired worktrees and 701 roots removed, retry=false;
  measured payload allocation removed 42,259,800,064 bytes (39.4 GiB).
- Installed system cleanup/GC: exit 0, 102 more root registrations removed;
  Nix reported six store paths deleted and 1.5 GiB freed.
- Final observation: 176,631,320,576 available bytes (about 165 GiB). Background
  GC and concurrent work mean the net free-space change is not solely attributable
  to this initiative.

The private KB campaign data came from ad hoc archived network-counter
verification scripts, not normal KB default storage. Public native stop exited
all remaining recorded g7-B runner/child tuples; SDK checks proved them gone.
Socket cleanup then refused unrecognized retained contents. No bypass, reset or
KB deletion followed; data remains for manual retirement as discussed. No KB
repository change was needed. Active confctl rewrite fixtures remain with their
owner; old .osvm-qemu disks and other sessions' clusters are untouched. Workspace
instructions now require creators to retire ad hoc test/benchmark data explicitly.

## Final sources and deployment

All feature refs remain 2026-10-15-aitherdev-disk-retention. Worktrees remain below
worktrees/2026-10-15-aitherdev-disk-retention/. Final repository comparisons are captured, including the exact historical
workspace range 77bfc407..ac19d7ce. Native jobs and finish prove the exact
heads are included in the respective remote refs/heads/master:

| Repository | Integrated feature head |
| --- | --- |
| dev-workspace | 2370232fd64dc35ce59409f82ad8704c8daa9f61 |
| vpsfree-cz-configuration | 177fb8ab50523323746903e0d5b72a2b0abe5106 |
| workspace | ac19d7ce25bf9a507eb20b944c2d213224193eb8 |

Integration run d818507e-4525-46ef-a5ca-81e9d70cf3b6 is complete. Its
[integration summary](integration/d818507e-4525-46ef-a5ca-81e9d70cf3b6/summary.md)
and result retain exact merge receipts. The driver published tracking checkpoint
453932593b64a284606c6f34e78d63cc8dfa534b without unrelated shared changes.

System /run/current-system and system profile both resolve to
/nix/store/sxzpx5xhzhxavyn0cwrnmzkfbim1hc8c-nixos-system-aitherdev-26.05.20261013.a033e66.
Application profile is /nix/store/7gr1y56cc22yk6ciy01l4gwk21kpvxs2-dev-workspace-0.2.0.
System job 3fb4d0ab-dd92-449c-9809-08fa102addf4 and profile job
8d7fc8aa-0bcf-48c2-a5e6-13b08ba9548b both succeeded. Portal/router/coordinator,
Codex and tmux were running; no failed units. Both system timers and managed
launcher/backup were verified. See [host checks](post-activation-host.json).

Reservation c5f45df7-fb17-4aff-b6ef-7d1b277c28f3 is released at revision 5;
authoritative ledger 924 confirms all five jobs succeeded. The native finish
accepted exact integrated owned heads, unowned deployed dependencies and the
certified workspace replacement. See [acceptance](acceptance-settled.json),
[release receipt](finish-reservation-result.json) and [final observation](final-observation.json).

User directions: implement the plan; autonomous aitherdev deployment; then
“when you'll get the reservation, you have deploy and merge approval, then release it”.
The final instruction covered this initiative's three master targets after grant.
Deployment remained queued behind both preceding owners until they released it.

## Review and verification

Independent /root/retention_review, catalog-selected GPT-6 Astra/xhigh, covered
all four high-risk lanes. Three required findings were fixed in their owning
commits: expiry admission versus live execution, integration exclusion/dependencies,
and expected_success terminal test results. Final settled review reports no new
Blocking/Important findings, no obsolete history/redundant pins and no migrations.
See [settled review](review-settled.md) and its packet; original review/remediation
records remain preserved. Both consumers select the same runtime and preserve the
extension, sibling inputs and follows.

Final focused checks: GC 16 tests/64 assertions, host cleanup 12 tests, deployment
contract and diff checks. Fresh Luna/low utility /root/settled_verification ran
verify-settled-retention.sh once: runtime/workspace packages, host check, machine
build and aggregate all exit 0. CI 38809866768 passed at runtime 2370232f. No local
kernel build. Exact check/input receipts retain successful verification identities.
[Verification](verification-settled.json) and *-settled.{log,status} hold evidence.

A concurrent tracking-only workspace master commit required a final mechanical
refresh after deployment. The pin-only recipe initially omitted the reviewed policy
file and correctly refused. The journal-owned scratch candidate was reconstructed
with the unchanged policy plus one final generated pin. Installed semantic verifier
and exact Git merge-tree reconstruction pass. The existing certified-equivalence
workflow retained original review; native finish verified that lineage from deployed
5d77c184 to integrated ac19d7ce. See workspace-recovered-*,
workspace-refresh-verifier.json and release-workspace-equivalence.json.
No product code, recipe or persisted schema changed during recovery.

Initial failed build/fixture/checkout and contention attempts remain recorded,
with successful replacements and reasons in [rollout history](rollout.md).
Fresh utility watchers observed the queue/build/deployment batches; final driver
monitoring used the monitoring skill's visible parent fallback when its fresh
interface was unavailable. All launched operations settled.

## Documentation and retained evidence

Runtime behavior: dev-workspace docs/coordination{,-operations}.md. Site operations:
configuration docs/operations/aitherdev-disk-retention.md. Creator obligations:
workspace docs/agent-instructions/verification.md. These are integrated project docs;
individual execution/recovery history remains in rollout.md.

Frozen preparation evidence must remain unchanged: review.md,
pre-deployment-verification.json, review-settled.md and verification-settled.json.
Their hashes are sealed into retained snapshots. Compact receipts, old refs and
source lineage remain available; no session/branch cleanup is authorized.

The initiating external conversation owned implementation/administration.
Managed root 01a14062-599d-7f13-9cdf-5bbf6fbd4ae2 supplied native ownership only;
owner 10e2b64a-6df3-45f2-9772-5298d655f811 has no team roster. Initial tracking
7cf496e1/72511fb2 and native integration checkpoint are published. Final status
updates follow the normal local tracking cadence. Preserve unrelated shared files
and index changes.
