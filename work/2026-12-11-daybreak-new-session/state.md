---
lifecycle: active
---

# New-session Daybreak option

- [x] Implement the unchecked Codex creation option for the lead and starting team.
- [x] Verify browser, native first message, worker startup, recovery and host compatibility.
- [x] Publish the feature branches, verify matching pins and complete independent review.
- [x] Build the reviewed application and aitherdev configuration.
- [x] Verify final GitHub CI.
- [ ] Operator decision on activation and default-branch integration.

The feature is ready, awaiting merge approval. It is available on three published branches named
`2026-12-11-daybreak-new-session`. The repositories below are in
`worktrees/2026-12-11-daybreak-new-session/`. Their local and remote heads
matched after publication. The portal has captured the full base-to-head
comparison for each. The shell lacks a bound lead and the initiative has
no retained roster.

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

The next operator decision covers activation of the system and portal
application and integration of the feature branches into their defaults.
The candidate has not been activated. Live provider and restart checks
await rollout.
