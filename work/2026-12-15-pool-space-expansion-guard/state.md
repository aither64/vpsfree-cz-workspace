---
lifecycle: active
---

# 2026-12-15-pool-space-expansion-guard

## Status

- Phase is post-review verification. The selected full team is `delegated_4`.
- The base already has a guard with configurable headroom, defaulting to the
  greater of 20 GiB and 5% after expansion. `architect0` confirmed that nested
  managed filesystems can pass this guard while their backing zpool is below
  its reserve. The fix is committed at
  `42df34113b5c120aa78e344b2117879c1076518d` and quick checks passed.
- The feature branch is published. RuboCop and the full libnodectld Specs
  workflow passed on the guard commit. The first integration run passed 39
  of 40 scripts. The remaining enforcement case passed locally on
  `46abad420` after a fixture-only correction and independent review.
- Final branch head `46abad420c270201c8293c00fc837694a54701b5` is published.
  Final-head hosted integration qualification is in progress.

## Phase checklist

- [x] Scope and initial plan
- [x] Capacity investigation and design
- [x] Implementation and quick checks
- [x] Independent review
- [ ] Publication and applicable CI
- [ ] Approved integration

## Next actions

Collect final-head hosted qualification and address any failure in its native
evidence. The production guard and its completed local checks remain at
`42df3411`.

## Documentation

## Repositories

- `vpsadmin`, branch `2026-12-15-pool-space-expansion-guard`, worktree
  `worktrees/2026-12-15-pool-space-expansion-guard/vpsadmin`. Registered base
  `d1c0441950b5e8eca20a3d8f29689af4a83d88da` on `origin/master`.
  SSH confirmed the published branch at
  `46abad420c270201c8293c00fc837694a54701b5`. Captured the exact base-to-head
  comparison for the portal after publishing the fixture fix.
- During integration CI, remote `master` advanced to `452904723` with
  WebUI theme and API VPS-creation reporting changes. Retained the published
  and reviewed branch while its qualification runs. Any approved integration
  will need a fresh target check and an ordinary rebase if the target has
  advanced.

## Packages

| Work | Owner | Status | Acceptance |
| --- | --- | --- | --- |
| Capacity source and design | `architect0` | Accepted | [Design and acceptance criteria](design.md). |
| Implementation, checks and hook setup | `implementer0` | Accepted | Commit `42df3411`, with focused behavior, lint, selector, workflow, hooks and package preflight passing. |
| CI baseline and coverage | `implementer1` | Accepted | Compatible master baseline found. Forecast 40 integration scripts, with direct guard coverage in the libnodectld Specs workflow. |
| Final branch review | `reviewer0` | Accepted | No Blocking or Important findings on `42df3411`. |
| Node package and watchdog verification | `implementer0` | Accepted | Prepared isolation and both watchdog scripts passed on the published head. Drivers joined and disposable VM and prepared source data retired. |
| Integration CI diagnosis | `implementer1` | Accepted | 39 successful native scripts, one fixture timeout, zero unaccounted. Bounded recovery assigned. |
| Enforcement test fixture | `implementer0` | Accepted | Quick checks, hooks and review passed on `46abad420`. The focused enforcement and shrink VM case passed. |

## Commands run

- `dev-session worktree add` created and registered the exact clean worktree
  but returned an Overcommit post-checkout signature refusal. Verified branch,
  path, HEAD, status and manifest before starting hook recovery.
- `implementer0` verified the existing configuration and all four local hooks
  under Overcommit 0.76.0 in the declared root shell. Ambient Overcommit 0.71.0
  looks for a legacy signature key. A first commit attempt in the declared
  shell with `bundle exec git` caused nested API hook setup to inherit the
  root bundle. The final direct invocation passed all hooks under 0.76.0
  with `nix develop .#vpsadmin --command env -u RUBYOPT -u BUNDLER_SETUP git …`.

## Results

- Initial implementation checks passed 15 focused behavior examples, 62
  selector examples, 33 qualification examples and the inventory check.
  The first RSpec wrapper returned nonzero during temporary-directory cleanup,
  and lint reported style offenses. Clean focused RSpec and lint reruns passed.

- CI baseline investigation found that master run `49366640892` attempt 1
  did not acquire a self-hosted runner. Its native job ran no steps or tests.
  Master run `49339057946` attempt 1 published compatible epoch-2 receipt
  `16795996789` and is the likely branch baseline. The same source as the failed
  master run passed all 24 of its selected cases on another branch in run
  `49345832357` attempt 1. The pending baseline includes newer gem and WebUI
  dependency updates, so the earlier pass is relevant historical evidence.
- The standalone prepared test initially included an ignored worktree
  Gemfile.lock absent from the Git source. All ten controls evaluated with
  the tracked-source snapshot, whose baseline artifact identities match the
  exact-head Git evaluation. The prepared isolation build passed at
  `42df3411`, using derivation
  `11xcxyd67a8za42p8fz70i134vjzqhfk-nodectld-ruby-source-isolation.drv` and
  output `c6p5r0hcgsvv8m5z4757302ic9ps19dc-nodectld-ruby-source-isolation`.
  The installed Ruby files matched Git, and native loading, source manifests,
  restart classification and CLI checks passed.
- `admin/nodectld-minimal-watchdog#recovery` passed all six examples in
  495.24 seconds against the exact-head daemon bundle. Test configuration
  SHA256 `fee7f5e458dc144ab93cfa25c654a6f0163dca83bf77d589b475b0c3b3a4089f`.
