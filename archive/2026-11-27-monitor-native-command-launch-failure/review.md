# Final review packet

## Request and scope

Diagnose native monitor acceptance without source command launch; fix launch,
cancellation, terminal reporting and external-effects fencing without weakening
duplicate-run protection; add focused regressions and recovery documentation.
Do not access or interfere with the livepatch session's worktree, operations or
private evidence. The complete original request is in plan.md.

Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-27-monitor-native-command-launch-failure/dev-workspace`.
Base: `066691a37851742bbc47179c32b0077b0b0a016f`.
Head: `4b88b9e9` (resolve full SHA in repository).
Series: one commit, `monitor: make native command execution and termination explicit`.
Inspect the complete base-to-head diff and history. No migrations, dependency or
channel updates, generated artifacts, superseded approach commits or externally
consumed branch states. Source/tests/docs support the same launch/report/recovery
contract and are intentionally one commit. No hooks framework is declared.

Design: design.md. Reproduction and checks: verification.md. Current phase:
committed quick checks passed; long checks have not begun.

## Acceptance and constraints

Verify explicit once-only local argv/cwd execution, distinction between utility
receipt and command execution, precise selector-free report instructions and
cancellation before source launch. Require honest incomplete terminal events
without invented exits; cancellation suppresses delivery, not command execution.
Retain native quiescence, exact receipts, evidence and duplicate-run guards.
Verify retained frozen prompts and bootstrap markers are not rewritten/replayed.

Rejected alternatives/non-goals: new command supervisor, schema migration,
watcher model changes, force-clearing native fences, automatic interruption,
live package switch, default-branch integration without approval, session cleanup.
The local operator is trusted under repository AGENTS.md; remote callers still
need current exact ownership and validated requests.

## Risk, selection and lanes

High risk classification because native state/recovery and cancellation semantics
are involved, despite the bounded implementation. Review all four lanes: general,
architecture/repetition, scope/proportionality, risk/compatibility. Read the full
mandatory-change-review skill and all corresponding references.
Roster absent on fresh check. Standalone fallback uses installed catalog
`/nix/store/0b87p0xy0acfs2kn7m20isa196my848p-dev-workspace-0.2.0/share/dev-workspace/agent-teams.json`,
digest `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`,
default development team delegated, review-purpose role reviewer,
model gpt-6.1-sol, effort xhigh, read-only. No nested reviewers.

## Components and compatibility

Owning provider: dev-workspace monitoroperation, CLI and daemon-start MCP helper.
Consumers: portal worker, registered Codex utilities, session lifecycle checks,
installed monitor skill; site workspace pins this base through the extension's
direct runtime input. codex-web's pinned native adapter is unchanged. Pi and
runtime-ci source execution remain unchanged. No request/storage schema changes.
Existing schema-1 readers accept the terminated launch-state string; the existing
immutable receipt and terminatedAt fields retain recovery/capacity semantics.
Existing prompts/markers remain frozen; newer error hints aid malformed reports.
A selected package update would be separate deployment; no live effects here.

## Documentation inventory

- Local execution and native/command state, cancellation and recovery → runtime
  maintainers/operators, reference/operations → docs/dev-sessions.md monitor
  section, linked from README → unit and pending native fixture coverage.
- Caller/action fields and validation hints → adapter maintainers, contract →
  docs/workspace-portal.md runtime monitor section → MCP tests.
- Utility launch/report/cancel instructions → agents, operational skill →
  skills/dev-session-monitor/SKILL.md → prompt regression and live reproduction.
- Native acceptance scope/limits → test maintainers → test/README.md → compile
  passed; fixture execution pending review. Synthetic model is not proof of live
  model compliance; document this limit.
- Actual live probes and recovery → this session's evidence → verification.md.

## Review result

Pending. Report ordered findings with file/line references, explicit history,
migration and repeated-update conclusions, documentation placement/preservation,
and remaining verification limits. Do not edit source or run long checks.

## Independent result

Reviewer `/root/final_review`, configured gpt-6.1-sol/xhigh, fresh standalone
read-only review, completed all four lanes at 4b88b9e9. No Blocking or Important
findings. One Advisory: malformed status hint should qualify “utility” as native
operations because runtime-ci has no utility. Accepted and corrected narrowly;
focused MCP regression rerun. No new contract or design requiring a review rerun.
Reviewer confirmed one coherent history, no obsolete approaches/repeated update
streams, no migrations or dependency updates, and correct documentation placement
with recovery constraints preserved. Required remaining evidence is the managed
native fixture/package checks and a real-model candidate smoke with the formerly
failing neutral brief. Synthetic model cases cannot prove prompt interpretation.

Final head after the inspected one-sentence advisory fix: `e5b83540e8de9f9f787308675fb212e497afc233`. Focused MCP selector regression passed; original review retained under the narrow-fix rule.

## Deployment pin supplement

Later user instruction authorizes aitherdev deployment through configuration,
then merge; see rollout.md. Source final e5b83540 has passed native (13 cases),
live-model exact-once smoke, full Ruby aggregate and CI 46051140343. No source
changes since the inspected advisory fix.

New complete feature ranges:
- Configuration: 6c6ef64f766c76896c917dfa7bf73de1f5652ea8..41af431cd1d6816a736f187da810aa16f43992f6.
  One generated confctl channel update for dev-workspace/devWorkspace. Only
  runtime locked revision/hash/date changed; hooks passed with generated-message
  width warnings allowed by repository guidance.
- Workspace: 3a95fe8284de1e5e5c2e63b5b102d15399d2fb8f..27edd728019a3909af329bafa6350841a58e3e0b.
  One runtime pin and generated lock update. Remote-base range begins at
  05eff06e66a8537de181ddf1d2895725be0662b8 and also contains the already committed
  own-session initial tracking commit 3a95fe828. Shared master is at that commit.

Both worktrees are in this session's canonical worktree group. Diff checks and
bin/check-dev-workspace-deployment against both final locks passed. Extension,
sibling inputs and follows paths are unchanged. No repeated pin streams,
intermediate deployments or migrations. No functional content requires a new
content review; request independent final history and deployment compatibility
assessment for these mechanical streams under general/risk lanes. Existing
feature documentation remains authoritative; individual rollout evidence belongs
in rollout.md, with no config repository documentation change needed.

Supplement accepted by the same independent reviewer (gpt-6.1-sol/xhigh): no findings. Both complete pin ranges contain one isolated update, no obsolete history, repeated streams or migrations. Semantic input graphs match the tested candidate apart from source-location metadata. Final system/composed builds and claimed activation/continuity checks remain pending.
