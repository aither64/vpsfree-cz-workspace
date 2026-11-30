---
lifecycle: active
---

# 2026-11-30-vps-deployment-test-split

## Status

- Phase: implementation preparation. Session identity and saved roster reverified.
- User authorized implementation: "proceed with implementation" in this conversation.
  No default-branch integration or deployment approval supplied.

## Phases

- [x] Revised recommendation: create/reinstall and first-start configuration
- [x] Implementation plan prepared and reconciled with design owner
- [ ] Implementation (authorized; initial checkpoint and dispatch in progress)
- [ ] Quick checks and independent final review (after implementation)
- [ ] Integration verification (after review)
- [ ] Deployment/usability (assess applicability; no deployment planned)

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Revised split/coverage proposal in [design.md](design.md) | architect0 | Short names; each format covers create and reinstall through first-start configuration, fresh effect assertions; standalone checks secondary | Accepted; brief and completion report meet corrected scope |
| Implementation sequence in design brief | architect0 | Ordered package, dependencies/file scope, acceptance/check order and NixOS gate from existing evidence | Accepted; incorporated in plan.md |
| Complete test split and format/lifecycle coverage | implementer0 | Accepted plan/design; quick checks, commits, source/history evidence and review fixes | Selected; capacity/dispatch pending initial tracking checkpoint |

## Next actions

- Commit the initial ordinary tracking checkpoint, dispatch implementer0 and
  accept the resulting implementation/quick-check evidence before final review.

## Documentation

- Proposal belongs in session planning records; no supported product behavior
  has changed, so no project documentation edit is needed this turn.
- [Design and source evidence](design.md) revised and accepted for the user's
  required create/reinstall first-start coverage. Source inspection remains
  reusable; no automatic change review applies to this planning-only deliverable.

## Repositories

- No session project worktrees or feature branches created.

## Commands run

## Results

- No tests/builds/deployment run; proposal only.
- Architect checkpoint: source revision
  `31586a347d3d99ef75c0fc980b5a8633058f80c1` accepts six user-data formats:
  script, cloudinit_config, cloudinit_script, nixos_configuration,
  nixos_flake_configuration and nixos_flake_uri. Existing combined coverage
  checks key count and script staging, not user-data execution. NixOS needs a
  dedicated fixture and apply-path assessment, detailed in the accepted brief.
- Source report: Debian template id=1 enables script and cloud-init. Recommend
  independent `#script`, `#cloudinit-config`, `#cloudinit-script`, plus conditional
  `#nixos-configuration`, `#nixos-flake-configuration`, `#nixos-flake-uri` scripts.
  Each contains isolated create/reinstall cases; `#nixos-*` selects all NixOS formats.
  `#*` selects all scripts; a bare multi-script name requires choosing a script.
- Acceptance samples: existing combined test preserves exact-key count of one,
  standalone transaction handles and script wrapper/payload checks.
  `libnodectld/lib/nodectld/vps_user_data/nixos.rb` confirms file staging for
  configuration/flake configuration and no-op standalone deploy for flake URI;
  apply runs nixos-rebuild switch. No runtime success is claimed.
- User correction: use `vps/public-key` and `vps/user-data`; user data must be
  supplied at create/reinstall and configure on first start. Prior deploy/restart
  emphasis is superseded; standalone checks remain secondary.
- Revised brief accepted after inspection: fresh exact effects after reinstall,
  no manual execution/reset/repair boot, preserved existing combined reinstall
  assertions, independently runnable format scripts. Renaming requires retaining
  `vps-basic` explicitly in CI tags. Runtime feasibility remains unverified.
- Implementation plan prepared with one future implementer, six ordered steps,
  bounded NixOS fixture decision, exact file/acceptance boundaries and mandatory
  quick-check -> independent review -> long integration order. Architect's
  package sequence accepted from design.md; no further source investigation needed.

## Open questions

## Cleanup
