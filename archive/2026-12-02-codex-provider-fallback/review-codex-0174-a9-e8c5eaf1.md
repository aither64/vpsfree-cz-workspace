# Codex 0.174 A9 exact-turn affected review

## Findings

**Important — general/correctness; risk/compatibility: the new transcript-wide text uniqueness check rejects the intentional repeated report turn.**

DW commit `e8c5eaf1016a09bc09c267635ad929eb87125977`, `portal/cmd/workspace-portal/team_reporting_commit_barrier_test.go:224–240`; consumers in `team_reporting_native_integration_test.go:588` and `:655`.

`awaitCommittedTurn` requires `textCount == 1` across all returned user history. The native fixture deliberately submits the same `send-report <stable ID>` on each warm member before and after restart, retaining the ID to test reporting deduplication. Correct preserved history therefore contains two occurrences on the second call, although the new target turn is completed and `targetCount == 1`. The barrier must reject that valid run. The new fake cases do not exercise two legitimate turns with the same report text.

Smallest correction: retain global exact-once invariants for the unique bootstrap/predecessor receipt messages, but validate a direct report seed exactly once on its returned turn (or supply its explicit expected historical occurrence count). Preserve the same stable report ID and existing deduplication assertions. Add a faithful same-text/different-turn regression; do not make reporting IDs unique to evade the invariant.

**Important — general/data integrity; risk/compatibility: post-upgrade/restart/fork reads remain text-only and do not verify preservation of the saved native turn/client identities.**

Same commit, `portal/cmd/workspace-portal/team_reporting_native_integration_test.go:461–464`, `:528–548`; `team_reporting_predecessor_test.go:105–125`.

The initial barrier now checks exact returned turn and client IDs, but later `requirePredecessor` still calls the text-only history helper. `requireFork` also checks only the predecessor text after its ancestry/settings checks. The saved `bootstrapTurn`, receipt turn and receipt client ID are not compared with those native history entries after the process/migration boundary. `ReconcileSend` cannot substitute: pinned CW7e79 `codex/client.go:5395–5399` returns an already accepted receipt from the private client record without consulting native history. A migration/restart that preserves text but rewrites native turn/client identities can therefore pass the later assertions. The accepted design explicitly requires the later strict reads to bind stored turn/client IDs (`design.md` following line10245).

Smallest correction: use one strict read-only saved-entry validator after upgrade/reconnect/restart and fork, matching bootstrap and receipt texts to their stored turn IDs, exact client ID and completed user-item identities/counts. Keep receipt-store reconciliation separate. These later checks should not wait for another event or retry; the data was already proved committed before the boundary. Include a regression retaining text while altering saved turn/client IDs.

**No Blocking or Advisory findings. Disposition: NOT PASS; two Important findings require a fix or explicit recorded decision before A9 under the mandatory-review procedure.**

## Bound source, packet and complete histories

HIGH risk; all four lanes reviewed directly using the mandatory-review procedure and retained applicable guidance. Independent reviewer0, saved `gpt-6.1-sol/xhigh/read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`; no override, authorship or nested agent.

Authoritative packet SHA-256 independently matched `9b0aec71a786c02ce353c1a80bdd53d0c7eac0295aed65e7530ad1f402a748eb`, mode0600. Complete source series, latest diff, final inventories, relevant consumers and design.md:10064 onward were inspected. Local heads/trees, clean worktrees/indexes and packet-range binary-diff hashes matched. Publication/SSH equality and focused-check results are supplied evidence; no new network/live check was run.

