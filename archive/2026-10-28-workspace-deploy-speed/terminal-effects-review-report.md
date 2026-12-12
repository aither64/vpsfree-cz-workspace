# Independent affected review: private terminal membership

Reviewer0 report received 2026-10-29 and saved by the lead because the reviewer is read-only.

## Decision

NO new Blocking, Important or Advisory finding in the assigned additive private proof contract or its inspected interactions. The current-turn membership remedy is acceptable in the reviewed source. This is source review, not native/VM acceptance or deployment/integration approval.

## Exact scope and settings

- Affected diff: `1acfb443b8024eb9129519ca919f5257fc18bdbd..e2a7697ebdb6af35bdcc627f725b1f37c2984134`, 11files +766/-35.
- Final runtime tree `fe038cf2a486b1ff3e6f8a89b8f17c961adb5867`; base remains `d0e4318cb1872feb69f3109f032870c310f14bdf`.
- Client remains `b7940de051e56a2d98f109bc8149544312bc21ba`; no public-client review repeated.
- HIGH risk. General, architecture/repetition and risk/compatibility lanes applied. The original completed scope/proportionality and unaffected whole-history conclusions are retained, not rerun.
- dev-session current from the bound tracking CWD matched2026-10-28-workspace-deploy-speed; both DEV_SESSION variables absent. Live roster reconfirmed reviewer0/thread01a182cd-7ee0-74d3-b251-99627f1e5f7e, gpt-6.1-sol/xhigh/read_only, purpose review, ready. No overrides or nested agents.
- Read the affected packet, full original report, accepted design amendment, author receipt, fold/evaluation records and complete affected diff, producer/transport/consumer wiring and regression sources. Reused unchanged applicable procedures/AGENTS and mandatory workflow; applicable lane references read.
- Read-only throughout: no source/report writes, tests/build/native/VM, fetch/push/publication, deployment/integration, claims or lifecycle actions.

## Proof producer and identity

`portal/internal/maintenance/observation.go:252–286` creates a digest only after matching an existing nonterminal item of the same kind in the same tracked turn and while coverage is valid. Unmatched/duplicate/reused completion or changed type poisons the turn. Late-watch completion does not create membership. Snapshot exports a fresh sorted slice only after live connection, exact turn and Covered checks (:298–342). Disconnect, typed normal-close, gap, poison, generation/watch loss and turn completion export no usable digest evidence. Digests stay on the existing observedItem; they are not a second persisted authority.

`terminal_statusless.go:21–40` is the single producer/consumer encoding rule. It checks nonempty thread/turn, type/id and stock shape, hashes the full item plus domain/thread/turn, uses encoding/json UseNumber and retains nested unknown fields, arrays, missing/null and numeric spelling. It removes irrelevant object-key ordering/whitespace without float precision loss. Full payload changes cannot match solely by item ID/kind. Conservative serialization/numeric differences can refuse rather than grant proof.

## Consumers and final reproof

`native.go:189–205` obtains and validates the initial live snapshot BEFORE descendant history. It clones the immutable sorted set. `native_effects.go:222–235` permits exact digest membership only for the parent's captured SourceTurn; other turns and child histories retain independent completed-containing-turn rules. Both parent passes use the same set; `native.go:241–275` applies it again to exact selected-turn cleanup. Duplicate current statusless identities refuse within each complete enumeration. Other effect/command-exit/background/descendant/loaded/lifecycle checks remain independent.

`native.go:226–235` obtains fresh final observation, validates it and requires Covered/WaitReady, unchanged generation/pending MCP item, nondecreasing sequence and exactly equal digest set. Existing m.observation → CallOwner checks still bind live portal process and exact owner/native tuple on every snapshot. Every full Renew and pre-HUP VerifyWait uses this path. Aggregate readiness, empty/missing membership, an old lease or history row alone supplies no exemption.

