# Optional questions: design and verification brief

The lead owns this design and application edits. Scope and accepted interaction
are in plan.md. Substantive design uses xhigh effort.

## Interfaces and invariants

codex-web owns additive transcript fields for agent questions/delivery and parsed
native user replies. A question identity is JSON.stringify of
[request_user_input_async, native item ID, original question index]. Preserve
raw wire text and its digest; display answers as quoted question plus answer.
Encode replies in the pinned CLI's send_user_message_question_reply JSON array
envelope. Use normal authorized durable sends, never fake pending RPC requests.

Shared browser controller owns ordered transcript reconciliation, pin eligibility,
drafts, dismissal, in-flight identity and answer state. Separate controls render
inline and in a bounded pinned region outside transcript scroll. Every question
supports suggestions and free text. A submission disables both views until
accepted/reconciled. Do not remove uncertain attempts or regenerate their IDs.
Maintain composer and attachments independently. Arrival never steals focus.

Pin questions only from an active live turn, stop pinning after accepted normal
follow-up or turn finalization. Preserve drafts on unpinning. Inline unanswered
questions remain answerable after unpinning; answered questions show the answer.
Answering one question does not clear peers. Dismiss sends no model message.
No countdown/autosend. Replay and paged refresh cannot repin handled questions.
Canonical user reply envelopes resolve browser and terminal answers; matching
the old whole-item identity resolves all that item's questions.

Remote clients remain untrusted; all sends retain existing origin, authorization,
payload, retry and trusted-target checks. No browser-provided sockets/cwd/thread
authority. Local operator trust is unchanged.

## Compatibility, deployment and recovery

No native upgrade or state migration. Additive JSON, optional types and separate
browser keys preserve old readers. Maintain existing send digests and ledgers.
No database/API client/CLI/Terraform/Nix module/protocol format changes beyond
exposing already-supported native question metadata. Mixed browser/server
versions degrade to text; version assets together. Runtime composes published
codex-web; workspace/configuration select identical reviewed runtime revisions.
Use coordinated system then user-profile activation with aitherdev reservation;
forward-only application recovery. Feature deployment is not merge permission.

## Acceptance and checks

Go normalization and reply-envelope tests, shared browser state tests, rendered
controls and durable-send tests, portal Playwright flow with real templates,
mobile/keyboard/focus checks, legacy mandatory request regressions. Test live
turn completion, follow-ups, dismiss, replay, pagination, reload, thread/member
switching, identical titles, cross-client answers, late inline reply, read-only
capabilities and transport uncertainty. Quick checks precede final committed
independent review; longer native/browser/package checks follow it. Record
commands and evidence in state, use fresh utility watcher for long operations.

## Authorized stale deployment refresh

The first system attempt ended before mutation because its prepared source would
drop already-integrated machine coverage. Keep the original jobs, reservation,
approval scope and review/check receipts. Refresh the same four registered
feature branches over their current remote defaults, preserving the optional
question patch and the selected Codex0.163.0. No default-branch integration,
reboot, runtime-contract expansion or lifecycle action is authorized.

Inspect complete baseline deltas before rebasing. Regenerate runtime and composed
workspace/configuration pins in dependency order with their existing tools;
consolidate each pin stream. Prove patch equivalence for unchanged feature code,
check matching final inputs, capture complete final history/migration inventory,
and obtain only the applicable review for conflicts or substantive interaction.
No new migrations are intended. Preserve original inventory and rollout SHAs.
Run changed-baseline checks and rebuild exact prepared system/profile artifacts
outside claims with a fresh utility watcher for long verification. The installed coordinator cannot refresh terminal jobs: retain the failed
original system job, cancel only its superseded unclaimed profile dependency,
and submit approved successor jobs under the same reservation with an explicit
system-to-profile dependency.


## Archive recovery repair (2026-10-20)

User explicitly directed fixing the erroneous Git administration-name collision
without touching live sessions. Lead owns design and code (no retained roster).
Fix ArchiveCleanup absence proof to distinguish the sealed removed admin identity
from a positively registered replacement at another checkout path. Require old
checkout and its registration absent; reject dangling/malformed/same-identity
admin entries. Read-only proof of replacement, never edit/move/prune live data.
Add real-Git regression with natural admin-name reuse and unchanged live files.

Extend existing candidate recover-archive path narrowly for matching modern
sidecar journals already past tracking move and with all checkouts/containers
removed. Bind exact candidate source, selected predecessor/token/Codex, same
runtime contract, recorded operation/root, tracking digest and cleanup inventory.
Use capable candidate's ordinary archive executor under existing generation and
session/transition locks to finish retained proof/conversation/receipt retirement.
No profile selection, journal edits or new archive operation. Preserve legacy
no-sidecar recovery as-is. Explicit local recovery direction is this user's
request; no master integration is authorized. Recovery must not depend on
startup changes or select a candidate with incompatible persistent contracts.

Separate commit for archive repair from existing optional-question commit.
No format migration: current journals/sidecars unchanged; predecessor remains
readable but cannot recover name reuse. Candidate recovery operates only within
recorded removed-resource boundary. New candidate runtime/workspace/config pins
remain consolidated; exact reprepare after review.

Quick: Ruby syntax, focused real-Git cleanup and host recovery tests, matching
lock check. Independent final affected general/architecture/scope/risk review
before long packaged suites/native preparation. Fresh utility owns long checks.
Then candidate recovery of exact two old archive operations, verify live worktree
head/status/admin identities unchanged, normal profile preparation, approved
coordinated system then profile activation and browser acceptance.

