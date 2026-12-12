# Final committed-deliverable review

Review the full branch history and final diffs of all four repositories. Read
~/.codex/skills/mandatory-change-review/SKILL.md and every reference for general,
architecture/repetition, scope/proportionality and risk/compatibility. Read the
workspace AGENTS.md and routed project/session/git/documentation/verification/
lifecycle/deployment/commit procedures plus each repository AGENTS.md before
review. Perform the review yourself, without nested agents or edits.

The task gives retained and new members (architects, implementers, reviewers,
utilities) the lead's unrestricted filesystem/network/Nix execution access and
proves direct same-session peer delivery. User selected all roles and existing
teams. User authorized aitherdev deployment through configuration and master
integration of all four repositories only after deployed verification passes.

Plan, design and state are beside this packet. review-ranges.json contains exact
ranges, full commit lists and diffstats; each repository-review.patch is its
complete final diff. Inspect actual source and tests, not only these captures.
There are no database or session-state migrations. Schema 6 is a new immutable
catalog, requiring execution_access=full_access; schemas 4/5 retain preceding
semantics. Roster/creation/receipt formats remain unchanged. Old packages reject
schema 6 and profile selection is forward-only. Existing active turns finish
with their original context; later member turns receive the override. Existing
uncertain submission options and deduplication remain authoritative.

Overall risk: high (execution security policy, protocol/API and catalog contract,
retained state and live host deployment). Trust boundary: local operator and
agent roles are trusted to administer this development host, as explicitly
requested. Preserve remote browser authentication, input/origin checks, member
identity, concurrency/lifecycle ownership and deployment reservations. Do not
assess the requested unrestricted host access itself as an accidental regression.

History inventory: each project has one final feature commit. codex-web's extra
queue/retry/protocol tests were folded into its single unmerged commit. Runtime
client pins were refreshed locally before its only commit; no intermediate pin
commits remain. Workspace's one nested-runtime stream and configuration's one
dev-workspace/devWorkspace channel stream each select the final runtime. No
intermediate deployment has occurred. Workspace's base includes the two owned
tracking-only commits and excludes unrelated shared changes. No obsolete designs,
transitional migrations or repeated update streams are intentionally retained.

Commit split: client policy API and its tests/docs are one change. Runtime
execution handling, versioned catalog, native variants, CLI/browser/provider
paths, tests and docs form one change; its exact client dependency is needed to
compile the new ApprovalPolicy field. Workspace policy and matching runtime pin
are bundled because schema 6 cannot evaluate against its predecessor. The
configuration pin is a separate generated confctl commit kept as generated.

Owning contracts: codex-web owns trusted ThreadPolicy (dev-workspace imports it;
its HTTP conversation integration still resolves trusted capabilities).
dev-workspace owns the immutable catalog and execution policy, consumed by the
vpsFree extension's mkPackage and the workspace teamConfig. Configuration selects
matching runtime/host support independently; application remains a user profile.
Representative consumers are the companion feature worktrees and retained schema
fixtures. No Codex version/model migration, dedicated peer MCP service, shell
socket-permission workaround, database migration or team roster reconfiguration.

Quick evidence: focused Go lifecycle/send/queue/retry tests passed in codex-web;
current native 0.163.0 generated-schema corpus including unrestricted requests
passed. Runtime focused catalog/team/member/browser/CLI helper tests passed;
Ruby team_mcp_binding_test (20 assertions) passed, Ruby syntax passed; Nix
agent-team-catalog derivation evaluates with schema-4/5/6 assertions. Workspace
agent instructions (152 assertions), deployment contracts (19 assertions) and
cross-lock deployment check passed. Config commit hooks passed. Tests isolate
DEV_WORKSPACES_CODEX_PROVIDERS from host /etc and set TMPDIR=/tmp to avoid Unix
socket path length limits. Long packaged/native/model acceptance and host build
will run after this review. Do not launch long checks yourself.

Documentation: codex-web README; runtime portal/session docs and monitor skill;
workspace team docs, AGENTS and verification procedure. Configuration's existing
workspace-coordination-aitherdev guide remains the machine operations authority;
no procedure change needed for a pin-only update. Rollout evidence stays here.
Main agent applied the vpsfree writing skill directly. Require explicit whole-
branch history, repeated-stream consolidation and no-migrations conclusions.
Report findings in severity order with file/line and commit references, or say
no findings and list residual gaps. Write the report to review-report.md here.
