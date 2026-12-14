# 2026-12-14-review-novmar-pull-requests

## Goal

Review novmar's open pull requests for relevance, correctness, and merge
priority. Summarize the changes and distinguish follow-ups from replacements
or independent work.

Publish one branch from the current configuration `master` carrying PRs
#6–#9 and targeted corrections, ready for a later fast-forward. Protect
existing non-Meet scrapes, alerts, and routing as the primary acceptance
criterion. Keep the requested single-step internal DNS change.

## Affected repositories

- `vpsfreecz/vpsfree-cz-configuration` on GitHub, PRs #6 through #9.

## Approach

- Compare exact PR heads with current `master`, related commits, and each other.
- Check the monitoring rules, targets, routing, and relevant runtime evidence.
- Compare both DNS views with the active service and check removal risks.

## Decisions

- The advisory review is complete. GPT-6.3 Astra at xhigh remains the architect
  for branch preparation.
- The user requested the internal DNS change as a single step and accepted
  the previously identified exposure to old DNS cache entries.
- After a later explicitly authorized fast-forward to configuration
  `master`, verify the remote and post `Merged as <commit sha>` on each of
  PRs #6–#9 using its landed commit. Close any still-open PR after posting.
  The user's instruction was given in this conversation during branch
  preparation. Record final PR-to-commit mappings before handoff.

## Compatibility and deployment

- Assess existing alert delivery, scrape prerequisites, and DNS consumers.
- Use read-only production observations where they can settle a question.
- Build and publish the feature branch. Integration and deployment await
  their own instructions.

## Documentation

- Preserve the evidence and recommendation in the session for maintainers.

## Testing plan

- Compare generated baseline and candidate scrape, rule, inhibition and
  route semantics. Exercise lightweight non-Meet routing controls and Meet
  matched cases, run the focused monitoring checks, and validate both DNS
  views. Record any limits on runtime and deployment evidence.
- Independently review the complete committed range after quick checks.