The projection does not enter WaitProof, operation persistence, the admitted local finish permission, VerifyFinished or orderly-close continuation authority. Completed-turn final cleanup remains a separate proof. No concrete interaction defect with the lead-inspected completedTurn/declined/image or VM corrections was found; this review does not create a redundant independent confirmation gate for those direct remedies.

## Bounds and failure behavior

- Maximum512 terminal statusless digests; a513th completion poisons coverage instead of truncating. Existing effect-map bound remains unchanged.
- `terminal_statusless.go:25–27` bounds transient item encoding at256KiB. Payload is reduced to fixed-size hashes; no raw search/results transcript is retained/exported by this projection.
- Validator (:43–57) requires <=512 strictly sorted unique lowercase64-hex values.
- `owner.go:53–60` accounts for the full response envelope AND newline within64KiB. Oversize/malformed projection becomes bounded refused output without coverage/readiness.
- Producer and private consumer validate independently; CallOwner still verifies exact echoed owner/native identities (:187–202). Private endpoint remains same-UID/exact-operation control, with no new action/RPC or public route.
- Snapshot copying and cloning avoid mutation/aliasing of reducer evidence. No new lock, I/O in the reducer or client callback recursion was introduced.

## Architecture and compatibility

One small runtime-owned helper covers canonical item identity and statusless membership comparison. The reducer, existing private socket and NativeAdapter are the actual producer/consumer chain. No client API, provider pin, native setting, new service, event log, scheduler, parser or cold-load path is added. Owning documentation accurately explains current-turn hashes and their lack of post-loss authority.

Missing projection is empty evidence and cannot admit a statusless row. An older strict private decoder may refuse the additive field; both cases fail closed. That is compatible with the recorded initial/unreleased private-contract provenance and natural-idle/Cancel fallback, not a reason for a transitional schema path. No SQL/native/submission migration or persisted format change is added. Original schema1/migration/rollback/predecessor conclusions remain.

## Affected history and fold conclusion

Independently verified clean final HEAD/tree and exact merge base. e2a tree equals authored/tested `d240ecac0ce62d9591b592efea095088d791088a` with empty whole-tree diff. Seven groups: bad9d57b,7ce7fae6,9f1b22c9,07705842,045a74bb,920b1393,e2a7697e.

Image/cleanup follow-ups folded into core07705842; VM correction intoe2a. First three commit IDs unchanged. Independently compared UI/native patches: unchanged content with new parents. Five runtime pin files have zero delta from1ac. No new repeated update stream, obsolete own-branch iteration or transitional migration remains. Supporting tests/docs are in core; VM assertion remains in VM. Before/after evaluation receipts retain identical source/package/modules/client identities, differing in Git head only. These prove the stated pure fold and input continuity, not native behavior.

## Evidence and residual acceptance

Inspected author quick script/log/status0: maintenance units3.435s, maintenance race9.689s, web tail1.232s and command owner/lifetime1.305s. The integrated tests exercise reducer→NativeAdapter→Controller.Renew, both parent passes/current cleanup/final snapshot, full identity/payload/numeric matching, invalidation/changed sets and independent effect/descendant refusals. Private projection tests cover512 entries, malformed order/hex/duplicates, exact full envelope/newline boundary, overflow refusal and Unix roundtrip. No checks rerun by reviewer; no new duration/build claim.

Actual stock-native FIVE cases, real production VM and composed launcher acceptance remain UNRUN, not waived. In particular, the current native fixture does not drive a completed webSearch/sleep before the maintenance call; passing its existing five cases alone would not establish real event-versus-history full-payload digest compatibility for this new path. That remains an explicit acceptance/evidence limit for lead's verification plan, alongside actual retained reader lifetime, typed-close/final flush, effect refusal, HUP/drain/exit and recovery. Synthetic integrated events prove owned logic, not upstream wire equivalence in execution.

Original four-lane review and unaffected history/scope/migration conclusions remain preserved. No new source-review finding blocks the lead's next acceptance disposition. This report itself starts no tests or operations. Deployment approval remains withdrawn, integration unapproved, session open.

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
