# NixOS and nixpkgs 26.11 workspace audit

## Goal

Audit the workspace projects for active NixOS and nixpkgs 26.05 dependencies
and move applicable pins to 26.11. Create a reusable workspace skill for
future NixOS and nixpkgs release updates and ports.

The user identified vpsfree-cz-configuration, vpsadminos-org-configuration,
vpsAdmin and vpsAdminOS as previously handled ports. Use their existing
porting instructions and current source to verify status. Keep the port and
channel work in those projects read-only. Treat their current channel
selections and scope as deployment constraints on other updates.

Correct the recurring KB launcher admission error. Trace the source of the
blanket sparse-growth estimate, base capacity on the campaign and evidenced
concurrent reservations, and fix any real excess in the owning verifier or
launcher. Requalify the disposable smoke against the corrected accounting.

The user resumed the initiative to investigate the vpsAdminOS shutdown
stall in the full managed-page KVM suite. Localize the stalled osctld
operation and make a targeted correction if supported by the evidence.
This authorization covers the shutdown dependency. The completed release
ports remain outside implementation scope.

## Scope and approach

Inventory the coordination workspace and the canonical repository defaults.
Inspect flake URLs, effective locked sources including indirect or ref-less
pins, channel definitions, CI and other active version selectors. Consult
existing 26.11 upgrade work as read-only reference. Record the projects that
need changes and their dependency order once the audit identifies them.

## Compatibility and delivery

Preserve existing NixOS state versions, historical records and supported
rollback and compatibility paths. Use the owning repository's lock and
channel tooling. Identify build, runtime, mixed-version and rollback impact
before release-track changes. Prepare and publish feature branches under the
workspace procedure. Default-branch integration requires separate approval.

## Verification and documentation

Compare intended and effective input revisions and inspect lock diffs for
unrelated churn. Run proportionate project-native checks and record exact
tested heads. Keep the per-project inventory and deployment applicability in
this session. Update owning project guidance where active instructions change.
Qualify any shutdown correction with the full unmodified managed-page
KVM suite and ordinary guest shutdown. Keep the six-container workload
and stock timeout as the basis for investigating the regression.
