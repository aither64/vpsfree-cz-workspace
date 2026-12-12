# Final review packet

Initiative: 2026-10-15-aitherdev-disk-retention. Read plan.md, design.md and state.md
in this directory. Review all four lanes (general, architecture, scope, risk)
under /home/aither/.codex/skills/mandatory-change-review/SKILL.md.

Outcome: free and bound aitherdev disk growth. Seven-day Nix/profile and terminal
test retention; immediate collection of finished coordination payloads; unused
preparation expiry after seven days. Preserve live work, local changes, holds,
uncertain recovery, shared references, receipts, immutable metadata and branches.
Dry-run remains default. User authorized implementation and autonomous aitherdev
deployment, not default-branch integration. Old .osvm-qemu data and active
confctl-rewrite temporary fixtures are outside cleanup scope. Ad hoc private KB
campaigns are manual retirement, not a new framework.

Risk: high (destructive host operations, persisted retention metadata, mixed
package generations and deployment). Local host operator is trusted; preserve
ordinary concurrency/mistake/recovery safeguards, not hostile-local-operator
protection. No database migrations, ledger schema changes, or immutable artifact
format changes. New schema-1 retention.json is additive bookkeeping ignored by
older readers. Deleted disposable payloads cannot be restored by rollback.

Independent reviewer fallback: no retained team roster (native team list
confirmed roster:null). Installed catalog 437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd
selects lead_reviewed/reviewer, gpt-6-astra/xhigh, read-only. Read its native
share/dev-workspace/agent-teams/lead_reviewed/reviewer-xhigh.toml.

Commit split: one runtime behavior/tests/docs commit; configuration host
helper/tests/wiring/docs commit plus separate generated channel pin; workspace
owner cleanup instructions plus separate nested URL/lock pin. Tests/docs explain
and verify their owning behavior. Prior runtime amendments are not separate
branch commits. Three development configuration pin updates have been consolidated
into one generated final update; no intermediate revision was deployed or required
by a supported consumer. Workspace pin is also a single final update.
No obsolete approaches or transitional migrations are intended to remain.

Owning reusable provider: dev-workspace Engine/Collector and host CLI. Consumers
include session CLI, scheduler and integration driver; vpsfree-dev-workspace
extension consumes generic packaging, and workspace/configuration pin the same
runtime revision. Extension 767dfd587e346168e1443e65ccdb67ce748f3fe3 and all
unrelated lock nodes/follows paths remain unchanged. Host helper is site-owned
in aitherdev configuration and exposed system-wide plus ~/bin compatibility link.

Docs: runtime docs/coordination.md and docs/coordination-operations.md own the
collection contract/CLI/recovery; configuration docs/operations/aitherdev-disk-retention.md
linked by README owns host policy/operations; workspace verification procedure
explains creator cleanup obligations. Session records retain individual rollout
evidence.

Quick verification: 11 Python filesystem/profile tests; 14 GC tests/55 assertions;
2 existing coordination regressions/12 assertions; packaged-host fixture regression
1 test/3 assertions; workspace instruction suite 8 tests/144 assertions; composed
deployment contract passes at final runtime 11f5124a4a57a58d552314df866453b97eed394a.
Configuration Overcommit hooks pass. Old CI found omitted GC module in the packaged
layout fixture, fixed and directly tested. Superseded CI cancellation is denied
by token permissions; use current-head results only. Longer checks follow review.

Deployment: system configuration before application profile, same machine
reservation via native coordination. Another initiative holds aitherdev in
deployed_review; do not bypass it. Profile application stays in user profile.
No fleet/kernel change.

Please inspect full branch histories and final diffs, consumer contracts and
destructive/concurrent behavior directly. Explicitly conclude whole-branch history,
repeated-pin consolidation and migration lineage (no migrations). Report findings
with severity and file/line evidence; do not edit source or spawn agents.

## dev-workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-15-aitherdev-disk-retention/dev-workspace
Base: 832d9f1a6a21337dd44063ddf39f7a88cfc95450
Head: 11f5124a4a57a58d552314df866453b97eed394a

```
11f5124a4a57a58d552314df866453b97eed394a coordination: collect retired preparation payloads
```

Final diff: dev-workspace-final.diff

## vpsfree-cz-configuration

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-15-aitherdev-disk-retention/vpsfree-cz-configuration
Base: 130c22480fab70ac9b0d175df875d01f2c03d696
Head: 9c80c4b321a92ccd8d4e39cd1bc63731c92a56cf

```
9c80c4b321a92ccd8d4e39cd1bc63731c92a56cf inputs: set devWorkspace to 11f5124a
a2ebcf04455d53f99da59843007be2796a424cc3 aitherdev: manage disk cleanup with seven-day retention
```

Final diff: vpsfree-cz-configuration-final.diff

## workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-15-aitherdev-disk-retention/workspace
Base: 72511fb2600dee17b4afcc904ebed3ac18b56b02
Head: b839999d43ba9f64abd6f4ce7ef681d0643efd12

```
b839999d43ba9f64abd6f4ce7ef681d0643efd12 inputs: select runtime with coordination payload retention
109c8949d94ac93c4f33e6323ba346f122bcf515 verification: require retirement of disposable test data
```

Final diff: workspace-final.diff

