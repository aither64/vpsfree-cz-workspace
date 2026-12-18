---
lifecycle: active
---

# node24.prg packet loss

Lead investigating inbound packet loss. No blocking access issues. Next verify
the timing of the worst loss against the candidate VPS and confirm recovery.
This is a separate coordination-only session created with dev-session start
--no-codex after dev-session current found no binding. No retained lead thread
or team roster. No project worktrees or deployment.

- [x] Read the production monitoring and log reader guides in the configuration
  repository at origin/master. Check the Prague logger and both monitors.
- [x] Identify the affected interface and compare per-VPS traffic directions.
- [ ] Verify timing, scope, possible attribution and latest state.

Mon1 showed drops on teng1 and missed host pings. Mon2 runs on node24 in the
configuration inventory. The central log contains an NFS timeout at 11:06:40
CET. A large incoming traffic spike for VPS 28664 aligns with the severe drops.
Check raw samples for the preceding smaller event and the end of the burst.
No production mutations or local cleanup required.
