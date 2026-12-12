# Workspace update final review packet

Status: final packet for independent review. All intended runtime/client source and documentation is committed, quick checks passed, and consolidation is complete. Long native/VM acceptance remains unrun.

Review completed at these exact ranges: [final report](final-review.md). Two Blocking and three Important runtime findings require remediation; long tests remain blocked. This packet preserves the original reviewed snapshot. Subsequent fixes and affected-lane decisions are tracked in state.md.

## Outcome and boundaries

Review the requested faster workspace updates: preserve compatible native processes and active turns, explain restart decisions and phase timings, shorten ordinary portal request shutdown, and automate cooperative maintenance for native-changing updates. The user accepts indefinite safe waiting with progress/cancel, one initial natural-idle MCP bootstrap, and cancellation ending at native drain. Stock Codex 0.164 is retained; no native fork, forced timeout, default integration or session lifecycle action is authorized.

Check proportionality against that outcome before detailed hardening. The branch introduces a durable cross-process operation controller, worker, acknowledgements and recovery because shutdown/profile changes cross process boundaries and may be interrupted. Independently assess whether each mechanism is needed; an accepted design does not expand user scope. Preserve correctness within the supported boundary and identify optional expansion separately.

## Repositories and identities

All worktrees are under `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/`, on feature branch `2026-10-28-workspace-deploy-speed`.

| Repository | Base | Head |
| --- | --- | --- |
| codex-web | `58300182763a01de7248ddf7c6cb9a4f0c6216cb` | `2ee1e8cf3df10b74ab753ed5f99b23585d71667a` |
| dev-workspace | `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6` | `d25b346de208a88e7113b4196b24a3f8a751f594` |
| vpsfree-cz-configuration | `2d6837f0b9582bbd812ecccf6cd59b5685029e0a` | Unchanged, awaits generated final runtime selection |
| workspace | `668291226733ffdb18fe94588078994af02a8594` | Unchanged, awaits generated final runtime selection |

Fresh SSH remote master and merge-base are exact runtime base2caa. See [complete history/input/provenance receipt](history-consolidation.md) and [full ordinary range-diff](history-consolidation.range-diff). Lead independently verified clean runtime tree/index, exact HEAD, identical old/new trees `e82988cc7a77b7f7d160dbdc3e6bdc1c4a92c9ff`, empty old/new diff and the complete ordered lists below. Original head6b2 remains preserved by `2026-10-28-workspace-deploy-speed-pre-consolidation-6b2b9c45`. Runtime inherited six supported commits between historical `4a002f52` and `2caa9419` remain unchanged; inspect that deployed provenance separately from the fresh unmerged review range.

Complete runtime own series, in dependency order:

```text
8c0b01c19e258018c5bcafe6c0d5e3284d3e2804 portal: cancel ordinary requests during shutdown
4fee4df1b250502fbb30c5c817ac8d3b2eed585e deps: select structured Codex RPC error data
4993a9c19d01c66a5aca92e7a934f185889dd6ba host: add package switch decision and timing diagnostics
75bdb7594c9b8ce12c8c836d7bafb74fa39402f7 maintenance: drain active work for workspace package switches
a85b533de908e66b1f08546fd7178a557e6fad1d portal: show workspace update progress and cancellation
48fef40e13661fdad571df767c197e2cc49462e0 test: cover native maintenance wait and drain
d25b346de208a88e7113b4196b24a3f8a751f594 test: add production workspace maintenance VM acceptance
```

Inspect complete final diffs with `git diff BASE HEAD` in each worktree, using the exact table values; do not limit review to the latest commit. Runtime final diff is 54 files, 8216 additions/64 deletions. It includes acceptance fixtures and unit tests as well as host/controller implementation; independently judge scope and maintenance surface. Client series is:

```text
792c3b09c7f6901a415ca8920b70cd1a46beddb9 codex: add durable steering for an exact active turn
2ee1e8cf3df10b74ab753ed5f99b23585d71667a codex: preserve structured RPC error data
```

