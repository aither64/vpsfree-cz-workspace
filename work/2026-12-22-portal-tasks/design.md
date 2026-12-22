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
