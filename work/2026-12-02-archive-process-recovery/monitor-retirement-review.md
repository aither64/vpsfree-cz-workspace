No Blocking, Important, or Advisory findings in `4e5bacaa..f806d0ff`. Completed all four lanes independently.

- **General/risk:** Only the internal `archive` action receives three minutes. Its archive and delete callers retain journal ownership, native proofs and partial-retirement recovery. Other actions retain 30 seconds.
- **Architecture/scope:** A proportional, localized timeout correction with no new abstraction, duplicated policy or retry mechanism.
- **History:** One focused commit. No obsolete unmerged approaches, fixups or repeated update streams.
- **Migrations/compatibility:** No migrations, persisted-format changes or protocol changes. Existing journals and receipts retain their recovery semantics.
- **Documentation:** The README-linked [recovery guide](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-archive-process-recovery/dev-workspace/docs/session-archive-recovery.md:168) accurately explains the batch budget and original-archive retry. Placement is appropriate; no guidance was moved or removed.

Remaining validation gap: successful live recovery of the 87-operation case. Quick-check success is packet-reported; I ran no tests and made no changes.