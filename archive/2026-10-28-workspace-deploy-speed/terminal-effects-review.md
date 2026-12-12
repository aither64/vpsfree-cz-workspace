# Affected review: exact terminal item membership

Requested review: general, architecture/repetition and risk/compatibility lanes, limited to the additive private proof contract and its actual consumers. HIGH risk; retained independent reviewer0, Sol/xhigh/read_only, unchanged settings. Preserve the completed four-lane original review and its unaffected scope/history/migration conclusions. No nested reviewers.

## Exact committed scope

Runtime worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/dev-workspace`.

- Repository base unchanged: `d0e4318cb1872feb69f3109f032870c310f14bdf`.
- Original reviewed head: `1acfb443b8024eb9129519ca919f5257fc18bdbd`.
- Final affected head: `e2a7697ebdb6af35bdcc627f725b1f37c2984134`.
- Final tree: `fe038cf2a486b1ff3e6f8a89b8f17c961adb5867`.
- Delta from original review: 11 files +766/-35, mostly integrated regressions. Use `git diff 1acfb443 e2a7697e`; full series below.
- Client remains `b7940de051e56a2d98f109bc8149544312bc21ba`, tree39c2892dca3e7745fe7f888c04bf3ca66e633624, unchanged public API and five pins. No client re-review is requested.

All source/docs/tests are committed; tree and index clean, independently checked by lead. Complete runtime series after pure fold:

```text
bad9d57bb2e2d54634247947d5834dabc934db45 HTTP shutdown
7ce7fae642873ae26c17c29697efc682d6d0eb98 final client selection
9f1b22c976b21a5c9bafb994c2b832f2e6d7c504 diagnostics
077058420827d9f9d1975588cde9e1c9327d32d3 final core including current terminal membership
045a74bb232861cb723c9d104de2ffeec52305a7 UI
920b1393253a4521a28422cc171b10cdbb6974a1 native fixture
e2a7697ebdb6af35bdcc627f725b1f37c2984134 VM fixture including lost-proof assertion
```

Author follow-ups f81ca993(image),7d91fd45(VM),d240ecac(cleanup) were folded into their owning core/VM. Final whole tree equals authored d240 exactly, independently verified by lead with empty ordinary diff. Original1ac/d240/report/series preserved. First three group IDs unchanged; UI/native content unchanged with new parents. Source/package/goModules/client evaluation identities unchanged pre/post fold; five pin blobs and base unchanged. Details: [history receipt](observer-revision-history.md), `observer-review-remediation-{before,final}.json`, fold range-diff and before/after eval receipts. No new migration, intermediate supported state or repeated dependency update.

## Outcome, authority and review boundary

User scope and limits remain as in [original packet](observer-revision-review.md): faster compatible updates, safe cooperative pause/update/continue, exact effect reconciliation, natural-idle WAIT for uncovered turns, no force/cold load/new subscription. Deployment approval withdrawn; integration unapproved. No lifecycle action or native/VM execution is released.

[Original report](observer-revision-review-report.md) has four Important/no new Blocking. Lead directly inspected the narrow stock image status correction, completed-containing-turn/declined finish corrections and VM suppressed checkpoint assertion against the requested remedies and tests. This is not a request to rerun review solely to confirm those edits. Inspect their interaction if material to the new membership contract; report any concrete defect found.

The current-turn search/sleep remedy required an additive private snapshot because aggregate Covered/WaitReady cannot identify a specific completed historical item. [Accepted design amendment](design.md#ready-amendment-exact-terminal-searchsleep-membership) and [author receipt](terminal-effects-remediation.md) describe the exact contract. Review that new contract, implementation, bounds, failure behavior and consumers independently:

- One `TerminalStatuslessDigests` array on existing private ObservationSnapshot. At most512 sorted unique lowercase hashes, only genuine start+completion in a continuously covered current turn. Same existing observed-item map, no new event log or persisted proof.
- Shared encoding/json UseNumber canonical full-item/thread/turn digest. Payload, type, item identity, unknown fields, array order and missing/null distinctions remain bound; no float precision loss. Reordered object keys/whitespace are harmless. Conservative numeric spelling mismatch can refuse.
- Snapshot before first descendant pass. Exact source-turn membership used in both parent history passes and selected-turn cleanup. Earlier turns/children/background command and loaded/lifecycle checks remain independent. No aggregate readiness exemption or history-only pending proof.
- Final fresh snapshot retains exact set, coverage/readiness, generation/item and nondecreasing sequence, with existing private owner/native binding. Loss/gap/poison/reused IDs/change/malformed/overflow refuses. Every renewal and pre-HUP check uses this proof.
- Complete private response plus newline stays within64KiB; oversize/malformed refuses without proof. Max item transient encoding256KiB; no truncation. Missing projection is empty evidence; old strict private readers may refuse, both fail closed. No state-schema/client/new RPC/action/pin/native/settings change.
- Digests grant no post-close finish/exit/continuation authority. Exact completed source-turn/item/result cleanup and accepted typed-close/destination final-flush ordering remain independent and unchanged.

Owning provider/consumer are runtime maintenance reducer, private owner socket and NativeAdapter; inspect web/activity and command owner wiring at actual selected client where necessary. No parallel implementation or generalized canonicalization framework is intended. Supporting tests/docs belong with core; VM assertion remains in VM. The main agent applied the owning docs/workspace-updates paragraph directly.

## Verification and acceptance still missing

Actual reducer→adapter→Controller regression first reproduced both stock statusless refusals. Final source quick batch passes: full maintenance3.435s, maintenance race9.689s, web tail/joins race1.232s, cmd HTTP/owner/replacement race1.305s, gofmt/whitespace. Exact commands/script/log/status in [author receipt](terminal-effects-remediation.md) and `/tmp/workspace-maintenance-membership-quick.{sh,log,status}`, status0 inspected by lead. Integrated tests cover both cleanup passes, final set loss/change, exact payload/identity/turn, pending/unobserved/ambiguous, gap/generation/owner loss, private bounds, background/descendant refusal and completion/declined command proof. Tree-equivalent fold does not claim new native acceptance.

Image focused tests0.189s and VM Nix format/parse/embedded Python AST/whitespace pass. VM assertion-only change leaves Nix structure/interpolations unchanged; no broad reevaluation. Earlier exact-head/author Go/host/client/CI checks retain original scope; no redundant unaffected full repeat requested.

Exact-native FIVE cases, real production VM and composed launcher acceptance remain UNRUN. Do not run them during review. No source/test/build/fetch/push/deploy/integration/claims/lifecycle edits or actions. Read applicable guidance, mandatory review skill and three lane references. Return exact reviewed scope/settings, concrete severity-ordered findings or none, contract/consumer/history/migration conclusion and remaining runtime gaps. Lead will save report as `terminal-effects-review-report.md` if read-only access prevents writing.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
