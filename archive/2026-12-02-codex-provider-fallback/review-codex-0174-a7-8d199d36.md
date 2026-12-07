# Codex 0.174 A7 source/history review

## Findings

**Advisory — general/tests; risk/compatibility: cancellation regression assumes one response/cancellation race outcome.**

DW commit `8d199d36c02ce60ad9eeab0c9c3286c8be218c83`, `portal/cmd/workspace-portal/team_reporting_predecessor_test.go:232–242`, `:448`, `:463–469`.

The fake server cancels the caller and then returns a normal successful bootstrap reply. The cancellation case requires the error stage to be exactly `bootstrap_request`. Pinned CW7e79's `codex/client.go:1258–1285` selects between a response channel and `ctx.Done()` without revoking successful responses. If both are ready, the response may win; the shared helper then correctly stops at `bootstrap_idle` because the supplied idle callback checks the canceled context. The regression nevertheless reports a failure. This is a source-visible nondeterministic false failure, not an observed failure in the supplied passing run and not a production cancellation bypass.

Smallest correction: for the cancellation case assert `errors.Is(err, context.Canceled)` and preserve the existing no-subsequent-resume/receipt-turn/queue assertions, allowing either legitimate pre-send cancellation boundary. Alternatively synchronize fault injection so the chosen RPC error boundary is deterministic. No production client change is warranted.

**No Blocking or Important findings. Source/history otherwise ready for the full A7 acceptance. Root may accept and record this Advisory without holding A7, or make the narrow test correction. This is not a no-findings PASS.**

## Bound identities and complete scope

Authoritative private packet `codex-update-0174/review-ready.json` was mode0600 and independently matched SHA-256 `e0a509d49fadac8d36217109e8ff37787a123f8f2467ddec4fcc1aa2733bc37e`. HIGH risk; the complete mandatory-review skill and all four lane references were read and applied directly. Applicable workspace/repository procedures and unchanged prior reads were retained.

Retained independent reviewer0; saved `gpt-6.1-sol/xhigh/read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`, unchanged. No overrides, source authorship or nested agents.

