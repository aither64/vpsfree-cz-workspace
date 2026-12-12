# Retained-observer material revision: final review packet

All intended provider/runtime/source fixtures and documentation are committed. Quick checks passed. This packet requests independent review of the material proof/lifetime revision, not approval to deploy or a claim of native acceptance.

## Requested outcome and user limits

The user requested faster compatible workspace updates, cooperative pause/update/continue for restart-required updates, faster portal shutdown and visible restart reasons/timings. Accepted decisions: indefinite safe WAIT with progress/Cancel, one initial natural-idle MCP bootstrap, no forced timeout, cancellation ending at native drain, stock Codex0.164 without a fork. Cold/inactive work stays idle; queues/goals/settings are preserved. Current user steering is **“continue working, but deployment approval is withdrawn”**. No deployment, live activation or machine reservation is authorized; default integration is separately unapproved and no lifecycle action is authorized.

Supported cooperative coverage is explicit: only turns observed continuously from native turn/started on the preexisting ordinary activity subscription may pause. Uncovered turns receive no synthetic notice/resume obligation and wait for natural idle. Guaranteed automatic pause of arbitrary already-running uncovered turns is not claimed. Assess this limitation honestly against the accepted outcome; do not silently broaden capability or recommend unsafe attachment.

## Exact repositories and series

Worktrees are under `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/`, branch `2026-10-28-workspace-deploy-speed`.

| Repository | Base | Final head | Tree |
| --- | --- | --- | --- |
| codex-web | `58300182763a01de7248ddf7c6cb9a4f0c6216cb` | `b7940de051e56a2d98f109bc8149544312bc21ba` | `39c2892dca3e7745fe7f888c04bf3ca66e633624` |
| dev-workspace | `d0e4318cb1872feb69f3109f032870c310f14bdf` | `1acfb443b8024eb9129519ca919f5257fc18bdbd` | `6be2f94f49d64910fc49c9240212d145145109a7` |

Both worktrees/indexes are clean. Lead independently verified heads/trees, client old90 tree equality, runtime prefold40f32 tree equality and final UI blob `c89ef4cda77f21b8a7da1c3a487de03df9825863`. Fresh SSH defaults match client583/runtime d0. Client feature is published; runtime feature is not. Configuration/workspace worktrees remain unchanged at2d6837f0b9582bbd812ecccf6cd59b5685029e0a and668291226733ffdb18fe94588078994af02a8594; later generated selections need history/input assessment, and have no deployment approval.

Complete client series:

```text
792c3b09c7f6901a415ca8920b70cd1a46beddb9 codex: add durable steering for an exact active turn
2ee1e8cf3df10b74ab753ed5f99b23585d71667a codex: preserve structured RPC error data
b7940de051e56a2d98f109bc8149544312bc21ba codex: retain ordered observer events across write freeze
```

Complete runtime series:

```text
bad9d57bb2e2d54634247947d5834dabc934db45 portal: cancel ordinary requests during shutdown
7ce7fae642873ae26c17c29697efc682d6d0eb98 deps: select the final Codex maintenance client
9f1b22c976b21a5c9bafb994c2b832f2e6d7c504 host: add package switch decision and timing diagnostics
cb150ae1b9aeb8fac34177a88adae5128da4df7c maintenance: retain active turns through workspace updates
8e926457918384ced5190ee0f7af2e1319d27975 portal: show workspace update progress and cancellation
c0cf376d55545566cb56cf237f036974666c6fb6 test: cover native maintenance wait and drain
1acfb443b8024eb9129519ca919f5257fc18bdbd test: add production workspace maintenance VM acceptance
```

Inspect complete final diffs with `git diff BASE HEAD` and commit split/history, not only head. Runtime full own scope is80files+14110/-85. Delta from last accepted runtime937 is58files+5122/-354, including explicitly separated upstream changes. New client observer API relative2ee is4files+911/-14. Earlier client792/2ee and unchanged runtime conclusions need not receive a redundant full content review, but check their interaction with the new API/host lifetime and the final whole series.

## Why the proof changed

