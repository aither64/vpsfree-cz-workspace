---
lifecycle: archived
---

# 2026-12-02-kernel-livepatch-investigation

## Status

2026-12-09 archive preparation: normal development is paused at the user's
request. The portal's only reported blocker was `archive preparation ready
authority changed`: this session's manifest recorded Codex `0.172.0`, while
its ready runtime authority and running App Server use `0.174.0`. Corrected
only `portal.yml`'s client version after verifying the same workspace, session,
root thread and socket. The portal owns the independent readiness recheck and
archive retry. No lifecycle command, shared infrastructure change, or
journal/receipt edit was performed; the lead remains available.

Follow-up design is complete for the requested single logical target plus
registered coverage variants and the user's accepted break-glass force risk.
No application changes, builds, livepatch transitions or production mutations
were made. Session remains open for follow-up.

## Phases

- [x] Verify exact session identity and existing roster.
- [x] Collect dated crash and source evidence; document unavailable fresh node runtime access.
- [x] Accept technical synthesis and suggest a separately identified alternate patch sequence.
- [x] Establish the isolated two-node vpsAdminOS/configuration deployment topology.
- [x] Establish force, timeout, blocker-discovery and cancellation semantics.
- [x] Reconcile the accepted vpsAdmin/security-advisory coverage contract into the final design.
- [x] Prove the catalog/artifact implications of logical target `.5`, registered variant `b`, and skipped source ordinal `.1`.
- [x] Explain the leaked kernfs reference and exact global force mechanics.
- [x] Accept the final logical-version/variant and break-glass synthesis.
- Implementation, independent change review and deployment: not requested.

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Technical synthesis and design.md | architect0 | Exact fix, skip feasibility, transition safety, proposed procedure and limits | Accepted; final reporting convention reconciled with C |
| log.int crashes and current node state | implementer0 | Dated oops; runtime evidence or explicit access gap | Accepted: dated logs; fresh runtime access unavailable |
| Livepatch series and loader analysis | implementer1 | .1 versus later function/dependency coverage and selection behavior | Accepted: exact callback source sampled; taint versus policy distinction established |
| Isolated two-node deployment topology | implementer2 | Exact vpsAdminOS/configuration inputs, automatic-load controls, activation and rollback order | Accepted: one shared feature revision/input and two machine-local overrides; no new channel or per-node branch |
| vpsAdmin/security-advisory coverage model | implementer3 | Current schema and minimum additive fix/health contract | Accepted: exact source map, boot-bound fix coverage envelope, mixed-version and cancellation rules |
| Follow-up synthesis | architect0 | Branch decision, coverage model, force/cancel behavior and reusable degraded-boot process | Accepted: final design reconciles E/F, manager behavior and recovery limits |
| Version/variant and force source analysis | implementer4 | Exact current parser/catalog limits, artifact identity and global force consequences | Accepted: registered-plan model and exact force behavior established |
| Logical-target and break-glass synthesis | architect0 | Reconcile variant `b`, vpsAdmin display/coverage and the user's force risk decision | Accepted: final design separates productized variant and unsupported gated force exception |
| Forced-transition operator runbook | implementer0 | Exact manager/receipt/blocker/force/finalization sequence with fail-closed checks | Accepted after correcting forward pending-state and raw proc-stack predicates |

## Next actions

For future implementation, build a distinct native-rooted alternate track carrying the .2/.3/.4/.5 payloads and explicitly omitting the NFS fix. Use one shared vpsAdminOS feature revision and a configuration input overridden only on node5 and node25, with boot/switch automatic loading disabled. Extend vpsAdmin and advisory evaluation to use stable fix-specific coverage plus a separate degraded-boot health dimension before activation. Preserve staged TCP convergence, qualify forward/reverse behavior on the exact native build, and collect the read-only runtime snapshot before any production activation decision. No implementation/deployment is authorized by this investigation/design work.

## Documentation

- [Technical recommendation](design.md), owned by architect0.
- [Crash and runtime-access evidence](runtime-evidence.md), owned by implementer0; includes read-only operator snapshot.
- [Module/loader source analysis](livepatch-analysis.md), owned by implementer1; exact source and function/semantic dependencies.
- [Two-node deployment topology](deployment-topology.md), owned by implementer2; exact branch/input/override and dormant rollout/rollback shape.
- [vpsAdmin and advisory coverage model](vpsadmin-coverage-model.md), owned by implementer3; exact current schema gaps and minimum additive boot/fix contract.
- [Version variant and force analysis](version-variant-analysis.md), owned by implementer4; exact catalog/parser, rebuilt-artifact and force-provenance consequences.
- [Forced `.1` transition runbook](force-runbook.md), owned by implementer0; reviewed one-node-at-a-time commands and stop conditions for the explicitly unsupported exception.
- These are investigation/session findings; no reusable product documentation change was needed, and findings alone do not trigger mandatory change review.

## Repositories

Read-only production authorities: configuration snapshot `9cec687a676a8648df5f8c2167158d8b3bc5c256` pins vpsAdmin `ddfc1510b31c5023205f36deb52b47813c86d28a` and vpsAdminOS `7019f933390d65284f5a1b0fc4ce51a35de6f55f`; native Linux is `1dfea587406b7dd79973831d1677fb2418e5e9aa`. Refreshed topology checks used configuration `cd4a33258877b5fca5e92ee40d35dcc005a6dfed`, vpsAdminOS staging `a136df22632c164e0bcb225bfe20a900c4c41e3d`, confctl `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` and security-advisories `5edb29b36cde83750663d6810120209932f192be`. No feature branches or worktrees were created.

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
- One shared vpsAdminOS feature revision is sufficient for both nodes. Keep their production channel, override only the `vpsadminos` role to one exact candidate input, select the alternate track per node and set `loadOnBoot=false`, `loadOnSwitch=false` and automatic pause approval false.
- The numbered manager waits 60 one-second polls before blocker reporting/assistance. A refused or interrupted command leaves the transition and receipt visible; `blockers` is read-only and `cancel` safely reverses the target subject to the same convergence rules.
- Force changes task patch-state bookkeeping without proving the old/new patched-function frames left their stacks. It can mechanically make `.1` appear complete, but cannot repair the NFS/RPC failure and is rejected for these nodes.
- vpsAdmin/advisory coverage must be based on the exact boot/source/module tuple and an accepted enabled, non-transitioning fix manifest. Track/uname is identity, not coverage; omissions and degraded boot health remain separate, explicit dimensions.
- The preferred product model keeps logical target `6.12.113.5` across the fleet and registers variant `b` as one immutable plan selecting source ordinals `.2-.5` and omitting `.1`. The human UI may show `6.12.113.5b`, but structured target/variant/coverage fields—not suffix parsing—are authoritative.
- The Oops path bypasses `kernfs_fop_write_iter`'s post-callback active-reference release. `kernfs_drain` is consequently waiting on a leaked reference with no ordinary remaining owner, which makes the observed long-lived waits plausibly permanent.
- Force `.1` can mechanically publish the canonical predecessor and admit `.2-.5`; it changes all tasks pending in the one transition and is not PID-scoped. Under the user's risk decision it is an explicitly unsupported break-glass path gated on fresh complete blocker identity, durable force provenance and ready failover/reboot—not registered variant `b` or ordinary `.1` coverage.
- Accidental force exposure is reduced by suppressing VPS/container shutdown/reboot and NFS mount/unmount lifecycle work, allowing the ordinary poll window to finish, and requiring two complete identical blocker snapshots 15 seconds apart before force. This cannot eliminate the final snapshot-to-force race or change force's global task scope.
- The exact current manager sequence is initial noninteractive `load 1` refusal with a retained receipt, externally locked force write, verified `(enabled,transition,replace)=(1,0,0)` and uname `.1`, then `live-patches load 1 </dev/null` to publish the applied marker and clear the receipt. Later ordinals are explicit one-at-a-time loads.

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
