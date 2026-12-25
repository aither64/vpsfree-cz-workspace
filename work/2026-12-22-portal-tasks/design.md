# Session task implementation

Lead owns this implementation and verification in a tracking-only initiative. The supporting
CLI has no attached conversation or retained members. Branch 2026-12-22-portal-tasks in all
three registered checkouts. Portal 3fd35a34c includes the joined composer, Room and Goals.
The initial native checkout 0cca80ce was a history reader. Use the matched primary writer
a3b672cd and the combined viewer 9d3d6bf50 for delivery.

Use one private SQLite store per workspace, scoped by retained session identity. Keep current
tasks and milestone objectives, dependencies and chronological changes separate from Git.
One Go operation layer handles all clients, optimistic versions, owner validation, cycles,
read-only peer lookups, and explicit dispatch. Save an assignment before sending and surface
uncertain delivery without replay. Peer collaboration uses existing approved communication.
The operator and lead allocate/accept, members report progress on their own work. Do not copy
sensitive peer content, poll chat or wake workers for reads. Archive is passive, revival
keeps identity, forks and replacement sessions are independent, deletion cleans private rows.
Never change native goals. Keep existing session manifests and native receipts unchanged.

Portal owns a shared tab in both session layouts, HTTP routes, CLI and Codex team MCP.
Managed Snajpagent bars arbitrary MCP configuration. Use a private supervisor channel with
the admitted worker identity, same operation schemas and native team IRC mentions.
Keep the channel optional for older application/native combinations. Users must select both
new packages for native support. Use the existing user-profile release path only after
separate deployment direction. Retain the database on software fallback, refuse unknown schema.
No Pi work. Change site workflow guidance separately. No background scheduling or sync.

Acceptance covers task capture, filters, progress, history, ownership, cross-session reads,
dependency release, competing edits, silent assignment vs send, refusal/unknown state,
archive and fork boundaries, real browser controls and native schema/caller checks. Use focused
Go, Ruby, Node and native checks on fixtures first, independent high-risk review of committed
ranges, then longer integration checks. Keep deployment and integration separate.

## Labels, parent tasks and internal references

The lead owns this follow-up. Extend the existing Go item and common native
schema for Codex and Snajpagent. No new channel or native binary change.
Labels are trimmed, case-insensitive, comma-separated in the editor and
string arrays in JSON. Reuse labels from the list. Keep labels and hierarchy
edits with the lead and operator. One level of subtasks under a task, bug or
feature. Inherit the parent's milestone at read time. Reject missing parents,
cycles, nested subtasks and conflicting milestones. Show counts from all
children except dropped items, independently of filters. Keep acceptance
manual and dependencies independent. Build the counts in one list pass.
Use the existing editor, filters and list buttons. No new reads or polling.

Keep stable numeric keys. Return DEV-<id> for display and lookup and show
references in assignments, search, hierarchy and dependencies. Use session
plus the local reference for peers. Keep examples free of real tokens.
Keep existing version 1 rows readable. Protect new item fields with a
database version fence so the prototype cannot silently erase them. Leave
the database in place on rollback and resume with the matching package.

Add a read-only dev-session worktree check for the exact target and feature
commits. Scan messages and added lines per commit, including intermediate and
merge commits. Require it before integration in the site Git procedure. The
site runs ordinary fast-forward Git directly, so avoid hooks, UI background
scans and reliance on a possibly different Repositories comparison base.
Check the CLI against disposable histories and all three delivery ranges.
Run focused native schema, storage, lifecycle, real browser and site checks,
then independent review before final publication and CI. Keep the passing
combined portal base until the newer message-mode series converges.

## Dec 25 · UI review on Aitherdev

Rebase only tracker changes onto the merged selections. Keep the public
site history separate from shared tracking. Use the existing confctl channel
and nested runtime pin. Preserve host 391, profile 385, stable CLI, old
writers, worker supervisors and archive guard when the application-only
change permits. Build the portal against the incumbent pairing with the
new runtime assets. Keep the native tool optional for separately qualified
writers. Do not mix in new worker selection or an unrelated host upgrade.

Check exact inputs, store roots, asset routes, mounted page, native tools
and session creation. Independently review the rebased source and activation
before using the current typed machine claim procedure. Verify current
claim, service, sockets, worker and input continuity. Keep old roots and
original attempt records for recovery. Verify the served Tasks page and
read the actual local list. Hold ownership until integration and verification.

## Dec 25 · Native delivery

The requested end state also includes both native tools. Measure the exact
Linux writer and test_store and run installed history, fork, Direct, room,
fallback, file and task checks with the retained passive readers. For new
sessions use the ordinary successor mechanism only with that evidence. Keep
the existing writer ahead of its own predecessor for saved sessions, including
the durable composer. Preserve recovery and update fences. Never launch a
second copy against a live session. After a new writer has created state,
retain its exact owner and recover forward. Confirm receipt and owner
continuity before and after each change.

Codex must resolve the actual caller through the native App Server. Test tool
discovery and progress against a disposable workspace. Inspect the selected
host contract and running registration before changing it. Preserve all
existing tool policies and active work. A served tab or a CLI call alone
cannot establish that registration succeeded. Keep the paired deployment
independent from any required Codex maintenance.
