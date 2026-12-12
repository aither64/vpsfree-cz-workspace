# Native terminal-sleep fixture: committed affected-review delta

SOURCE ONLY. Lead accepted the mechanism in [design.md](design.md#ready-source-mechanism-native-terminal-sleep-wire-acceptance).
This packet is ready for lead assignment of narrow general/risk review; it does
not assign review or release native execution. Existing source/projection and
whole-branch review conclusions retain their original scope.

Runtime worktree is
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/dev-workspace`.
Base remains `d0e4318cb1872feb69f3109f032870c310f14bdf`.
Previous reviewed head `e2a7697ebdb6af35bdcc627f725b1f37c2984134` is preserved as
`2026-10-28-workspace-deploy-speed-native-before-sleep-e2a7697e`.
Final HEAD `b82c0ebb0eabfa40894094a887ecc1d9cf3eef94`, tree
`2dedcd6a8c923af85d7c5c30e41cae940c3a1020`, index/worktree clean.
Review `git diff e2a7697e b82c0ebb -- portal/cmd/workspace-portal/maintenance_native_integration_test.go`:
ONE existing tagged fixture, +150/-6. [Exact diff](native-terminal-sleep-source.diff).
No production/client/pin/base/VM changes. Client b794 and all five pin/lock hashes
are unchanged, recorded in [final identity](native-terminal-sleep-final.json).

## Behavior and assertions

Only positive `code_mode/strict=absent/!otherEffect` advertises `["clock"]` in the
existing synthetic model's experimental_supported_tools. The other four model
catalogs remain empty, five total cases and 90s contexts remain. No shipped feature,
reminder, AlwaysOn policy, external clock, network search or native input changed.

The actual offered Responses tools must contain exactly one clock namespace sleep
function with object parameters, only duration_ms of type number, required
duration_ms and additionalProperties=false. Missing/different shape is a reported
capability failure, never a skip or override. A bounded provider-error channel
makes the owning test observe such failures while waiting for the genuine MCP.

The existing first direct-probe response stays blocked until the actual service
observer/private owner has been retained. Then it emits native function_call:
namespace `clock`, name `sleep`, call_id `maintenance-terminal-sleep`, arguments
`{"duration_ms":1}`. The next actual request must contain exactly one matching
function_call_output with successful `Sleep completed.` output. Only then emit
the existing maintenance_ready MCP, call_id `maintenance-after-sleep`. The original
finish-for-maintenance check and all drain/exit/retained-work assertions remain.

After MCP enters, passive thread/items/list must materialize exactly one genuine
sleep row in the captured source turn with that call_id, durationMs=1 and absent
status; incomplete pages, duplicate/wrong identity/payload fail. The same source
turn must still be inProgress. No history row/event/proof is fabricated.

The real private snapshot must be Covered+WaitReady with the same retained owner,
generation and MCP item, and exactly one terminal statusless digest. Actual
Controller.Renew AFTER that native row exists must return ready and persist the
exact thread/turn/socketEpoch/nonce/ack/item/boot lease. Production NativeAdapter
performs both cleanup paths and final live reproof, comparing native history to
event-created membership; the fixture adds no hasher or exported proof helper.
The digest array must remain equal after application writers drain and at the
existing pre-HUP boundary, where another actual Renew must remain ready.

Source references checked directly at official rust-v0.164.0:
[sleep handler](https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/tools/handlers/sleep.rs#L26)
defines the schema, DirectModelOnly exposure, 1..43200000 bounds, call-bound native
start/completion and successful output; the
[upstream test](https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server/tests/suite/v2/sleep.rs#L178)
shows namespace call and statusless item shape. Complete capability/default and
projection citations remain in the accepted design.

## Quick evidence and fold

`nix develop --command bash /tmp/workspace-maintenance-terminal-sleep-compile-44cf22c8.sh`
passed exit 0 in 19.956s. That upfront retained script scrubs DEV_SESSION_* only in
the compile child, sets TMPDIR=/tmp and an absent provider catalog, runs gofmt,
then `go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^$'`,
then whitespace. Expected output `[no tests to run]` is COMPILE ONLY, not behavior
coverage. Exact `.sh/.log/.status/.elapsed/.source` prefix:
`/tmp/workspace-maintenance-terminal-sleep-compile-44cf22c8`.
Fixture SHA256 before/after formatting and final fold is
`134d9ad52f82c6b362cd754bf7c3396688928fda90d0d07f5a89146e3f4fffe5`.
No native binary, probe, partial case, full suite or VM was executed.

Ordinary exact-path commit 09d0038a93a638440216a75b04f47859fe8ae695 was preserved as
`2026-10-28-workspace-deploy-speed-native-sleep-before-fold`. Under runtime-git.lock,
ordinary interactive rebase/fixup with --no-autostash/--no-update-refs and normal
hooks folded ONLY this change into native group c2690894. No conflicts or source
intervention; final whole tree equals prefold 09d exactly with empty ordinary diff.
No tests held the mutex. Pre/post receipts and complete
[range-diff](native-terminal-sleep-fold.range-diff) preserve original provenance.
Final whitespace passes. No extra test repeat for the source-equivalent fold.

Seven final groups:

1. bad9d57bb2e2d54634247947d5834dabc934db45 HTTP
2. 7ce7fae642873ae26c17c29697efc682d6d0eb98 final client pin
3. 9f1b22c976b21a5c9bafb994c2b832f2e6d7c504 diagnostics
4. 077058420827d9f9d1975588cde9e1c9327d32d3 maintenance core
5. 045a74bb232861cb723c9d104de2ffeec52305a7 UI
6. c269089486118bca302649c0e34a67133e8b5f0c native fixture
7. b82c0ebb0eabfa40894094a887ecc1d9cf3eef94 VM/CI

Only native group content changes; VM content is identical with a new parent.
Initial schema1/migration provenance is unchanged: no SQL/native/submission
migration or supported externally consumed intermediate maintenance state.
No product docs change is useful for a fixture-only scenario; actual proof
contract remains in owning documentation unchanged.

## Remaining gate

[Refreshed five-case preflight](native-five-case-preflight.md) binds final head,
tree, source hash and a NEW unused artifact prefix. Prior e2a preflight/failed
native evidence remain intact. Fresh current source/package closure evaluation
and native wire acceptance are not claimed from compile/tree equality.
Even a later PASS would establish native sleep membership only; genuine native
webSearch event/history equivalence remains unexecuted. Systemd/activation/whole
profile recovery and composed-launcher proof remain separate gates.

Native execution remains HELD pending committed fixture affected-review
disposition and explicit lead run release. Deployment approval is withdrawn;
integration unapproved. No build/publication/reservation/lifecycle action.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
