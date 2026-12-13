# 2026-12-13-nixos-26-11-upgrade

## Goal

i'd like you to port vpsadminos-org-configuration to nixos-26.11, i.e. update its systems from 26.05 to 26.11.

- update confctl input to latest master
- update vpsadminos input to current staging
- remove martyet's ssh key from all vpsadminos systems
- deploy it all through builder.int.vpsadminos.org, you have ssh access to it. deploy the builder first, then all targets one by one. use `confctl deploy --reboot <machine> boot`
- when done and all services are running, merge it

## Affected repository

[vpsadminos-org-configuration](https://github.com/vpsfreecz/vpsadminos-org-configuration)
owns the deployment. Confctl and vpsAdminOS supply upstream inputs.

## Compatibility and verification

[Design](design.md) records the package boundaries, compatibility and quick
checks. [Rollout](rollout.md) records live baselines and recovery for this
deployment. The thirteen configured targets stay independently deployable.
Keep existing state versions and workload configuration, and verify 26.11
and role-specific service health after reboot.

## Delivery sequence

1. Confirm upstream pins, the 26.11 configuration changes, and target inventory.
   Use the repository's channel tooling and a feature branch based on master.
2. Commit the upgrade and key removal, run configuration evaluations and
   required hooks, and obtain independent final review.
3. Build the systems on the builder. Record current boot generations, SSH access,
   workload baselines, and recovery prerequisites before activation. Deploy the
   builder first, verify it is healthy and can reach the targets, then deploy one
   remaining machine at a time using `confctl deploy --reboot <machine> boot`.
4. Verify each system's running closure, SSH and workload health after reboot.
   Review the full fleet before fast-forwarding master and verifying the remote.
   Retain production machine ownership until live state and merge proof settle.

## Integration authorization

The initial user request names `vpsadminos-org-configuration` and says
“when done and all services are running, merge it.” Remote HEAD resolves to
`refs/heads/master`. Integration is conditional on successful fleet deployment
and health verification.

## Post-rollout generation maintenance

The user additionally asked to run `confctl generation rotate -lr --gc`
across the entire configuration after the upgrade. Once every host is
verified and the configuration is merged, run it from the pinned
deployment checkout on the builder under existing machine ownership.
Verify exact target selection, retention of active profiles, actual
rotation and GC outcomes, any expected misses, and health after the
operation before releasing the machines.