Client contains two distinct public API commits as listed above. Runtime's intermediate dependency selection is consolidated to one final pin. The maintenance group introduces the final schema and its readers/writer/host/MCP together; intermediate schema/controller iterations are not supported publication boundaries. Its original component/follow-up commits and VM/CI corrections are inventoried in the history receipt. Independently assess this split and all repeated-update streams. Runtime feature is unpublished; client is feature-published, with defaults unchanged.

Configuration/workspace source is unchanged at the table bases. Its intended later deliverable is mechanical generated selection of the reviewed/published final runtime, preserving all unrelated inputs and composed native semantics. It cannot pin an unpublished final runtime yet. This review covers substantive runtime/client deliverables; generated final pin streams and their complete history/input graph will be presented for the required later history/equivalence assessment rather than silently exempted.

No SQL/native/receipt migration or Codex upgrade is intended. New private schema1 `maintenance/UUID/operation.json`, `active.json` and `startup.json` (including startup grants) first appear in their final form. No maintenance feature from this series has been deployed or externally consumed; disposable unit fixtures are the only created state. Existing lifecycle, submission, retry, reporting, communication and cluster state remain supported. Verify this provenance and explicitly conclude on migration lineage and obsolete history.

## Contracts and consumers

The client owns `ConditionalSteer`, prepared-only discard and `RPCErrorData`. Runtime consumes these via Go and Nix pins. Final client pseudo-version is `v0.0.0-20261028174504-2ee1e8cf3df1`; source narHash `sha256-ikMRc8MsH73b0liht5AOEwk8HWBeRpA5rJgFQiHXi8U=`; vendorHash `sha256-31g5nW8yDttYLRiLVALMV4gUFK4rQIHBihAr1xefFaE=`. Native/llm-agents inputs remain unchanged. Discover other actual consumers from imports, wrappers, manifests and pins.

The runtime controller alone writes private operation/startup state. The dedicated concurrent MCP server carries native thread metadata to the selected profile's controller. Readiness additionally requires exact active-turn, pending direct-tool item/nonce/arguments and effective native exposure proof. Per-server `omit_tools_from=["deferred","code_mode"]` preserves operator globals; unsupported strict policy refuses readiness. Notice refusal or retirement never proves idle.

Waits hold no package transition EX. Readiness uses 30s leases refreshed at 10s; the MCP call budget is 85s plus at most 5s exact revocation, within the native 120s budget. Cancellation/disconnect/unknown cleanup cannot imply readiness. After fresh proof under EX, the worker drains writers, claims one exact pidfd-anchored HUP, proves structured `serverShuttingDown`, releases original calls to finish and proves successful source exit. No force signal is allowed.

Activation intent precedes startup grants/profile effects. Grants bind selected token, unit, workspace, native launcher, argv digest and consumed systemd invocation. Explicit pre-intent recovery restarts the still-selected source, leaves the prepared candidate immutable and ends `cancelled`/`source-recovered`; admitted activation retains its recorded tuple. Stop ordering is a durable compare-and-claim before potentially executing activation/load/send; earlier Stop suppresses and later Stop interrupts admitted work. Unknown delivery is retained without blind resend. Cold/inactive/merely-notified members remain idle.

Preserve ordinary old-package recovery: only the three absent additive maintenance capabilities may normalize for supported predecessors with no requiring state; present wrong values and original-field mismatches refuse. Reader capability support does not enable MCP. Initial compatible selection preserves startup argv; explicit bootstrap changes it at natural idle.

The trusted local operator can administer the host. Assess ordinary mistakes, races, ownership, interruption and integrity; do not require defenses against an already compromised local filesystem operator. Remote clients remain untrusted, including HTTP origin/auth, payload bounds and trusted workspace/thread resolution.

## Documentation and verification

