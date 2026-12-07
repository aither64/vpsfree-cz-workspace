# Codex error, model and continuation evidence

Planning investigation by implementer0, 2026-12-02. Read-only source/metadata
inspection; no model requests, settings writes, application tests/builds,
fetches or commits. This document is the only assigned file change.

## Selected inputs

`dev-session current` returned `2026-12-02-codex-provider-fallback` from this
session's tracking directory. Both environment identity markers were absent;
the result matches this thread's trusted workspace/slug binding. The live roster
confirmed implementer0 and architect0 with retained `workspace_write` access.

The shared workspace `flake.lock:52,74` selects these exact existing objects:

| Alias | Selected source |
| --- | --- |
| DW | `dev-workspace` `4e996b25b662259cc01f4469579bfbaceb1b9054`, available at `/nix/store/9j3kzd00b65j5962k2hlyhfy0na19frm-source` |
| CW | `codex-web` `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`, available at `/nix/store/byql3s18bci4mi0z620lvyfgpzj99z4x-source` |
| N | Codex 0.172.0 native source `/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source` |

`git show` at the named refs matched DW's `turn_retry.go` and CW's
`continuation.go` byte-for-byte against those store sources. DW
`flake.lock:44,88` independently selects CW and Numtide
`e1a90eec444a532409ed3f7d30895291630c04d9`. No bare default branch was used as
the selected implementation.

The selected Codex root resolves to
`/nix/store/33v3lpaqnandzm1y5b649w3f3y4anknr-codex-package-0.172.0`;
`libexec/codex/codex-package.json` declares version `0.172.0`. Its retained
references include raw `/nix/store/k54kil61f632n1y8jxqv3rsh86dbapqm-codex-0.172.0`.
Read-only derivation inspection of
`/nix/store/03gw19gvinqlczcfd6d96nq90hj48za0-codex-0.172.0.drv` identifies N as
`env.src`, version `0.172.0`, and the daemon Nix-store patch. N's own source
deriver is unavailable, so no additional upstream commit identity is claimed.
This establishes selected inputs, not the executable of every retained running
daemon; DW `docs/codex-package.md` explicitly distinguishes those identities.

## Terminal cyber failure and correlation

N paths below are relative to its `codex-rs/` directory.

- `app-server-protocol/src/protocol/v2/shared.rs:69` defines the camelCase
  `CodexErrorInfo` enum; `:91` is `CyberPolicy`. Generated
  `app-server-protocol/schema/typescript/v2/CodexErrorInfo.ts:12` confirms the
  JSON string **`"cyberPolicy"`**. Other variants can be structured objects;
  unknown strings/objects are allowed. Do not equate these with cyber failures.
- `app-server-protocol/src/protocol/v2/thread_data.rs:453` defines `TurnError`
  with `message`, nullable `codexErrorInfo`, `additionalDetails` and
  `misalignment`. Generated `schema/typescript/v2/TurnError.ts:7` agrees.
- `app-server-protocol/src/protocol/v2/notification.rs:62` and generated
  `schema/typescript/v2/ErrorNotification.ts:6` define
  `{error: TurnError, willRetry: boolean, threadId: string, turnId: string}`.
  `app-server/src/bespoke_event_handling.rs:1106` emits intermediate stream
  errors with `willRetry: true` without updating the turn summary; `:1694`
  stores the terminal error against the event's exact turn ID, then emits it
  with `willRetry: false` at `:1700`.
- Upstream Responses code **`cyber_policy`** is a different representation.
  N `codex-api/src/error.rs:159` maps it to `ApiError::CyberPolicy`, preserving
  a supplied message or using a fallback. The selected SSE tests at
  `codex-api/src/sse/responses.rs:1289` assert a fatal typed cyber error.
  Client matching should use the App Server discriminator, not this transport
  spelling or human text.
- CW `codex/turn_state.go:34` reads `thread/read` without loading the thread,
  then `thread/turns/list` with `limit:1`, descending, `itemsView:notLoaded`.
  Only a latest turn with status `failed` produces `TerminalFailure`
  (`:81`), carrying that turn ID and the string `codexErrorInfo`. Its contract
  at `:9` rejects message-based classification of unknown/structured codes.

**Minimal recommendation:** use exact `cyberPolicy` on an authoritatively
failed latest turn of the resolved current thread. Treat correlated
`error`/`turn/completed` notifications as refresh signals; do not act on an
intermediate notification, old turn, completed textual refusal or substring
such as “cybersecurity”. DW `portal/internal/turnretry/state.go:224` already
classifies that exact code. DW `workspacecodex/turn_retry_proof.go:21` has one
narrow existing capacity-text compatibility exception for code `other`; that
exception provides no cyber matching precedent.

## Daybreak target and provider-specific discovery

N `models-manager/models.json:1751` names **`gpt-daybreak-red-latest`**.
`:1782` names Daybreak Red, `:1784` sets default effort **`medium`**, and
`:1785` lists `low`, `medium`, `high`, **`xhigh`**, `max`, `ultra`.
`:1812` sets `visibility: hide`; `:1814` says `supported_in_api: true`.
Daybreak Blue is a separate `gpt-daybreak-blue-latest` entry at `:1635`,
with default `low` at `:1668`. “Daybreak” alone is not an exact model ID.

For a cyber-permissive fallback, Red is the source-backed candidate; `xhigh`
is supported metadata, not its default. This investigation does not choose
policy or override the architect's requested effort. A historical CW
`codex/testdata/ephemeral-models.json` fixture is explicitly 0.163.0 per its
`.provenance`; it is not the basis for the current model conclusion.

