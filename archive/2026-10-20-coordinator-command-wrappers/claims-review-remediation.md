# Resource coordination review remediation

The authoritative independent review is claims-review-result.md at runtime
0238450c4b992d67ddfa5f198228fd8f30bbc10e and its matching consumer branches.
Reviewer /root/claims_final_review used Astra/xhigh and all four lanes. Its
whole-branch history, no-migrations and pin-consolidation conclusions are retained.
The main agent fixes its findings in the same unmerged functional commit; source
551cbad86e1f91e31d9cc5f6f9a5e596478eda98 is the consolidated successor.

- R1 Blocking: retained integration refresh now takes repository ownership before
  fetch, retained checkout/hook setup, recipe execution and publication. Tracking
  completion uses the same scope for its workspace root, including when that root
  is not a registered feature. Host preparation shares this helper. Preparation is
  outside refresh scope, so it does not reacquire a held resource. Existing session
  admission surrounds short claim updates; the artifact writer can take its own
  exclusive session lock. Regression tests prove refusal before mutation under a
  foreign claim, entry after release, and tracking-root exclusion.
- R2 Important: the collector considers held canonical common-Git resources in
  ordinary/interrupted planning and repeats that check before removal. A fixture
  preserves otherwise collectible payloads under a claim, then removes them after
  release, including interrupted deletion bookkeeping.
- R3 Important: queued admission reserves its future existing-outbox envelope;
  recovery growth retains that allowance until publication/delivery. An accepted
  grant publishes from reserved capacity rather than fresh-admission capacity.
  Boundary checks cover both the allowance and a waiter admitted before legacy
  recovery receipts exceed the fresh-admission limit. Transient-failure retry is
  retained.
- R4 Important: remove the rejected held-claim suspension refusal. The public host
  fixture preserves a held machine and waiter across suspend/resume, refuses grant
  while suspended, then grants after release. Suspension certifies no process or
  remote effect.

Focused results: claims 18 tests / 87 assertions; retained refresh/tracking plus
legacy preparation-error regression 3 / 17; ordinary/interrupted collection
1 / 11; profile/suspension and installed-guide checks 2 / 35. All pass. The stale
installed-guide heading assertion now uses the supported guide title.

These corrections implement the review's requested exclusion/capacity behavior
inside the accepted contract. They add no executor, signature adapter, public
CLI, new state schema or recovery interface. Follow mandatory-change-review's
focused-remediation rule; another review solely to confirm these requested fixes
is not required. Main agent inspected the final complete history and diff; the
single functional commit introduces only the final claims design. Consumer pin
updates remain one final update per stream, generated through their owning tools.
No feature revision has been merged, released, selected or externally consumed.
Long checks and actual rollout remain separate verification phases.