- `admin/nodectld-minimal-watchdog#watchdog` passed all 16 examples in
  704.87 seconds with the same configuration. The native runner exited 0
  with both scripts and their parent successful. The local
  `node-qualification/verification-evidence.txt` records exact commands,
  configuration, bundle and output identities, logs, and cleanup.

## Branch CI by tested head

| Workflow | Attempt | Runtime observation | Result |
| --- | --- | --- | --- |
| [CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49607813261/attempts/1) | 1 | `abaed072-e939-464e-986f-d2f710228f35` | Failed, 39/40 scripts passed |
| [libnodectld Specs](https://github.com/vpsfreecz/vpsadmin/actions/runs/49607813165/attempts/1) | 1 | `5ced864f-b733-4c05-80ac-069f6c3f8a73` | Passed, 632 examples |
| [RuboCop](https://github.com/vpsfreecz/vpsadmin/actions/runs/49607813173/attempts/1) | 1 | `e848dc70-b587-4a09-ab15-2afcfb2d0473` | Passed |

These runs tested `42df34113b5c120aa78e344b2117879c1076518d`. The final
fixture-only commit does not trigger a new libnodectld or RuboCop workflow.
[Final-head CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49645837487/attempts/1)
for `46abad420c270201c8293c00fc837694a54701b5` is registered with durable
runtime observer `ce4fd283-e51a-4434-a788-8bb69bf932e5`. Selection job
`152904939337` passed. It kept the same baseline and 40-case selection.
Native job `152906700062` is waiting for a self-hosted runner.

Integration selection job `152768518376` passed and published artifact
`16912241638`. It selected 19 backend, 20 mock and one wire script from
`72764a5559ca20894feed89fb3252c4b4742f362` (master run `49339057946`,
attempt 1, policy epoch 2). Neither watchdog script is in that selection.
Native job `152770083021` started at 18:43:08 UTC after about 49 minutes
in the queue. Its test and accounting steps failed. Aggregate job
`152869780269` failed while collecting producer evidence. Native logs and
accounting artifacts are available for diagnosis. Artifact `16925221333`
accounts for all 40 scripts. 39 passed, including supervisor ingestion and
manual dataset expansion/shrink. The enforcement/resolve script timed out
waiting for its over-quota stop transaction after a manual quota change.
The leading cause is a test fixture race. While the enforcement process
started, the normal storage status scan sampled ZFS after the test wrote
its synthetic usage. The installed guard did not report a capacity check
or quota change during that window. The task's exact database observation
still needs confirmation.

The diagnosis receipt `ci-49607813261-attempt-1.txt` preserves the full
native inventory and service/node chronology. The failed test wrote synthetic
referenced space, waited through a status write, and then started rake.
The scan took place before rake exited without making a stop transaction.
The same older fixture passed when the interval between injection and rake
completion was 11 seconds, compared with 32 seconds in the failed run.
This supports a pre-existing fixture race. The recovery uses a case-local
override around the synthetic-usage fixture and keeps the normal node and
transaction assertions. A focused pass covers the missing behavior but cannot
be substituted into the older hosted CI attempt's aggregate.

The corrected enforcement case passed on
`46abad420c270201c8293c00fc837694a54701b5`. Test config SHA256
`667590344e0173c50dfdbda1d65fbc75f352456f700c6ac6488d0bb8de82b62e`.
The case read back 10250 MiB, stopped the actual VPS, and verified shrink and
resolution. Native script time 702.63 seconds, driver exit 0. First
preparation was interrupted by a watcher falsely treating cached kernel inputs
as a local build. Its remaining build joined and produced the exact config
reused by the successful recovery. The case body ran once.
The exact command, evaluated inputs and node and transaction excerpts are in
`fixture-verification/targeted-vm-evidence.txt`.

## Independent review

- [Review packet](review-packet.md), retained `reviewer0`, thread
  `01a27ab8-6802-7c42-9768-8a670b2dc599`, GPT-6.2 Sol / xhigh, with the
  general, architecture and repetition, scope and proportionality, and risk
  and compatibility lanes. High risk classification for node storage
  behavior.
- Reviewed base `d1c0441950b5e8eca20a3d8f29689af4a83d88da` and head
  `42df34113b5c120aa78e344b2117879c1076518d`. One logical commit, no
  obsolete approaches, migrations, repeated update streams or generated
  changes. Documentation placement and existing operator guidance accepted.
- Accepted the advisory that an absent or malformed backing-root sample
  silently defers expansion. A command failure still produces a warning.
  The guard fails closed in both cases. No review fix or rerun requested.
- The same retained reviewer completed all four lanes on the fixture delta
  `42df3411..46abad420c270201c8293c00fc837694a54701b5` and reconciled the
  complete two-commit branch. No new findings, obsolete revisions,
  migrations, generated files or repeated update streams. Confirmed the
  isolated usage input keeps real pool readiness, VPS status and the
  manual grow, stop, and shrink checks. Released the affected VM case.

## Open questions

## Cleanup

- Both native verification drivers exited. Their owner removed the disposable
  VM state, eleven prepared source trees and four verified root links. Compact
  evidence is retained in this session.
- Retired three development-shell roots and their profile aliases and about
  224 MiB of session-owned Bundler caches. The worktree, published branch,
  index and evidence remained intact. The cleanup receipt is
  `node-cleanup-evidence.txt`.
- Retired both fixture VM state directories and four invocation roots once
  their processes exited. After publication, retired the new shell profiles
  and their approximately 161 MiB of worktree caches. Evidence and checkout
  remain available.