Context: [plan](plan.md), [state](state.md), architect-owned [design](design.md) and [detailed evidence](implementation-evidence.md). Runtime explanations: README, `docs/workspace-updates.md`, `docs/maintenance-mcp.md`, `docs/workspace-portal.md`; client API/storage explanations: `docs/reference.md`, `docs/submission-storage.md`. Main-agent writing passes are complete. Individual rollout/input receipts remain in tracking, not feature docs.

Corrected frozen runtime snapshot at old head6b2 passed `nix develop --command bash /tmp/workspace-maintenance-sanitized-quick.sh`: full Go `./...`; focused maintenance/command races; full host 256 runs/3444 assertions; focused dev-session 5 runs/23 assertions. Log/status/script `/tmp/workspace-maintenance-sanitized-quick.{log,status,sh}`. Child-only DEV_SESSION isolation, absent fixture provider catalog and TMPDIR=/tmp fix proven environment/fixture causes; failed original receipts remain in evidence. Ruby syntax, packaging parse, whitespace and tagged fixture compile-only pass. Client full Go, focused race/protocol tests and hosted CI at exact2ee passed. Component UI browser and diagnostics checks are recorded in state/evidence.

Native and VM tests are intentionally unrun until final review. Native fixture uses actual Controller/NativeAdapter/MCP and synthetic inference; it must prove direct visibility, nested exclusion, real blocking wait, drain/HUP/graceful exit and queue/goal retention. VM uses real shipped switch/profile/systemd/worker, prebuilt A/B same native and C distinct launcher; it must prove continuity, busy bootstrap cancel, idle enable, startup-grant recovery, selective update, post-HUP source recovery, one HUP and untouched cold goal. Parse/AST/offline evaluation is source evidence only. No live usability, measured end-to-end activation time or production deployment is claimed.

## Review assignment (when packet is final)

High risk: persisted state, host signaling, process admission, protocol and recovery/mixed-version behavior. Eligible retained independent reviewer0 is read-only `gpt-6.1-sol`/`xhigh`; use saved settings without override and no nested reviewers. Apply mandatory-change-review directly with all references: general, architecture/repetition, scope/proportionality, risk/compatibility. Read all affected repository instructions.

Return severity-ordered concrete findings and exact reviewed ranges. Independently conclude on scope, complete history, repeated-pin consolidation, migration lineage, compatibility/rollback and remaining acceptance gaps. No reviewer code edits, native/VM execution, deployment or integration. Blocking findings must be fixed before long tests; Important findings need fix or explicit recorded decision. Author-owned narrow fixes receive focused lead verification; rerun only affected lanes when behavior exceeds the reviewed boundary.

## Remediation review preparation (awaiting corrective fold)

Original review remains bound to runtime d25b346d and client2ee. Author remediation follows [final-review.md](final-review.md) and the READY corrective section in design.md. A1 is a direct reduction accepted by lead after inspecting096055d and the wording; no telemetry is added. Finding5 pointer repair2152fb5 is on shipped worker-claim, with requested minimal CreateDigest validation in the remaining host correction. VM fixes60948a87 and11c84732 replace the pre-consumption fault and assert eligible terminal dispositions; source-only checks/evaluation pass but included colleague edits, so they do not establish final committed closure execution.

Pending host correction changes behavior the original review did not fully assess: finite restoration intent/eligible effect receipts/finalize; consumed startup attempt adoption and positively proven replacement; inert native variants/passive complete child cleanup proof; exact notice retirement and read-only transport reconciliation. Reuse reviewer0 at saved Sol/xhigh for the affected general, architecture, scope and risk concerns on the committed delta from d25b, preserving its original whole-branch conclusions where unchanged. Do not request another review merely for A1 deletion or direct pointer wiring. Include complete final base-to-head list and remediation dispositions for final history assessment without redoing unrelated client-source review.

Corrective source is complete/committed at `3f29d53c209c0f964a68eb49581694c892a07744`, tree `7ba47bdcdf8c6b5f258b0bfdc0005701056c3bc2`. Lead verified clean tree/index, complete corrective list and requested CreateDigest validation. Owner0 is released to fold the five corrections into diagnostics/core/VM groups without source change. Before assignment, attach final head/tree/history/input receipts and equivalence to3f29. Original reviewed d25b remains preserved.

