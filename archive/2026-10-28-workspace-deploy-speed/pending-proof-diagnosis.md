# Exact-native pending readiness diagnosis

Implementer2 read-only diagnosis at runtime
`fb77a6099102fcee192b469b184fc66185c10bae`, 2026-10-28. No application edits,
second diagnostic, HUP, queue, drain or continuation were performed by this owner.
Implementer0 owns the fixture instrumentation and native execution receipts.

## Result

The current passive item-history proof cannot observe a pending MCP call on the
tested stock 0.164 paginated thread path. This is a native read-surface mismatch,
not evidence that a delay or more polling will eventually expose the call while
it remains blocked. Keep readiness refused and do not send HUP. Lead/architect
disposition is required before any behavior change; this note does not authorize
an alternate proof, policy relaxation or another native run.

The one authorized first-case diagnostic captured the production
`NativeAdapter.VerifyWait` refusal **before Revoke**:
`pending-maintenance-tool-absent`. Controller returned `retry-wait` with the same
reason. The synthetic metadata reported `historyMode=paginated`, active status,
the exact cwd and the captured source turn `inProgress`. Loaded IDs were the
actor and idle fixture thread; descendant enumeration was empty. The later item
sample showed the matching MCP call completed with the retry-wait result. That
post-reply sample is not the first read's payload and is not pending-call proof.

## Pinned source chain

All references below are official upstream
[`rust-v0.164.0/codex-rs`](https://github.com/openai/codex/tree/rust-v0.164.0/codex-rs).
The raw native remained `codex-cli 0.164.0`, executable SHA256
`d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`.

1. `core/src/mcp_tool_call.rs:268-275,1019-1049` emits `ItemStarted` with
   `mcpToolCall`, exact server/tool/arguments and `inProgress` before MCP dispatch.
2. `rollout/src/policy.rs:130-139,160-224` retains `ItemCompleted` but deliberately
   drops `ItemStarted` as a transient event.
3. `app-server-protocol/src/protocol/thread_history_projection.rs:78-98` creates
   item rows from `ItemCompleted`; raw `ResponseItem` and other events produce no
   item changes.
4. `app-server/src/request_processors/thread_processor.rs:3612-3681`
   implements `thread/items/list` through `thread_store.list_items` and maps the
   stored rows directly, with no live item overlay. Its underlying local history
   store reads materialized durable history.
5. The paginated `thread/turns/list` path at `:3396-3505` also hydrates full items
   from those stored rows. The active-turn overlay at `:3306-3334` belongs to the
   legacy path, bypassed by the paginated early return at `:3273-3282`.
   `thread/read` with turns uses the same paginated full-turn hydration at
   `:3226-3239`.

Thus a call's transient started item is delivered internally/live, but is not
published in the durable page queried by the current adapter. Returning
`retry-wait` completes the native call and publishes the completed item observed
by the diagnostic. A new Go decoder or selector cannot recover an item absent
from this response surface. This conclusion is scoped to the tested paginated
path; it makes no broader claim about all native APIs or tool modes.

## Receipts and ownership

- Failed native batch: `/tmp/workspace-maintenance-exact-native-fb77a609.*`.
  Three positive cases timed out at pending-call lease; strict=true passed.
- One diagnostic: `/tmp/workspace-maintenance-pending-proof-diagnostic.log`.
  First `code_mode/strict=absent` only, returned before queue/goal/HUP/drain/
  continuation. Its existing provider assertion fails because retry-wait is not
  finish. This is diagnostic evidence, **not acceptance**.
- Implementer0 reported old group/PIDs and fixture socket/roots reconciled, and
  the diagnostic command complete with no active handle. Test-only fixture
  instrumentation remains owned by implementer0; no application paths changed.
- Root cause sent to lead with message ID
  `552c7d5a-aee5-4bc2-ad2b-b17b3fbfe7f0`, and to implementer0 with message ID
  `61168a20-2557-4ef6-ab88-58c0ccfc2b6c`.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
