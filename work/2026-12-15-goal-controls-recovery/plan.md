# Restore goal controls after a held conversation becomes active

The user reported a blocked goal with only Close in its dialog. They subsequently
authorized tracking, a fix, deployment to aitherdev using vpsfree-cz-configuration,
merge after verification and release. Keep the affected conversation read-only.

Fix the portal in dev-workspace and pin that one published revision in the
workspace and configuration. Use the existing goal controls and recovery path.
Reproduce held → active in one page, check the normal and unsupported cases,
and keep backend mutation checks and explicit Resume semantics intact. No
protocol, persisted data, policy, budget or native Codex changes are intended.

Review all three committed branches after focused tests. Check the package,
the composed inputs, the host and the browser. Activate the matching host and
profile under a machine claim, verify service and conversation continuity, then
integrate master and release after verifying remote ancestry. Recover a failed
switch through its journal. Existing tabs may need one reload to pick up the fix.

The current behavior belongs in dev-workspace/docs/workspace-portal.md and
recovery details in docs/dev-sessions.md. Retain the incident evidence here.
