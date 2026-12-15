---
lifecycle: active
---

# Daybreak with a pending model

Phase: implementation. Owner: external lead in a newly created threadless
session. No retained team. Next: shared client and portal tests, then pins.
No machine held. [Plan](plan.md) and [design](design.md).

- [x] Diagnose the held lead. Native settings retain the old model while
  the portal has saved the supported replacement. No input sent.
- [ ] Implementation and quick checks
- [ ] Independent final review and package/CI verification
- [ ] Deployment, integration proof and release

User authorization in the follow-up after the initial untracked diagnosis:
“you can track it now.  aitherdev can be deployed using vpsfree-cz-configuration. merge it when verified and release aitherdev.”
Scope is the Daybreak fix and its required pins on master for the four
registered repositories. No unrelated upgrade or session change.

Worktrees and branches use 2026-12-15-daybreak-pending-model. Initial bases
are codex-web aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2, dev-workspace
4bb4ce70bfe7b843c4151c2c34383278923f11e7, configuration
c7ca2ec0c78f14b5feeec5fde6e065b7e8413851 and workspace
de11be7e3a841c1ab2f1c15153c51296501022f9. The first two refs were
created in this conversation before tracking was requested. Registration
preserves the existing refs. The configuration checkout hook lacked gems
in the outer shell. Use its Nix development environment for hooks.
