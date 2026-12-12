---
lifecycle: active
---

# Idle worker Daybreak controls

- [x] Fix the individual settings and badge for editable idle subscription workers.
- [x] Place team-wide actions and their result below the roster.
- [x] Publish the final branches, pass focused checks, independent review and CI.
- [x] Build the application and aitherdev system and verify the confctl generation.
- [ ] Wait for the existing aitherdev reservation and preserve its deployed changes.
- [ ] Deploy through configuration and the user profile, verify the live Team dialogs,
  merge the final feature lineage, and release aitherdev.

**Waiting for aitherdev.** Our existing claim is
`1e47474b-2d42-4056-9559-3583a8a2490e`. Its status is `waiting`. The current
profile includes a branding provider deployed by the owner of the preceding
claim. This release has made no activation or edits to live worker settings.
This is a threadless initiative. Claim grant alone cannot launch the deployment.

The user authorized deployment on aitherdev through vpsfree-cz-configuration,
then merge and release. This applies to dev-workspace, the workspace selection,
and vpsfree-cz-configuration on their remote master branches. The original goals
prerequisite was satisfied before the preceding release. The other machine
owner controls its own rollout and default-branch integration.

| Repository | Reviewed delivery head |
| --- | --- |
| dev-workspace | `37a10f0c724a0cb521cd17ce96bd1cfe0715c444` |
| workspace | `7003581a11887124a34f17239a869c7732b5974f` |
| vpsfree-cz-configuration | `31c27b7645cb01ba748e7ffc95749406363e217d` |

All three branches use the initiative slug. Their comparison captures include
the complete ranges. The runtime has two functional commits, and each consumer
has one pin. There are no migrations. Reviewer review_idle_settings accepted
the complete feature, including the supported provider selection, receipt and
recovery paths. The final change to the runtime after review only aligns one
field with gofmt. The whitespace-ignored diff is empty. The focused Go tests
and JS checks passed again. The full Team browser case passed in 38.47 seconds
on byte-identical UI and fixture code. Codex 0.175.0 verified both native flag
states on a disposable unloaded conversation without a turn. Runtime feature
CI passed at the exact final head. [CI](https://github.com/aither64/dev-workspace/actions/runs/48965768937)
and [review](review.md).

The final release check passed. Aitherdev's confctl generation is
`2026-12-12--12-02-40`. Both packages use Codex CLI 0.175.0. All four
outputs have checked local Nix store roots under this initiative's gcroots/
directory. Keep through release verification or superseding preparation.

| Root | Aitherdev store output |
| --- | --- |
| application-reader-release | `/nix/store/xsgcvmmvbp8mc4m6k2nmk3cig7r57d9x-dev-workspace-0.2.0` |
| system-reader-release | `/nix/store/5x86vj230c94pqd1brxqmgr1ycf9r1nb-nixos-system-aitherdev-26.05.20261204.64ac961` |
| before-application | `/nix/store/a2n5s4f2wyrkc4vjbnjp5p5bva1qwz8y-dev-workspace-0.2.0` |
| before-system | `/nix/store/9m634ig3rj29rij6m1pfb0pkkfxz5qpv-nixos-system-aitherdev-26.05.20261204.64ac961` |

## Resume after the preceding owner releases aitherdev

Read the existing claim status before acting. Fetch the current remote masters
and inspect the then-live profile and system. The application candidate above
uses the previous public extension pin 39470c64. The now-selected profile
includes the branding extension 0044b7e5 from workspace composition 30e486a92.
Carry the current integrated provider and sibling inputs forward when refreshing
our workspace selection. Rebuild and recheck affected outputs and capture new
comparisons. The prepared deploy script checks this specific deployed lineage
before activation. No older application profile is a rollback target. Use a
newer reviewed revision that reverts the change for forward recovery.

The setup commands, verified heads, resource request and selected generations
are in the ignored checks/ directory. Under a held and verified claim, use the
normal confctl and workspace-host switch paths. Verify the two reported workers
read-only in their actual Team dialogs. Script verify-final.sh compares roster
identity to the pre-deployment digest and performs the GET-only browser check.
Integrate under short repository claims. The shared workspace master has
private coordination commits. Publish only the public fast-forward, reconcile
that head into shared master locally, and retain every unrelated change. Never
push the private master. Update the prepared private reconciliation checkout
to the new shared head before its local merge. After verifying deployed
lineage on all three remote default branches, release the machine and remove
the obsolete owned roots and temporary merge checkouts.
