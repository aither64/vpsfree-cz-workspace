---
lifecycle: active
---

# Runner GC rollout

- [x] Diagnose disk exhaustion, agree on 60%, prepare design and tracking.
- [ ] Implement, quick checks, commit and publish.
- [ ] Independent final review and system builds.
- [ ] Graceful deployment and verification across all six hosts.
- [ ] Merge, verify and release.

The user lifted the no-tracking limit with “ok, implement it. and you can
track this session of course.” Deployment must preserve jobs. Their next
message “oh and merge the changes when it's all deployed and verifed.”
authorizes merging vpsadminos-org-configuration into master after the rollout.

Worktree worktrees/2026-12-14-gh-runner-between-job-gc/vpsadminos-org-configuration
on branch 2026-12-14-gh-runner-between-job-gc. Base origin/master
90712909d84aa386fc6411225c67202be9320922. No project AGENTS.md.
This external conversation created a threadless tracking session. There
is no managed team or roster, so the lead owns the design and implementation.
Use the installed standalone reviewer and utility policies.
See [plan](plan.md), [design](design.md) and configs/gh-runner/README.md.

On Dec 14 the timer skipped 26 successive collections on gh-runner1.
The filesystem was 85.5% used when the test began and subsequently filled.
We already restored the lost listener with an approved restart before this
initiative. No test evidence cleanup is authorized. Next up is implementation.
