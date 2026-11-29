---
lifecycle: active
---

# DNS serial ordering proposal

Phase: investigation/design. Incident recovered by user. Proposal only.
Session identity verified against thread binding and both environment markers.
Saved delegated_4 roster verified; settings/provider retained.

## Phase checklist

- [x] Identity, scope, roster and workspace guidance.
- [ ] Fresh source evidence packages.
- [ ] Architect proposal and lead acceptance.
- [ ] User takeover handoff.
- Implementation, application checks, review, deploy/usability: outside scope.

## Packages

| Deliverable | Owner | Acceptance / dependency | Status |
| --- | --- | --- | --- |
| `api-investigation.md` | implementer0 | All mutation paths and serial consumers at fresh SHA | Assigned |
| `node-investigation.md` | implementer1 | Ordering, persistence, retries/recovery constraints | Assigned |
| `verification-plan.md` | implementer2 | Deterministic matrix and existing test homes | Assigned |
| `design.md` | architect0 | Recommendation, alternatives, compatibility, recovery; integrates above | Assigned |

Assignments sent 2026-11-29; exact assignment time not retained. Implementer3
unassigned. Reviewer not invoked for routine design records. Members own disjoint
Markdown files, no Git mutation windows.

## Repositories and results

vpsAdmin canonical bare clone `repos/vpsadmin.git`; no project worktree/branch
created. Fresh source fetch pending initial tracking. No registered feature
branches. No application tests, production reads or deployment run.
`dev-session current` and `dev-session team list <slug> --as-is` passed.

## Documentation / next

Read [plan](plan.md); await source inventories and [proposal](design.md).
No project docs changed because this is a proposal. No claims, services, guests
or production artifacts owned. Next: fetch source, notify owners of exact SHA,
accept evidence and hand over. Session remains open for the user.
