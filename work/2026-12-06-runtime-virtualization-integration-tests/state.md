---
lifecycle: active
---

# Runtime virtualization integration tests

Current phase: investigation and architect-owned design. Identity verified against
`dev-session current`, both environment markers and the trusted thread binding.
No merge, deployment, production activation or session lifecycle action authorized.

## Phase checklist

- [x] Verify separate session identity and saved team/access.
- [ ] Architect interface inventory, matrix and verification brief.
- [ ] Implementation and offline fixtures in owning repositories.
- [ ] Quick checks and coherent committed history.
- [ ] Independent final review.
- [ ] Bounded VM/container executions and runtime result matrix.
- [ ] Readiness report; integration requires separate user direction.
- Deployment/usability: no deployment requested; test usability is part of acceptance.

## Ownership and milestones

| Package | Owner | Status | Deliverable / next milestone |
| --- | --- | --- | --- |
| D1 | architect0 | assigned | Interface inventory and sufficient `design.md` briefs; initial ownership/mechanism milestone within about 15 working minutes |
| I0 | implementer0 | assigned, investigation only | Existing topology/container/offline fixture mechanisms and bounded check recommendations |
| I1 | implementer1 | assigned, investigation only | Managed runtime package/version/license/cache inventory and minimal matrix recommendation |
| I2 | implementer2 | assigned, investigation only | Go/Node default detection and small workload/assertion recommendations |
| — | implementer3, implementer4 | no package assigned | Retained capacity for independently released implementation |
| Final review | reviewer0 | not started | Explicit assignment after all intended commits and passing quick checks |

Initial investigations are bounded to roughly 15 working minutes, with evidence
and blockers sent to the architect and lead. No application edits or long builds
have been released. Same-repository index/commit windows will be sequenced.

## Repositories and evidence

No project worktree registered yet; architect confirms the appropriate baseline.
Workspace is on shared `master`, with many pre-existing unrelated dirty paths.
Its index was empty on inspection; preserve all unrelated work.
Read applicable workspace procedures and documentation/handoff skills.
No runtime or VM check has run yet.

## Boundaries, risks and next action

The affinity-regression initiative is read-only reference, per user instruction;
none of its artifacts may be modified, integrated, published or relabeled.
Source sensitivity must be checked before retaining any reference content.
Main open risks: reproducible affected .NET inputs, GraalVM Native Image fixture
cost, topology support, and honest differences in quota/memory ergonomics.
Next: accept investigation evidence and architect package-release boundaries,
then register an isolated project worktree and assign implementation.
