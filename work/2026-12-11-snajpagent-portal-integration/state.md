---
lifecycle: active
---

# 2026-12-11-snajpagent-portal-integration

## Phase

- [x] Scope the implementation-plan request.
- [x] Establish pinned upstream and portal evidence.
- [x] Complete the [implementation and verification brief](design.md).
- [x] Add per-session cgroup and mount namespace, scratch accounting, and the
  exclusion of Pi-specific implementation work.
- [x] Scope subscription enrollment to one CLI sign-in per workspace and shared
  worker credentials. Defer browser sign-in UI.
- [x] Include CLI attachment to the same managed session in full delivery,
  including exclusive control handoff and a shared transcript.
- [x] Finalize the feasibility checkpoints, implementation packages and full
  acceptance scenarios.
- [ ] Prove the managed owner, dual access, and provider feasibility.
- [ ] Implement native capabilities and portal workflows.
- [ ] Complete independent review, candidate verification, and rollout
  acceptance.

## Next actions

Implementation is authorized. The managed-owner/dual-access and provider
feasibility packages are running in parallel. Recheck the accepted goals and
portal source baselines before creating feature branches. A required capability
with no viable implementation stops the plan at the checkpoint.

| Package | Owner | Status |
| --- | --- | --- |
| Implementation plan and verification brief | lead | Complete after architect0 delivery timed out before the design turn started |
| Provider, fallback, and authentication evidence | implementer0 | Accepted |
| Portal and goals integration evidence | implementer1 | Accepted |
| Worker and IRC evidence | implementer2 | Accepted |
| Session process and storage boundary, Pi scope revision | lead | Complete after architect0 dispatch exited without a receipt |
| Full scope and release acceptance revision | lead | Complete after architect0 dispatch exited without a receipt |
| Managed owner, CLI control and host feasibility | implementer2 | Executing disposable proof |
| Provider routing and fallback feasibility | implementer0 | Executing disposable proof |
| Portal and goals base selection | implementer1 | Checking published inputs and isolated integration seams |
| Isolated host control and accounting feasibility | implementer3 | Assigned separately from the native owner probe |

## Documentation

- [Implementation plan and verification brief](design.md), including exact
  reference revisions, operation coverage, compatibility, and pilot sequence.

## Repositories

- `dev-workspace`: registered worktree
  `worktrees/2026-12-11-snajpagent-portal-integration/dev-workspace`, branch
  `2026-12-11-snajpagent-portal-integration`, base and current head
  `c360567db432eb33fc7633094ec1f0e0489f7039`. The branch has no feature
  commits yet.
- snajpagent and codex-web remain read-only references during feasibility.

## Results

- Inspected public snajpagent, the portal package source and the shared goals
  initiative contracts. Checked pinned reference paths against Git objects.
- The architect's same-ID dispatch timed out on `thread/settings/update` and
  then `thread/read`. Read-only diagnostics showed the retained architect
  thread timing out while the lead thread responded. The original retry
  snapshot has no proved turn. The lead consolidated the three investigators'
  reports from same-session records under workspace recovery authority.
- Product verification is planned. No provider, authentication, IRC, build,
  or deployment test was run.
- The runtime revision uses Pi's systemd and resource-accounting code as
  read-only reference. It proposes a distinct snajpagent launch contract and
  additive shared portal capabilities, with no Pi work in the delivery path.
- The final plan requires the same managed conversation in CLI and portal.
  The feasibility checkpoints can stop implementation on demonstrated
  infeasibility. A successful pilot proceeds to acceptance of the full scope.
- The installed host catalog contains a configured codex-lb profile with a
  versioned Responses base and credential reference. This establishes
  configuration presence only. No credential was read and no live request
  was made.
- The native-owner probe confirmed unprivileged mount namespaces, private
  disk-backed scratch mounts and isolated loopback in a disposable process.
  The cgroup membership and accounting fixture is assigned separately.
- The default portal and codex-web revisions still match the plan. The native
  upstream has advanced four commits to `a7c2d628`, touching quota recovery
  and gateway fixtures. Keep the pinned baseline proof and assess those
  changes before choosing the feature base.
- The goals API reference `0c261a3` remains published. The portal goals work
  has newer local commits and an open live verification step. Use exact goals
  source only as a feasibility reference until the accepted composition is
  available.

## Open questions

- Actual codex-lb endpoint and response behavior, subscription Daybreak
  entitlement, unattended owner startup and safe frontend control handoff
  remain feasibility checks.
