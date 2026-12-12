# Provider switching without workspace downtime

Implement the user's requested provider workflow: automatic pause and resume,
session-specific selection, optional provider selection at creation, immediate
progress and concrete delay reasons, and efficient workspace-wide application.
Keep the currently healthy OpenAI subscription environment usable throughout.

## Scope and ownership

The lead owns investigation, design and implementation. No retained native team
was created (`dev-session start --no-codex --no-attach`); use the installed
standalone review and utility policies only when required. Primary repository:
`dev-workspace`; change `codex-web` only if reusable native client capabilities
are required. No live provider switch, service restart, default-branch merge or
deployment is part of development verification.

## Approach

1. Establish native unload/reload behavior and current session/provider routing.
2. Record a design and verification brief covering session authority, automatic
   pause/resume, creation, progress, recovery and compatibility before edits.
3. Implement scoped durable transitions and CLI/portal controls. Reuse cheap
   metadata and precise native receipts; avoid full transcripts for idle checks.
4. Run focused checks, commit the complete deliverable, obtain independent final
   review, then run appropriate isolated integration checks and publish branches.

## Compatibility and recovery

Preserve histories, queued input, pending user requests, delivery identities,
goals, model/effort, saved access and terminal environments. Switch the lead and
all retained team members. The user explicitly accepts stopping temporary subagents during the switch;
they do not gate completion or need provider migration. New subagents inherit the switched parent's provider.
Temporary work must remain recoverable, and retained members must never be
classified as temporary merely because they are idle. Unrelated sessions keep working.
Define workspace default versus explicit session selection. Existing schema-1
provider state and in-progress journals need an explicit supported upgrade and
rollback contract; never silently reinterpret or erase them. Do not bypass
native writer locks. Record crash recovery and observable effective routing.
No database migration is assumed; determine package contract changes in design.

## Verification and documentation

Use the repository Nix environments. Add behavior tests for scoped switching,
busy-thread interruption/resumption, preserved input and settings, concurrent
unrelated work, creation selection, prompt progress, startup races and recovery.
Use disposable fixtures/native homes rather than the working workspace.
Maintain supported behavior and operations in `docs/codex-providers.md` and the
session/portal guides, with reusable client contracts owned by `codex-web`.
Keep investigation and rollout-specific evidence here. No merge/deployment
approval is implied by this implementation request.

## Accepted stock-Codex boundary

The user rejected downstream Codex patches and repeated native rebuilding, then
said: "let the subagents be stopped, it's not that important". Use the unchanged
selected upstream binary. Close/reopen retained leads and members through the
supported API, accepting normal interruption of their temporary children. Keep
saved child histories, but do not attempt to migrate/restart delegated child
work. New children inherit the target provider. This supersedes the earlier
requirement that existing children keep executing while their parents switch.

Remove the abandoned native operation, build override and its unused protocol
fixtures from the final series. No patched output was built/deployed or consumed.
Retain earlier review/build records as evidence, not as supported runtime code.
Normal native interruption can cancel running tools and pending dialogs; only
persisted histories and durable native queue entries have a storage guarantee.
The worker does not gain access to private unsampled native buffers. Do not
claim lossless hot migration or automatic restoration of temporary child work.

## Authorized rollout

User direction: "deploy it to aitherdev". Prepare dedicated workspace and
vpsfree-cz-configuration worktrees, select exact published runtime 2b96a3f
through the nested override and confctl channel, and deploy system then user
profile through the coordinator. Preserve stock Codex and active work. No
default-branch integration, reboot or team creation is authorized. Initialize
the missing ordinary retained conversation through the supported lifecycle
entrypoint for this same initiative and supervise foreground coordinator work.

## Accepted follow-up: permissions, cancellation and creation controls

The user approved implementation of the follow-up plan after reporting failed
operation 1725e976-eb34-48f4-b07a-09e364e07348 for
2026-10-17-confctl-rust-rewrite-plan. It failed in six seconds before any native
closure; the displayed timer incorrectly kept advancing. An idle retained
member's newer compiled workspace-write policy differs from the last turn
context through duplicate entries and automatically protected metadata paths.
No live retry of that stopped attempt is part of this implementation.