## Follow-up: automatic naming provider routing

Observed user failure: retained request70bb8013 stopped before slug reservation.
Its naming child inherited global model_providercodex-lb while workspace provider
state selectedopenai. Native logger from that exact child/ephemeral turn reports
Preferred account is not available. Prompt and settings remain saved; do not
copy the user's request into tracking or touch the failed receipt manually.

Lead owns this design and application edits; live roster is null. Extend
codex-web's ephemeral options with an optional explicit model provider. Send it
only on thread/start and require the effective provider to match before inference.
Omission retains existing helper semantics for generic callers. Retain all
fixed Luna/low catalog, isolation, no-tool, deadline and cleanup checks.

Portal naming receives the accepted request's explicit provider or resolves the
current workspace default for an inherited request. Validate through the existing
provider catalog/state reader. Generic unconfigured portals may retain native
default behavior only when no provider was selected and no catalog exists;
invalid/unavailable configured routing refuses without fallback. Resolve for each
new naming call so later default changes cannot leave a stale child route. The
private naming child and ordinary native daemon keep their existing lifetimes.
No global config, credentials, existing conversations or worktrees are changed.

No persisted-format migration or change to frozen request digests/receipt IDs.
Existing stopped requests retry through the same normal endpoint. Older packages
keep reading state but retain the routing bug. Codex stays0.163.0; the additive
provider field uses its existing thread/start contract. Deploy codex-web/runtime
and matching system/workspace pins in order under retained reservation90fb300f.
Preserve original applied source/artifact identities and forward-only recovery.

Acceptance: request intent/default routing reaches the correct provider, provider
mismatch refuses before turn/start, missing routing refuses, fixed naming policy
and cleanup remain intact, and ordinary sessions stay unchanged. Quick checks:
ephemeral provider-echo regressions; portal naming selection/default-change and
accepted-request forwarding; Go/syntax/contract checks. After committed independent
review run packaged/native naming integration with distinct native/global provider
and selected workspace provider, then build/deploy and verify the actual naming
path using synthetic input. Recover the user's saved request only through its
normal guarded retry; never rename, rewrite, delete or recreate its state.

CI refinement before deployment: run39410404297's real creation VM proved that
explicit alternate naming failed at thread/start because that provider existed
only in the host catalog. Native primary naming passed; alternate naming stopped
in52/61ms before the fixture response. The naming child currently reads only global
native definitions, whereas the ordinary daemon receives catalog definitions via
the existing workspace-host provider native-args command. Reuse that authoritative
argument generator at naming-child startup with trusted host-profile/workspace
identity, before appending the immutable model-catalog override and app-server
arguments. Preserve all providers so per-call selection/default changes work.
No independent Go rendering of auth commands, URLs or token-file semantics.
Unconfigured generic launchers retain the native-default path. Configured startup
fails closed if the trusted argument export fails. Existing child restart policy
for provider connection/catalog changes remains. Add startup fixture coverage for
argument forwarding/failure, and strengthen the existing real creation VM to
assert Luna requests actually reach both primary and alternate routes. This is
an affected architecture/risk review rerun before further long checks.

## Compact UI and refresh repair brief (2026-10-20)

A user entry with a digest but no client ID matches an absent optional attempt
through undefined equality on the second snapshot. Require an existing attempt
and exact nonempty delivery ID before reading its answer or acknowledging it.
This restores the transcript renderer, status and ordinary receipt observation.

The shared question controller owns compact inline and pinned forms, radio
selection plus note, exact durable submission identity, and carousel state.
Compose label and trimmed note with a blank line. Other clears the chosen label;
text remains editable for every choice. Keep schema-1 draft as the complete
composed string and optional choice/note fields. If an older client changes the
string, discard inconsistent structured fields and recover it as free text.
Existing exact attempt envelopes and answer strings remain immutable.

Each rendered radio group has a unique name even for the same question in two
views. The panel starts collapsed on reload/thread change, shows pending count,
and has one visible question with Back/Next, progress and Collapse. Keep current
question by stable ID across arrivals/removals; after removal prefer its next
neighbor, then previous. Remove accepted/dismissed questions; preserve existing
pin lifetime. Collapse is presentation only. Keep keyboard focus local when a
focused question disappears and do not move focus on unrelated updates.

Use restrained shared styles that override large portal button/input defaults;
no option cards or accent-filled Send. The receipt cross retains persistent
dismissal semantics and an accessible label. Preserve ordinary composer draft.
No server/native/API/storage migration or Codex upgrade. Browser assets get
coherent cache version bumps. Rollback reads composed draft strings.

Quick checks: shared Node contracts, JS syntax, focused Go/browser contracts.
Regression: repeated snapshots with ID-less ordinary messages; unrelated IDs;
real exact acknowledgement after reload; retries keep exact IDs/envelopes.
After committed independent final review, run browser fixtures and packages via
a fresh watcher: both views, combined/custom answers, count/collapse/navigation,
arrival/removal, focus/mobile, legacy/rollback drafts, failed delivery and the
status/receipt/refresh-error recovery chain. Deploy reviewed composition using
the retained aitherdev reservation, system then profile, no reboot. Verify live
asset hashes and read-only testing-session transcript continuity.
