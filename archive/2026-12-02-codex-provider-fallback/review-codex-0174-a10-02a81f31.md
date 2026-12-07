# Codex 0.174 A10 fork-settings affected review

## Findings

**Advisory — general/tests; risk/compatibility: the unchanged notification regression has an initial-revision delivery race, consistent with the recorded quick-test failure.**

Final DW `02a81f310b735851abf1471309eb908a035464af`, `portal/cmd/workspace-portal/team_reporting_predecessor_test.go:309–318`, `:980–1003`; `team_reporting_commit_barrier_test.go:140–149`.

The fake broadcasts initial `revision-0` to a separate observer connection, then replies to thread/start on the ordinary connection. Completing the websocket write does not establish that the observer callback consumed that revision before `barrier.arm`. The arm can therefore retain an empty prior revision. The old/duplicate-notification test subsequently constructs two notifications from `arm.revision` without requiring it to be nonempty; an empty revision invalidates the observer. This is a safe false failure, not a fork-settings or production data-integrity defect.

The lead's exact terminal-receipt clarification records the first full selector failing at `TestNativeReportingPredecessorSetup/materialized_receipts_survive_reconnect_and_held_queue`, line1003: `predecessor member-one receipt_arm: commit observer invalidated: invalid-read-state`. This is consistent with the source-visible race; no captured notification payload proves which frame was empty. The later passes do not establish deterministic ordering or eliminate that race.

Smallest improvement: synchronize the fake's initial revision consumption with the barrier before deriving an “old revision” test value, using a bounded channel/event acknowledgement rather than sleep, polling, dropping malformed events or weakening native commit validation. Preserve the existing fail-closed behavior and no-later-work checks. Root may accept and record this Advisory without holding A10.

**No Blocking or Important findings. Fork correction and source/history are otherwise ready for root-released A10. This is not a no-findings PASS.**

## Exact evidence and scope

Authoritative packet `codex-update-0174/review-ready.json` independently matched SHA-256 `b80b8fe9b51a8e61021a26ce4f767191bc729d03bfa971dfefd6244dd80931f0`, mode0600. HIGH risk; all four mandatory lanes applied directly using the retained skill/references and applicable guidance. Independent reviewer0, saved `gpt-6.1-sol/xhigh/read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`; no override, authorship or nested agent.

