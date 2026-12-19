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
| Design and verification brief | `architect0` | A-FINAL-1, A-BIND-1 and upstream baseline A-BASE-1 accepted; A-BASE-1 design blob `722629596b69b1c5a93c08d4618442271862ca7a` |
| P1 Top and libosctl | `implementer0` | Committed; accepted quick-check milestone only; actual P2/P3 joined verification and final review pending |
| P2 daemon and upstream defaults | `implementer1` | A-BASE-1 released; upstream baseline and regression evidence pending; node24-only site patch undone |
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
`portal.yml`. All feature checkouts were initially clean. The vpsadminos
feature branch now contains P1 `3d58f8ff02b334350ab910142fd29af1014e1bba`
(tree `811ff43df6dec1003bbd3af89c07ec585ab76891`). The site branch contains
superseded P2 `13d9646ea29f7d565c845fb6c5b5c315b5dcd146` and its clean
inverse `43a952cebadf5ba82d5381fe23defb444a847d2e`, with the exact base
tree `fc70e4a7411d149aa9cba06e431b1d525da64cd9` and zero net diff. That
history is local evidence, not a deliverable. The vpsAdmin feature branch
contains PHP quick-check checkpoint `2f90e8458460c4a76539d92fcf9eeac85f69544f`.
Remaining heads pending.
No application or tracking pushes.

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
  pinned brief. At exact P1 commit: 105 Top, 4 libosctl, 2 List examples passed;
  four other standalone osctld failures reproduce on the pinned base. Real
  Overcommit pre-commit/commit-msg hooks passed in a private exact checkout;
  the installed hook resets/stashes shared dirt, so the real checked commit
  was adopted via feature-ref CAS after a 2-owner pause and exact index-tree
  check. Shared index empty and 37 peer/shared files unchanged per owner.
- Preliminary P2: 192 daemon examples including P1 fixture replay and child
  fallback; isolated runit compatibility rehearsal passed (not VM switch).
  The disabled site preset passed pinned hooks but was superseded by the user
  correction. No site build, input pin change or deployment.
  P3: 36 focused examples and positive paired veth read in disposable
  namespaces; not a live routed action or integrated lifecycle proof.
  Preliminary P4: 10 agent, 3 migration and 4 supervisor persistence examples
  passed on disposable MariaDB; not real broker/receipt or schema handoff.

## Risks and open questions

User correction: the default values belong in upstream vpsAdminOS; node24 is
the regression case, not the rollout target. One default covers qualified VPS
hosts across the cluster without node-specific opt-in. Positive independent
path health and attribution remain mandatory; missing evidence means no action.
The historical data establishes neither continuity nor production mitigation.
The pinned Czech/English mail templates append the incident codename to the
existing article links. Both published pages have `#oomd`, not
`#network_pressure`. Complete local candidates in `.cache/incident-kb/` add
only the new section; removing that section yields the exact original bytes.
P4 reported eight passing synthetic renders with the pinned template: both
languages and formats preserve the OOM link and omit the unpublished network
link. Verify final P4 behavior and both live anchors before enabling the link.
No remote KB writes.
The host root trust boundary and default-off ACK wiring are settled (A-ACK-1).
Enabling ACK needs joined proof of authenticated publisher both ways, exact
durable receipt and tombstone behavior. A-BIND-1 has settled P3/P4 managed-unbound
discovery and serialized bind/replay semantics; implementation and joined proof
remain. P4's two identical official preparatory exports at private checkpoint
`830a57cc3b08f9715e6bce4cca40f181f8a6d2ea` unblock P5 generation; final-head
export and comparison remain required. No final review,
long isolated runs or overall acceptance, and no
default merge, production deployment, live traffic intervention or KB publication.

## Cleanup

No development services, machines or test resources allocated.
