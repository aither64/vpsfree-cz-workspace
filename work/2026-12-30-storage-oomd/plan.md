# Keep RTNL monitoring on storage nodes

Disable osctl-oomd and its on-demand rtnl-hold captures for storage nodes.
Keep the standalone rtnl-watchdog and its monitoring, including the normal
probe records, enabled. Preserve current hypervisor protection and diagnostics.

The configuration owner is vpsfree-cz-configuration. Use the existing node
role in cluster/cz.vpsfree/nodes/common/all.nix to limit the entire oomd
configuration to hypervisors. The standalone service is configured separately.
The storage role currently has one consumer, backuper2.prg. A role edit
requires no schema, OS, API, pin or protocol change. Nodes may switch or roll
back independently to the previous generation. No deployment, integration or
logging policy change requested.

Check the inherited roles and effective settings, run Nixfmt and hooks, review
the committed branch and build the storage host with confctl. Check a
representative hypervisor and compare impact across the node inventory.
Publish a feature branch. Operator evidence belongs in state.md. Existing
vpsAdminOS watchdog and oomd references describe the unchanged service
semantics. No product documentation change is expected.
