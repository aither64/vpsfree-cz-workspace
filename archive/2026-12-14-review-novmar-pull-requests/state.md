---
lifecycle: archived
---

# 2026-12-14-review-novmar-pull-requests

## Status

- Fast-forwarded configuration `master` over SSH from
  `5d10674376173165caa9294222ee87679b72b04e` to
  `8937bfbb17fcf10b6d05395ad4b21af83323eb40`. Verified the remote target
  and released the repository claim.
- Closed PRs #6–#9 after posting and verifying the requested landed-SHA
  comments. Provided the seven-system deployment handoff.
- Both monitor and both Alertmanager configurations preserve existing
  non-Meet rules, scrapes, routes and inhibition. The independent review
  cleared the branch and all four local builds passed.

## Post-merge scope check

The four landed commits span `5d106743..8937bfbb` and touch 17 files.
A fresh SSH read found remote `master` at `5241d352`. Git ancestry puts
the three later configuration and input commits outside the Meet merge.
The landed tip differs from the four-replica monitoring comparison in
one Nix comment. The earlier 76 routing assertions therefore cover the
landed policy. The configuration, rules, probe definitions and alert
templates from the four built systems matched the recorded hashes.
Existing non-Meet test cases retain their assertions.
[Generated configurations](isolation-verification.md)

