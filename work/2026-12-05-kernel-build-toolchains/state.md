---
lifecycle: active
---

# Versioned kernel build-tool profiles

## Current status

Design and planning phase. Session/environment identity verified; saved
`delegated_5` roster has one architect, five implementers, one observer and one
reviewer. All settings are retained. Public vpsAdminOS staging baseline:
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, verified against the remote over SSH.
No source edits, builds, production actions or project branches.

## Phases

- [x] Identity, procedures, roster and public baseline
- [ ] Public-source assessment and recommended design
- [ ] Implementation and verification plan
- [ ] Implementation: outside current phase
- [ ] Local product checks: outside current phase
- [ ] Independent final change review: conditional on substantive deliverables
- [ ] Deployment and usability: outside current phase

## Packages

| Package | Owner | Acceptance / dependencies | Status |
| --- | --- | --- | --- |
| D: design and plan synthesis | architect0 | Public facts, concrete contract, ordered packages, compatibility/recovery and bounded checks | Executing; investigations requested |
| I0: profiles and recipes | implementer0 | Current-set feasibility, minimal profile shape, provenance limits | Ready to assign |
| I1: kernel/reference identity | implementer1 | Concrete declaration/schema, ambiguity and mismatch rules | Ready to assign |
| I2: producer targeting | implementer2 | Minimal producer changes and target checks | Ready to assign |
| I3: closures and cache | implementer3 | Explicit roots, joint publication and cache-only verification | Ready to assign |
| I4: retirement/migration/qualification | implementer4 | Reference-aware retention, rolling adoption and recovery | Ready to assign |

## Verification and limits

`dev-session current`, matching environment markers and live roster established
ownership. SSH `git ls-remote` verified the public baseline. Read-only evidence
will be scoped to that revision. The runtime CLI supports team delivery where
the MCP reporting adapter rejects its caller binding; no role is replaced.
No product check, build, review or deployment result is claimed.

## Next

Assign bounded investigations, accept evidence and settle the architect-owned
design. Keep private reference material out of ordinary files and commits.
