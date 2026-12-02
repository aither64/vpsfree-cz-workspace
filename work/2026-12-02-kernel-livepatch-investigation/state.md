---
lifecycle: active
---

# 2026-12-02-kernel-livepatch-investigation

## Status

Investigation complete; recommendation ready. No application changes, builds or production mutations were made. Session remains open for follow-up.

## Phases

- [x] Verify exact session identity and existing roster.
- [x] Collect dated crash and source evidence; document unavailable fresh node runtime access.
- [x] Accept technical synthesis and suggest a separately identified alternate patch sequence.
- Implementation, independent change review and deployment: not requested.

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Technical synthesis and design.md | architect0 | Exact fix, skip feasibility, transition safety, proposed procedure and limits | Accepted; final reporting convention reconciled with C |
| log.int crashes and current node state | implementer0 | Dated oops; runtime evidence or explicit access gap | Accepted: dated logs; fresh runtime access unavailable |
| Livepatch series and loader analysis | implementer1 | .1 versus later function/dependency coverage and selection behavior | Accepted: exact callback source sampled; taint versus policy distinction established |

## Next actions

For future implementation, build a distinct native-rooted alternate track carrying the .2/.3/.4/.5 payloads and explicitly omitting the NFS fix. Preserve staged TCP convergence, qualify forward/reverse behavior on the exact native build, and collect the read-only runtime snapshot before any production activation decision. No implementation/deployment is authorized by the completed investigation request.

## Documentation

- [Technical recommendation](design.md), owned by architect0.
- [Crash and runtime-access evidence](runtime-evidence.md), owned by implementer0; includes read-only operator snapshot.
- [Module/loader source analysis](livepatch-analysis.md), owned by implementer1; exact source and function/semantic dependencies.
- These are investigation/session findings; no reusable product documentation change was needed, and findings alone do not trigger mandatory change review.

## Repositories

Read-only source authorities: configuration master `9cec687a676a8648df5f8c2167158d8b3bc5c256`, vpsAdminOS `7019f933390d65284f5a1b0fc4ce51a35de6f55f`, native Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`. No feature branches or worktrees created.

## Commands run

- `dev-session current` and both environment markers match the bound session/workspace.
- `dev-session team list ... --as-is`: retained Full team with five implementers, all implementation/design members workspace_write.

## Results

- Final source result: exact target kernel and bounded vpsAdminOS activation paths have no blanket prior-Oops/TAINT_DIE hard gate. Existing .2 is rejected because of predecessor checks, not taint. Post-oops ineligibility is the existing release qualification boundary.
- Targeted acceptance sample: `release-level.patch` from vpsAdminOS `7019f933390d65284f5a1b0fc4ce51a35de6f55f` verifies predecessor and rollback release, returning `-ESTALE` on mismatch.
- .3 fully converged before .4 is a semantic prerequisite (refcounted TCP request cleanup before transient-reference lookup); preserve this in the alternate sequence and reverse .4 before .3.

- Log milestone: matching rpc_cancel_tasks NULL dereference via shutdown_store on node5.brq November 9/21 and node25.prg November 12. B owns detailed dated evidence.
- Source milestone: .1 replaces nfs_free_server; later .2–.5 payloads are additive/disjoint from supplied blocked stacks, but ordinal validation and module pre_patch predecessor callbacks prevent loading published modules with .1 omitted. C owns exact source/coverage evidence.
- A1/A2/final synthesis accepted: alternate track uses distinct published/rollback release labels and predecessor checks, new artifacts/digests, and explicit omitted NFS coverage. Leaving base uname unchanged is an optional, more invasive alternative.
- Fresh node runtime inspection is unavailable after bounded existing-route checks. B package accepted with dated logs, explicit gap and guarded read-only operator snapshot.

- All eight retained members verified as `gpt-daybreak-blue-latest` / xhigh; saved purposes, access and instructions preserved.
- Initial tracking commit: `2eb81292f`.
- Stable portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-kernel-livepatch-investigation/
- Architect shell lacked environment markers; directed it to resolve `current` from the exact bound tracking directory, then use both verified literal markers as documented.

## Open questions

- Current runtime kernel/build, active modules/transitions and persistence of cited blocked tasks remain unknown due node SSH access.
- A rebuilt alternate sequence is technically credible but unbuilt/unqualified. Existing release qualification excludes already-Oopsed boots; exact-build tests would prove mechanics, not absence of hidden incident damage.
- Transition back from an alternate track to standard/native-fixed code must be separately qualified or done by reboot; never silently equate lineages.

## Cleanup

No temporary services, builds or machine reservations started. Leave this session open.
