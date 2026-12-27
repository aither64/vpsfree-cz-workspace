---
lifecycle: active
---
# Chat failures and restart repair

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-27-chat-failure-details/)

Solo, threadless recovery initiative. No current identity, Tasks tool or roster.
The worktree registrations and bases are in portal.yml. The shared checkout
has unrelated divergence. Use isolated targets for master integration.
The user approved Aitherdev deployment and verified master merges for
dev-workspace, workspace and vpsfree-cz-configuration for chat errors in
call_8866c69cecb1442a9f8846cb80907522 and explicitly included the restart
repair in call_3530d8a2171249ee85fc8f04cb2e4be3. The operator separately
asked to complete the affected update.

- [x] Check native failure recording and retry decisions.
- [ ] Reproduce pre-stop failure and design a compatible repair.
- [ ] Implement and check the update and chat behavior.
- [ ] Verify both pins and review complete ranges.
- [ ] Run integration, build, deploy and verify the requested update.
- [ ] Integrate, release claims and confirm CI.

Inspected native source, installed deployment and read-only state. Managed
private diagnostics retain a class and sometimes an HTTP status. There is
already conditional retry with backoff before the turn closes. Do not send
a new turn on an ambiguous provider failure. No runtime changes so far.
Re-ran the checkout hook with the configured host Nix shell after initial
gem discovery failed. Bundle, Overcommit and channel lookup passed.
