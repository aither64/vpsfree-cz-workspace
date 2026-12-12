# Refreshed deployment review

Session: 2026-10-17-team-delegation. Root /home/aither/workspace/ai/vpsfree.cz.
Registered worktrees are worktrees/2026-10-17-team-delegation/{dev-workspace,workspace,vpsfree-cz-configuration}.

Read plan.md, design.md, original review-packet.md, review-report.md and
review-remediation.md. Implementation was independently reviewed and both findings
fixed under the narrow-fix procedure. This refresh incorporates later substantive
coordinator/default changes, so lead did not infer certified-equivalence reuse.
Review all four lanes under mandatory-change-review; risk High for persisted
creation receipts, deployment and mixed-generation coordination.

Exact refreshed ranges:
- runtime 27ffc685e2c8de02ebb689f6cecc2e7137f28e49..c38ab3568d260817bd99e93b65887efa46fd6da5
- workspace 39b9ce5285d09668f03d2bf765ab9c7d93ca142a..59449dfbee40ff1f11397f7068ade3c570a36065
- configuration 3ae43f560ec7c0e6400322a5777118232dcdb26b..976c7ca4ad7140a83146f0642c2b1b20bdae7c49

Complete commit lists, final diffs and original-to-refreshed range-diffs are in
refresh-PROJECT.series.txt, refresh-PROJECT.diff and refresh-PROJECT.range-diff.txt.
Runtime clean rebase preserves ordered patches exactly. Workspace replays the
site-policy commit over current master and regenerates one final nested pin;
its old initial tracking is already on master. Configuration's old generated pin
was replaced with one confctl-generated pin above current master. No feature
revision has been deployed/merged/released; original refs remain published by SHA
and in recorded evidence. No migration exists in these feature ranges. Catalog
schema 4 is deployed supported behavior, schema 5 is this unmerged feature.
No obsolete implementation, fixups or repeated pin streams are intended to remain.

Consumers: generic runtime owns schema/count expansion, fresh acceptance size and
saved receipt validation; unchanged extension 767dfd5 passes teamConfig; workspace
owns site lineup/prompts and nested runtime pin; configuration selects the same
host-module runtime separately. No DB, external protocol/client or node rollout.
New selections only. Saved rosters/prompts/selection retries stay unchanged.
Forward-only recovery after new repeated-role creation records remains explicit.

Documentation: runtime docs/dev-sessions.md, docs/workspace-portal.md and
libexec/codex-lead-policy; workspace AGENTS.md, docs/agent-teams.md and
config/agent-teams.nix. Operations are configuration's
 docs/operations/workspace-coordination-aitherdev.md and installed coordinator
guides; rollout.md keeps this rollout separate. Check placement and actual facts.

Quick verification passed on committed refreshed heads: focused Go catalog,
teamruntime, policy and web tests; Ruby selection/journal tests; workspace
instructions 9 tests/152 assertions; whitespace for all ranges; paired deployment
checker. Logs refresh-quick-go.log and refresh-quick-ruby.log. Configuration
pre-commit and commit-msg hooks passed; generated changelog is retained. Extension
and unrelated locked identities/follows are unchanged. Longer checks will run
after this review; old results cannot be reused without exact derivation receipts.

Authorization is deployment only, system then user application under one
vpsfree:aitherdev reservation, no reboot. No default-branch integration, team
modification, lifecycle cleanup, or foreign reservation manipulation. Individual
coordinator jobs are required because the installed integration driver creates
merge approvals in every mode. User acceptance requires a new Full-team workflow
and independent assignments to implementer0 and implementer1 after activation.

Original-head GitHub CI failed in an unchanged profile-switch 200ms timing test;
full local packaged suite and isolated 100-repeat diagnostic passed. Token could
not rerun CI. Preserve that limitation. Refreshed-head CI 39056608299 is separate.

Reviewer selection: no retained roster/reviewer. Installed catalog digest
437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd defaults to
lead_reviewed, reviewer GPT-6 Astra/xhigh, read-only. External original reviewer
identity /root/final_review is unavailable in this managed conversation, so fresh
standalone review uses the same installed settings without changing the roster.
Write report to work/2026-10-17-team-delegation/refresh-review-report.md only.
Explicitly conclude whole-history, repeated streams and migration lineage, and
report actual findings/gaps rather than confirming the packet's conclusions.

The preexisting owned handoff tracking commit 39b9ce52 was published to shared
master (tracking/evidence only; no feature integration), then workspace replayed
its same two patches over it. The exact final workspace range above replaces
the initial refresh range; runtime/configuration unchanged.

Reviewer identified reversed workspace commit ordering. Lead reordered the same
two patches: compatible runtime pin first (8a110682), then schema-5 site policy
(59449dfb). Final tree is byte-identical to 72c0a1b9; no functional edit.
