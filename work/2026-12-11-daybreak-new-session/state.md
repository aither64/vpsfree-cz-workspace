---
lifecycle: active
---

# Daybreak settings for workspace workers

- [x] Implement the new-session checkbox, individual settings, worker badges and both Team actions.
- [x] Receive initial independent review of the combined goals and Daybreak changes.
- [x] Verify review corrections, native goals compatibility and final consumer pins.
- [x] Finish independent review.
- [x] Build and root the exact system and application.
- [x] Confirm final runtime CI.
- [ ] Wait for the goals session to finish and release aitherdev.
- [ ] Deploy the system and application, verify, integrate and release.

The operator approved deployment and subsequent integration. Our machine claim e86964fe-d9d0-4140-8584-fe07923c1d07 is waiting. The goals session
still holds aitherdev and is working on portal recovery. Its latest published
runtime candidate at this checkpoint is bf576851. The four product trees are
under `worktrees/2026-12-11-daybreak-new-session/`. This threadless initiative
has no retained roster. [Portal session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-daybreak-new-session/)

## Previous creation-only build

| Repository | Reviewed revision | Purpose |
| --- | --- | --- |
| dev-workspace | `546e513e0555e9d5688f63866cc873c72abb5913` | Runtime and creation checkbox |
| workspace | `a17fa69b1c5ebd3f90dbe2c17062d0f27eefea7e` | Workspace user-profile application |
| vpsfree-cz-configuration | `921745489ecc444c0e7050af6dfb8500b9f5c3bc` | aitherdev host module and Codex |

The runtime series includes the per-worker setting and Numtide Codex 0.175.0
from the predecessor initiative. Operator guidance lives in
`dev-workspace/docs/codex-providers.md` and the retained request contract in
`dev-workspace/docs/session-preparations.md`. This checkbox applies at
creation. The separate automatic fallback in the workspace still references
the alias scheduled for removal December 14.

## Verification and review

The native fixture observed Daybreak with gpt-6-sol and high effort on the
first request to a local provider. Team startup and recovery tests cover
individual settings, and the browser suite covers drafts, exact retries, Pi
and corrected submission after a rejected selection. Ruby creation tests
passed 294 assertions. The host checks cover transition and rollback while
opted-in preparations, receipts and CLI journals exist.

The independent reviewer, new_session_review (gpt-6.2-sol, xhigh), reviewed
all three ranges in the [review packet](review-packet.md). At f9f9fbe5 it
identified missing host compatibility, early reservation and an incomplete
CLI example. Revision e4223af5 fixed those issues and two outdated native
RPC fixtures found by initial CI run 48799065155. CI 48802182957 passed.

A second review found global lock contention during provider discovery.
Revision 546e513e moves discovery outside the locks and checks current
receipt ownership after concurrent admission. The regression reproduces the
issue on both previous handlers. Both corrected paths pass, along with
browser, admission, capacity and replay checks. The reviewer reran the
focused tests, confirmed that each consumer has one final pin and that there
are no migrations or outstanding findings. The deployment contract passed.

The final application and system builds passed. The system CLI reports
0.175.0, and the application references the same Numtide Codex package.

- Application output: `/nix/store/l96zw0614apvkv3yxcvs8fia4vz4qpdi-dev-workspace-0.2.0`
- aitherdev output: `/nix/store/cj8xzc1vwzzkvhd61bm4zp4m8p7qg8ng-nixos-system-aitherdev-26.05.20261204.64ac961`

The outputs are rooted under `gcroots/`. The final CI run passed session
creation smoke and essential application contracts. The workflow skipped
three extended jobs. [CI run 48803813497](https://github.com/aither64/dev-workspace/actions/runs/48803813497)

This build preceded the combined worker controls and goals changes. Live
provider and restart checks await the combined rollout.

## Current follow-up

- [x] Worker badges and session-wide Daybreak controls.
- [x] Review, focused checks and final combined build.
- [ ] Verify predecessor completion and aitherdev handoff before deployment.
- [ ] Deploy, verify, integrate the approved defaults and release aitherdev.

Chat approval for coordination with 2026-12-10-codex-goals-support is the
operator message beginning “anyway, you can deploy this on aitherdev”:
“you may coordinate with session 2026-12-10-codex-goals-support,who is now
holding aitherdev and working on the portal as well. that session must finish
first, you can deploy when it's done.” The local communication CLI reports
no available lead for this threadless initiative. Observe the predecessor
and machine claim directly. Threadless claims use local status reads.


## Current release candidate

Independent reviewer new_session_review (gpt-6.2-sol, xhigh) accepted the
four published ranges in [the review record](worker-controls-review.md).
The managed write callback must persist retry invalidation before the native
settings RPC. The reviewer verified by inspection that a persistence error
prevents the call. Tests cover a busy worker, unavailable model and failed
native write. The worker identity test exercises replaced workers and a
recreated session through the HTTP handler.

The deployment contract selects runtime eec37eef for both the application
and aitherdev. The actual Numtide binary is 0.175.0. Native checks passed
for a Daybreak first request on gpt-6-sol/high with automatic goal creation
during that turn, the retained goal policy, native goal callbacks, finite
budgets and portal/MCP goal composition. The first verification invocation
omitted a Go build tag on two tests. Registered service 7afb043b ran those
tests with the tag and verified their individual passing results.


The built system is
`/nix/store/6pss2r3awspg9q9ms4szcj4qlambb8mi-nixos-system-aitherdev-26.05.20261204.64ac961`.
The application is
`/nix/store/hfzw4b1zjmg5bwi3wisxy1c6p30gbq0p-dev-workspace-0.2.0`.
Both are rooted in this initiative and available on the target's local store.
The system reports 0.175.0. No system or profile activation has taken place.
[Runtime CI](https://github.com/aither64/dev-workspace/actions/runs/48890302056).


## Deployment handoff

The coordinator reports our physical-machine request
`e86964fe-d9d0-4140-8584-fe07923c1d07` waiting on the same machine held by
the goals session's request `55a0b14d-4101-4118-99d4-51d6422ec14f`.
The operator is handling the predecessor's portal recovery. A threadless
claim has no automatic lead notification. Resume with the existing claim,
check the predecessor's completion and final default heads, and retain
any further goals fixes. Do not start a second claim. The user authorized
system deployment through vpsfree-cz-configuration, followed by application
activation, live checks, default-branch integration and machine release.
The actual post-goals live generations determine recovery and rollback
references. Build outputs are already on aitherdev in its local store.

Final CI 48890302056 passed both essential application contracts and session
creation smoke on eec37eef. Three extended jobs were skipped. Exact heads,
review dispositions, native results and the combined schema-6/7 decision
are in the [review packet](worker-controls-review.md).