[Exact-native diagnosis](pending-proof-diagnosis.md) established the old pending-item history proof cannot work on the tested stock0.164 paginated path. ItemStarted is transient, only ItemCompleted materializes rows; paginated read/items/turns have no live overlay. History also cannot prove absence of other unfinished effects. More polling or changing decoding cannot fix that. Fresh native Subscribe/resume is not atomic loaded-only and can cold-load; it is forbidden as maintenance observation. The previous never-subscribing ConditionalSteer transport remains unchanged.

The accepted revision in [design.md](design.md) reuses only web/activity.go's existing service-owned ObserverOnly client. The same subscription/read loop must supply complete turn-start and all-effect coverage, survive writer drain and remain the live authority. This is substantive new behavior and is not approved by the earlier reviews. No native upgrade/fork, general stream service, FD transfer, durable event log, scheduler, unsafe resume or proof-only activation is intended.

## Review the new contracts and failure boundaries

Provider owns an opt-in ordered immutable event tap before wakeup coalescing, generation/sequence/watch boundary and invalidation, and irreversible exact-generation ObserverOnly write freeze. Callbacks are bounded memory-only, without client recursion/I/O; examine locking and races, detached payloads, read limits, subscription establishment/removal and late frames. Default clients/Send/ConditionalSteer must retain behavior. Freeze must join admitted writes, refuse pending RPC or future Ensure/RPC/reconnect/resume/unsubscribe/answers, preserve the original reader/protocol control and not revive recorder disk writers.

Runtime owns a bounded volatile current-turn reducer and private same-UID control beside portal.sock. No persisted owner reference or lease asserts current coverage. Readiness needs exact current thread/turn/item/server/tool/nonce/ack plus owner/generation/native PID/socket and all other effect cleanup. Missing start, gap, unknown/malformed data, overflow, watch removal, reconnect or owner loss invalidate proof. Coverage alone is not readiness. Descendant/background cleanup remains independent, while completed history supplies past/finished evidence only.

Retain pauses ordinary activity polling/subscription mutations and freezes before notices. Cooperative drain closes public HTTP and joins all existing application/native writer groups/resources, retaining only the same portal PID/Invocation, original read loop and private control. Do not systemctl-stop that owner before HUP. Ordinary SIGTERM/unexpected HTTP failure must still exit promptly; cancellation after irreversible freeze closes/restores the source portal, no thaw or reattach. Verify actual serve/Close/operation-WG ownership, shared HistoryReader/archive preparation joins, private control identity/retry and same-process tail lifetime. No pending writer may hide in the tail.

The worker rechecks exact proof after all writers drain before HUP intent. Loss before intent returns WAIT/restores writers; loss after intent stays recovery-owned, suppresses continuation and cannot authorize a second HUP/lease/call. Only the original admitted bounded local MCP invocation may finish after positive global drain despite later observer loss; no journal reconstruction/replacement handler may inherit it. Preserve Stop, Unknown, notice terminal-before-discard, source/target activation, one-use startup attempts, terminalResults eligibility and explicit post-restoration finalization.

**Accepted final-flush material ordering:** typed normal1000/goingaway1001 is still invalid/normal-close followed by disconnected; every EOF/untyped/protocol/size error is invalid/read-error. No prior poison is erased. Only the same retained live owner/generation, no positively observed active source after close, global drain and exact successful source exit may reach ordinary admitted target activation before the source history reply. Unproved Finished/ResumeObligation remain false. Passive destination VerifyFinished must prove exact original item/result/completed turn/cleanup before any obligation or continuation; negative/absent proof remains recovery-required. There is no WaitCompleted flag, offline parser, extra proof-only native start or thread load. SourceRecovered chooses the still-selected source before activation intent only after all original exit/effect/portal checks; it is never an exit waiver.

Review source-only acceptance fixtures as real consumers, including their assertions and honest limits. Native fixture uses real ObserveActivity/retained authority/private owner/HTTP+finishPortalOwner composition, normal watch before real turn start, actual native events/MCP and production verifier. It retains four prior modes and adds one real declared resumable exec/FIFO-held effect rejection (no fabricated events/status/history). Full suite is now FIVE cases; isolated negative selector is `^TestNativeWorkspaceMaintenanceDirectWait$/^other-effect$/^code_mode$/^strict=absent$`. Actual schema absence is a capability failure, not a reason to force features. Verify one-shot barrier cleanup/owned process isolation and no lease/HUP/obligation on the negative.

