# Versioned kernel build-tool profiles

## Goal and scope

Assess a generic vpsAdminOS interface that preserves livepatch production for
supported older kernels across nixpkgs upgrades. Deliver a concrete recommended
design and implementation plan. This phase authorizes public-source investigation
and planning, without application source edits, builds, integration or deployment.

## Requirements

- Maintain versioned build-tool profiles, declared by each kernel entry.
- Select original tools for 6.12.48; other kernels default to current tools.
- Do not import an older nixpkgs package set. Assess narrow recipes inside the
  current package set and exact immutable retained outputs as separate choices.
- Preserve supported livepatch targets through future nixpkgs upgrades, including
  the planned NixOS 26.11 transition.
- Include selected tools and reference artifacts in system closures and publish
  them to the binary cache together with kernels.
- Retire tools only after their last supported boot, patch and recovery reference
  ends. Separate catalogue removal from cache retention and garbage collection.

## Affected repositories and evidence

vpsAdminOS is the feature owner. Investigate public staging commit
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`; its remote equality was checked over
SSH. Read canonical bare objects without modifying another initiative's checkout.
No project worktree or feature branch is needed for this planning phase.

## Approach and ownership

Use the saved `delegated_5` roster without reconfiguration. The architect owns
investigation direction, design and verification planning in [design.md](design.md).
Five implementers own bounded independent public-source investigations: profiles
and recipes; kernel reference identity; producer targeting; closures and cache;
retirement, migration and qualification. The lead allocates and accepts packages,
maintains plan/state, and reports the recommendation. Do not force additional work
to occupy available members. Preserve the selected provider and all role settings.

## Compatibility and deployment

Distinguish a tool profile from an exact configured-kernel target. Assess current
selection defaults, immutable published references, existing producers and runtime
metadata, mixed-version systems, rolling adoption and rollback. Identify required
qualification without claiming that matching a version or compiler proves ABI or
semantic compatibility. No production operation is part of this phase.

## Documentation and verification

Current readers are maintainers deciding the supported contract and implementation
packages. The design belongs in session tracking until implemented. The plan will
identify lasting vpsAdminOS reference and operations documentation destinations.
Use bounded read-only source evidence; no kernel/compiler builds or production
queries. Record facts, proposals and unresolved provenance separately. Planning
and investigation alone do not trigger automatic independent final change review.
Any later completed substantive deliverable follows the normal committed-change,
quick-check and independent-review workflow before long integration tests.

## Milestones

1. Verify identity, saved roster, authority and public baseline.
2. Complete five bounded investigations and accept their evidence.
3. Settle the recommendation and architect-owned interfaces/invariants.
4. Deliver an ordered implementation and verification plan with open dependencies.
