# Final reporting and stale-catalog repair review packet

Outcome: preserve Full-team delegation/two implementers, repair actual host-side
member reporting, and remove the demonstrated stale-catalog preparation loop.
Current user authorizes deployment and conditional ff-only SSH integration only
after checks/review and actual deployed reporting pass. Scope: dev-workspace,
coordination workspace and vpsfree-cz-configuration master, in that order.
Same owner/reservation remains held. No merge approvals/jobs for this work exist.
No source, refs, rosters or ownership mutations are assigned to the reviewer.

High risk; all four lanes: general, architecture/repetition, scope/proportionality,
risk/compatibility. Same independent /root/refresh_review, native thread
01a14b10-0cbd-7760-aeff-8e27f5b7d7e7, Astra/xhigh, matches installed default team
review-purpose policy. Native identity/settings evidence is retained in
reporting-reviewer-native-settings.json. Roster remains null. Read applicable
full guidance/lane references; perform directly without nested agents.

## Complete final ranges

### dev-workspace

Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-team-delegation/dev-workspace

`27ffc685e2c8de02ebb689f6cecc2e7137f28e49..679273d5369a20b68888397c27c813cece48d59f`

```text
67a1d1c783b18552f0624e4cd69ce9016632d3d1 agent-teams: create repeated members from catalog counts
c38ab3568d260817bd99e93b65887efa46fd6da5 lead-policy: delegate complete execution packages
432bed7a0d3b3cc9484db00ea087da7bb01d3d98 team-reporting: install the host tool when the workspace daemon starts
679273d5369a20b68888397c27c813cece48d59f portal: recover rejected stale-catalog session drafts
```

Final diff: reporting-dev-workspace.diff.

### workspace

Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-team-delegation/workspace

`601f37e11e4735dda9736ffb9d3f0988b33bbe14..a00a2cdf25c52122183d55a8578daae83508a411`

```text
8966f63e2b604609b964f02cbf4b129b167903ea inputs: select startup team-reporting runtime
a00a2cdf25c52122183d55a8578daae83508a411 agent-teams: delegate full-team execution to two implementers
```

Final diff: reporting-workspace.diff.

### vpsfree-cz-configuration

Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-team-delegation/vpsfree-cz-configuration

`3ae43f560ec7c0e6400322a5777118232dcdb26b..5b83070fcda64f12bcf18c6f40cc5a0ccc6da774`

```text
5b83070fcda64f12bcf18c6f40cc5a0ccc6da774 inputs: set devWorkspace to 679273d5
```

Final diff: reporting-vpsfree-cz-configuration.diff.

## History and provenance

No migrations: no database/roster/creation receipt conversion. Supported deployed
catalog 5/count behavior remains, and catalog 4/legacy receipts remain readable.
Original deployed runtime c38ab356 is an ancestor of this final runtime. The
reporting and browser repairs are unmerged/undeployed. Four runtime commits have
coherent independent purposes: member count, delegation policy, reporting startup
with required first-upgrade support, and preparation rejection recovery. Direct
fixes are folded into their owning commits; no transitional reporting design or
fixup commit remains. Independently verify whole-branch history.

Workspace has one final nested-runtime pin before the site policy commit.
Configuration has one generated final confctl dev-workspace/devWorkspace channel
update, with exact generated changelog preserved. Both select the exact final
runtime. Extension remains 767dfd587e346168e1443e65ccdb67ce748f3fe3, codex-web
unchanged. No incidental follows/sibling/deduplication changes are intended.
Earlier pins are consolidated, including generated locks. Deployed workspace
59449dfb/configuration 976c7ca4 source refs remain published under retained
2026-10-17-team-delegation-deployed branches with original receipts/artifacts.
They are nonancestors of final consolidated ranges and require reviewed_change
lineage plus later successful system/profile deployment before finish. Exact old
bases: workspace 39b9ce52, configuration 3ae43f56 (refresh-heads/receipts).
Assess explicit deployed-state compatibility. No saved setting/format migration.
Workspace base aa6312c5 preserves the two other initiatives' tracking-only commits.
Current defaults remain runtime27ffc685/workspaceaa6312c5/config3ae43f56.

## Reporting boundary

