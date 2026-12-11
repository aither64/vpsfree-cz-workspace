---
lifecycle: active
---

# Explicit Daybreak and the Numtide Codex update

The user authorized the portion covering explicit worker selection and the Codex
upgrade. The existing site fallback targets a deprecated alias and is outside
this implementation. See [design.md](design.md) and [plan.md](plan.md).

- [x] Created and registered four isolated worktrees on the initiative branch.
- [x] Verified the unchanged Numtide 0.175.0 binary, its 18 signed closure paths
  and substitution with builds disabled. The native hash is
  `27c5550bc39d2f4a424cc5ab9220392c2e54bca4f0ebe56dc06b9fe802e87b59`.
  Evidence and temporary roots are under native-cache/ and gcroots/.
- [x] Verified the generated protocol schemas against both clients, the utility
  config restrictions and the identical derived Luna catalog.
- [ ] Implementation, focused checks, publication of dependency branches.
- [ ] Independent final review and native integration.
- [ ] Rollout and live worker acceptance.

The conversation created this initiative. The CLI has no retained lead thread or
team roster. The lead owns implementation. Worktree registration installed the
configuration hooks using its Nix development environment. The stable [session
page](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-daybreak-codex-update/)
lists the repositories. No product deployment or merge has been performed.

## Candidate verification

Published the client and runtime feature branches and generated both consumer
pins. The [review packet](review-packet.md) lists the commits and focused
verification. Combined deployment-contract validation passed. Independent
review precedes packaged and native acceptance.
