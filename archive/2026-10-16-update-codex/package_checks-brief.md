# Verification utility operation

Read /home/aither/.codex/skills/dev-session-monitor/SKILL.md. Fresh catalog
verification watcher: GPT-6 Luna/low. This is one related release-check batch.
No nested agents, project/tracking edits, diagnosis, retries, approvals or deploy.

Run once from /home/aither/workspace/ai/vpsfree.cz:

```
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-10-16-update-codex/check-packages.sh
```

Complete stdout/stderr must be at absolute path
/home/aither/workspace/ai/vpsfree.cz/work/2026-10-16-update-codex/package-checks.log
and numeric exit at the sibling package-checks.status. Preserve command status.
The script stops at the first error; do not retry or change the commands.
Current final heads: runtime 24588400c46bcb171905d4e1cc261fda4907c8b0,
workspace d9dd19344b14efb6eb33bc7d3142aad9ad89fbbf, configuration
2d7306f895f9069b0d173fa6486a57b9036d024e, cweb
a0561fad8decb794117f8959fa2dd629547c5ba7. Independent review and native
namespace/protocol checks passed. The script builds packages/checks, executes
disposable NixOS VMs and synthetic state probes, then builds aitherdev without
activation. It must not deploy, reboot the real host or register a workspace.

Escalate any unexpected LOCAL Linux kernel compilation and stop only this owned
batch if it occurs; cancellation is authorized for that condition. A cache
substitution is fine. No generic silence timeout. Keep ownership until the run
finishes or the parent accepts an escalation. Return concise pass/fail/incomplete,
exit, exact identities/command, elapsed time, absolute artifacts and bounded
failure excerpt. Never dump full logs into the conversation.