The DNS change removes `pad.vpsfree.cz A 37.205.14.208` in both views.
The author identifies it as the old Etherpad used with Meet, and the 2022
private zone placed it under the Meet heading. Repository searches found
no configured consumer of that hostname. A direct user of
the standalone name would lose its DNS address on rollout. The separate
`ping.vpsfree.cz` record still points to the same IP in both views.
[Historical zone](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/3c295c4b4eb3e93e65fb8bcc268fa35ada53e78a/configs/internal-dns/zone.vpsfree.cz.#L186-L190) · [Landed DNS diff](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/707ffcc7aba2c24238d37923f080e18b7caebc06)

## Phase checklist

- [x] Confirm open PRs and exact upstream revisions.
- [x] Review lineage and correctness against current master.
- [x] Reconcile verification evidence and prepare recommendations.
- [x] Settle design and import all four PRs into the feature branch.
- [x] Apply and consolidate the two monitoring corrections.
- [x] Verify non-Meet isolation and run the focused checks.
- [x] Complete independent final review.
- [x] Build all four affected monitoring/Alertmanager hosts and publish.
- [x] Fast-forward remote configuration `master` and verify landed commits.
- [x] Post the four PR comments, close the PRs and hand off deployment targets.
- [x] Recheck the exact landed range for unrelated changes.

## Next actions

- User approval in this conversation: “okay. merge it and tell me what
  systems to deploy”. Git integration is complete. Activation is outside
  the requested work.
- Operator handoff for a future rollout appears below. No deployment was
  run in this session.

## Documentation

- [Branch design and acceptance criteria](design.md).
- [Branch verification and PR commit mapping](branch-verification.md).
- [Generated monitoring isolation verification](isolation-verification.md).
- [Independent final branch review](independent-review.md).
- [Review and merge recommendations](review.md).
- [Monitoring evidence](monitoring-evidence.md) covers the exact test
  projections, production observations and alert behavior.
- [DNS evidence](dns-evidence.md) covers the exact record changes, current
  authoritative answers, TTLs and service observations.
- Findings apply to the exact PR revisions and belong in the session records.

## Repositories

- `vpsfree-cz-configuration` remote `master` at integration:
  `8937bfbb17fcf10b6d05395ad4b21af83323eb40`.
- Local review refs under `refs/reviews/2026-12-14-review-novmar-pull-requests/`
  in the canonical bare clone.
- Registered feature branch `2026-12-14-review-novmar-pull-requests` at
  `worktrees/2026-12-14-review-novmar-pull-requests/vpsfree-cz-configuration`.
  Hooks were restored in the pinned shell before the four imports.
  Final head `8937bfbb17fcf10b6d05395ad4b21af83323eb40` differs from the
  reviewed `a7b194e1b88efe3c916228cc70a657ee559a8620` by one Nix
  comment. The recipient check passed on the amended head.
- The final feature ref was published over SSH in the pinned shell.
  A fresh SSH query verified the exact feature head and original master.
  [Published branch](https://github.com/vpsfreecz/vpsfree-cz-configuration/tree/2026-12-14-review-novmar-pull-requests)

## Commands run

- GitHub PR metadata, SSH ref reads, Git ancestry and isolated tree merges.
- Pinned Nix rule, routing and monitoring configuration checks.
- Read-only Prometheus and authoritative DNS requests, and local BIND checks.
- Pinned `confctl ls 'cz.vpsfree/containers/prg/int.{mon1,mon2,alerts1,alerts2}'`
  selected exactly the expected four NixOS containers.
- Local `confctl build` on those four candidates is registered for final head
  `8937bfbb` as operation `c5b62ba9-9be5-4e1b-984c-258c7e6019bc`,
  owned by GPT-6 Luna at low effort. No remote activation is involved.
- The local build exited 0 in 95.9 seconds and recorded generation
  `2026-12-14--13-20-08` for `mon1`, `mon2`, `alerts1` and `alerts2`.
  Build roots and output identities are in the [verification record](branch-verification.md).
- The first push attempt outside the pinned shell stopped in the Overcommit
  hook. The retry from `nix develop` succeeded without changing the branch.
- The target merge used `git merge --ff-only` and a normal SSH push from a
  clean disposable worktree in the pinned shell. Repository claim
  `33eca65f-fd7e-4e76-a26b-0c3479a33392` was released after the remote
  ref check.
- The first claim attempt from the project's Nix shell hit a Ruby/glibc
  mismatch in the workspace coordinator and did not acquire a claim.
  Running coordination in the workspace environment and Git hooks in the
  pinned project shell resolved it before any shared mutation.

## Results

- Both production monitors still load the old web selectors against the active
  `meet-web-vpsfree` job. Neither monitor currently scrapes the proposed
  Meet master endpoints.
- The Meet node-exporter configuration does not enable its default-disabled
  systemd collector, despite #7 describing the generic systemd coverage.
- Four focused Nix checks passed on the combined monitoring projection.
  The #6 rule check also passed on its standalone projection.

| Work | Owner | Status |
|---|---|---|
| Branch design and isolation acceptance criteria | architect0, GPT-6.3 Astra xhigh | Accepted |
| Source imports and hook setup | implementer0 | Accepted. Source deltas and hooks verified |
| Meet master rule and coverage correction | implementer0 | Accepted. Focused checks passed on provisional `421eeb96` |
| Candidate DNS verification | implementer1 | Passed on `a7b194e1`. Exact BIND-tested inputs and fresh serial comparison |
| Generated monitoring isolation comparison | implementer2 | Accepted on `a7b194e1` for all four replicas. Checked shared rule joins and routing |
| Restrict Meet mail to current jobs and types | implementer3 | Accepted. Focused routing checks passed on provisional `d562a294` |
| Fold fixes into the four PR commits and run final quick checks | implementer0 | Accepted. Consolidated tree identical and all five pinned checks passed |
| Final independent review | reviewer0, GPT-6.2 Sol xhigh | Accepted at `a7b194e1`. No blocking or important findings |
| Correct the stale recipient comment from review | implementer0 | Accepted. One-comment diff, unchanged derivation and passing focused check |
| Existing PR lineage, monitoring and DNS evidence | architect0, implementer0, implementer1 | Advisory review accepted |

## Open questions

- Verify Jicofo and node exporter reachability from both monitors and the
  actual email delivery after a separately authorized rollout.
- The live Meet client names `conference.meet.vpsfree.cz` as its XMPP room
  service. Public DNS already returns NXDOMAIN. Any private/direct client
  reliance on its address records is still unverified.

## Cleanup

- The review used local refs in the canonical bare clone for reproducibility.
  Advisory test work was isolated. The feature worktree is registered above.
- Retain the four local candidate generations for any later authorized
  rollout of this exact revision. Release them when the candidate is
  superseded or its deployment and rollback requirements are resolved.

## PR closeout after integration

The user explicitly authorized a `Merged as <commit sha>` comment and
closure for each PR. After verifying all four landed SHAs on remote
`master`, `aither64` posted the exact comments and closed each PR.
The comment bodies and closed states were verified.

| PR | Landed commit | Comment |
|---|---|---|
| #6 | `700ce258f1c2aaf90bf27654d849260bd130edff` | [Comment](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/6#issuecomment-7699043151) |
| #7 | `0d19250c17934e37106f4f91de07cc4a1d9f71d9` | [Comment](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/7#issuecomment-7699045673) |
| #8 | `707ffcc7aba2c24238d37923f080e18b7caebc06` | [Comment](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/8#issuecomment-7699047868) |
| #9 | `8937bfbb17fcf10b6d05395ad4b21af83323eb40` | [Comment](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/9#issuecomment-7699050294) |

## Deployment handoff

The pinned `confctl ls` verified these seven systems at the integrated
revision. Roll Alertmanager peers one at a time before enabling the new
monitor rules. Update the four private DNS copies during the same rollout.

| Purpose | Exact confctl targets |
|---|---|
| Alertmanager | `cz.vpsfree/containers/prg/int.alerts1`, `cz.vpsfree/containers/prg/int.alerts2` |
| Private DNS | `cz.vpsfree/containers/prg/int.ns1`, `cz.vpsfree/containers/brq/int.ns1` |
| Prometheus and monitor-local private DNS | `cz.vpsfree/containers/prg/int.mon1`, `cz.vpsfree/containers/prg/int.mon2` |
| Public DNS primary | `cz.vpsfree/containers/ns1` |

The public primary can be updated independently. Verify that public
`ns0`, `ns2`, `ns3`, and `ns4` receive the new serial by transfer.
Recheck both views' live serials before deployment. Check reachability
and the expected bridge-count gauge from both monitors before enabling
the new alerts, then verify both scrapes, the web probe, private and public
DNS, and alert delivery. No update to a Meet server or bridge is part of
this configuration change.
