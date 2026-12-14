# Final workspace branch review

The [session plan](plan.md), [design](design.md) and [verification record](state.md) cover the release audit. The workspace branch delivers the reusable NixOS release skill and selects the qualified 26.11 extension. The workspace checkout is `worktrees/2026-12-14-nixpkgs-26-11-upgrade/workspace` with the SSH remote `git@github.com:aither64/vpsfree-cz-workspace.git`.

## Complete series

- Published master base `c88847dbaa06dfc8ebeba45c7da328698a87d201`.
- `ba047ecbdc3d1636decfb987def1399940baf246` adds the skill, workspace routing, package wiring and routing checks. The patch matches reviewed `103e4a8c` by stable patch ID and single-entry range-diff.
- `b5ef4d6bd2c0b2e471ec31207cc886100a3b7606` selects the exact published extension. The input selector and generated graph belong together.

Inspect the final diff with `git diff c88847db..b5ef4d6b`. Five files changed. The single extension update selects `3cf2ea936ab49d41de7883737d1fc463e989e302`. The workspace's top-level Nixpkgs follows E to `ff8c1669` (26.11). The explicit generic runtime stays at `afbdcbe46d9246ea16ace99ab5ca1b2f739e1e4b`, NAR hash `sha256-OyVcmL6F2GTJk4JpvJCvSBPiUXqeZgtLfsBM5TuvTHM=`. It matches the CZ host config at both inspected revisions `7aaa0058` and `217342a6` and retains its internal 26.05 compatibility edge and Pi graph. The workspace package receives the 26.11 package set through the existing `mkPackage` interface. E continues to consume the qualified KB launcher and metadata from `e0b6bed`; standalone capacity verification is outside those selected outputs.

The series contains one final commit per scope, no obsolete branches in its ancestry and no migrations. Local workspace master also has two unrelated tracking commits outside the published feature baseline. Review and feature publication leave workspace profiles, live services and configuration defaults outside the operation.

## Documentation and checks

- `AGENTS.md` routes maintainers to `skills/update-nixos-release/SKILL.md`. The reusable guide covers inventory, intentional exceptions, release verification and routing to the owning project instructions. Its authored and installed bytes matched at the prior skill candidate. The existing project guides retain authority for individual ports. Exact run records belong in the session.
- Lock SHA-256 `0cb0112ed86c83ae300cf7a0f2835c5181655ab1280d26781d96f3a01d0a7543`. Exact locked Git metadata and both CZ deployment checker comparisons passed. Git range whitespace, skill validation, inherited routing tests (11/243), deployment checks (4/19) and the existing tracking check derivation evaluation passed.
- Exact `nix eval` with both lock guards, offline mode, zero jobs, no builders or substitutions and IFD allowed used the already-realized Pi SDK source. It evaluated the package, Pi runtime and provider-fallback checks at `760h9ald`, `i5vx3sz9` and `nmgb8cr1` respectively. Pi remains at `a22b888a`, with SDK Node 22.23.2. Final package and composition builds follow independent review.

High risk from packaged host composition, the CZ module boundary and mixed release tracks. Retained reviewer0, Sol/xhigh, covers general, architecture, scope and risk independently. Verify the complete history, exact paired graph, installable skill routing, package and deployment boundaries, and missing evidence for final source qualification.