Design.md records the preimplementation brief. One daemon-start owned
mcp_servers.team_reporting, separate restricted dotted overrides, unrelated MCP
preserved. Runtime contract optional workspaceReportingPolicy1; custom stable
host-profile passed only to supported helper. Complete launch argv changes force
ordinary idle restart even with identical native executable. No late per-thread
insertion for new member policy; legacy bound team-mcp flags/processes and queued
provider/MCP recovery remain supported. No codex-web/native upgrade or API change.

Only message/message_id tool args. Native _meta.threadId resolves exactly one
validated current ready nonretiring member in this registered workspace. Reject
missing/malformed/unknown/ambiguous/removed/retiring/archived callers. Host-side
stable-profile dev-session dispatch uses stdin and real sender, carrying exact
expected member and lead identity, revalidated under existing locks. Retain
stable-ID receipt dedup/uncertain retry; no automatic completed-turn forwarding,
sandbox expansion, model/effort/access/prompt change or roster format migration.

First upgrade: predecessor cannot decode MCP argv. Candidate-aware prepare and
original-attempt reconciliation require exact clean registered source/output,
actual managed lead/owner, same held reservation and unchanged predecessor token.
Selected predecessor engine/catalog retain ledger authority; stable approvals and
submission remain ordinary. Recovery takes original exited worker lock and exact
candidate/source/artifact at profile_intent, then ordinary activate-prepared.
Blocked recovery guard permits only same reconciling attempt with matching
unknown history entry and artifact. Wrong candidate/artifact refuse; no state
rewrite, new activation job, bootstrap owner or bypass of busy conversations.

Operational point: own active native turn may defer idle quiesce. Assess a finite
independent original-attempt invocation after this lead yields, preserving all
busy checks and claims. Nothing has been launched for this yet.

## Stale-catalog boundary and review reconciliation

Urgent explicit user addition before deployment/merge. Structured exact-request
preacceptance rejection is emitted only with no existing preparation before
receipt or upload claims. Browser preserves request ID, text/name/date, settings,
sensitivity, notification and upload scope/selection, clears frozen rejected
attempt bytes and reloads fresh catalog for explicit policy confirmation.
Generic409, GET404, mismatched proof, network/persistence uncertainty and accepted
requests retain immutable-byte recovery. No automatic replacement by defaults.

Review R1's requested narrow fix: compare installed digest before resolving a
possibly removed team; keep an unavailable saved team visible but block
submission until explicit supported replacement. Removed-team server regression
and concrete browser acknowledgement/replacement regression included. Full
reconciliation in reporting-review-remediation.md. No scope expansion beyond
that reviewed rejection contract.

## Verification and docs

Quick checks passed in Nix: focused reporting/routing/registration Go
(-mod=readonly); Ruby expected-member binding, registration/live transition,
actual original recovery guard1/12; archive reporting fixture1/5; pinned
experimental protocol; all TestSessionPreparation Go tests;27 Node preparation
contracts; JS syntax/whitespace and paired-pin checker. Logs include
reporting-precommit-quick.log,reporting-final-transition-quick.log,
reporting-recovery-quick-result.json,catalog-recovery-final-quick.log,
catalog-review-fix-quick.log. Final configuration commit passes normal
Overcommit/Nixfmt/message hooks. All intended sources clean, committed,published.

No long repair checks yet. After accepted final review: full runtime/workspace
flake checks with exact derivation/input receipts; pinned synthetic warm-member
reporting and provider transition integration; concrete Playwright creation
settings/rejection test. Fresh Luna/low watcher owns execution only. Synthetic
fixtures use disposable CODEX_HOME/local HTTP SSE, no real inference/credentials
or live state. Native function_call uses namespace mcp__team_reporting/name
report_to_lead. Actual members after actual deployment must prove delivery and
stable-ID duplicate receipt/one lead message, plus authorized new Full team.

Original CI39044502588 remains failed in unchanged timing fixture; local100-repeat
and full suite passed, token refused rerun. Prior refreshedCI39056608299 passed
separately. New repairCI71c58 failed in truthful-MCP archive fixture; corrected
before final head. Superseded cancellation is token-refusedHTTP403. Inspect final
head CI separately; do not conflate these results.

