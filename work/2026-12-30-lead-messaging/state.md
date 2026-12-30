---
lifecycle: active
---
# Lead messaging

Solo lead. No thread binding or Tasks. Both shell-only starts refused
invalid portal preparation identity. Using separate administrative tracking
without touching existing preparation records. Shared master has divergent
tracking and upstream code, so integrate upstream features on clean targets.
Branch 2026-12-30-lead-messaging in worktrees/2026-12-30-lead-messaging.
- [x] Confirm missing bilateral communication.
- [ ] Design, implement, verify and review.
- [ ] Publish and roll out within authorization.
User reply call_3bd04451295c4e44ab4816e6a16ddf03 approves deployment
and master merges of dev-workspace, workspace and vpsfree-cz-configuration
after verification. Runtime base e988f8488. No retained team.
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-lead-messaging/)

- [x] Design and first implementation. Checks in checks/test1.log.
  Workspace and configuration consumers registered from e49bfee3b and
  edd8cbe38. Restored matching configuration gems and ran post-checkout
  after the first invocation lacked the bundle.
- [ ] Verify paired CLI and launch package compatibility, review and deploy.
- [ ] User approval call_168e319080fb431e952e08324b62c8da,
  “Create, test both pairs and archive all three”, covers only disposable
  2026-12-30-msg-solo with 2026-12-30-msg-team and 2026-12-30-msg-solo with
  2026-12-30-msg-codex on Aitherdev. No other user sessions or pairs.

- [x] Implementation and quick checks. Review found recipient policy,
  handoff, withdrawal, envelope size, origin and discovery issues. Revised
  the transport to use composer checks and keep old envelopes. Settings
  withdrawal ignores peer availability, transcript polls skip discovery.
  The paired MCP tool is snajpagent_communication to avoid colliding with
  the older reporting tool. Tests in checks/test2.log and checks/focused.
- [ ] Rereview revision 6bff3c5eb with refreshed pins. CI 52787889364.
  Aitherdev inventory now includes the approved ct-top successor. Verified
  ten preserved native IDs in checks/ct-live-proof. Use the existing
  administrative viewer switch while keeping the installed profile.
