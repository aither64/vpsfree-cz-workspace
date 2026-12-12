# Focused follow-up for the same independent reviewer

Read the original claims-review-packet.md, claims-review-result.md and
claims-review-remediation.md. The original four findings were corrected with
focused checks at source 551cbad. That source's signed Overcommit fixture passed
and its Ruby/Go/browser suites passed; the final package failed only because its
postFixup still grepped the predecessor guide title. Complete logs are retained.

A separate disposable probe reproduced an additional queue deadlock. Session A
holds a machine for review; B waits for that machine plus repository; A then
requests the free repository to continue fixes. B is ineligible while A holds the
machine, but the original implementation incorrectly blocked A behind B. The
accepted design requires earlier eligible conflicting requests to have priority.

The focused correction computes resources currently held by new claims and
legacy jobs/reservations, refuses conflicting current requests, and gives earlier
waiters priority only if all their resources are currently free. The new regression
covers A retaining the machine, acquiring/releasing its repository, then releasing
the machine and B receiving its complete grant. Existing eligible FIFO and atomic
acquisition tests remain. A one-line postFixup title assertion is also corrected.
No executor, claim expiry, new schema or CLI is added.

After the parent commits this correction, review the exact final commit and diff
against 551cbad for general and risk/compatibility lanes. Verify the queue behavior
and compatibility fixes within the already accepted architecture/scope. Also inspect
full final branch history and the newly generated pin streams for the same coherent
one-functional-commit and one-final-pin-per-consumer conclusions. Preserve the
original report. Do not edit source/tracking, run long tests, deploy or delegate.
Write claims-queue-review-result.md and report findings to the parent. Retain the
same configured gpt-6-astra/xhigh settings; no roster changes are authorized.

Final clean heads and full series/diffs are recorded in claims-final-inventory.json and the matching *-claims-final-series.txt / *-claims-final.diff artifacts. Exact heads:

- dev-workspace: 74ff349efc9238922a63a47af815504c305c9838..2ae541c8b135313373a294e05873658acb57e794
- workspace: 9439f4c5569997f465e51be2fb9459e4afd3e304..920f8582e34ffbab9c38c1a81c6f48a827348ee8
- vpsfree-cz-configuration: b748fb08c3f5aac12b302414cc45936f663d1cbd..f4200e1066d185d7e47074cf6031d252e687223c

All consumers select final runtime 2ae541c. No migrations; no claims runtime or intermediate pins have been deployed.
