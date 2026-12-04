---
lifecycle: active
---

# Versioned kernel build-tool profiles

## Current status

**Design and implementation plan delivered and accepted. Session remains open.**
The requested assessment phase is complete. Read [plan.md](plan.md) for the outcome
and [design.md](design.md) for concrete interfaces, ownership and check gates.
No application implementation, project branch, build, production action or merge.

## Phases

- [x] Identity, procedures, saved roster and public baseline
- [x] Five bounded public-source investigations and lead acceptance
- [x] Architect-owned recommendation and ordered implementation/check plan
- [ ] Implementation: future phase, not requested
- [ ] Product checks and independent final change review: future implementation
- [ ] Deployment/usability: outside the delivered assessment phase

## Packages

| Package | Owner | Acceptance and evidence | Status |
| --- | --- | --- | --- |
| D: design and plan synthesis | architect0 | Complete design read; exact target-selection/guard wiring, F/P0-P4 files/owners and G0-G4 gates; weekly audit and pinned 26.11 matrix checked | Accepted |
| I0: profiles and recipes | implementer0 | Public OS paths and tagged Nix context source establish source-level mechanism; original paths/adapter/runtime unverified | Accepted |
| I1: kernel/reference identity | implementer1 | Public source plus targeted checker/compiler binding sample; actual selected descriptor and recorded-vs-reconstructed boundary | Accepted |
| I2: producer targeting | implementer2 | Public producer sample and coupled target/image/notes/qualification wiring; released identity preserved | Accepted |
| I3: closures and cache | implementer3 | Public ordinary-toplevel/CI root sample; real dependency roots, explicit retained union and cache-only proof planned | Accepted |
| I4: retirement/migration/qualification | implementer4 | Public planner/transaction sample; shared registry/reference retention, weekly explicit audit, rolling/recovery matrix | Accepted |

Detailed source evidence and proposed future packages are consolidated in the
architect-owned design. Owners retain saved settings; no further package is
executing or queued by the lead.

## Identity, sources and tracking

- Verified slug: `2026-12-05-kernel-build-toolchains`; complete initial environment
  markers matched the bound workspace and `dev-session current` result.
- Saved `delegated_5` roster retained: architect, five implementers, observer and
  reviewer. Model, effort, access and instructions were not changed.
- Public OS baseline: `9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, freshly matched
  to `refs/heads/staging` over SSH. No project worktree/branch was necessary.
- Initial ordinary tracking commit: `7ba608479f397017fe7022b3aff3b6f7dffb2d3e`.
  This final design milestone is one consolidated tracking checkpoint.
- The MCP reporting adapter rejected its caller binding; ordinary runtime CLI
  team delivery worked. No runtime repair or roster replacement was undertaken.

## Results and limits

Source-level feasibility and planning acceptance only. Targeted samples confirmed
ordinary output rooting, producer execution/identity boundaries, catalogue schema
and retention rules. Official tagged Nix 2.34.9 source confirms opaque store
context with possible substitution during evaluation; it is not runtime proof.
No Nix evaluation, product test, compilation, cache probe or operational check ran.
Tracking whitespace checks passed before the checkpoint.

The existing retention transaction has a source-level docs/navigation ownership
gap for the shared `security-backports.md` page; reproduction was not run. P4
contains a narrow prerequisite and focused fixtures, without transaction redesign.

Original 6.12.48 tool/target provenance, supported-Nix typed adapter behavior,
durable recursive cache roots and real old-boot/new-config qualification remain
future admission gates. They limit support claims, not completion of this design.
Private diagnostic content and source-session identifiers are absent from ordinary
tracking. Automatic final change review does not apply to planning alone.

## Next

Await subsequent implementation direction. The smallest proposed start is package
F's synthetic mechanism proof, then P0's generic resolver. Preserve exact historical
admission and recovery limits; no source fallback, forced transitions or lifecycle
action is implied. No repository or machine claim is held.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/