VM uses shipped switch/profile/systemd/worker with prebuilt A/B same native and C distinct launcher; external inference/guest-only fault barriers are synthetic. It asserts same portal PID/Invocation/native FD+peer/generation with HTTP closed and writers joined, owner live after successful source exit, then portal exit before activation; mixed uncovered/covered pre-HUP loss+Cancel and post-HUP owner+worker loss without stale lease/second HUP. Retain startup consumed-attempt recovery, exact terminal result dispositions, cold goal/queue/history preservation and selective continuation. Native/VM behavior has NOT run for this revision.

Local host operator is trusted to administer the filesystem; remote HTTP clients remain untrusted. Check origin/auth/payload/trusted workspace/thread resolution and bounded public reason projection. Do not introduce defenses against a compromised local operator. Check mixed-version reader installation/phase1 argv and explicit bootstrap; missing observer capability on older source must safely wait naturally.

## History, pins, state and documentation provenance

[Current complete history/input receipt](observer-revision-history.md) links all old/new series, range-diffs, binary/path proofs and evaluated graphs. Original90 provider tree is exactlyb794;9ff+90 follow-ups are one observer commit, preserving792/2ee exact identities. Runtime final tree is exactly prefold40f32. Source-author routed only two17-key public-reason lines from moved core into UI creation; final full file and whole tree match. All old original86/90 and prior reviewed/failed snapshots remain preserved, not rewritten default history.

One final client pin selects `v0.0.0-20261028232558-b7940de051e5`, source narHash `sha256-m6ZPmnXvZ4mpGi8cgMRWPYpekPKhKwndN2JuXjR9frk=`, vendorHash `sha256-AmMvOkdH3ujkguYs5I9fCyw+E6xG8NqoXOZS82x2Yo8=`. Only codex-web lock node changed; native/llm/catalog/unrelated graph remains equal. Superseded source/pin/fixture iterations are folded into owning final groups. Independently conclude whole-history/repeated-pin/commit split rather than accepting labels.

Upstream76c→d0 adds lazy directory pages and passive archive-repair corroboration. Architect's assessment in design.md identifies shared HistoryReader+admission cancellation joins, bounded request-local directory reads, distinct route/doc overlap and upstreamv65 assets. Rebase was conflict-free; exact18 upstream path added/deleted bytes and16 upstream-only blobs match default;78 feature-only blobs match old86 plus standard generated pin. Source delta is exactly old86+five final pins+upstream delta. Independently assess changed interaction and preservation; old86 is not claimed whole-tree equal to final.

NO SQL, native-version or submission-ledger migration. Initial private maintenance JSONschema1 directly includes final state/readers/MCP/observer refs/attempt/restoration/Stop/cleanup fields together. Volatile observation is never persisted proof. No supported deployed/released/external intermediate maintenance state exists, only disposable unit/failed-native fixtures. Preserve existing legacy/Unknown/cluster/lifecycle contracts and reader refusal for unsupported rollback. Inherited six deployed/default predecessor commits and later76c/d0 remain unchanged ancestry. Require explicit history/migration conclusion; prior SHAs are provenance, not literally integrated after rewrite.

Owning docs changed/checked: codex-web docs/reference.md and submission-storage.md; runtime README, docs/workspace-updates.md, maintenance-mcp.md and workspace-portal.md. Main-agent writing passes are complete, including final-flushdocs86a. Project explanations are separate from session rollout/history receipts. No production KB writes or deployment performed.

## Quick checks and evidence limits

