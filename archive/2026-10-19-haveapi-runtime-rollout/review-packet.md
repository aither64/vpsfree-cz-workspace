# Final runtime adoption review packet

Session 2026-10-19-haveapi-runtime-rollout is independently bound to
/home/aither/workspace/ai/vpsfree.cz; initial tracking commit 06953f5f.
Read plan.md, design.md, state.md and branch-inventory.json here. Only inspect
this session's records/worktrees, published canonical Git and installed package.
Do not inspect parent/foreign session records, teams or worktrees or contact them.

## Requested result and scope

Reviewed matching pins for shared runtime adoption, preserving currently selected
behavior plus the coordinator repository-shell Ruby fix. No HaveAPI/WebUI edits,
source implementation, releases, reboot, session lifecycle or integration action.
Deployment is approved. Workspace/master and configuration/master integration is
expressly not approved and will be requested after concrete review and checks.
Do not approve deployment admission from review alone.

## Exact complete series and final diffs

{
  "workspace": {
    "base": "06953f5f3e39b47a1c11569bc05c31f324ac78ae",
    "head": "43697edd328be64fd97f35b145d903ba96ed33d1",
    "commits": [
      "43697edd328be64fd97f35b145d903ba96ed33d1 runtime: adopt repository-shell Ruby correction"
    ],
    "files": [
      "flake.lock",
      "flake.nix"
    ],
    "changedLockNodes": [
      "dev-workspace"
    ],
    "migrations": []
  },
  "vpsfree-cz-configuration": {
    "base": "0067299ab9739f522fec0780cda98649ae630406",
    "head": "f34b53db6129d3de321ffeecfac125a399c0157d",
    "commits": [
      "f34b53db6129d3de321ffeecfac125a399c0157d inputs: update devWorkspace to ea3f9d36"
    ],
    "files": [
      "flake.lock"
    ],
    "changedLockNodes": [
      "devWorkspace"
    ],
    "migrations": []
  }
}

Each repository has exactly one final dependency stream and one commit. No prior
pin iterations, obsolete approaches, follow-up fixes, migrations, schema changes,
release or external-consumer boundary are retained in this branch. Generated
configuration commit is kept exactly as confctl produced it, with ordinary hooks
passing. Workspace commit joins only nested URL and its generated lock.
Inspect workspace-final.diff and vpsfree-cz-configuration-final.diff and the live
Git histories independently. Require explicit whole-history, consolidation and
migration conclusions even if mechanical content qualifies for the exemption.

## Preservation and contracts

Selected package /nix/store/ad0s75irvrbj6pz6qk1zf7v9sy4l1qyp-dev-workspace-0.2.0
source /nix/store/i5nqmglmzr0v80hq10cb5ibr0xrk6ccw-source is byte-identical to
published 6ab3b48f57981f4358094b47cac1ba724c458396 for all 501 tracked files;
see selected-source-proof.json. Candidate ea3f9d36397e8c2c846bd456e51385d73a3a358a
is now canonical runtime/master. Its dce4784 Ruby-shell fix was supplied as
reviewed/passing; the original lead has been asked for portable receipt content.
Independently inspect candidate source delta if needed through canonical bare
repos/dev-workspace.git. Deployed lifecycle commits 10eccec/6ab3b48 became
f57beefa/ea3f9d36 above dce4784; runtime-preservation-range-diff.txt proves patch
equivalence. Raw source delta from selected to candidate is coordination docs,
two Ruby selection lines and focused tests. No runtime migration is intended.

Owning generic runtime exposes coordinator/hooks, host modules and profile
contracts; configuration consumes its devWorkspace module; the site extension
and this workspace compose the application via direct nested runtime override.
Preserve extension revision 767dfd587e346168e1443e65ccdb67ce748f3fe3, sibling
identities, follows paths, immutable catalog and retained schemas/operations.
Quick semantic inventory shows only dev-workspace workspace lock node and only
configuration devWorkspace node changed. Compose checker passed at ea3f9d36;
configuration hooks passed; git diff --check passed. Focused Ruby deployment
contract tests passed: 4 tests, 19 assertions, zero failures/errors/skips.

## Deployment and acceptance boundaries

High risk because shared host/module/profile selection, deployment ordering,
recovery, mixed versions and retained coordination work are involved. Lanes:
general, architecture/repetition, scope/proportionality, risk/compatibility.
Standalone fallback: no retained roster; installed default_development_team
lead_reviewed selects lexicographically first review-purpose role reviewer,
gpt-6-astra/xhigh/read_only. Do not override this or spawn another reviewer.

Long exact-final package and system builds follow this review under a fresh
installed Luna/low utility. Build/copy outside claims. Public queue currently
has lifecycle deployed_review hold 441300ed-f84b-4b68-921d-a0fd2ccf4ad1 and queued
browser reservation 90fb300f-69f5-41e4-a04a-7762125cd713. Do not bypass/contact.
Recheck then-selected package/frontier after the browser rollout; refresh and
review any material source delta. Normal finish must prove both exact owned
heads and all deployed unowned input revisions integrated. Our only registrations
are workspace and vpsfree-cz-configuration, both catalog-backed canonical names.
Use system switch then dependent profile activation with no reboot under one
reservation; preserve original attempts and reconcile uncertain effects. No
direct activation, force release or private helper path is authorized.

## Documentation and verification

Authoritative selected coordination/operations/integration guides and config
 docs/operations/workspace-coordination-aitherdev.md were read. Workspace
 docs/agent-instructions/deployment.md owns composition. Existing procedures
cover this unchanged pin workflow; no reusable documentation edit is useful.
Individual rollout state/evidence belongs in this session. Review design and
verification/recovery brief for gaps, separating prepared from executed results.

Report ordered concrete findings or explicitly no findings, residual checks and
approval/queue limits, final history/consolidation/migration conclusions for both
repositories. Save report under this session as final-review.md if practical.
