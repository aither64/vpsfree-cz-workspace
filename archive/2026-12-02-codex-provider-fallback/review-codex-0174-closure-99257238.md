# Codex 0.174 narrow review closure

## Remaining finding

**Important — general/correctness; risk/compatibility: collaboration-mode assertion reads a field the pinned client never supplies.**

DW commit `992572388b47dc5181cf29aa653dfff093128e0b`, `portal/cmd/workspace-portal/team_reporting_native_integration_test.go:361–363`.

`requirePredecessor` compares `saved.CollaborationMode` from `client.ReadThreadSettings` with the seeded `"default"`. At the unchanged pinned CW `7e797e43385f36d7053a12d2d3b6c597f6baf4ec`, `codex/client.go:4124–4158`, that method returns only model and reasoning effort; collaboration mode remains the empty Go string. `newPredecessor` calls this assertion at DW line 389, before any upgrade. The strengthened fixture therefore cannot reach its migration assertions even with correct native behavior. Compile-only verification cannot detect this mismatch.

Smallest correction: keep the pre-override assertion, but read the actual persisted collaboration mode from the returned rollout path with a private test reader following the existing CW record semantics (`codex/timestamps.go:130–210`: latest applicable `turn_context` or `thread_settings_applied`). Do not delete the preservation assertion or change production client behavior solely for this fixture. The owning parser is internal to CW; it is not an exported DW helper. My initial notification's reference to the complete CW upgrade fixture as a collaboration-mode reader was imprecise; the applicable implementation reference is this owning rollout parser.

**Disposition: NOT PASS. The single original Important is not fully closed. No other findings are raised by this bounded closure.**

## Inspected correction and dependent pins

The requested exact additive diffs, parents, heads, trees and clean worktrees/indexes were inspected directly. Refreshed packet SHA-256 matched `9530a94e5be35f41f31971b761b4f6df90f5c8c3010fd237a469e836e6e23028`; all three additive patch hashes matched its `review_fix_patch_sha256` values.

| Repository | Exact additive range | Head tree |
| --- | --- | --- |
| DW | `467452652b00f91014bcace1215e5e1de165c534` → `992572388b47dc5181cf29aa653dfff093128e0b` | `64aae2ac235bad9db43287b5e87a2120d2dc1347` |
| configuration | `4981705d1cdcaeb03e16d30d61d33bade33129af` → `f08ff16d0439addabba3d1a38818f9ecf6bc84e9` | `da7f58bf89a433b611538ffe146958165310c03a` |
| workspace | `05e7010ef2ece8c2df4486f0cb9bc117483cd679` → `f7fd743b9215673a216e77b77e51326f5c5b5d67` | `ef9b37a013b57a5766cec6724a550a6a1a47d2d2` |

DW changes only the selected native integration fixture. It now seeds three distinct predecessor texts/projects using durable send receipts; compares saved identity/project/provider/model/effort before resume overrides; compares exact receipt values and a two-entry queue with order and cold-thread checks; and wires those checks through client reconnection and subsequent 0.174 starts. Fork parent/settings/predecessor-text assertions are present. Reporting inventory, duplicate acknowledgement and ownership checks remain. Both the native home and client receipt store are copied separately for the old-version probe, preserving the no-serving-state/downgrade-safety limitation. These additions address the requested missing coverage structurally, subject to the concrete failing assertion above and later actual execution.

Configuration changes only the runtime revision/NAR/timestamp. Workspace changes only the same nested runtime revision/NAR/timestamp and its declared URL. Both select exact DW992572. CW7e79, Numtide08b7, Go pseudo-version/sum, vendor hash, extension39470 and all configuration semantics remain unchanged. No production code, persisted format, schema, API or migration was added. Documentation no-update rationale remains valid for this private test correction.

Each supplied additive range contains one commit and no alternate implementation within that range. The original report's whole-history/one-commit/no-repeated-stream conclusions remain scoped to its original ranges; this narrow correction review does not certify consolidation of the now-repeated unconsumed dependent pin updates for eventual integration. No unrelated prefix or repository investigation was repeated.

## Limits and reviewer

The supplied strengthened-selector compile-only PASS (0.074s, no tests run) is accepted only at that scope. No tests, builds/evaluations, CI queries, native/provider/deployment or live actions were executed by this reviewer. Exact-native migration, remaining long acceptance, final artifacts and activation are still unrun. The accepted live 0.172/profile341 baseline is unchanged by this review.

Retained independent reviewer0; saved session settings `gpt-6.1-sol/xhigh/read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`, unchanged from the verified original review. Mandatory-review procedure and affected general/risk concerns applied directly; unchanged architecture/scope/documentation conclusions reused only at their proven scope. No overrides, source authorship or nested agents.

Original review: [review-codex-0174.md](review-codex-0174.md).

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
