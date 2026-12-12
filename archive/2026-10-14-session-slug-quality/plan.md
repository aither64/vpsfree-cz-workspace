# 2026-10-14-session-slug-quality

## Goal

Generate concise session names from the task, accepting two-word names such as
`workspace-notifications`. Stop automatic creation on naming failure and let the
user retry naming or supply a custom name without losing the accepted request.

## Affected repositories

- codex-web: supported tool-free Luna profile and native isolation acceptance.
- dev-workspace: naming policy, preparation recovery API and browser, tests/docs.
- workspace: composed runtime selection in an isolated feature worktree.
- vpsfree-cz-configuration: matching dev-workspace/devWorkspace channel pin.

## Approach

Use the existing isolated ephemeral naming helper and existing preparation
format. Accept 2-6 words, prefer 2-3, and instruct the model to summarize the
subject and intended work. Preserve the 48-byte limit, concurrency and deadline.
Replace prompt-prefix fallback with a failed/stopped preparation before slug
reservation. Add a derived canSetName status and identity-bound POST /name to
resume the same request with a custom name. Keep submission snapshots/digests
immutable and save selection in Base/NamingOutcome. Permit another manual
selection after a pre-reservation custom-name collision. Log sanitized helper
error categories; do not log remote diagnostics, input or output.

## Decisions

User selected pausing creation on naming failure and explicitly accepted
two-word names. User authorized aitherdev deployment and said "you can merge
this feature when deployed & verified". Integration scope is master in
dev-workspace, workspace and vpsfree-cz-configuration after verified deployment.
This conversation had no bound session; created this separate tracking-only
initiative without another Codex lead or team. Parent owns design and edits;
final reviewer and verification watchers follow installed policy.

## Compatibility and deployment

Keep schemas, existing slugs, frozen reservations, attachment ownership,
receipt IDs, original prompt/settings and CLI/fork/plan naming unchanged.
Attachment-only requests retain session as their base. Earlier readers retain
their previous retry behavior; use the new runtime and refreshed browser assets
for new naming recovery. There are no database or on-disk migrations.
Publish exact feature heads, pin both composed workspace and configuration to
the runtime, check the deployment contract, build outside claims, and activate
system then application user profile through the coordinator under the shared
vpsfree:aitherdev reservation. Recover forward under the original jobs. Merge
only after deployed acceptance, preserve feature refs and leave the session open.

## Documentation

Update dev-workspace docs/session-preparations.md and docs/workspace-portal.md
for users/API clients/operators. Keep rollout evidence in this initiative.

## Testing plan

Quick checks: focused Go/browser naming/preparation tests, JS syntax and diffs.
Independent committed-deliverable review precedes long tests. Then run package
checks and actual pinned native naming-runtime tests with fresh utility watchers.
Verify failure preservation, custom continuation/collision, stale/concurrent
actions, lost responses, restart recovery and earlier-reader compatibility.
Exercise the real helper with the supplied notifications prompt and diverse
requests; require descriptive names without conversational prefixes. Verify
deployed system/profile revisions and portal/Codex continuity before merging.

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

## Current refresh and integration scope

The user explicitly approved codex-web/master in the pending async reply
("Yes, include codex-web/master"). Together with the original deployment and
merge direction this covers all4registered repositories after deployed acceptance.
See merge-scope-approval.json. No approval remains pending.

Notifications integrated while deployment waited. Preserve that complete
baseline, regenerate matching pins and vendor hashes, review the new composition
and rerun affected exact package/native/config/live checks. Preserve prior frozen
evidence and refresh the original two jobs under the now-held reservation.
No additional feature behavior is intended by this composition refresh.
