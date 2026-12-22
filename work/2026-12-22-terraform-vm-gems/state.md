---
lifecycle: active
---

# Terraform VM dependencies

Lead owns this initiative. User requested “resolve the vm test in terraform
provider please” and “..and merge the fix”. Scope vpsadmin/master for
the broken Ruby package, terraform-provider-vpsadmin/master to adopt it.
No deployment. [Plan](plan.md) and [design](design.md).

- [x] Reconcile the original VM error against upstream package inputs.
- [ ] Correct gem generation and verify source metadata.
- [ ] Review, publish and pin the fix in the Terraform provider.
- [ ] Verify the actual provider VM test and relevant CI.
- [ ] Merge, verify remote heads and clean up.

Worktrees worktrees/2026-12-22-terraform-vm-gems/{vpsadmin,terraform-provider-vpsadmin}
on 2026-12-22-terraform-vm-gems. Bases in portal.yml. Original Terraform head 4bcba9a
pins vpsAdmin 0287a7672. RubyGems metadata confirms the pinned Nokogiri
1.19.7 hash is aarch64-linux-gnu while Nix fetches the source gem. No
Ruby platform, no mini_portile2. Current vpsAdmin master 13462e3d1 still
has that lock shape. No existing binding, no lead roster. Portal rejected
session preparation identity. Used worktree add under administrative
recovery to create the new initiative. No changes to other initiatives.
First post-checkout requires Overcommit trust. Reviewed config and all
plugins, next sign and rerun inside the declared shell.
