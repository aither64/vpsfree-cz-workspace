---
lifecycle: active
---

# Snajpagent switch watch

The external operator is watching Aitherdev. The integration lead controls
the rollout. Next, establish the lead contact and watch the live transition.

- [x] Identify the registered workspace, target session and live baseline.
- [ ] Establish communication and monitor switches.
- [ ] Resolve any switch failure with the deployment lead.
- [ ] Verify recovery and record the disposition of the trial.

The opening user message in the external conversation on 2026-12-16 asks
to monitor session `2026-12-11-snajpagent-portal-integration` and
“solve issues with workspace switches, coordinate fixes with that session.”
This initiative is the other side of that pair. The external shell had no
current dev session. Created tracking with dev-session start --no-codex.
No owned project worktrees or machine claim.

At 10:15 UTC workspace-host status, profile and system links, systemctl --user
and the local /healthz endpoint showed profile 382 (4lbq3vvd), system 377
(7r46qwg4), portal PID 3216566 returning HTTP 200 and Codex PID 963065.
Default HTTPS trust failed locally. Use the actual portal socket for health.
The deployment lead moved the trial to December 16 after the earlier plan.
See the [rollout](../2026-12-11-snajpagent-portal-integration/rollout.md).
