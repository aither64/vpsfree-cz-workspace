No Blocking, Important, or Advisory findings in `c3b4fac6466acbdf3cd979cc8b019b93e5566735..4e5bacaaf5661122d869dc2817cebad3011708ba`. Completed all four lanes myself.

- **General/risk:** CLI-discovered receipts require the original live journal, recorded root, nonempty matching evidence and saved tracking identity. Browser receipts continue to use their browser target. Validation remains read-only.
- **Architecture/scope:** The correction is localized and reuses existing proof helpers. No unnecessary abstraction or scope expansion.
- **History:** One focused commit, with supporting tests and documentation. No obsolete unmerged approaches, fixup commits or repeated update streams. Previously merged history requires no consolidation.
- **Migrations/compatibility:** No migrations, schema changes, new persisted fields or protocol changes. Rollback restores the earlier refusal behavior without requiring state conversion.
- **Documentation:** The explanation belongs in the README-linked [archive recovery guide](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-archive-process-recovery/dev-workspace/docs/session-archive-recovery.md:214), matches the implementation and preserves existing recovery guidance.

The regression tests cover tracking movement, invalid or missing proof, browser-target refusal and receipt immutability. Quick-check success is reported by the packet; I ran no tests. Live retry and deployment validation remain outside this review.