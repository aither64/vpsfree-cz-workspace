# Restore the Terraform provider VM test

Fix vpsAdmin's packaged API gem metadata at the generator, then advance
only the provider's vpsadmin flake input. Keep the provider workflow and
its pinned OS, assertions and resource budget intact. The user requested
the fix and its merge. No deployment, gem release, application version bump,
provider behavior change or production configuration change.

Review the generated source dependencies and hashes, the next scheduled
refresh and the package build. Run the existing Terraform workflows VM
test on the actual pin. Check both remotes before sequential fast-forwards
to master. Reverting the provider lock returns to the previous broken test
fixture. Existing systems, databases, protocols, APIs and Terraform state
are unaffected. See [design](design.md) and [state](state.md).