Lead owns all design and edits; live roster is null. Continue stock Codex 0.163.0
and the existing session inheritance semantics. Show the actual current default
(Codex subscription) in a visible provider selector, mark it as default, explain
future inheritance, preserve explicit drafts and accepted creation requests.
Move creation notification checkboxes immediately below Sensitive session in
new, plan and fork forms. No Codex patch/native rebuild, merge or team change.

Restore supported compiled workspace policies from the latest chronological
record, never silently using an older permission snapshot. Recognize only exact
representable built-in policies (including equivalent duplicate/order forms and
native metadata protection). Preserve roots, networking, temporary paths,
approval/reviewer and active profile; reject unrepresentable restrictions before
closing threads. Verify compiled policy as well as the legacy projection.

Cancellation remains exact-operation-bound and cooperative. Waiting/preparing
operations may request cancellation; retain scope reservation until terminal
restoration finishes. Serialize the final preparation-to-switching fence with
cancel admission under the request lock. After that fence preserve existing
completion/recovery. Checks must cover helpers blocked on session locks and
provider/model probes; stale writes cannot erase a cancel request. Failed
operations expose Dismiss, retaining original evidence and terminal timing.

Render structured status with phase, step, count, human member label, stable
elapsed duration and separate reason; raw IDs are technical details. Add only
optional status/control fields; schema-1 operations use their original engine,
schema-2 persisted readers remain supported. Package admission fences active
provider changes, so a cancel-intent cannot be ignored by rolling a live worker
back to an older package. Preserve histories, queues, policy and unrelated work.

Quick verification: focused Go policy/cancellation handlers, Ruby worker races
and browser state/draft contracts. Commit complete changes, independent affected
lanes plus final history assessment, then a disposable stock-native reproduction
and package checks. Long checks/builds use fresh policy Luna/low utilities.
Redeploy through the same held aitherdev reservation and preserve exact deployed
revision lineage; no automatic retry of the failed live switch. Use the existing
system/profile rollout guides and explicit user deployment authorization.

## Follow-up delivery

Implemented, independently reviewed and redeployed to aitherdev. Latest compiled
workspace policy, explicit runtime roots, cooperative pre-close cancellation,
terminal Dismiss/frozen duration, structured blockers/member progress, concrete
visible inherited default and notification placement are delivered. Native API
fixture and packaged checks/CI pass; live acceptance preserves subscription and
stock native continuity. No failed live switch retry or default-branch merge.
See state.md for final exact sources and rollout evidence.


## Creation and fork provider correction (accepted)

All three creation forms offer an empty-value inheritance row labeled
`Workspace default (<current provider label>)`, selected initially, plus each
explicit provider including the current default. Explicit IDs never collapse to
inheritance. Catalog refresh/reset/draft restoration and frozen requests retain
that distinction. Provider remains outside Options; notification order stays.

Fork HTTP accepts optional provider; CLI fork accepts --provider. Destination
catalog resolution is independent from source routing. Explicit forks use a
schema-2 fork journal (schema 1 stays unchanged for inherited/legacy forks),
persist intent before binding/native creation and bind the exact incarnation
then root. Ruby host and Go destination routing read the canonical creation or
fork journal, refusing ambiguity and changed identities. No native/shared-client
change. Fork team members retain settings and route via destination session.

Retry with omitted --provider retains its saved value; changing a recorded
explicit/inherited provider refuses. Browser receipt equality includes provider.
Old package readers refuse provider-bearing fork receipts and schema-2 fork
journals: finish pending forks before rollback; completed explicit root state
is the existing schema-2 provider state and stays readable. No database or native
migration. Publish feature branches, review all application lanes after quick
checks, run stock-native fork proof/package/CI and redeploy under the held
reservation. No default integration, native rebuild or failed-switch retry.

Readers: runtime developers and users choosing provider behavior. Update owning
provider and session docs; rollout evidence stays here. Acceptance covers equal-
default explicit selection, default refresh, frozen/draft/reset flows, destination
catalogs, HTTP/CLI transport, retries/root binding/team routing, legacy records,
and unchanged source thread. Lead owns design/application; roster null.