| Repository | Complete reviewed base → head | Final tree |
| --- | --- | --- |
| CW | `2cd41c4f32b71179eae80ff1f6c2fc749195cb39` → `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| DW | `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` → `8d199d36c02ce60ad9eeab0c9c3286c8be218c83` | `89a4369b861997c03468113f0b8410cebcd845d7` |
| configuration | `8944bada2c0b2b306ce7f8550580b5592d35c047` → `49015c6c682e61de9067e5380a934badeac876cb` | `84bb570afceb2bc57fc12d0b4fc24bb0bbdf0091` |
| workspace | `de32a36c590e7acb8711e364a612562f8da200f5` → `209f3a8ae80f20a4c518436cab40c1dbd47eb9de` | `60e59c85bbe649f0707b694e23e29865a66b103c` |

Inspected complete commit lists, final file inventories/diffs, source and relevant consumers. Local heads/trees and clean worktrees/indexes matched. The packet's DW range starts at099f; this review additionally includes ced7→099f as assigned. Its complete ced7→8d binary-diff hash is `d62f85833dceb65e65dfa7c3d82ad7a760e794073dfddb3e02e2629274bb5961`; the packet's099f→8d hash also matched. Latest21ff→8d patch matched authoritative SHA-256 `30fbd99544c83e507bdcf8b26e9263c309676dc9be1592dfb9888c5aab1e60f1`. Configuration/workspace complete patch hashes matched `f31226379293f465e102ff4e8e315934213fe4aabd590597ed73479b6483547b` and `8cfc7e64b62d379389822f5b2725b8acd27c0864cf85f956a76aebf4ee4c1ce2`. Publication/SSH equality and joined-handle claims are supplied evidence; no new network/native/live check was run.

## Four-lane conclusions

**General/correctness/data integrity.** The same unexported constructor is called by the native fixture and regression for member-zero, member-one and held. After exact project/thread creation, it sends one distinct deterministic direct bootstrap on the loaded predecessor, waits idle, requires `HistoryMaterialized`, and reads the bootstrap exactly once before the ordinary receipt-bearing Send. It then requires a distinct nonempty turn ID, exact client ID, no queue receipt and no steering, and both texts exactly once. It does not manufacture receipts or bypass production Send/resume policy. The direct bootstrap occurs only before the first0.174 start, so it cannot repair missing post-upgrade history or conceal an upgrade fault.

The latest diff preserves saved project/provider/model/effort/collaboration read-back before overrides, exact persisted receipt reconciliation, held unsubscribe/nonloading/two-entry queue/order checks, both warm members' explicit resume/report loops, subsequent native starts, fork checks, reporting inventory/duplicates/ownership, and separate old-version home/receipt snapshots with their no-downgrade limitation. History checks became stricter by requiring exact-once occurrences. The cancellation Advisory concerns the regression's expected stage; the helper still fences receipt Send on cancellation/failure.

**Architecture/repetition.** The concrete pinned `*codex.Client` and existing fake App Server/handshake/transport helpers are reused. The native fixture owns native processes, reporting and migration; the small shared test constructor owns the missing setup precondition. This prevents a mocked copy of predecessor construction from diverging. The fake server models only the operations required for this regression; no production API, receipt framework or alternate resolver was introduced.

**Scope/proportionality.** The two-file test-only correction is tied to A6's proved0.172 setup failure. It changes no product/runtime/native/CW behavior. Its focused real-client regression covers old-order refusal, all three constructors, durable client recreation, exact histories, held queue observations and bootstrap refusal/missing persistence/cancellation. The supplied focused selector PASS0.260s compiled the tagged native fixture but did not execute it. No broad suite or upstream conformance campaign is needed to assess this owned setup change. The Advisory is a small test robustness correction.

**Risk/compatibility/recovery.** Every deployed099f-owned blob is preserved. The complete latest diff contains only the two stated test files, leaving all reviewed21ff production/composition bytes intact. The original Important state-preservation gaps remain closed in source. No source receipt/schema/settings protocol, native rollout rule, admission, lock, Stop/cancel/deadline, effect or recovery contract changed. Genuine native migration behavior remains to be established by the full new acceptance, not inferred from fake persistence or A6's failure.

## Pins, whole history and migrations

DW's exact complete series is099f →21ff →8d with no extra commit. Retaining099f is justified by its independently reviewed, live-consumed profile342 predecessor boundary. The runtime selection and later test-only acceptance correction have distinct reviewable purposes and the packet explicitly retains that split. No obsolete implementation, alternate protocol, shim or superseded behavior remains.

CW contains its unchanged one compatibility commit. Configuration and workspace each contain one direct-from-required-base update; superseded4d6+11ae andcf198+f542 streams are absent from their final histories. Current490 and209 trees exactly equal the superseded final11ae andf542 trees respectively. Raw-byte normalization from reviewed4d6/cf198 changes only the required DW revision/timestamp/NAR and workspace URL/original revision. No repeated dependency/pin/generated stream remains. **No migrations in the affected downstream repositories**, including no transitional persisted-state migration.

Both consumers bind DW8d199 / timestamp1796603625 / NAR `sha256-Gkck1t38onO+VY2AVfUdVxD/92KHKTRvmsXXsM1nPtE=`. Recursive follows-resolved input graphs match DW. DW's lockfile, Go module/sum and vendor declaration remain byte-identical to21ff; CW7e79, Numtide08b7, catalog/vendor/extension39470 and configuration/DeepSeek semantics are preserved. No unrelated pin or native override exists.

Prior reviews are reused only at literal unchanged scope: [099f provider review](review-provider-overview-unbound-099f7893.md), [0.174 all-four review](review-codex-0174.md), its [passing source closure](review-codex-0174-closure-a3de640c.md), [history closure](review-codex-0174-history-984fdfa7.md), and [21ff composition review](review-codex-0174-composed-21ff4df2.md).

## Documentation and residual gates

No product guide update is useful for a private predecessor-ordering correction. The nearby helper comment and focused test own the durable bootstrap/receipt rationale; `design.md:9598` and preserved A6 artifacts own diagnosis/execution provenance. Existing README-routed package/update/provider guides remain byte-identical, with state-preservation acceptance, recovery and old-reader limitations intact. No KB or supported command/API changes need documentation.

A6 failed under0.172 before accepted predecessor setup and before any0.174 start; it is not a migration result. A7 preparation/execution remain unrun; no attempt07-named files were present during this inspection. Root owns the fresh exact-head driver/receipt/build gate and one complete seven-stage stop-first execution, retaining05c roots and A6 short-temp/socket/catalog/namespace/cancellation/teardown constraints. Earlier partial stage passes remain historical evidence only. Final system/app builds, actual native/helper cutover, canaries and default integration remain separate gates. No live/UI/CPU/full-managed-upgrade success is claimed.

Reviewer ran no tests, builds/evaluations, CI/native/provider/browser/deployment/live actions. Only read-only file/Git/hash/tree/graph inspection and this report write were performed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
