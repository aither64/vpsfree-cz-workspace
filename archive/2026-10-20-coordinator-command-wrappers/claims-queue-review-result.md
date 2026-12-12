# Resource claim queue follow-up review

No new findings. The focused general and risk/compatibility review accepts the
queue eligibility correction and installed-guide assertion at runtime
`2ae541c8b135313373a294e05873658acb57e794`. Proceed with the authorized final
verification. This does not establish deployment success or grant merge approval.

This report supplements, and preserves, claims-review-result.md. The original
architecture and scope conclusions remain applicable. I read the original
packet/report, claims-review-remediation.md, the focused packet and current state;
inspected the committed remediation and focused diffs; and checked the complete
final histories and consumer pins. Previously read workspace procedures remain
unchanged, as do the repository instructions.

## Queue behavior and compatibility

The focused comparison is
`551cbad86e1f91e31d9cc5f6f9a5e596478eda98..2ae541c8b135313373a294e05873658acb57e794`.
It changes only the queue predicate, its regression and explanation, and the
one-line package postFixup assertion.

`Engine#claim_blocked?` first collects resources held by new claims, admitted or
uncertain legacy jobs, and unreleased legacy reservations. Any intersection with
the requested resources still blocks acquisition. Earlier waiting requests receive
priority only when their complete resource set is free of those holders. Both
immediate admission and queued grants use this predicate under the existing
ledger mutex, so the correction preserves atomic acquisition and exclusive
ownership.

The reported sequence now works: A holds the machine; B waits for machine plus
repository; A acquires the free repository, finishes its changes and releases it;
after A releases the machine, B can acquire both resources. B owns neither
resource while waiting. The new regression covers this sequence. The retained
FIFO test still proves that a later eligible conflicting waiter cannot pass an
earlier eligible waiter. The rule also considers legacy claimed jobs and physical
machine reservations, rather than looking only at new claim records.

No owner privilege, implicit reentrancy, automatic release or command execution
was added. A current holder remains a blocker regardless of owner, and released
or canceled records do not enter the busy-resource set. The updated guide states
the eligibility rule accurately.

The postFixup assertion now matches the installed primary guide's actual title,
`# Resource claims and session notifications`. It still checks the installed
command output and the operations-guide heading. This is a correction to the
existing package check, not removal of that check.

## Original findings

The inspected corrections support the disposition recorded in
claims-review-remediation.md:

- R1: retained refresh and completion tracking enter repository ownership before
  their mutations. Preparation shares the helper without nesting the same claim;
  tracking can claim the workspace root without a feature registration.
- R2: collection consults held common-Git resources during planning and again
  before removal, including interrupted deletion.
- R3: waiting admission reserves the future notification envelope. Recovery
  budgeting retains the allowance until the outbox owns it, and publication of
  an accepted grant no longer requires fresh admission capacity.
- R4: public suspension preserves claims, while the suspended ledger prevents
  grants. The added public host regression covers suspension, resumption and a
  waiting request.

The associated regression changes were inspected. The queue correction does not
undo those fixes or expand the accepted ownership-only design.

## Complete final history and pins

All three worktrees were clean. Their HEADs and complete generated diff artifacts
match the final inventory and actual Git comparisons.

| Repository | Base | Final head | Complete series, oldest first |
| --- | --- | --- | --- |
| dev-workspace | `74ff349efc9238922a63a47af815504c305c9838` | `2ae541c8b135313373a294e05873658acb57e794` | `2ae541c8` |
| workspace | `9439f4c5569997f465e51be2fb9459e4afd3e304` | `920f8582e34ffbab9c38c1a81c6f48a827348ee8` | `a0c87119`, `a8be348b`, `920f8582` |
| vpsfree-cz-configuration | `b748fb08c3f5aac12b302414cc45936f663d1cbd` | `f4200e1066d185d7e47074cf6031d252e687223c` | `2f903442`, `f4200e10` |

Whole-branch history remains coherent. The runtime has one functional commit with
its necessary compatibility, documentation and tests. Review corrections and the
queue fix are folded into it. The historical shared-master tracking checkpoint
`a0c87119` remains unchanged; its old wrapper evidence is history, not retained
executable behavior. No obsolete wrapper implementation, intermediate schema or
follow-up fixup series remains.

Repeated update streams are consolidated: workspace `920f8582` is the sole final
nested runtime selection, and configuration `f4200e10` is the sole final
`dev-workspace` channel / `devWorkspace` role update. The generated configuration
message is preserved. Neither series retains superseded intermediate pins.

Both consumers select `2ae541c8b135313373a294e05873658acb57e794` with
`sha256-ASbc5ry2/xbBeXW8y1R2XOUU6HUXy2YVKDtAdJQkg0M=`.
Structural lock comparison found only the intended runtime node changed in each
consumer. The direct nested override, extension
`767dfd587e346168e1443e65ccdb67ce748f3fe3`, sibling inputs and follows are preserved.
Configuration continues to select the matching host module; application selection
remains in the user profile.

**No migrations.** Claims schema 1 is introduced directly as a separate additive
store and package capability. Legacy formats remain unchanged, and no migration
through an abandoned branch schema is retained. The packet and current session
record report all claims-runtime revisions and intermediate pins as unmerged,
unreleased, unselected, undeployed and without external consumption. This review
made no remote deployment probe.

## Verification limits

Current state records the focused claims suite passing 19 cases / 90 assertions.
The preceding source's signed-hook fixture and packaged Ruby/Go/browser suites
are recorded as passing; its package postFixup failure is explained by the stale
title assertion corrected here. Those earlier results do not substitute for the
planned final-head package verification.

I performed source/history inspection, artifact and lock comparisons, and the
focused whitespace check. I did not rerun tests, deploy, mutate session state,
edit application source or delegate. Final package checks, exact-head CI, actual
CLI/notification verification, system/application builds and live rollout evidence
remain the lead's next verification phase. Preserve predecessor-owned rollout
jobs/reservation and system-before-application ordering.

Reviewer: retained independent `/root/claims_final_review`,
`gpt-6-astra` / `xhigh`, using the originally selected installed review-purpose
role and catalog
`ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376`.
