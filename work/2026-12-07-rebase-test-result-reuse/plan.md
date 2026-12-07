# 2026-12-07-rebase-test-result-reuse

## Goal

I'd like to improve workspace instructions. Since we merge only by fast-forward, we do a lot of rebasing. That can cause github workflows to be rerun over and over again when multiple sessions are pushing to the same repo. We do have an instruction to cancel older workflows, but that can be counter-productive. We should allow reusing old test results as acceptable gates if the changes we're rebasing onto are not related to our own code. In that case, quick verification is enough and we shouldn't have to wait for the whole testing round repeatedly. This requires case-by-case consideration, we cannot make this process deterministic. For example, integration tests can take hours. If we rebase and cancel a run that was almost finished, we might have wasted a lot of time if the rebase didn't affect our code. See how the instructions are now and suggest an improvement.

## Affected repositories

- Workspace instruction repository only; this turn produces a recommendation,
  not edits to active policy or workflows.

## Approach

- Architect owns the bounded audit of rebase, verification, cancellation and
  related review requirements, with proposed text in [design.md](design.md).
- Lead accepts the findings and presents the smallest consistent policy change.
- Do not add automation or a deterministic path-based reuse rule.

## Decisions

- Preserve case-by-case judgment, quick verification of the rebased head,
  accurate attribution of prior-SHA results, enforced hooks/checks and separate
  integration approval.
- No instruction implementation or CI execution is requested in this pass.

## Compatibility and deployment

- No runtime, package or deployment changes. Existing rules remain effective.

## Documentation

- Readers: workspace agents and the user assessing a proposed policy change.
- Current intent/status belong here; audit and suggested wording belong in
  the session design record. Active procedures are prospective edit targets.

## Testing plan

- Inspect the relevant procedures and cross-references for contradictions.
- No builds/tests or automatic final review for investigation and proposal only.
