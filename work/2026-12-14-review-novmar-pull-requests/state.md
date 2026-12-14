---
lifecycle: active
---

# 2026-12-14-review-novmar-pull-requests

## Status

- Branch preparation started after the completed advisory review. The user
  requested one branch with all four PRs, targeted corrections, and the
  original single-step internal DNS update.
- Existing non-Meet monitoring and routes are the primary acceptance
  constraint. The feature branch will be published for a later fast-forward.

## Phase checklist

- [x] Confirm open PRs and exact upstream revisions.
- [x] Review lineage and correctness against current master.
- [x] Reconcile verification evidence and prepare recommendations.
- [ ] Settle design and integrate the four PRs into the feature branch.
- [ ] Verify non-Meet isolation and run the focused checks.
- [ ] Complete independent review and publish.

## Next actions

- Prepare the registered worktree and obtain the architect's release brief.
- After a later approved and verified integration, post the user's requested
  `Merged as <commit sha>` and close each PR that remains open.

## Documentation

- [Review and merge recommendations](review.md).
- [Monitoring evidence](monitoring-evidence.md) covers the exact test
  projections, production observations and alert behavior.
- [DNS evidence](dns-evidence.md) covers the exact record changes, current
  authoritative answers, TTLs and service observations.
- Findings apply to the exact PR revisions and belong in the session records.

## Repositories

- `vpsfree-cz-configuration` remote `master`: `5d10674376173165caa9294222ee87679b72b04e`.
- Local review refs under `refs/reviews/2026-12-14-review-novmar-pull-requests/`
  in the canonical bare clone. No session-owned feature branch.

## Commands run

- GitHub PR metadata, SSH ref reads, Git ancestry and isolated tree merges.
- Pinned Nix rule, routing and monitoring configuration checks.
- Read-only Prometheus and authoritative DNS requests, and local BIND checks.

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
| Branch design and isolation acceptance criteria | architect0, GPT-6.3 Astra xhigh | Assigned |
| Existing PR lineage, monitoring and DNS evidence | architect0, implementer0, implementer1 | Advisory review accepted |

## Open questions

- Whether the monitoring-side Jicofo prerequisite can be independently verified.
- Whether maintainers want the additional Meet email scope and cadence.
- The live Meet client names `conference.meet.vpsfree.cz` as its XMPP room
  service. Public DNS already returns NXDOMAIN. Any private/direct client
  reliance on its address records is still unverified.

## Cleanup

- The review used local refs in the canonical bare clone for reproducibility.
  Test work was isolated. No project worktree, remote writes or deployment.
