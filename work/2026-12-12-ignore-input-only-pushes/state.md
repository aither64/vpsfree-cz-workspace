---
lifecycle: active
---

# Silence input-only GitHub pushes in #vpsfree

## Phase

- [x] Investigate the existing bot, site settings, confctl and example commits.
- [x] Prepare the [implementation plan](plan.md) and [technical design](design.md).
- [ ] Implement the bot filter and site rule. Assess every repository monitored in `#vpsfree`.
- [ ] Verify and independently review the changes when implemented.
- [ ] Deploy and verify the site rule when authorized.

## Handoff

- The recommended filter matches modifications to the configured path
  in every original commit of an ordinary branch push. All three example
  commits modified only root `flake.lock`.
- `architect0` owns the design and is checking the other repositories on
  the channel. The bot contract is ready for implementation. The site
  change depends on the repository assessment and the published bot revision.
- The IRC logs omit the original GitHub payloads. Validate with signed
  webhook fixtures before any rollout. Deliveries with insufficient evidence
  follow the existing notification rules.
- Planning used read-only Git inspection of `vpsfree-irc-bot`,
  `vpsfree-cz-configuration` and `confctl`.
