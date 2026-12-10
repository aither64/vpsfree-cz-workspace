# Immutable kernel definitions and build-tool profiles

## Goal and scope

Keep supported older vpsAdminOS kernels viable livepatch targets across nixpkgs
upgrades. The initial assessment and user-directed D2/D3 revisions are complete.
D2 makes kernel definitions immutable and removes moving-current catalogue
selection and a separate livepatch target override. D3 adds automatic unused
profile source removal in the existing kernel-retention workflow. The user has now explicitly directed implementation of the accepted plan.
Feature implementation, appropriate checks and feature publication are authorized;
default-branch integration and production rollout remain separate.

## Accepted recommendation

[design.md](design.md#recommended-api-and-implementation) owns the full contract.
When adding a supported kernel, capture tools from the then-current locked pkgs
input and explicitly bind that immutable instance in its definition. Reuse an
existing profile only when its complete selected tools and metadata match.
Supported entries must not omit the profile or use moving `current`; that option
may exist for explicit manual/experimental use only.

The definition also owns full generated config per proven platform/ZFS mode,
immutable source/preparation and exact original kernel/development/artifact
receipts. Ordinary kernel selection automatically supplies all livepatch compiler,
producer, manifest, image/notes matching and qualification inputs. There is no
`services.live-patches.targetReference` API or independent producer target choice.

Freeze published definitions. Shared common-config or nixpkgs changes cannot
regenerate supported old kernels silently. Prefer a new kernel release for
intentional changes; a necessary same-release change adds an explicit immutable
build revision, preserving previous supported revisions. Default revision 1 stays
stable; no moving latest pointer or general variant registry is introduced.

Normal consumption uses admitted original referents through a genuine, qualified
current-pkgs package adapter. Its own derivation provenance is separate from the
original artifact identity. Reconstruction with changed builder/hooks/helpers is
explicit: verify recovery against original artifacts/provenance or admit and
qualify a new revision. Tools/config alone do not prove bit-identical rebuilding.
No older nixpkgs package set is imported.

## Evidence and retained requirements

Public OS baseline: `9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, verified against
SSH staging. I0-I4 are accepted public-source investigations. D2 reused their
facts with bounded I0/I1/I2 clarification; no new source investigation or product
execution. Private diagnostics were not retained or used in the ordinary design.

Keep tool and target artifact roots in ordinary systems and publish them together
through kernel CI. Durable support/cache roots outlive temporary CI generations.
The weekly kernel-retention workflow automatically removes unused immutable
profile source units. It computes usage from all surviving supported definition
revisions/platforms/ZFS modes after planned kernel removal. Shared references and
existing kernel holds preserve profiles. Already orphaned profiles are removed
even in a profile-only run; resolver/experimental code is outside the candidate
root. Unknown ownership, malformed inventories and dangling references fail.

One exact verified transaction contains sorted kernel commits and an optional
terminal profile-prune commit; both empty means no candidate. Existing write gate,
exact-candidate checks, fresh usage/base/proof and fast-forward protections apply
to the complete plan. Restore required profiles before kernel definitions.
Independent retained-record materialization must be proven before source cleanup
is enabled. Source deletion never withdraws runtime/cache/store/generation roots;
those remain governed by their separate supported-use and recovery audit.

## Ordered plan and checks

[Packages F/P0-P4](design.md#ordered-implementation-packages) preserve the saved
owners: small retention/adapter proof; tool capture/resolver; immutable kernel
binding; automatic producer targeting; closure/cache; automatic source retirement/migration/docs.
The design names exact file ownership, shared-file windows, acceptance and stop
conditions. A4 owns sufficient release briefs; the lead allocates complete packages and
records execution/commit windows in state.md. F, P4a, P1a, P4b and P0a are
accepted, as are P0b native adapter proof, P1b pure definition inventory and P3a
root composition. P1c's selected reference/package facade is committed and
accepted after focused checks. R6 completed with a precise recipe/provenance blocker;
architect-owned follow-up R7 is committed/accepted with a coherent narrow
exact-version recipe and an excessive offline-plan blocker. R8 is allocated for
finite baseline local/configured-cache metadata and is accepted:12objects local
valid,2missing documentation outputs have a possible NixOS-cache route. It edits
no source and does not establish complete closure availability or online build scope.
R9's one native cache-aware full-candidate dry-run is accepted:9expected builds,
26fetch proposals and no forbidden compiler/bootstrap/kernel/libc build. R10 is
completed as an accepted resource-guarded feasibility failure: imports and
official source hashes passed, but the first binutils patch failed underfuzz0.
No candidate tool or capture was produced. The R11 semantic decision supports
a context-only refresh preserving the deterministic-output flag insertion.
R11's standard source-only batch proves that refresh applies at zero fuzz,
then exposes separate AVR-size and RISC-V sys-dirs patch failures. Neither chain
reached postPatch or produced an output. I4 folds the caused correction/checks
into the logical recipe v2 commit. A4's bounded joint assessment supports two
context-only ports. Accepted R12 now proves all fourteen patches and forwarded
hooks, with BASE-VER 14.3.0 and two source outputs, at logical recipe v3
`fb96b56c270f22e7e36ed959cb2a813653e3c8b5`. Its new offline tool plan contains
exactly the seven candidate constructors plus existing `nuke-refs`, with no
fetches. Full compiler realization, capture and actual candidate adapter proof
are now allocated to I4 as R13 under A4's settled updated brief. It reuses that
plan, checks fresh heavy-phase resources, and permits one monitored tool build
with success-only capture and an exact bounded direct native adapter fixture.
R13 is now accepted as a reconciled compilation failure at libsanitizer's
`sizeof(struct termio)` using current libc headers. Binutils and the build
environment completed; GCC and final outputs/capture remain incomplete. A4's
next bounded decision must also account for the observed missing support-file
setup diagnostics and select a focused compatibility check before another
full compiler attempt. That R14 brief is now allocated to I4: move the legacy
termio size definition into the existing kernel-header unit, handle the proven
optional flags file explicitly, and exercise the real setup/source phases plus
the two affected translation units. No sanitizer removal, version/libc change
or full compiler retry is included. R14's nine focused checks pass, but its
native source-check plan proposes 803 derivations including bootstrap, so the
sole-check guard stopped before realization. The cause needs A4's bounded
retained-evidence assessment; no repeated plan/query or guard widening is
released. No production admission or kernel qualification is implied.
P2a descriptor/producer consumers and P3b ordinary root-module
fixtures are committed and accepted with focused checks. Production
selection/import/export/strict-checker conversion still requires atomic admission.

[G0-G4](design.md#verification-and-admission-gates) cover supported-Nix/genuine
adapter feasibility, strict offline catalogue checks, definition capture,
original-artifact admission, durable recursive cache availability and real
old-boot/new-config forward/reverse qualification. Current 26.05 and planned 26.11
checks bind exact locks and evaluator/daemon versions. Existing released gen1
artifacts/identities and runtime refusal/recovery rules remain protected.

Supported-catalogue conversion and strict validation must land together; no
permissive current fallback hides missing historical data. Original 6.12.48
inputs/artifacts remain unverified. Generic retained-record and public capture
checks have run; native adapter feasibility is in progress. No long kernel/VM
qualification, production deployment or merge has run. The complete intended
implementation must be committed and quick-checked before independent final
review and long integration checks.

## Next

Resolve bounded intent-preserving patch compatibility and batch checks, then newly allocate same-candidate tool construction/capture; release
remaining production selection/export/CI integration from settled A4 contracts
and admitted inputs. Complete quick checks, all intended feature commits and
independent final review before long integration/qualification. Keep historical
support blocked on actual admission data. The session remains open.
