# Scope forward-only updates to selected inputs

Keep a manual Nixpkgs commit ahead of a channel until the channel catches up.
Allow the selected upstream to change its own dependencies. Apply the same
scope when checking the final committed lock. See [design](design.md).

Update confctl, then all workspace users of the pinned tool. Five CI workflows
and two configurations pin 404450c. Merge each verified revision into its
remote default, confctl first. Preserve the existing daily schedules, manual
set behavior and deployment selections. No release or node deployment.
Old and new jobs can run independently. Revert each consumer's tool selection
and matching final invocation together to roll back. No on-disk, API, database,
generation or protocol migrations. Maintain the operator guide and man page
in confctl. Verify CLI behavior and every consumer's selected input set,
package identity, workflow syntax, hooks and applicable CI.
