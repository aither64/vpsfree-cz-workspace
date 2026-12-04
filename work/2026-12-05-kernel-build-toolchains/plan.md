# Versioned kernel build-tool profiles

## Goal and delivered scope

Assess generic vpsAdminOS versioned kernel build-tool profiles so supported older
kernels remain livepatch targets across nixpkgs upgrades. The recommended design
and implementation plan are complete and accepted by the lead. Application
implementation, integration and production rollout are outside this phase.

## Recommendation

The authoritative technical proposal and ordered packages are in
[design.md](design.md#recommended-api-and-implementation).

- Add one `buildToolProfile` catalogue selector and current-package-set resolver.
  Omitted entries use current tools. Admit exact retained original outputs for
  6.12.48; never silently replace unavailable originals with current tools.
- Preserve immutable concrete instances separately from the moving current alias.
  Use original store paths and recursive closures, without importing old nixpkgs.
- Add an explicit exact target reference for historical production, covering
  source/preparation, generated config, development/ABI artifacts, image/notes,
  ZFS and tools. One selection governs producer, manifest, runtime matching and
  qualification; compiler retention alone does not establish a target match.
- Root selected and explicitly retained tool instances in ordinary systems;
  root explicit target artifacts separately. Publish both through kernel CI and
  establish durable cache roots beyond temporary branch generations.
- Audit references weekly with the existing retention review. Remove tools only
  after supported boots, active patches/managing generations and recovery cease
  to need them. Source removal and cache-root withdrawal are separate actions.

## Evidence and compatibility

Public vpsAdminOS staging baseline:
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, verified against the SSH remote.
Five independent public-source investigations informed architect-owned design;
private diagnostic records were not retained or used in the ordinary design.

Default kernel/current-tool and released generation-1 identities stay unchanged.
Explicit historical production creates a distinct qualified candidate. Preserve
existing retained artifacts and ordinary runtime refusal/reverse/recovery rules.
Initial explicit-target operation requires the configured native release to match;
there is no implicit cross-release selection or loaded-module adoption.

## Ordered implementation plan

[Packages F and P0-P4](design.md#ordered-implementation-packages) identify exact
owners, files, dependencies, shared-file windows, acceptance and evidence:

1. Small synthetic retained-output/wrapper feasibility proof, then the resolver.
2. Kernel/config/ZFS binding and exact build-reference schema.
3. Producer/manifest/runtime-guard/qualification target selection.
4. Ordinary closure roots, joint cache publication and durable support roots.
5. Retention invariants, the narrow shared-doc classification prerequisite,
   migration/recovery guidance and qualification coverage.

These are proposed future packages, not executing assignments. No source branch
or worktree was created in this planning phase. The saved full team remains
unchanged; no extra role or provider configuration was introduced.

## Admission and verification

[Design gates G0-G4](design.md#verification-and-admission-gates) separate source
feasibility from tested support. Required future evidence includes supported-Nix
pure evaluation/wrapper behavior, original 6.12.48 tool and target provenance,
recursive signed-cache availability/durability, and real old-boot/new-config
capture and forward/reverse qualification. The matrix explicitly covers current
NixOS 26.05 and planned 26.11 using exact locks and runtime versions.

The original historical artifacts/provenance remain unverified. The design is
feasible at source level; actual historical support is not established. No Nix
evaluation, compiler/kernel build, product test, cache probe, deployment or merge
was performed. Completed implementation will require quick checks and independent
final change review before long integration tests; planning alone does not trigger
that review.

## Documentation and next action

The design names future lasting reference/operations documentation in vpsAdminOS;
this proposal remains session planning. All requested design milestones are done.
Next implementation step, if subsequently requested, is package F, followed by P0.
Keep the session open and preserve the original-artifact admission limits.
