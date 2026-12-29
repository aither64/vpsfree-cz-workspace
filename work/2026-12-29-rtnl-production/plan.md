# Align vpsAdminOS and stream RTNL diagnostics in production

The operator plans to deploy the nodes. Match the production, staging and
os-staging OS revisions to the latest published vpsAdminOS staging head
through confctl. Only the vpsfree-cz-configuration inputs are in scope.
Leave each channel's nixpkgs and update policy alone.

This is a bounded dependency update. Existing common node settings opt into
diagnostics and the new OS defaults to 250 ms live samples. Verify this in
each generated service, with 30 s capture, 300 s cooldown, all holders, load
policy on and RTNL restart gate off. Keep the existing policy and defaults
if they already achieve that behavior. No corrective actions or deployment.

The host packages travel together per node. The extra observations are
optional JSON logs and no schema or state migration is expected. Older nodes
continue to report what their version supports during rollout. Operators can
return to a previous generation to roll back. Check the kernel choices since
the OS retired 6.12.119. Review the exact lock diff and history, evaluate
consumer revisions and node assertions, and check daemon and collector
outputs. Whole image evaluation can require the private initrd key.

See the configuration README for channel management and vpsAdminOS
docs/os/oomd.md for the diagnostic contract. No new operational interface.
Keep verification and integration status here for the operator.
