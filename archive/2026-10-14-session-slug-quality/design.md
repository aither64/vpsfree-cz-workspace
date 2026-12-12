# Session slug quality and recovery

The parent owns this bounded design and application implementation. The public
change is an additive `canSetName` preparation status and POST
`/api/session-creations/<request-id>/name` with receiptId, attempt and name.
The mutation uses the existing origin/profile/transition guards and upload plus
operation locks. It accepts failed/paused automatic-name requests with no slug
or handoff and no selected base except a previously chosen manual base. It
validates custom syntax, advances the attempt, durably saves Base with outcome
custom, and dispatches continuation. It never changes the frozen input/digest.
Stale offers conflict, active/terminal/reserved requests refuse, and retries
retain selected results. A custom collision stops and permits another selection.

Naming failures retain their existing outcome codes in failed/stopped records
with empty Base/Slug/Handoff. Failure does not create session state or release
accepted uploads. Cancellation/shutdown leaves normal startup pause behavior.
Naming remains isolated from ordinary session sockets and team/model policy.

The creation UI exposes retry naming and manual selection only from confirmed
status, keeps controls disabled during mutations, refreshes after conflicts,
and preserves an uncertain manual selection payload for identical recovery.
Redirect remains conditional on the original request/receipt and ready slug.

Schemas stay at version 1. Prior readers can load new records; prior writers
retain their old naming policy. Frozen legacy fallback names remain unchanged.
Automatic collisions keep suffixing; custom selections use exact-name collision
behavior. No database migrations, host state conversions or coordinated node
upgrade is involved. System pin and application composition match the same
reviewed runtime revision. Activation is system then user profile through the
existing coordinator; interrupted selection recovers forward.

Acceptance covers valid two-word/model names, invalid/error/timeout preservation,
manual-name recovery including collision and lost response, request replay,
stale/concurrent mutations, restart and existing records. Quick Go/browser
checks and syntax precede committed final review. Package and pinned native
runtime checks follow review using fresh watcher policy. Live naming on the
supplied notifications request plus varied requests must be descriptive and
respect bounds. Deployment acceptance precedes the approved master merges.

## Reviewed handoff correction

The preparation generation is distinct from initialization receipt retries.
Keep record.Attempt as preparation/selection identity through compaction; expose
preparationAttempt in status while attempt retains its current retry-owner
meaning. Browser progression compares preparation generations and recognizes
the handoff before comparing initialization attempts. Confirm custom selection
against preparationAttempt, including terminal replay. Test actual server
projections through Node for immediate ready, initial failure, initialization
retries, lost response and terminal compaction. This additive status correction
requires affected-lane re-review; no stored schema fields are added.

## Live-model compatibility correction

The real canary reproduced utility_error/server in 979ms. Aitherdev's actual
provider lists GPT-6 Luna and no GPT-5.5. Official Codex models documentation
confirms GPT-5.5 retirement for ChatGPT sign-in at 2026-10-14T19:00Z. The naming
adapter and codex-web utility validation hard-pin that retired model.

Expand implementation to codex-web: retain GPT-5.5/low compatibility for existing
API-key callers and additionally allow GPT-6 Luna/low for isolated ephemeral
turns. Select GPT-6 Luna/low in the session namer and its native fixtures. Keep
schema/catalog hashes, tool restrictions, deadline, isolation, provider selection,
cleanup and normal session/team settings unchanged. No model fallback, new API
surface, endpoint or credential configuration. This is a bounded model-selection
correction; lead owns implementation under the existing Solo/no-roster policy.

Publish codex-web, select it through the runtime pin procedure, consolidate
runtime/consumer updates before deployment, repeat affected-lane independent
review and focused checks, then package/native/live checks. No persistent state
migration. Existing GPT-5.5 callers remain supported where their provider offers
it. Rollback to the earlier helper can read state but would restore naming failure
on the current provider; recover forward. Request codex-web master integration
direction against the concrete reviewed/deployed result before its merge because
the previously recorded repository/target approval set did not include it.

The original native model catalog marks every currently offered replacement as
CodeModeOnly; simply allowing Luna would introduce an executor. Use a separately
pinned, immutable one-model Luna catalog, derived from the exact original catalog
with only its tool_mode changed to direct. Its owning codex-web file and hash are
validated against the original source metadata. Bind each allowed model to its
specific catalog hash: original GPT-5.5 profile remains accepted only with the
original catalog; Luna only with the tool-free derived catalog. Startup must
select that catalog; existing checks continue to verify native config origin and
all tool-disable settings. Native mocked-provider tests must prove tools: [] for
Luna and reject any model-emitted tool action before live-model acceptance.
This supersedes the earlier unchanged-catalog assumption; no ordinary daemon
catalog or saved session settings change.

Independent review found two blocking profile issues before native testing:
Luna metadata advertises question/clock tools independently of feature flags,
and Responses Lite changes the request's tool exposure shape. Correct the derived
profile by clearing experimental_supported_tools and setting use_responses_lite
false, alongside direct tool_mode. Other original Luna metadata stays unchanged.
This preserves the original standard Responses wire shape, no model fallback or
new endpoint. The semantic catalog unit test now checks exactly these3 changes.
Run the shared client's existing native hostile-dispatch suite with explicit
Luna model/catalog, as well as the managed portal native suite. Original GPT-5.5
profile remains accepted and is the native suite's default. This addendum
supersedes earlier two-field/unchanged transport assumptions.
