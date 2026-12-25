# Session tasks in the portal

Build an internal tracker for the operator and agents. Support Codex and Snajpagent only.
Use a private per-workspace SQLite store scoped to stable sessions, outside Git.
Deliver the shared store and CLI, a Tasks tab with milestones, ownership, filters and
history, native tools, separate owner-only and explicit delivery operations, and cross-session
read access. Keep peer requests on existing authorized communication routes. Use existing
team communication for reports. Do not start a scheduler, import historical checklists, change
Pi or alter any public project workflow. No internal references in project commits.

Base dev-workspace on the published Snajpagent portal work, track the moving base and
replay only our changes when the branches converge. Investigate the native Snajpagent
tool path and add native support in the matching fork if needed. Keep workflow guidance
with its owning component. Document usage in dev-workspace docs for operators and agents.
Keep native goals and execution independent. Older packages must leave task state
intact. Preserve data through archive and revival, isolate forks and reused slugs.
Check storage, permissions, native tool behavior, dispatch and UI on disposable data,
then review and run integration checks. No deployment or default branch integration requested.

The user also requested priorities. Use high, normal (default) and low. Show the
highest priority ready items first, preserve creation order for ties, and let leads
choose when to dispatch. No automatic preemption or change to running work.

The follow-up adds reusable session labels, parent tasks with progress, and
short DEV-<id> references. Make the reference check part of the pre-merge
procedure. Check every commit, including content removed in later commits.

## Dec 25 · Live installation

The user clarified that review requires both the UI and native agent tools.
Ship the portal and verify it against this list. Qualify an ordinary
Snajpagent writer for new sessions alongside all retained owners. Check
the actual Codex registration and caller path. Preserve the running teams
and their conversations. Use the existing host update and serving contracts.
Record any live constraint separately from local integration results.
