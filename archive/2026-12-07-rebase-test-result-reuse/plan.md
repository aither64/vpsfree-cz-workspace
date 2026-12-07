# 2026-12-07-rebase-test-result-reuse

## Goal

I'd like to improve workspace instructions. Since we merge only by fast-forward, we do a lot of rebasing. That can cause github workflows to be rerun over and over again when multiple sessions are pushing to the same repo. We do have an instruction to cancel older workflows, but that can be counter-productive. We should allow reusing old test results as acceptable gates if the changes we're rebasing onto are not related to our own code. In that case, quick verification is enough and we shouldn't have to wait for the whole testing round repeatedly. This requires case-by-case consideration, we cannot make this process deterministic. For example, integration tests can take hours. If we rebase and cancel a run that was almost finished, we might have wasted a lot of time if the rebase didn't affect our code. See how the instructions are now and suggest an improvement.

## Affected repositories

- Workspace: `docs/agent-instructions/{verification,git}.md`.
- vpsfree-dev-workspace (`git@github.com:vpsfreecz/dev-workspace.git`):
  `skills/mandatory-change-review/SKILL.md`.

## Approach

- Accepted audit and design live in [design.md](design.md); architect0 releases
  the sufficient implementation brief.
- Implementer0 owns both feature worktrees, three policy files, quick checks,
  hooks, commits, publication, evidence and review fixes.
- Lead accepts results and invokes reviewer0 for independent final general review
  after all intended commits and quick checks, before any long tests.
- Do not add automation or a deterministic path-based reuse rule.

## Decisions

- Preserve case-by-case judgment, quick verification of the rebased head,
  accurate attribution of prior-SHA results, enforced hooks/checks and separate
  integration approval.
- User authorized implementation with “ok, make the change.” Feature publication
  follows ordinary policy. User later said “ok, merge it”, approving workspace
  and vpsfree-dev-workspace -> master. Both now fast-forwarded and remote-verified;
  no deployment requested.
- User clarification: scarce GitHub runner capacity motivated cancellation. Choose
  the useful evidence-producing run, including cancelling a redundant newer run
  when an older run remains applicable; avoid keeping duplicate costly rounds.
  Assess push timing, needed coverage and remaining work case by case.
- User clarification: optimization targets long self-hosted integration workflows;
  ordinary fast GitHub-hosted checks should continue on the current head as usual.

## Compatibility and deployment

- No runtime/state/API/schema changes. Source skill clarification takes effect
  through ordinary future package delivery; no pins/builds/deployment in scope.
- Workspace procedures integrated into master under explicit approval; source
  skill likewise integrated, awaiting ordinary future packaging for activation.
- Existing exact cached proof, recovery, review and delivery rules are preserved.

## Documentation

- Readers: workspace agents and the user assessing a proposed policy change.
- Current intent/status and evidence belong in session records. Reusable policy
  belongs in the two workspace procedures and site-owned source review skill.

## Testing plan

- Inspect the relevant procedures and cross-references for contradictions.
- Quick whitespace/link/policy consistency checks and hook inventories passed.
- Independent general final review passed for committed heads a2bd09f9/df2e9911;
  no source findings, no obsolete history/migrations/repeated streams.
- Ordinary hosted extension Check is runtime-observed; workspace has no workflow.
- Final general review covers complete committed series/diff, history/migrations,
  docs placement and agreement with user scope. No long integration tests needed
  for instruction-only changes unless a concrete concern establishes otherwise.