Corrective delta from d25b before folding is 30files+2594/-171, including new production launch/terminal/native-effect proof files and tests. Independently assess proportionality against the five real review defects; a corrective design does not authorize extra product scope. Existing systemd/proc/socket observations are intended to remain bounded to operation-owned grant attempts, and passive child proof must not become a scheduler or load/archive path. The scope and risk lanes must inspect the new evidence/admission behavior, not merely accept author-reported test coverage.

All five fixes are submitted: nonterminal restoration intent/finalize with positive portals and exact terminal-result eligibility/actual pane/Stop proof; retained consumed startup attempts with exact successful live adoption or positively terminated same-tuple replacement, reobserved before CAS; stock inert/effect classifier and complete passive descendant cleanup; notice dispatch withdrawal/retirement intent followed by atomic exact discard/read-only receipt reconciliation; shipped worker pointer repair with lower64hex creation identity and competing owner refusal. No client API/source/ledger schema or native/input changes. A1 is reduced claims/unused status surface removed.

Affected batch passed at11c84732 plus final committed production snapshot: `nix develop --command bash /tmp/workspace-maintenance-review-remediation.sh`, status0. Maintenance1.195s, command5.642s, existing web0.315s; races2.723s/3.027s; tagged native fixture COMPILE-ONLY0.053s; full affected host258runs3496assertions80.920s; held/quiesce6runs28assertions1.450s; Ruby3syntax and whitespace pass. Child-only DEV_SESSION isolation, short TMPDIR and absent fixture provider catalog; visible parent fallback because owner utility tools unavailable. Script/log/status `/tmp/workspace-maintenance-review-remediation.{sh,log,status}`. Only a multiservice-preserved-success TEST followed the frozen batch and passed0.060s; no production change afterward. No unaffected full Go rerun and no long native/VM run.

VM author commits60948a87+11c84732 bind actual emitted attempt/terminal fields and preserve source-recovery scenario; exact source-only offline evaluation receipt is in state.md. It included colleague tracked edits and therefore remains evaluation evidence, not a final committed closure result or runtime proof. Actual native/VM acceptance remains after this affected review.

## Corrective rereview target after baseline refresh

