# 2026-12-02-contracts-update-guidance

## Goal

I notice that when changing vpsadmin, vpsfree-kb-contracts also gets updated even though it has no changes except for a pin to the current vpsAdmin commit. is that useful for anything? seems like a waste of time to me. investigate if we could update the instructions so that we'd touch vpsfree-kb-contracts only when it is actually relevant.

## Affected repositories

- Workspace: `docs/agent-instructions/projects.md`.
- vpsadmin: `AGENTS.md`, `docs/agent-instructions/localization.md`.
- vpsfree-kb-contracts: `AGENTS.md`, `docs/webui-change-workflow.md`.
- The canonical workflow owns the decision procedure; other instructions route
  to it. No pins, artifacts, checkers, runtime or CI changes.

## Approach

- Architect investigates pin purpose and relevance triggers, then records a
  bounded design/verification brief in design.md.
- One existing implementer owns any resulting instruction edits, quick checks,
  commits, publication and review evidence in session-owned worktrees.
- Lead accepts evidence and invokes the retained independent reviewer after
  intended commits and quick checks. No default-branch integration is authorized.

## Decisions

- Preserve useful reproducibility and checks for genuine documentation impact;
  avoid pin-only churn for unrelated vpsAdmin changes.
- Keep scope to instructions unless concrete evidence requires a product decision.
- The pin remains a reproducible KB fixture dependency, rather than a rolling
  pointer to every vpsAdmin commit. Assess impact before contracts edits; retain
  exact synchronization when changing affected artifacts/tests or deliberately
  qualifying a dependency revision.

## Compatibility and deployment

- No runtime, schema, API or deployment changes intended. Preserve existing
  screenshot/runtime/KB publication safeguards where relevant.

## Documentation

- Readers: developers and agents changing vpsAdmin. Reconcile authoritative
  workflow instructions; keep investigation and evidence in session records.

## Testing plan

- Targeted instruction consistency/link checks and existing quick checks as
  selected by the design owner; no integration builds for prose alone.
- Independent final review includes full branch history and no-migration proof.
