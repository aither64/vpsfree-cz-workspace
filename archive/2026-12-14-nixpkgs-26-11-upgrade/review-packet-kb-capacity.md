# KB runtime verifier capacity correction

The user asked to correct the recurring estimate that a disposable KB smoke must reserve unrelated sparse image growth. The [release brief](design.md#k-direct-verifier-storage-admission) identifies the preparer, the source of the mistaken instruction and the actual campaign budget. The project worktree is `worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-kb-contracts`.

## Complete series

- Base `80dcb9796fe94d11136646cc951420aba860178b`, published master.
- Published and reviewed `e0b6bed521da0fef4c499ef431bada9a9c2b6b4b` qualifies the KB fixtures on NixOS 26.11. See [the fixture review packet](review-packet-kb.md).
- `d74ee2f74755565196630e23794e920821d010f2` corrects capacity admission, allocation reporting and the operator contract. The previous unpublished draft was amended after identifying a reporting discrepancy. No other history, pin change or migration was added.

The new diff is confined to `tools/runtime-verify.rb`, `tools/test-runtime-verify.rb` and `cluster/runtime-contract.md`. Both project commits form the final branch history. The lock SHA-256 stays `14fb66dd2f1b9489b9c8c0a2045ad8cd253eed7e5427c169a5b1b1df086e7bff`. E and P continue consuming the launcher and source metadata from `e0b6bed`. The image accounting change applies only to the separate public verifier. Its smoke will qualify the revised exact source.

## Contract and checks

- The schema-1 capacity input accepts zero external growth without a basis. A positive charge requires a nonblank evidence description on the same filesystem budget. The preparer must use documented coincident commitments and fresh free-space measurements. Earlier campaigns keep their own package and receipt.
- Start charges the campaign's image and writable growth plus assessed construction costs. Resume and capture prove the existing immutable image identity from continuity, preserve physical allocation observations and continue charging remaining writable growth. They apply no construction headroom or overlap. Guest and launch/recovery gates stay in the owning engine.
- `cluster/runtime-contract.md#verification-and-limits` is the authoritative operating guidance. The workspace's historical October note is corrected independently as a coordination record and keeps its archived receipt. The campaign measurements and estimates belong in the session.
- Clean exact head, whole-range whitespace and pinned Ruby syntax passed. Focused verifier tests, excluding the existing public Nix projection, passed 38 tests and 948 assertions. These include the 45 and 48 GiB equality and one-byte refusal cases, lack of sensitivity to unrelated sparse files, basis validation on reread, retained image identity and no-build costs. The strict normal suite and exact-source disposable public smoke remain distinct checks.

High risk because verifier decisions gate launch and retained guest handling. Reviewer0, saved Sol/xhigh, covers general, architecture, scope and risk. Review the complete branch and the operational contract at the new head, with particular attention to pre-creation validation, receipt compatibility, phase accounting, continuity and recovery.
