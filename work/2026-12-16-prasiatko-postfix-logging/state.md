---
lifecycle: active
---

# Prasiatko Postfix and central logging

Lead in this chat owns implementation and checks. User owns logger deployment.
Current phase is preparation. No live changes yet. Next check sender dependencies,
recovery, routing and the logger's generated rules.

- [x] Diagnose the repeated errors and compare the two hosts
- [x] Start tracking and register configuration worktree
- [ ] Prepare sender changes and receiver branch
- [ ] Check, commit and review
- [ ] Apply and verify prasiatko changes
- [ ] Build and publish receiver branch for user deployment
- [ ] Verify central receipt after deployment and await merge approval

## Scope and evidence

- Branch 2026-12-16-prasiatko-postfix-logging in worktrees/2026-12-16-prasiatko-postfix-logging/vpsfree-cz-configuration from
  ecffb6037ef481804dcde614f2b7e0c73c3be96c (origin/master).
- No prior session binding. Created a new tracking session without starting
  a duplicate Codex thread. No retained roster, use standalone final review.
- Read-only journal counts through 22:57 CET on Dec 16 showed 474 smtpd
  workers with the same four startup messages. Worker 1160155 subsequently
  accepted a message with three sent deliveries. No authenticated submission
  observed. No test accounts or messages requested.
- postconf and dpkg distinguish Postfix MySQL maps and PAM MySQL from the
  unconfigured Cyrus SQL plugin. rsyslog and journal forwarding are active
  locally. TCP 11514 to 172.16.4.1 timed out from 37.205.15.53 and the live
  receiver firewall lacks this source. TCP reachability after deployment
  remains unverified.
- Worktree registration exists despite the Overcommit post-checkout hook
  reporting missing gems. The project Nix shell installed the gems and the
  hook passed when rerun with git hook run post-checkout.
- See [plan](plan.md). Operational details belong here and in the operator
  handoff. No archived artifacts or service registrations.