Owning docs:README,docs/dev-sessions.md,docs/workspace-portal.md,
docs/coordination-operations.md,docs/team-reporting-upgrade.md,
docs/session-preparations.md. Exact rollout revisions/results remain in this
initiative's rollout.md. Review docs placement/compatibility as well as behavior.

## Requested report

Finish reporting-review-report.md with concrete findings,severity and lanes or
explicit no-unresolved-findings result, exact final ranges, complete history/pin
consolidation/no-migrations and deployed-state compatibility conclusions. Native
and actual-member live acceptance remain pending. Preserve original review and
finding history; no source edits or broad confirmation-only rerun is requested.

Final R2 narrowing: only unavailable installed team gates submission. Model/effort overrides remain exact and usable without discovery; a concrete browser non-default override/discovery-failure case is included. Quick preparation plus shipped browser-contract selector and 27 Node cases pass. Final complete source ranges/series/diffs above are regenerated. Consolidated final pins match runtime 679273d5369a20b68888397c27c813cece48d59f. Please finish only outstanding final-history/pin conclusions and affected fixes; do not rerun unaffected lanes.

Definitive final complete ranges are in reporting-heads.json and regenerated reporting-PROJECT.series.txt/diff; runtime 679273d5369a20b68888397c27c813cece48d59f, workspace 79de8c6ba45aa527b7509ad3611e094e303a1764, configuration 5b83070fcda64f12bcf18c6f40cc5a0ccc6da774. All clean,published. One final generated pin each consumer. The R2 requested narrowing and focused checks are complete.

Post-review corrections are fixture-only: six nil environments become explicit empty maps; legacy frozen browser test body includes saved sensitivity. Corrected targeted native reporting and concrete browser checks pass. Original first long attempt failed logs retained. Product source is unchanged. See reporting-long-fixture-diagnosis.md and reporting-fixture-diagnostics.json. Runtime remains four commits, workspace two with one final pin, configuration one generated pin; all clean and published. Affected general/testing and final range/history review is requested, with prior accepted report retained.


## Provider restart ownership correction (affected final review)

The preceding b777 batch is fully green and retained at reporting-b777-passed-batch/.
Source inspection found daemon-start helpers have no per-thread MCP policy, so
provider_owned_idle_child? would reject them after materialization. The correction
uses the strict validated launch marker and one shared Ruby invocation builder.
Existing parent/native/cgroup/idle proofs and legacy helper support remain.
No generic MCP allowance, settings change or migration. Docs/codex-providers.md
now describes both ownership sources. reporting-provider-correction.diff is the
complete change from the accepted b777 final tree; final complete ranges/series
are regenerated above and in reporting-heads.json. Four runtime logical commits,
one final pin per consumer; old deployed sources remain retained.

Quick: focused provider 21 runs/194 assertions and aggregate registration/provider
selector 33 runs/281 assertions pass; tagged native compile and diff checks pass.
Direct services_registration file needs the aggregate loader (initial invocation
failed missing support constants; correct selector above passed). Native extension
builds the production reporting helper and checks real /proc executable/argv/PPid
with real launch-marker validation and provider restart guard; only fixture
systemd/cgroup observations are substituted. It also requires unrelated MCP
processes to remain a restart blocker. This native extension runs after review.

Review only affected general, architecture and risk/compatibility concerns plus
final complete series/pin consolidation/no-migrations/deployed lineage. Preserve
all prior accepted unaffected conclusions. Same fallback native reviewer saved
Astra/xhigh/read-only identity/settings; no source/refs/records edits, nested
agents, long tests, deployment or merge. Report remaining gates truthfully.


Tracking-only predeployment workspace refresh: master advanced to601f37e1 through three other-initiative tracking commits. Only workspace rebased; both feature patches have identical range-diff (=), no conflicts. Current exact bases/heads in reporting-heads.json and regenerated series/diff. Runtime679273d5 and configuration5b83070f remain unchanged with accepted provider review; their active/final checks are not relaunched. Inspect only affected workspace baseline/history/deployed-lineage continuity. No new product behavior, pins, migrations, settings or roster changes. Quick diff check passes; compare exact Nix inputs and run applicable workspace checks after this affected review. Preserve prior accepted reports.
