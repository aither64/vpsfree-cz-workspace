# 2026-12-10-codex-goals-support

## Goal

I'd like to add support for goals into the workspace portal. I've already tried to develop it once in session 2026-11-23-pi-goal-completion, but it wasn't able to finish. I'm mainly interested in codex support, we don't have to implement goals for Pi. That session should contain my instructions for how I imagine it. So look it up, analyze, see if we can use some of its code and prepare an implementation plan. Ask if something is unclear and feel free to make suggestions for improvements.

## Affected repositories

- `dev-workspace`: portal workflows and backend integration (to be assessed).
- `codex-web`: Codex client, protocol and browser support (to be assessed).
- This coordination workspace: investigation and planning records only.

## Approach

This request authorizes investigation and an implementation plan. Recover the
requirements from the earlier attempt, assess reusable code against current
sources, and prepare a Codex-focused design. Pi goals are outside this scope.
Do not implement, deploy, integrate, alter the old session, or mutate live goals.

The saved Full-team roster supplies architect0 as design owner. Two independent
investigations support that owner; other members remain unassigned.

| Package | Owner | Deliverable / boundary | Acceptance |
| --- | --- | --- | --- |
| A: requirements and design | architect0 | `design.md`; original instructions and synthesis | Traceable requirements, reuse decision, implementation packages, compatibility, checks, product questions |
| B: old-code reuse | implementer0 | `reuse-assessment.md`; old code/history/review, read-only | Exact revisions, reusable pieces, unresolved findings, port strategy and limitations |
| C: current contracts | implementer1 | `current-contracts.md`; current native and portal interfaces, read-only | Exact inspected versions, supported operations/events, integration points, risks and focused checks |

Before retaining another session's content, determine source sensitivity. Keep
sensitive material in chat or verified ignored, untracked local files only.

## Decisions

- Prioritize Codex; do not implement a Pi goal engine.
- Preserve the current backend-neutral portal interfaces and existing UI patterns.
- Distinguish original requirements, observed implementation, and suggestions.
- No automatic independent change review for planning/investigation alone.
- No feature integration or lifecycle operation is authorized by this request.

## Compatibility and deployment

The design must assess the pinned Codex goal protocol, capability negotiation,
event delivery, retained state, mixed versions, deployment order and rollback.
Deployment preparation is a future implementation phase; no deployment now.

## Documentation

Session records serve the user and future implementers. The architect owns
`design.md`; linked investigation reports retain revision-specific evidence.
Product documentation destinations will be identified in the design, with no
product documentation edits during this investigation.

## Testing plan

Read-only evidence checks now. Define quick protocol, adapter, browser and
cross-repository checks in the design; do not run implementation test suites or
live goal RPC mutations during planning.