| Repository | Complete reviewed base → head | Final tree |
| --- | --- | --- |
| CW | `2cd41c4f32b71179eae80ff1f6c2fc749195cb39` → `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| DW | `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` → `e8c5eaf1016a09bc09c267635ad929eb87125977` | `6e0fee447775df86c8a1205e6463cd49ca43734d` |
| configuration | `8944bada2c0b2b306ce7f8550580b5592d35c047` → `ad7012f0519bc42e4857151236d5c8086553c4d4` | `aee2a28be1aabe51429607ee488aeebc317f9990` |
| workspace | `de32a36c590e7acb8711e364a612562f8da200f5` → `51555d8172c7d529887f9e204ca984f29e609945` | `441a5e0529659bdf6d9e3e5f7f1821de578e87ae` |

Complete DW series is099f →21ff →3ca8 →71c →e8c5. Its ced7→e8c5 binary patch hashes to `8c75cbf0c11270a11ea25298086ab8e1c1b743857f04d9a7836c57b3c16162e3`. Latest71c→e8c5 patch matches `20b2145cfff8e26c790b235f5e2c0a241922b28be1ef4c0f787be465ca0c0e50` and changes only the three assigned tagged test files. CW is unchanged; each consumer has one direct commit from its required base.

## Other lane conclusions

**General/event and failure behavior:** arm-before-submit captures generation/sequence and the last observed opaque revision without numeric ordering. Events arriving before the RPC reply remain in the bounded buffer. The mutex plus buffered notification channel avoids a check/wait lost wakeup; rescan is of retained events, not native polling. New same-thread revision followed by later idle is required before one turn-state and transcript proof. Wrong turn/status/user/client/count evidence fails rather than resubmitting or waiting for a greener result. The two integration gaps above limit those otherwise appropriate checks.

**Architecture/repetition:** the same small barrier is used for bootstrap, ordinary Send and later direct seeds. One separately ensured ObserverOnly client belongs to each explicit daemon start; it has implicit resume disabled and uses no watch/subscription/read-state mutation. The callback retains finite metadata, does not call the client, and has an explicit overflow failure. CW observer sequences increase across connections; generation/coverage-loss checks prevent reconnect fallback. The ordinary client remains the submission/receipt/history owner. No production client/API or generalized observer framework was added.

**Scope/proportionality:** the event-driven fixture correction addresses A8's demonstrated accepted-receipt/history visibility gap. The fake uses the real pinned client, two initialized connections and channel-controlled event timing. Supplied focused selector PASS0.324s is accepted at its actual non-native scope, including early/late events, invalid evidence and cancellation/coverage loss. It does not cover the intentional repeated report prompt identified above. No broader test/native campaign was run for review.

**Risk/recovery:** the observer is closed before ordinary client/daemon stop and replaced after each explicit start; no event credit is intentionally reused across serving processes. Held-thread observations remain passive, and the cold queue assertions remain. Restart-witness code, production guards, settings, native source, receipt schema, authorities and recovery/journal behavior are unchanged. The two Important findings are acceptance integrity issues, not demonstrated product data loss or a native compatibility failure.

## Pins, history, migrations and documentation

Raw-byte normalization against reviewed68bd/bbf consumers changes only the required DW revision/timestamp/NAR and workspace URL/original revision. Both select DWe8c5 / timestamp1796610784 / NAR `sha256-RkWLaF3Xu09Yt6+O7C4BbMpcb3x66wWFVqT1x2jtJ9k=`. Recursive follows-resolved input graphs match DW. Runtime flake inputs, Go module/sum and vendor declaration remain byte-identical to71c. CW7e79, Numtide08b7, immutable catalog/vendor, extension39470 and configuration/DeepSeek semantics remain unchanged.

The complete histories retain the deployed099f predecessor and distinct runtime/test corrections with their recorded purposes. Consumer pin iterations are consolidated into one final commit per repository. No obsolete alternate implementation, repeated dependency/pin/generated stream or transitional schema shim remains. **No downstream migrations or production API/schema/protocol/persisted-format changes.** Native storage compatibility still needs execution evidence.

Prior reports are reused only at unchanged scope: [099f provider review](review-provider-overview-unbound-099f7893.md), [0.174 source and closure/history reports](review-codex-0174.md), [21ff composition](review-codex-0174-composed-21ff4df2.md), and [A8 affected review](review-codex-0174-a8-71c585a2.md). The new barrier and call-site integration were reviewed independently here.

No product guide update is useful for private tagged synchronization logic. Test comments own its lasting rationale; design.md and preserved A8 artifacts own the diagnosis and execution record. Existing README-routed package/update/provider/recovery guides are preserved, including upgrade/data/old-reader limits. No KB change applies.

## Residual gates

A8 failed under0.172 before upgrade; partial first-four-stage passes are historical evidence only. A9 preparation/execution remain unrun; no attempt09-named files were present during inspection. After finding disposition, root owns a fresh exact-head driver/receipt/build gate and one full seven-stage stop-first acceptance retaining05c inputs, immutable catalog/native/compiler identities, short-temp/socket bounds, original timeouts and joined teardown. Native upgrade/naming/maintenance acceptance, final system/app builds, actual native/helper cutover/canaries and default integration remain separate gates. No current live success is claimed.

Reviewer ran no tests, builds/evaluations, CI/native/provider/browser/deployment/live actions. Only read-only file/Git/hash/graph inspection and this report write were performed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
