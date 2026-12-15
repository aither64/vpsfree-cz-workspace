---
lifecycle: active
---

# Portal access and first team delivery

- [x] Diagnose the incident and repair the original session manifest.
- [ ] Prove both failure paths and implement focused regressions.
- [ ] Run quick checks and obtain independent review.
- [ ] Verify packages, deploy and verify the live result.
- [ ] Integrate on master, verify remote ancestry and release aitherdev.

The operator opened this separate threadless session with dev-session start
--no-codex. No managed roster is attached. The external lead owns development
and will use the installed standalone review policy. Worktree group and branch
are 2026-12-15-portal-session-and-team-recovery. See portal.yml for the four
initial bases. No machine is held by this session.

User messages in this conversation approved operator work and then requested
“i'd like you to find root causes and fix both issues.” Follow-up direction was
“aitherdev can be deployed using vpsfree-cz-configuration, merge when verify and
release aitherdev.” This covers the fixes and dependent input updates on the
verified default master of codex-web, dev-workspace, the workspace and
vpsfree-cz-configuration. Tracking was then explicitly permitted.

At 18:53:55 CET the affected lead removed plan.md and restored it 59 seconds
later. Adding a redundant plan artifact at 18:55:10 broke session reads and
background enumeration. The operator backed up and restored the prior empty
artifact list under runtime, team and tracking locks. The router returned 200
for the page, file, preview and lead. The same lead continued work.

The first assignment hit a settings timeout during idle shutdown. Four retries
failed at thread/read. Native history and queue contained no architect work.
Subsequent probes reached all other members. Avoid replay, roster changes or
an uncoordinated daemon restart. Check the existing unstarted member proof
and its call paths next. A configuration post-checkout hook lacked gems in the
ambient environment. Use its Nix shell to verify hooks before committing.
