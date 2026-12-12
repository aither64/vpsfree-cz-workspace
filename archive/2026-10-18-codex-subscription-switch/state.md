---
lifecycle: archived
---

# Codex subscription switch

Completed: vpsfree-cz uses the user's authenticated ChatGPT Pro subscription
(`openai`). Operation `6de12a8e-9d73-4214-84dc-90f6d9aaaf91` is `applied`,
with no blockers or pending terminal restoration. All 124 retained root/team
threads report `openai`, with their saved model, effort and workspace identity.

## Phase checklist

- [x] Diagnose the idle wait and obtain approval for stale-record cleanup.
- [x] Preserve a private backup and clear the exact approved stale delivery.
- [x] Close the completed native helper while retaining its history.
- [x] Reconcile native team permissions to saved rosters.
- [x] Complete forward provider transition and exact native routing checks.
- [x] Verify portal root/session pages, live activity and Daybreak Blue listing.
- [x] Restore the normal idle provider worker after the operation became applied.

## Verification and user outcome

The account is authenticated as ChatGPT Pro. The portal's model endpoint now
includes **Daybreak Blue**, `gpt-daybreak-blue-latest`, and the native catalog
advertises its `daybreakBlue` access. Refresh the browser to load the new list.
The earlier finding that a new selector was required was too broad: separate
native Daybreak program controls are absent, but the explicit Daybreak Blue
model is supported and now listed after the subscription switch.

Portal root and a retained session page return HTTP 200. Live activity returns
a completed turn with complete counts; native protocol health passes. HTTPS
validates against the workspace CA and returns the expected unauthenticated
401, confirming its protected frontend is reachable. Authenticated HTTPS also returns
200 for the root, model list (including Daybreak Blue), and provider status
(openai/applied). Native and portal services
are running. No inference was submitted for verification.

See [verification.json](verification.json) for the public receipt and
[incident.md](incident.md) for investigation and recovery evidence. The initial
watcher log is [provider-monitor.jsonl](provider-monitor.jsonl).

## Recovery and scope

The installed worker initially rejected stale delivery/utility state, then
native member permissions, then hit a transient procfs executable-read EACCES
at startup. Its automatic compensation restored codex-lb. A later ordinary
recapture also encountered native cold member permissions diverging again.
The user explicitly reiterated the request to restore openai promptly.

Completed forward recovery from the complete previously captured settings,
after fresh native proof of the exact current 124-thread scope, CWD, source,
model/effort, idle turns, empty queues, inactive goals, exact delivery receipts
and loaded-thread ownership. Normal generation/lifecycle, process ownership,
authentication, isolated resume, settings, readiness, routing and terminal
restoration guards remained in place. Only startup EACCES was retried within
a bounded 30-second window. Existing captured policy restored saved member
access without broadening it.

Private before-state backups and scoped recovery helpers remain under
`~/.local/state/dev-workspaces/providers/vpsfree-cz/` in the incident's recovery
directory. They are incident evidence, not installed application changes.
The background worker was stopped during recovery, then restarted only after
verified `applied` state; it now has no pending recovery. No package, repository
source, catalog configuration or native history was rewritten.

## Records and remaining work

Initial coordination commit: `307db835`. No project branches/worktrees were
created, so no merge remains. No required work or blockers remain for this
provider switch. The installed transition implementation's failure handling
should be fixed in a separate development initiative; this operation did not
ship application changes. Automatic deliverable review is inapplicable to the
tracking/findings/evidence-only repository changes.

The initiative stays open for follow-up; completion does not authorize archive
or delete. Unrelated shared checkout and index changes were preserved.
