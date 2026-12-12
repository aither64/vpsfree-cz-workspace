# Final optional-question review packet

Review the completed committed deliverable directly, read-only. Follow
/home/aither/.codex/skills/mandatory-change-review/SKILL.md and every reference
for general, architecture, scope/proportionality, and risk/compatibility lanes.
Read workspace AGENTS.md and its required procedure routes plus repository-local
AGENTS.md before review. Do not run long integration tests, edit, commit or spawn.

Scope: worktrees/2026-10-19-browser-optional-questions/{codex-web,dev-workspace,
workspace,vpsfree-cz-configuration}. Exact bases, heads and complete series are
in review-inventory.json; complete diffs are <project>-review.diff beside this
packet. Inspect actual committed code, tests and surrounding consumers too.
plan.md and design.md bind acceptance; state.md contains quick evidence.

User choices: optional agent-message questions must be answerable both inline
and pinned below output; keep composer available; click suggestion sends
immediately; free text uses Send answer; manual Dismiss only unpins; pin lifetime
matches CLI turn completion/accepted ordinary follow-up; expired/dismissed inline
questions remain answerable; answered state shows the actual answer. No timed
expiry/autosend, no Codex upgrade, no new native RPC, no master merges authorized.

Owner: codex-web preserves question/reply metadata, formats native reply envelope
and owns shared controller, controls, browser drafts and exact retry identity.
Consumers discovered: standalone mountConversation/reference app and dev-workspace
custom transcript renderer. Runtime pins and imports codex-web; workspace composes
runtime via its existing nested override and unchanged site extension; configuration
selects the identical runtime in dev-workspace/devWorkspace channel. Old mandatory
RPC request controls remain separate. Local operator is trusted; remote clients
remain untrusted with existing origin, target, capability and send guards.

History: one logical feature commit in each application, one final runtime pin in
each deployment repository. Runtime dependency pin is bundled with its consumer
because the portal must receive the shared question controller/types/assets as
one usable build; tests/docs belong to that behavior. No obsolete iterations or
repeated update streams remain. Workspace's first pin publication raced the lock
writer; it was amended to include the generated lock before review; no consumer
used that earlier head. Configuration was rebased before its generated pin.
No migrations: no DB, session format, server ledger, native protocol or Codex
version changes. Browser keys are new isolated state. Nothing has been deployed,
merged or released from this initiative. Application feature refs are published
only as dependencies for downstream composition. Independently conclude whole-
branch history, update-stream consolidation and migration lineage.

Risk: High because of native reply/public transcript contracts, browser retry
persistence and system/profile deployment order. All four lanes apply. No retained
reviewer: current threadless session has no native lead/roster. Installed default
catalog ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376
selects lead_reviewed/reviewer, gpt-6-astra/xhigh. Standalone fallback keeps those
exact settings. Reviewer must independently report findings and remaining gaps.

Quick checks: new Go TestAsync* and legacy TestRequestUserInput* passed; focused
conversation TestHandler/TestBound response/authorization tests passed; existing
conversation and paging browser contracts plus new questions state contracts
passed. Portal JavaScript and new Playwright script syntax passed; portal focused
source-file/transcript Go tests passed against published codex-web. Go test's
browser harness intentionally skipped without PORTAL_BROWSER_TEST=1; actual
Playwright/native/package integration remains for after review. git diff --check
passed in all feature trees. Configuration Nixfmt/commit hooks passed. Generated
Go module sums were tidied; vendorHash was generated from go mod vendor output.
Matching workspace/configuration deployment-contract checker passed at db17a984.

Documentation: codex-web/docs/reference.md owns public fields/browser helpers and
behavior; dev-workspace/docs/workspace-portal.md owns portal interaction. Both
explain native reply delivery, lifetime, draft retention, retry, answers and
cross-client reconciliation. Site operations guide was read, unchanged. Rollout
revision/evidence belongs to initiative records. User-facing writing skill applied
by main agent before commits.

Deployment remains unexecuted. Aitherdev currently reserved by another initiative.
Do not bypass its reservation. App comes from workspace user profile; matching
configuration pin selects system contract. Recovery uses forward-only runtime
selection. Do not assume deployment implies merge approval.

Return concrete Blocking/Important/Advisory findings with file/line references,
explicit whole-history and migration conclusions, and test gaps. Include native
identity/settings so the parent can verify this independent review.
During the additional shipped-browser quick check, the test harness was found to copy only the previous JS dependencies. The provider now also imports questions.js. A narrow test-only fix adds this asset to server_test.go and questions.js/refresh.js to the standalone repository browser fixture. No application behavior changes. The original reviewed committed heads remain retained. Please report on the committed packet; this correction will be committed and independently verified, with final pins consolidated afterwards.

The narrow test-only change passed TestShippedBrowserClientMatchesSessionAPI and TestBrowserClientIncludesFreeFormOtherInput. It is folded into runtime commit f2b3e82 (replacing db17a984). Please include that committed delta in your report. Downstream pins will be mechanically regenerated/consolidated after substantive findings. No application source changed. Workspace diff packet was generated with rstrip on git output plus newline, so file-ending whitespace differs; actual commit is authoritative.