N generated `app-server-protocol/schema/typescript/v2/ModelListParams.ts:5`
supports `modelProvider`, pagination and `includeHidden`. Native
`app-server/src/request_processors/catalog_processor.rs:178` resolves the
named configured provider, using a temporary manager for a different provider
without replacing the active cache; `:302` lists from that selected catalog.
`app-server/src/models.rs:8` filters hidden entries unless requested.

CW `codex/client.go:3969` currently sends `includeHidden:false` and no provider
argument. DW `portal/internal/workspacecodex/models.go:14` selects the trusted
destination provider; `portal/internal/codexproviders/models.go:28` invokes
the provider-specific host helper. DW
`libexec/workspace-provider-sessions.rb:770` runs that helper against a private
server configured for the selected provider, but
`portal/cmd/workspace-portal/codex_provider.go:92` still calls CW `ListModels`.
Thus the existing picker-oriented helper cannot establish absence of a hidden
Daybreak model. Separately, DW `portal/internal/codexproviders/probe.go:12`
checks retained IDs against a provider's `/models`; it does not prove effort
support or inference authorization.

**Unverified:** current accounts/providers expose Red, permit its use, accept
the selected effort, and return metadata matching the bundled source. No
provider catalog or inference request was made. A future implementation
preflight must use the exact destination provider, include hidden entries,
paginate, require exact `model` identity and effort support, and distinguish
metadata discovery from successful authorized inference. Bundled metadata
alone is insufficient availability evidence.

## Existing continuation and fallback limits

CW [codex/continuation.go](https://github.com/aither64/codex-web/blob/3360e1bc6b8a56f1fcb5b235c4498dde6bad863c/codex/continuation.go#L9)
already provides `ContinueFailedTurn(ctx, threadID, text, stableID,
actionContext, expectedFailedTurnID, options)`:

- It creates a **new visible `turn/start`**, not a replay of the failed input,
  rollback, steer or thread resume. It requires nonempty continuation text and
  exact attempt/action/failure identities (`:15`); it can supply explicit
  model/effort/additional context (`:74`).
- The latest turn must be that exact failure on an already loaded thread with
  `idle` or `systemError` status (CW `codex/turn_state.go:26`). Pending prompts,
  queued input and unresolved other submissions block admission
  (`continuation.go:57,122`). It never loads/resumes a cold thread or starts a
  queue.
- Text, stable ID, action context and options digest are immutable through
  reconciliation. After persisted submission intent, uncertain outcomes need
  exact history reconciliation and cannot become fresh sends (`:111`). Only
  proved unwritten requests or JSON-RPC `-32600/-32601/-32602` refusals regain
  the prepared path (`:100`). There is no native compare-and-start; the caller
  must hold the shared admission fence and exclude other native clients
  (`:9,68`). A receipt proves acceptance, not task completion or absence of
  prior side effects.

DW's existing durable automatic retry is intentionally narrower:

- `portal/internal/turnretry/state.go:23` supplies fixed text: “Continue the
  interrupted task from the saved conversation. Inspect the current state
  before repeating actions.” It stores a proof and stable attempt/action
  identity (`:324`), never resubmits the original request verbatim.
- `portal/internal/workspacecodex/turn_retry_proof.go:77` proves managed
  contributors and records the **executed native model/effort** at `:105`.
  `:139` requires unchanged epoch, binding, socket generation, execution
  permission, common instructions, policy, provider and exact failed-turn
  native context. `:186` reconciles the original tuple; `:189` calls the CW
  primitive with the captured options.
- Settings intent increments the epoch, cancels the chain, marks the latest
  turn handled and clears binding/managed proof (DW
  `portal/internal/turnretry/state.go:173`). The managed settings operation
  persists this before the RPC and refuses unresolved submissions
  (`portal/internal/workspacecodex/turn_retry.go:868`). Its narrow active-turn
  witness promotion at `:896` is not a terminal-failure migration.
- DW `portal/internal/turnretry/controller.go:50` offers receipt-only recovery
  without execution. `:147` reconciles uncertain attempts before evaluating
  the current failure or policy. This existing recovery contract should remain
  intact across fallback.

**Conclusion for architect0:** reuse the durable continuation/receipt machinery,
but there is no proved drop-in “switch provider/model and run the old retry”
operation. The current proof deliberately fails after such a change, and a
provider fork may change thread/turn identity as well. A fallback needs an
explicitly admitted continuation bound to the committed destination and its
chosen settings, or ordinary fresh user input. Do not transplant an old pending
tuple/proof or silently replay the original input. Whether a provider-fork
child preserves the exact failed-turn predicate is outside this package's
provider-binding investigation and must be established by the design owner.

## Required later checks

No live evidence is needed to choose exact `cyberPolicy` matching, Red's model
identifier or the above replay constraints. Before implementation acceptance:

1. Prove provider-specific hidden-model/effort discovery and unavailable-model
   refusal using the selected protocol; keep credentials out of evidence.
2. Verify destination binding/thread/turn identity after any provider fork,
   distinguish terminal failure from retained history, and define the new
   continuation admission authority without weakening existing retry epochs.
3. Exercise stale/duplicate events, newer input, pending prompts/queues,
   settings changes, cold threads, external native races, uncertain accepted
   submissions and exact reconciliation. Confirm no duplicate original input
   and preserved access, instructions and receipts.

These are future checks, not checks run in this planning package. Lead owns
plan/state/portal; architect0 owns design and provider/UI decisions.