| Repository | Complete reviewed base → head | Final tree |
| --- | --- | --- |
| CW | `2cd41c4f32b71179eae80ff1f6c2fc749195cb39` → `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| DW | `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` → `02a81f310b735851abf1471309eb908a035464af` | `014cf2430be324ef99256d823fb68992d461ea46` |
| configuration | `8944bada2c0b2b306ce7f8550580b5592d35c047` → `151af3d6b8579dcb9a405fa3cf35bc81044ec1ab` | `af86c6e828feb1a7ddcc9183a1a50fe95fe988e6` |
| workspace | `de32a36c590e7acb8711e364a612562f8da200f5` → `d1603b5ca3f31d2930302ea0b39345e2554b4745` | `2b3281711efd5737251f46bd30fd632a7df36e03` |

Complete histories, latest diff, final inventories, relevant consumers and design.md:10333 onward were inspected. Local heads/trees, clean indexes/worktrees and packet-range patch hashes matched. DW's complete ced7→02a binary-diff hash is `ad5886f29557f49a2f5fff659bed5c3fd7893d523a7df775ffea82a2a753994f`; latest5906→02a matches `72c4b01ad9b2df0d1192f451f8e382fb8e9f8943118cf88d6a69ee16917bb8a7` and changes only the two stated tagged test files. Publication/SSH equality and joined-handle claims are supplied evidence, not fresh network/live observations by this reviewer.

## Fork correctness and remaining lane conclusions

**General/correctness/data integrity.** The shared test helper calls the real pinned CW `ForkThread` with the already validated parent's Model/ModelProvider/ReasoningEffort and the read-only policy. It constructs a fresh settings value, leaving ProjectID empty; the pinned CW request rejects nonempty ProjectID and forwards the selected fields through the ordinary fork API. It does not update the child afterward. Every resume remains policy-only, retaining its independent persistence test.

Before any child turn, the native fixture checks exact child identity/cwd/fork parent, current model/provider/effort, inherited saved bootstrap/receipt tuples and the child-owned persisted settings. The same saved checks run after the later0.174 restart before resume/overrides. The bounded reader selects the latest child-owned `event_msg/thread_settings_applied` by `payload.thread_id`, not a copied parent's snapshot or generic turn context. Pointer fields reject missing/null/empty model/provider/effort and collaboration fields; the nested collaboration selection must agree. A later mismatched child-owned snapshot supersedes an earlier good one and fails. There is no repair, retry or fallback to an ancestor record.

**Architecture/repetition.** The small shared fork helper is used by native and fake consumers; the existing bounded regular-file rollout scan is extracted once and reused by the old collaboration reader and new narrow child-snapshot decoder. No production client/API, general event framework or duplicate provider policy is introduced. Existing collaboration-mode record semantics are preserved by the extraction.

**Scope/proportionality.** The correction addresses the ordinary fork's explicit new configuration; it does not change resume semantics, assume parent project can be supplied, enable a different prediction mode, or patch production fork behavior. The fake uses independent model/provider/effort defaults, the real CW transport and one fork RPC. It checks request flags/cwd/policy/omitted project, inherited history, source preservation, no update/repair turn, reconnect and refusal/cancellation without retry. Copied-parent/wrong-owner/missing/null/mismatched/latest-wrong snapshots are covered. This is proportional fixture-owned coverage; the Advisory concerns an unchanged observer test.

**Risk/compatibility/recovery.** All source after21ff changes only test files; operator/provider-count/runtime/CW/native/settings/receipt/schema and recovery behavior remains literal. The initial exact-turn and later strict saved-entry assertions retained in5906 close the two prior Important findings: direct repeated report text is bound to the returned turn without global uniqueness, while saved bootstrap/receipt native turn/client identities are checked after migration/restart/fork. No missing settings can be concealed by a child report turn because the new proof precedes it. Actual native persistence remains an execution gate.

## Quick-test transient and evidence limits

Per the lead's authoritative terminal-receipt clarification:

- First exact full selector exited1, Go package0.643s, elapsed about54.797s; unified exec session10558/chunks7c704f ande418b6, joined/closed. Failure is quoted in the Advisory above.
- Isolated exact failing subtest exited0, package0.238s, elapsed29.014436s, chunkbe8c54. Temporary error-detail instrumentation existed only in this isolated run, emitted no detail, and was reverted.
- Final gofmt/diff plus identical full selector exited0, package0.745s, elapsed21.586198s, chunk9be761, joined. The final packet records this PASS only.

These are terminal tool receipts plus the persistent packet. **No raw quick-check log/result files were retained**, and this review assigns no invented paths, hashes or modes to them. The final PASS is valid evidence at its stated selector/source scope; the isolated instrumented run is not described as an identical-source rerun. Bounded reruns after stopping on the first failure are acceptable diagnostic evidence, but do not resolve the source-visible ordering Advisory. No claim is made that the exact original malformed frame was captured.

## Whole history, pins, migrations and documentation

Complete DW series is099f →21ff →3ca8 →71c →5906 →02a. Retained099f is the supported separately reviewed/deployed profile342 boundary; runtime selection and test corrections retain their recorded distinct reviewable purposes. Superseded e8c5 is absent from final ancestry; no obsolete alternate protocol/implementation/shim remains. CW has its unchanged one commit. Configuration and workspace each contain exactly one direct final pin commit; superseded repeated consumer pin streams are consolidated. **No migrations, repeated dependency/pin/generated stream or product API/schema/persisted-format changes.**

Raw-byte normalization against625c/81c2 consumers changes only the required DW revision/timestamp/NAR and workspace URL/original revision. Both select DW02a /1796614852 / NAR `sha256-gJ7WotD0nZj+3QOGbSLW9xsoa0FCjnxbrDQQYUV9IAQ=`. Recursive follows-resolved input graphs match DW. Runtime flake inputs, Go module/sum and vendor declarations remain byte-identical to5906. CW7e79, Numtide08b7, immutable catalog/vendor, extension39470 and sibling/configuration/DeepSeek semantics remain unchanged.

No product guide or KB update is useful for this private fixture request/snapshot correction. The helper comment owns the lasting fork-versus-resume rationale; focused tests own the snapshot assertions; design.md and A9 artifacts own diagnosis/execution provenance. Existing README-routed package/update/provider/recovery guides and consequential prerequisites/old-reader limits remain intact. Prior [0.174 reviews](review-codex-0174.md), [composition review](review-codex-0174-composed-21ff4df2.md), [A8 review](review-codex-0174-a8-71c585a2.md) and [A9 findings](review-codex-0174-a9-e8c5eaf1.md) are reused only at literal unchanged scope with root's5906 closure independently inspected.

## Remaining gates

After Advisory disposition, root owns fresh exact-head A10 preparation and one full seven-stage stop-first acceptance. A10 preparation/execution remain unrun; no attempt10-named files were present during inspection. Prior partial native results do not compose a new complete PASS. Retain05c roots/offline revalidation, immutable native/catalog/compiler identities, short-temp/socket bounds, original timeouts and joined teardown. Native upgrade/naming/maintenance acceptance, final system/app builds, actual native/helper cutover/canaries and default integration remain separate gates/authorizations. No live success is claimed.

Reviewer ran no tests, builds/evaluations, CI/native/provider/browser/deployment/live actions. Only read-only file/Git/hash/graph inspection and this report write were performed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
