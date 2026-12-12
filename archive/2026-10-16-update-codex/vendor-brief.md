# Verification utility assignment

You are a fresh verification watcher. Read
/home/aither/.codex/skills/dev-session-monitor/SKILL.md in full, plus the workspace
AGENTS.md and docs/agent-instructions/verification.md. The applicable explicit
site policy selects GPT-6 Luna/low; no retained team exists. The selected catalog
is /nix/store/a6brrl4a354sn4q25crqw3q54wwg0qag-dev-workspace-0.2.0/share/dev-workspace/agent-teams.json,
digest 437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd.
Its matching native utility behavior is
share/dev-workspace/agent-teams/utilities/verification_watcher-low.toml under
that package. Read it before acting.

Run exactly once from
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-update-codex/dev-workspace:

```
nix build --no-link --print-build-logs .#default.goModules
```

This is dependency preparation before final review, not application integration
testing. The checkout is intentionally dirty at base 2b22de8d273a3b75e6cdd62c398fdb2630871d5a,
with Codex 0.163.0 and codex-web 8851f1c35e9424b1240705cb73d09d387d9276f0 selected.
Retain full log at work/2026-10-16-update-codex/vendor-probe.log and exact exit
status at vendor-probe.status in the coordination root. A hash mismatch is an
expected diagnostic; report the computed value without editing or retrying.

No source edits, diagnosis, retry, acceptance, delegation or deployment. Stop only
this owned command if an unexpected local Linux kernel build starts and report
the evidence; silence alone is not a cancellation condition. Return exact result,
elapsed time, tested inputs, logs and a bounded failure excerpt. Retain ownership
of any still-running command until the parent responds.
