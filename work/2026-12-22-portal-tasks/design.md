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
