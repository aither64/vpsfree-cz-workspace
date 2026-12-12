---
lifecycle: complete
---

# Daybreak settings for workspace workers

- [x] Implement the unchecked new-session checkbox, worker settings, badges and Team controls.
- [x] Verify Codex 0.175.0, goal compatibility, retained records and final consumer pins.
- [x] Complete independent review and feature-branch CI.
- [x] Deploy both aitherdev generations and verify the portal and retained conversations.
- [x] Merge all four feature heads into their remote master branches and release aitherdev.
- [x] Confirm the runtime post-merge CI result.

The operator directed deployment after the goals session, then merge and
release. The predecessor released aitherdev on December 12 at 00:37 UTC.
Our machine claim e86964fe-d9d0-4140-8584-fe07923c1d07 was held throughout
deployment and integration and confirmed released at 09:50:35 UTC. All four
repository claims were released. The session remains available in the portal.
[Portal session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-daybreak-new-session/)

| Repository | Deployed and verified on remote master |
| --- | --- |
| codex-web | 662375a61c6dd1618a90571ee9f4a79db5c3aa93 |
| dev-workspace | 74aeec7311fc6829e64ac2f2bfe549753e8a3e82 |
| workspace | 49ee2596cba73f36ab7be965f950431cdacfe242 |
| vpsfree-cz-configuration | b6f0f6d1316b21b84a568b8e0c1224caaeac4576 |

The worktrees and feature branches retain the initiative name
2026-12-11-daybreak-new-session. Each public master was updated with a normal
fast-forward push. The workspace public branch contains only the reviewed pin.
The shared checkout retained its private coordination history through the local
reconciliation commit d4d0dc8cb. All disposable integration checkouts were
removed. The first bootable system configuration, 5814e6b3, is a parent of
the corrective configuration. System/profile selection and release were
verified separately.

## Release verification

The selected system is
`/nix/store/9m634ig3rj29rij6m1pfb0pkkfxz5qpv-nixos-system-aitherdev-26.05.20261204.64ac961`.
The portal profile is
`/nix/store/gcinh730djmw5y51n0yi6fdvab15b4c1-dev-workspace-0.2.0`.
The system and workspace CLI both report 0.175.0. The installed native daemon,
its serving helpers, the naming child, catalog hash, tmux endpoint, portal and
provider services passed. Direct HTTP through the portal socket served health,
the unchecked creation checkbox, settings, badges and Team controls.
The TLS frontend verified with the site CA and returned its expected
authentication challenge. The strict-config DeepSeek probe returned
CODEX_UPDATE_OK. The second system uses the same system Codex executable.
Feature CI 48955650081 and codex-web master CI 48959573579 passed.
[Runtime checks](https://github.com/aither64/dev-workspace/actions/runs/48955650081)
[Protocol library checks](https://github.com/aither64/codex-web/actions/runs/48959573579)

Post-merge runtime CI passed on deployed commit 74aeec7311fc6829e64ac2f2bfe549753e8a3e82.
Attempt 1 finished on December 12 at 09:57 UTC. Session creation smoke and
Essential application contracts passed. The workflow skipped its three manual
extended jobs on this push.
[Post-merge runtime checks](https://github.com/aither64/dev-workspace/actions/runs/48959594189)

The first system activation succeeded while the old portal was live. Its next
switch exposed a reader that rejected the predecessor's private conversation
lock filenames. The corrective runtime recognizes the exact writer format and
retains all file ownership, mode and empty-file checks. The new reader and
the corresponding predecessor-source scanner produced the same retained
236-session inventory. An initial private bind namespace refused inspection of
the running native process. The supported prepare command succeeded with the
reviewed, claim-scoped Ruby loader under an ordinary user unit. Neither
unsuccessful preparation admitted a maintenance operation. No roster or
lock file was removed. The original source owned every phase of
9ea8c5e0-664c-4cf3-b509-ad49c2ad0b03. It completed with zero blockers and
both paused participants' continuations accepted. The temporary worker
drop-in was removed. The retained root and member thread IDs, worker models
and efforts, and previously visible transcript item IDs survived cutover.
[Review and recovery record](worker-controls-review.md)

The direct OpenAI provider advertised Daybreak on gpt-6-sol, gpt-6-luna,
gpt-5.6-sol, gpt-5.6-terra and gpt-5.6-luna. The codex-lb catalog reported
enrollment required or unavailable for each model. Manual changes use the
worker's current provider, model and reasoning. The site's automatic
cybersecurity-error fallback still selects its deprecated alias and may fail
when the alias is retired on December 14.

The final and previous active system/application generations, intermediate
bootable system, original maintenance journal and immutable source-recovery
artifacts are retained on aitherdev. The initiative roots are under
`gcroots/{before-system-release,before-application-release,system-release,system-reader-release,application-reader-release,source-reader-host,source-reader-entry,source-preflight}`.
The four obsolete pre-deployment build roots, unselected application candidate
root and detached integration/reader checkouts were removed. Product guidance
is in dev-workspace's docs/codex-providers.md and docs/session-preparations.md.
The remaining sections record earlier checkpoints.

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

## Earlier worker-controls checkpoint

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


## Previous release candidate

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


## Previous deployment handoff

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
