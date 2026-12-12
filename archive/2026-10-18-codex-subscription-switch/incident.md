# Provider switch recovery evidence

Historical investigation and recovery notes; current outcome is in state.md.


# 2026-10-18-codex-subscription-switch

## Status

Phase: restoring openai after startup-check race and automatic compensation.

- [x] Read lifecycle, session, Git, documentation and commit guidance.
- [x] Identify current routing and prior request.
- [x] Submit openai request and resolve verified blockers.
- [ ] Verify effective routing and service health.

No session binding exists for this conversation. Created this separate initiative
with --no-codex --no-attach; do not alter another initiative's records.

## Next actions

Monitor operation 8e7cbca6-88b0-45da-b81b-e1e790e8a79b through its guarded
worker, then verify active=openai, effective resume proof and service health.

## Documentation

Runtime docs/codex-providers.md and configuration's codex-providers-aitherdev.md
describe the existing transition. No reusable documentation change is planned.

## Repositories

No project worktrees or branches; installed runtime only.

## Commands run

dev-session current: no current session; no DEV_SESSION identity in environment.
workspace-host provider status vpsfree-cz: codex-lb active; previous openai
operation 3166c1eb-f8da-4d5f-b15f-25e6e114f216 canceled.
git fetch origin: workspace master equals origin/master; no staged paths.

## Results

Provider worker running. Initial direct inventory used an incorrect socket name
and correctly refused; use /run/user/1000/dev-workspaces/vpsfree-cz/app-server.sock.

## Open questions

Exact blockers of a fresh request remain to be observed.

## Cleanup

Preserve other sessions and unrelated shared checkout changes. Retain this
initiative and runtime recovery artifacts; no archive/delete authorization.

## Blocker recovery

The accepted request found one old unresolved steering submission and one
completed native utility child still loaded. Read-only native observations
proved all loaded turns terminal, the blocked retained root unloaded with a
completed latest turn, an empty native queue and no active goal. Normal
message acknowledgement returned no proof for the old steering submission.

User explicitly approved clearing these blockers: "yes, switch it quickly".
Under the native ledger lock, retained a private complete backup below the
provider state recovery-20261018-subscription-switch directory and removed
only the exact stale submitting steering entry. Other attempts and saved
settings remain intact. Unsubscribing the completed utility returned
notSubscribed; the normal native archive operation then closed that completed
child while retaining its history. No development initiative was archived.

Initial tracking commit: 307db835. No application-code deliverable or builds.
The normal provider worker retains ownership of application/recovery.

The provider observer reported blockers=[] followed by phase=applying. The
guarded worker has accepted application; no forced service restart or native
history rewrite was used. A fresh Luna/low utility observer owns status and
failure-log monitoring for the exact operation until it reaches a terminal phase.

## Capture refusal and reconciliation

The first request passed activity checks but failed at capture before any routing
change. A diagnostic capture under the exclusive transition lock identified
native danger-full-access on retained team members whose authoritative saved
rosters require workspace_write or read_only. The normal provider transition
correctly refused that disagreement.

Restored the saved access using native thread/settings/update and built-in
permission identities, without roster reconfiguration, model inference, history
rewrites or permission broadening. Verified exact retained thread, address,
model, effort and access against each current roster, terminal turns, empty
queues and no active goals. One member was repaired first; a bounded pass then
checked 70 members and restored 42 more. Preserved complete before responses
privately in the provider recovery directory. For changed members, verified
model, effort, provider, roots, approvals, reviewer and service tier unchanged.

A temporary native client retains subscriptions to the 43 reconciled members
while the guarded worker captures their supported effective settings. It ends
when the original daemon closes or the request reaches a terminal phase. The
new request UUID is b06e3a60-2dca-4113-aea5-247940d75e8c.

The retry captured all 124 retained root/team settings successfully and passed
the final activity/process check. It reached daemon-stop and is running the
normal isolated native resume to openai. The temporary retention connection
closed with the old daemon as intended. Original portal service remains running.

## Startup race, automatic compensation and scoped retry

The b06 request completed all isolated resumes to openai, selected openai and
started the shared native daemon. Its immediate executable identity read hit
transient Errno::EACCES while the daemon was starting. The installed readiness
loop treated that as terminal instead of retrying. A subsequent ordinary shell
read proved the exact expected executable and the native health probe passed.
The worker nevertheless compensated to codex-lb; its first recovery inventory
also raced daemon readiness, then its restarted worker completed compensation.

The user reported the rollback, portal trouble and the underlying intent to use
Daybreak, and explicitly demanded completion. Stopped only the provider worker
unit to end background recovery. A private scoped subclass now runs the
installed worker with all generation, lifecycle, ownership, activity, process,
settings and routing checks intact. It retries only startup Errno::EACCES for
up to 30 seconds, retaining the ordinary exact executable and health proof.
It suppresses starting the duplicate systemd worker and exits at terminal state.
No installed package or project source was changed. The new operation is
ef07ae7f-64c9-4a14-8cc3-85da97005869, owned by foreground handle 9069.
The retained native connection again preserves the 43 reconciled idle members
until daemon stop. The first monitoring utility ended with the first request;
the retry and its foreground recovery connection are monitored directly.

The portal root returned HTTP 200 over its Unix socket. Provider transition
reservation intentionally blocks writes while applying/recovering.
The installed portal sources do not implement daybreakEnabled,
cyberAccessProgram or availableAccessPrograms, while the bundled native schema
supports daybreakEnabled on thread creation and cyberAccessProgram on turns.
The current cached model metadata advertises only standard; it must not be
treated as proof of the subscription account's entitlements before openai is
verified. Official guidance was searched and fetched from OpenAI docs.
