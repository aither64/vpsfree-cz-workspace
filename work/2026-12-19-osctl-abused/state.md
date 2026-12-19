---
lifecycle: active
---

# 2026-12-19-osctl-abused

## Status

- [x] Verify native full team, pinned source and separate worktrees.
- [x] Accept full implementation and verification brief; release settled packages early.
- [ ] Implement and pass quick checks at committed feature heads.
- [ ] Complete independent final review of histories, diffs and migrations.
- [ ] Run longer isolated verification and hand off; no production activation.

The source brief on disk matches the pinned Git object and remains read-only.
The session's host identity agrees with the manifest and `dev-session current`.
The legacy portal team command returns HTTP 409; use the verified native team
room for assignments and reports. Session remains on `codex-lb`.

## Next actions

| Package | Owner | Status / next evidence |
| --- | --- | --- |
| Design and verification brief | `architect0` | Accepted A-FINAL-1; exact Git blob `60899b9e119b341709e0239a54736b6ae6d1c756` |
| P1 Top and libosctl | `implementer0` | Released; app.rb/man Top hunks handed to P3 for further edits, keep distinct in commits; emitted P1 fixture available |
| P2 daemon and Prague profile | `implementer1` | Released; own OS packaging and site worktree; join P1 fixture and P3 RPC; report hook/toolchain results |
| P3 osctld, routing and recovery | `implementer2` | Released, including P3/P4 socket strand; wire/identity fixture available; ACK implementation gate default-off |
| P4 vpsAdmin relay/backend | `implementer3` | Fully released after A-P4-1; clean export path and durable receipt checks pending |
| P5 PHP/React/SDKs | `implementer4` | UI work released against schema fixtures; SDK generation waits for clean real P4 export; no release or publish |
| Final independent review | `reviewer0` | Reserved for committed complete feature heads plus successful quick checks |

P1→P3→P2 default exclusive OS index order; P4→P5 on vpsadmin. Owners request
windows before staging, hooks or commits on shared indices; no shared reset.

## Documentation

- [Plan](plan.md)
- [Implementation design and verification contract](design.md)
- [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-19-osctl-abused/)

## Repositories

Session-only linked worktrees under `worktrees/2026-12-19-osctl-abused/`.
Exact independently verified remote default bases and feature branches are in
`portal.yml`. All feature checkouts were initially clean. No implementation
heads reported yet. No application or tracking pushes.

## Commands run and results

- Workspace toolchain via installed profile; `dev-session current`, native
  roster, `dev-session team list ... --as-is --compact`, `dev-session url`.
- `git show`, pinned-source byte comparison and Git blob identity.
- Canonical SSH `git ls-remote --symref origin HEAD` for the seven bases;
  verified local commit, worktree branch, Git common-dir and clean checkout.
- `dev-session worktree add` failed managed admission. Under the workspace and
  session locks and exact native binding, used canonical linked Git worktrees
  and repaired only the seven inventory entries. Original and resulting
  manifests are backed up in local administrative recovery directory
  `osctl-abused-worktrees.4Z9mC7b1`. Custody, creation and artifacts unchanged.
- `dev-session validate`: success (557 portal manifests). No runtime change.
- Three repositories' post-checkout hooks reported unsigned Overcommit config
  (OS and vpsAdmin) or missing pinned gems (site); checkouts verified, owners use
  documented toolchains/hooks before commits. No hook bypass.
- Architect compared all seven exact bases and four historical rows with the
  pinned brief. P1 producer fixture spec passed (1 example); P3 isolated wire
  and identity checks passed (10 examples). Owner reports are preliminary:
  these are synthetic/fixture checks, not joined routing, recovery or relay
  proof or accepted quick checks at committed heads.

## Risks and open questions

Prague qualification depends on real positive independent path health and
attribution; no evidence means observation-only, not production eligibility or
proven mitigation. Maintain historical non-continuity and no production claim.
The host root trust boundary and default-off ACK wiring are settled (A-ACK-1).
Enabling ACK needs joined proof of authenticated publisher both ways, exact
durable receipt and tombstone behavior. P5 real-schema join also remains a
dependency. No final review,
long isolated runs or acceptance, and no default merge, production deployment,
live traffic intervention or KB publication.

## Cleanup

No development services, machines or test resources allocated.
