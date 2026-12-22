---
lifecycle: active
---

# Direct forward-only checks

Lead owns this threadless initiative. Original request applies the policy
only to refs touched by confctl. Follow-up approval in this chat is
“ok, then please update confctl in all its consumers in the workspace...
and merge it all”. This covers confctl and all seven consumer defaults
listed below. No deployment. See [plan](plan.md) and [brief](design.md).

- [x] Inventory consumers and verify existing behavior.
- [ ] Implement selected input checks and regression coverage.
- [ ] Update seven consumers, check exact pins and workflow scope.
- [ ] Independent review, complete tests, publish and check CI.
- [ ] Integrate, verify each default and release temporary resources.

Use worktrees/2026-12-22-confctl-forward-only/<repository> and branch
2026-12-22-confctl-forward-only. Target master for confctl, haveapi,
terraform-provider-vpsadmin, vpsf-status, vpsfree-irc-bot,
vpsadminos-org-configuration and vpsfree-cz-configuration. Target staging
for vpsadminos. See portal.yml for initial bases. Current confctl base
404450cc62dbdf13a6ab99de7e9d7f4ba15332ad. Workspace inventory found five
CI package references and two root flake inputs. No confctl channel
owns either direct input. No other consumable pins found.

dev-session current unbound. New isolated session under administrative
recovery after invalid portal session preparation identity. Worktree add
registered this initiative, no team or retained lead. Initial confctl
post-checkout found stale Overcommit signature. Inspected configuration
and plugin, ran bundle check, signed and reran the hook in nix develop.