This section is READY for corrective rereview and supersedes the preparation head above. All intended source is committed and new-baseline quick checks passed. Final runtime target is `9372184a45b5c88ad9d12d602362e3d0674d2615`, tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`, based on default `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1`. Lead independently verified exact head/tree, clean worktree/index, pre-fold tree equality, unchanged binary feature patch and exact upstream-only full-tree delta. Full ordered own series:

```text
06246d3593c0fa7c9a9ccc2239ce3e2133335f29 portal: cancel ordinary requests during shutdown
ff1a6143a6b624bf6f360623c917a0ee087ff5be deps: select structured Codex RPC error data
d1093e1f5217863971e3eaa9dbad2e0391b067a0 host: add package switch decision and timing diagnostics
c82c279adfd9b0bd98069641254c119ae967d7e9 maintenance: drain active work for workspace package switches
4b7fefeb085aa230ffb1d4f381acbfb83a5a1f21 portal: show workspace update progress and cancellation
cf4e199e6ed37edd76fb19b9880260b458bd4e6f test: cover native maintenance wait and drain
9372184a45b5c88ad9d12d602362e3d0674d2615 test: add production workspace maintenance VM acceptance
```

The upstream baseline advanced by one archive-interrupt commit, four paths+312/-37 with zero overlap with our feature paths. Architect's saved baseline assessment in design.md finds ancestry-rechecked raw utility interruption distinct from retained participant SuppressActive/managed admission; outer lifecycle SH and maintenance EX/pending-journal checks remain intact. Inspect that interaction in the affected risk/architecture lanes. No source conflict or manual resolution occurred. History receipt proves all12 pre-fold feature patches equivalent after rebase, exact identical pre/post-fold tree, unchanged binary feature patch and full old/new tree delta exactly equal to the upstream four-file patch. Old reviewed d25b, corrected3f and refreshed-before-fold656a snapshots/refs remain preserved; original review is not claimed to cover new behavior.

Complete own final diff against76c: 65files+10642/-67. Review delta against originald25b: 34files+2906/-208, comprising corrective30files+2594/-171 and the separately identified upstream4files+312/-37. Inspect concrete recovery/proof additions for scope and maintenance surface; original design acceptance is not sufficient. A1 deletion/docs reduction was directly accepted; finding5 shipped pointer wiring/digest refusal directly inspected. Rereview the new behavior addressing findings1–4, any residual finding5/whole-history consequence, and exact VM assertions. Do not redo unaffected client-source review: client583..2ee and pins remain unchanged, with no client defect in the original report.

All five remediation follow-ups are folded into their owning diagnostics/core/VM commits. Existing pin remains one direct2ee update, unrelated graph/native unchanged. Initial schema1 now directly includes restoration receipts and retained startup attempts with matching readers/writer; no supported deployed/external intermediate maintenance state, SQL/native/submission-ledger migration or transitional compatibility path was introduced. Independently confirm those history/provenance conclusions at this target; do not mistake old SHAs' nonancestry after rebase for literal integration.

Verification complete before assignment: the corrected source batch above passed on3f production source, and exact feature patch is preserved. New-baseline selected Go native-watcher/queueSQLite/descendant/teamruntime/maintenance checks passed at937 (1.153s/0.252s/0.053s/0.459s). Two Ruby harness errors are preserved: direct shard lacked TransitionHost; corrected custom union lacked Minitest regex delimiters and selected zero tests. Neither failure was accepted as coverage or hidden by a source change. The established unfiltered `ruby test/workspace_host_test.rb` then passed258runs3496assertions80.702853s; held/quiesce6runs28assertions1.386537s, zero failures/errors/skips and countdelta0. All/tagged compile-only0.048s, pin checker/contract and whitespace pass. Fresh retained-policy Luna/low watcher completed104s/exit0; `/tmp/workspace-maintenance-baseline-refresh-fullhost.{sh,log,status,elapsed}` binds completion. No repeated completed Go test batch, native/VM run or deployment.

Fresh before/after-fold evaluated source/package/goModules/client/raw and assembled native/catalog identities and complete lock graph are in the separate correction/baseline receipt. Baseline changed source/package identities, so old whole-tree derivation evidence is not new-head acceptance. Evaluations are not builds. Exact-native and production VM acceptance remain unrun until reviewer findings/dispositions permit them.

## Completed rereview and direct R3 disposition

[Affected rereview report](final-review-remediation.md) closes original1/2/4/5/A1 in source. Remaining R3a/R3b direct correction `e306978b9c43b359dbcdd478938e6fb99e5867fa`, tree `2ca66d1929c03c340052f28143922b37b6b3fd83`, exactly matches the requested stock receipt/history semantics with independent cleanup/current-effect refusal preserved. Lead inspected its complete three-file delta and caller proof; independently ran both stock-shaped regression groups in repository Nix0.481s PASS. Author full maintenance1.556s/race4.283s pass, clean tree/index and whitespace. No new API/schema/pin/VM or broader proof boundary. Under mandatory-change-review's narrow-fix rule, no further reviewer turn is needed solely to confirm this requested fix. Findings are resolved in source, not native/runtime acceptance.

Owner0 is released to fold R3 into its existing maintenance group with fresh exact-base/tree/input/range proof, then run one isolated exact-native fixture after compile/identity gates. The preserved937 review and e306 correction/ranges remain provenance. No VM, publication or deployment is authorized by that release. Actual exact-native result, final folded head and subsequent production VM evidence remain outstanding.
