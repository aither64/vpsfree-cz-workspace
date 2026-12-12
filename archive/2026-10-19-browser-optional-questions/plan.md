# 2026-10-19-browser-optional-questions

## Goal

Make native optional Codex questions answerable in codex-web and the workspace
portal, both inline and in a panel pinned below output. Keep ordinary input
available. Clicking an option sends immediately; free text uses Send answer.
Show answered state and the actual answer. Dismiss only unpins. Clear pins on
live turn end or accepted ordinary follow-up, while retaining inline replies.

## Affected repositories

- codex-web: transcript metadata, shared question controller and browser UI.
- dev-workspace: consume shared UI/controller, dependency selection and portal.
- workspace: matching nested runtime pin.
- vpsfree-cz-configuration: matching dev-workspace channel for aitherdev.

## Approach

Preserve agentMessage questions/delivery and recognize native question-reply
envelopes in user messages. Use the existing durable message endpoint with
native stable question identifiers; active sends steer, idle sends start turns.
Share the state and controls across the two renderers. Preserve raw text/digests
while displaying human-readable replies. Reconcile canonical transcript replies,
including other clients; scope local drafts/dismissals to conversation/thread.

## Decisions

User selected normal composer plus pinned questions, CLI turn/follow-up lifetime,
manual dismissal, immediate option sends, late inline replies, and visible answers.
No automatic timed dismissal or answer. No Codex version upgrade or new RPC.
No default-branch integration authorized. External conversation created a new
threadless initiative rather than adopting another session. Supported native
creation later established managed lead01a155ed-fdf9-7da2-896e-acac2b031e72
for queued deployment continuation. Lead owns design
and implementation; mandatory standalone review uses installed catalog policy.

## Compatibility and deployment

Additive transcript JSON/types and browser storage only. Preserve submission
ledger, session formats, native protocol, schema and old-client text fallback.
No DB migrations, node updates, or coordinated infrastructure upgrades. Publish
codex-web, select it in runtime, compose exact runtime in workspace/configuration,
then verify matching locks. Use aitherdev coordination reservation for system
and user-profile activation. App remains in user profile. Recovery follows
forward-only switch policy. Deployment does not authorize master merges.

## Documentation

Readers: browser users and embedding developers. Owning references are
codex-web/docs/reference.md and dev-workspace/docs/workspace-portal.md. Keep
release-specific deployment evidence in initiative records.

## Testing plan

Normalize structured metadata and replies; malformed/ordinary message fallback;
stable indices with duplicate titles; option and text sends; both view sync;
failure/unknown outcome and retry; composer preservation; turn/follow-up/dismiss
lifetime; reload/pagination/member scoping and cross-client answers; keyboard,
mobile and read-only behavior. Quick checks before committed final independent
review, longer browser/native/package checks afterwards with utility watchers.


## Authorized archive repair

User requested fixing recovery's Git administration-name reuse bug while keeping
live sessions untouched, then continuing optional-question deployment. Add the
cleanup identity fix and a bounded existing candidate recovery path for already
removed modern journal resources. See design.md. Preserve live sessions, sealed
receipts, selected runtime authority and no-merge boundary.

Follow-up scope: repair automatic naming's stale global-provider inheritance.
Use explicit per-call provider routing through codex-web and the existing portal
provider catalog/state, preserving request identity and all naming isolation.
See design.md. No existing session/worktree/provider selection is mutated.

## Compact questions and refresh repair (2026-10-20)

The user explicitly selected implementation of the replacement plan in this
conversation, including its existing initiative URL. Continue this initiative
and its own four worktrees; no other session is selected for mutation. The
testing session is read-only diagnostic evidence. The retained roster is null.
Lead owns design/application edits at xhigh; independent review and long-check
watchers follow installed policy. Existing deployment authorization covers this
optional-question regression and redesign, without default-branch integration.

Fix the repeated-refresh crash before redesigning forms. Use compact radio lists
with option plus note/custom-only answers, quiet Send answer, collapsed counted
bar and a single-question carousel. Back/Next saves without sending; accepted
answers advance. Collapse saves position/drafts; new arrivals never open or
steal focus. Receipt Dismiss becomes a subtle accessible right-side cross.
Owning docs remain codex-web/reference and the workspace portal guide.


## Recommended defaults and direct carousel navigation follow-up

User reported that Other was initially selected and requested the recommended
answer as default. User also requested clickable question icons at the top
and arrows instead of Back/Next. Reuse this explicitly selected initiative and
its held deployment reservation; no other session mutation.

Bounded lead design brief: initialize only untouched empty drafts to the first
option marked (Recommended), falling back to the first suggestion. Preserve
explicit Other, any text, structured selections, answers and exact retry attempts.
Use compact numbered circle buttons between previous/next arrows in the
existing top navigation row; accessible labels and current-step state remain
clear. Reconcile buttons by question ID, retain drafts and existing neighbor
selection on removal, and constrain many buttons to horizontal scrolling.
No schema, protocol or runtime Codex version change. Both browser consumers use
the shared helper. Refresh cache versions and exact downstream pins for ordered
reviewed deployment, preserving previously deployed refs during consolidation.

Acceptance: default selected and sendable before editing; explicit custom/Other
survives refresh; clicking any pending question retains drafts and updates the
current indicator; arrow navigation and simultaneous removals still work on
desktop/mobile. Quick Node/browser syntax contracts before narrow independent
review, then rendered optional-question fixture and appropriate package/CI
checks with a fresh watcher. Apply reviewed generation through the existing
reservation without default integration, reboot, replay or session lifecycle work.
