---
lifecycle: active
---

# Build data retention instructions

## Current status

Design phase. Session identity verified against thread binding and both shell
markers. Full team retained unchanged; one implementation package is planned.
No merge approval or lifecycle action requested.

## Phases

- [ ] Design brief accepted
- [ ] Instructions implemented and committed
- [ ] Quick checks passed
- [ ] Independent final review accepted
- [ ] Workspace master integration approved and completed
- Deployment/usability: instruction-only change; no application deployment planned.

## Packages

| Deliverable | Owner | Status / acceptance | Evidence / next |
| --- | --- | --- | --- |
| Minimal retention instruction design | architect0 | Assigned; bounded instruction scope | design.md and report |
| Instruction edits, checks, commit and review evidence | implementer0 | Awaiting brief | One isolated workspace worktree |
| Independent final review | reviewer0 | Not assigned until committed quick-checked deliverable | Retained Sol/xhigh |

## Repositories and approvals

Workspace only. Feature worktree and exact revisions will be recorded on creation.
Integration into workspace master is not approved.

## Evidence and cleanup

Read applicable workspace procedures and documentation/handoff skills. No check
outputs, builds, GC roots or temporary test images created. Initial assignment
was rejected for a non-UUID message ID, then its valid-UUID attempt refused as a
superseded runtime generation; retry uses the same valid UUID and exact message.
Preserved unrelated shared checkout/index changes. No source or peer data cleanup.

## Next

Accept bounded architect brief; allocate implementation through independent final
review, publish feature branch, and present concrete result for merge approval.
