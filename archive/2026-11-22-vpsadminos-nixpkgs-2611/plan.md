# 2026-11-22-vpsadminos-nixpkgs-2611

## Goal

I'd like you to port vpsadminos to nixpkgs 26.11, which will be released soon. Use whatever branch is available for now, I suppose nixos-26.11? There should be a skill/docs in vpsadminos for this purpose.

## Affected repositories

- `vpsadminos` only; delivery target is upstream `staging`. No fleet configuration, kernel source publication, or service rollout is in scope. Escalate if a verified blocker genuinely requires another project.

## Approach

1. Find the repository's port workflow and the newest appropriate upstream 26.11 ref. Verify the revision actually reports 26.11 and pin it so the candidate is reproducible.
2. Map the pin consumers and port the supported build, install and test entry points. Make only the compatibility changes required by the new inputs; carry forward supported downstream patches and defaults.
3. Fix the disk-image fixture conflict and isolate the independent pre-release CI build failures with focused tests; avoid cold full runs until they can answer a concrete question.
4. At release, switch to the official channel, refresh from current vpsAdminOS `staging` as needed, and verify the exact release pin, existing guest compatibility and release image promotion rules. Run final independent review and fresh CI before calling the branch ready for merge. Publish only feature branch revisions until the user explicitly authorizes integration.

## Decisions

- The user directed a repin to `staging-26.11`, superseding the initial exact `nixos-unstable` snapshot. Use the exact observed staging commit `fe08e4f8a90a7db0eeaa0916247187cf09ea4c71` as the primary pin and keep the separate unstable input unchanged. Do not let pre-release guest locks track a moving ref. `nixos-26.11` and `release-26.11` still do not exist; switch to the official channel only after it exists and the new pin has been tested.
- [Design and verification](design.md) owns exact package boundaries and check targets. Keep 26.05 guest support and do not publish or relabel pre-release guest images as stable.

## Compatibility and deployment

Keep existing module interfaces, state-version defaults, persisted pool/container state, API/CLI contracts, and supported kernel/ZFS choices unless a concrete upstream change requires a documented exception. Check for boot/init, dependency, and toolchain changes. No default-branch integration or activation is approved. Preserve a previous bootable generation for a later operator rollout; do not assume on-disk features are safe to enable across rollback.

## Documentation

Follow the repository's `PORTING.md`. Reconcile any obsolete instructions needed by this port with the current Makefile and `AGENTS.md`; keep exact prerelease provenance, evidence and rollout limits here.

## Testing plan

Quick checks: identity and consistency of pins, format/hooks, representative Nix evaluation including system and test outputs. After independent review, exercise relevant build and VM/CI targets chosen from the actual breakage and repository guidance; record untested profiles or missing cache outputs. Stop unexpected local kernel builds and distinguish unavailable infrastructure from a port failure.