- Provider full Go30.059s and protocol/observer races passed on9ff; typed-close races1.406s on90. Final exact-tree b794 compile9.351s and observer/typed-close/freeze/Ping race3.909s (Go1.393s); CI40787481342 success. No unaffected full Go repeat solely for history metadata.
- Runtime author frozen application fingerprint `d77fc1357fcdd1e789c7230877325ce8a2142e3cfc5fde4fc5665338df1a2203` passed full affected maintenance/cmd/web and relevant races, host258runs3496assertions and held/quiesce6runs28assertions. Parent equality before commit confirmed. [Author receipt](observer-revision-author-receipt.md) discloses absent standalone watcher logs/elapsed: raw output survives tool history; no exact duration claim or rerun solely to recreate artifacts.
- Final exact clean runtime batch110.690s passed: all+native-tag compile-only, pins,16 archive-preparation tests,8 directory/asset tests,6 HTTP/tail/Close races, shipped directory/maintenance browser tests, syntax/whitespace. Executed wrapper upfront artifacts `/tmp/workspace-observer-history-final-quick.{log,status,elapsed,source}`. Full host wasn't repeated because its exact libexec/test bytes are unchanged; upstream Go/archive differences covered by this batch.
- Final native fixture compile-only/gofmt/whitespace pass; no native binary execution after material revision. VM format/parse/direct+evaluated Python AST/offline IFD-disabled source eval pass. Its earlier snapshots included tracked peer changes but omitted untracked files; source eval is not final closure/runtime proof. The final exact whole-tree source/package/module identities are newly evaluated in the current history receipt, not a product build claim.
- Final declared goModules realization passed17.426s. Final source dkw1ln8wri8kgqwn2cighw5x14imlmpp, package drv b51jywjzf32hvkxrfqwcx9wvyh53zkyg, modules jbfvqmrak24h0jar6zik0layb1vxdyav→qw8i58ckw689k8ipn3dfwx0maq7i904r. Full exact paths/lock graph in receipt. Raw0.16416f481 and assemblyj4nyp/catalog049042/rawhashd2af unchanged.

Earlier failures are retained and unaccepted: missing fixture model instructions; local ObserverOnly config-read refusal; pending-item timeouts; one diagnostic proving completed-only history; environment/selector/watcher harness failures and one overwritten/duplicated vendor-probe artifact deviation. See implementation-evidence.md/history/diagnosis. No current owned run/uncertain test process remains. No timing/evaluation/tree equality is claimed as native or Nix-check acceptance.

## Assignment and required report

HIGH risk: public protocol/read-loop API, persisted host state, writer admission/lifetime, exact signaling/recovery and mixed-version/rollback. Retained reviewer0 is independent/read-only `gpt-6.1-sol`/`xhigh`, no overrides or nested agents. Apply mandatory-change-review and all four references: general, architecture/repetition, scope/proportionality, risk/compatibility. Read affected AGENTS/procedures.

Start with scope/proportionality against the actual user outcome, code growth and delivered milestones. Accepted internal design is not scope authorization. Inspect new client/public contract and actual runtime consumers, new proof/lifetime/final-flush behavior, acceptance fixtures, final diffs/series/history/migration/pins and upstream interactions. Retain unchanged original review conclusions; do not redo unrelated client792/2ee or unchanged old runtime merely to confirm a narrow fix.

Return severity-ordered concrete findings with file/line/commit, exact reviewed heads/settings/lanes, explicit scope/history/repeated-pin/migration/compatibility conclusions and remaining real acceptance gaps. No source/test/build/native/VM/push/deploy/integration/claims/lifecycle actions. Report directly if read-only access prevents saving; lead will preserve `observer-revision-review-report.md`. Blocking findings precede long acceptance; Important need a fix or explicit recorded decision. Narrow requested fixes receive direct lead verification, with only affected lanes rerun when behavior exceeds the reviewed boundary. This review grants no deployment or integration approval.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/

## Post-review remediation status

The original frozen review is complete; see [independent report](observer-revision-review-report.md). Four Important findings, no new Blocking finding. History/pin/migration/scope conclusions apply to the frozen ranges above. Later fixes are separate evidence: image status f81ca993 and VM suppressed checkpoint assertion7d91fd45 are committed and directly inspected by the lead. Runtime exact current terminal membership and completed-turn/declined finish checks remain owner2's package.

The accepted amendment in [design.md](design.md#ready-amendment-exact-terminal-searchsleep-membership) defines the additive private terminal membership projection. It will receive focused general/risk review after source/docs/tests are committed and quick checks pass. No native/VM acceptance is released by the original report or this note. Deployment remains withdrawn; integration unapproved.
