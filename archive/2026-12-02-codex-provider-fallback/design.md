# Worker provider selection and automatic fallback

Design brief, 2026-12-02. Owner: architect0. Initial planning used read-only
inspection; subsequent implementation coordination records settled contracts here.
The architect has performed no application edits, builds, live model calls, commits
or deployments. The lead owns allocation, current package status and acceptance
in the session plan/state; the package boundaries below are implementation briefs.

## Recommendation and scope

Extend the existing Codex provider binding and fork transaction to select one
retained worker, and use the existing server-owned turn-retry controller to
initiate a bounded provider/model fallback. Keep one visible conversation and its
history. Do not build another dispatcher, retry ledger, provider service or policy
editor. Codex is required; Pi keeps working through the shared read interface,
but its subscription and automatic execution work is outside this first release.

The requested cyber rule is an exact typed `cyberPolicy` failure leading to the
configured subscription provider and Daybreak Blue, `gpt-daybreak-blue-latest`,
preserving the failing worker's actual authoritative reasoning effort. The user
reports likely access to Blue; subscription availability remains a preflight.
This is a
configurable route to the user's authorized model, not a general retry of textual
refusals, authentication failures or arbitrary error messages. Model discovery and
entitlement failures remain visible failures; no alternate is invented.

## Source baseline and reuse

Use the workspace's selected sources, not the stale local bare `master` refs:

| Component | Inspected revision / evidence |
| --- | --- |
| dev-workspace (DW) | `4e996b25b662259cc01f4469579bfbaceb1b9054` |
| codex-web (CW) | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` |
| Native Codex | Selected 0.172.0; exact package/source provenance in [error and model findings](codex-error-model-findings.md) |
| Composition | Shared workspace `flake.nix`, `flake.lock`, `config/`; extension remains `vpsfree-dev-workspace` |

Refresh the actual development base before implementation without dropping later
changes. These are source identities, not a claim about every running daemon.

Current ownership and extension points:

- DW `portal/internal/codexproviders/{catalog,bindings}.go` and
  `libexec/workspace-provider-bindings.rb` own provider state and matching strict
  Go/Ruby codecs. Schema 3 already stores each original conversation's active
  native ID and provider, with sealed lineage and revision checks. However,
  `State.ResolveCurrent` requires the session's provider; `PrepareBindingCommit`
  requires a complete session participant set and one selected provider.
- DW `libexec/workspace-{codex-providers,provider-sessions}.rb` and
  `portal/cmd/workspace-portal/codex_provider_scoped.go` own provider requests,
  scope capture, idle/drain checks, native forks, verification, collective commit
  and recovery. Retained `scoped-v1` and `fork-v1` operations keep their engines.
  Fork intent with a lost result is already fenced against a second native fork.
- DW `portal/internal/{session/authority.go,teamruntime/runtime.go,
  workspacecodex/client.go}` consume bindings. Creation/Add, terminal resume,
  member sends, history/receipt lookup, monitor views, fork and retirement must
  resolve the worker rather than assuming the lead/session provider. Original
  manifest and roster thread IDs remain identity anchors.
- DW `portal/internal/web/{codex_providers,provider_models,member_conversation}.go`
  and `static/{app,codex-providers}.js` own provider presentation and operations.
  Existing `/api/codex-providers` controls select session or workspace scope;
  the model helper currently selects the session provider. Team already has
  per-member model/effort settings. Member sends explicitly apply saved roster
  model/effort, so fallback must update that authoritative saved setting as well
  as the native child or the next assignment would restore the old model.
- CW `conversation/backend/{operations,types}.go` has shared `ProviderInfo`,
  `SettingsClient` and capability-based operations, but no worker provider writer.
  DW's `codexScopedProviderInfo.ReadProvider` currently returns session routing;
  Pi already returns its resolved worker's provider. Extend these interfaces;
  keep provider mechanics in adapters and URLs/socket identities server-owned.
- DW `portal/internal/{turnretry,workspacecodex/turn_retry*,web/turn_retry*}`
  already provides durable, browser-independent retry observation and execution.
  CW `codex/continuation.go` starts a new visible continuation turn with a stable
  receipt; it does not replay the failed user input. Existing DW continuation
  proof deliberately rejects changed provider/model/binding. It cannot simply
  be rerun after switching. The findings file supplies exact anchors.

The requested reference session `2026-11-22-pi-provider-fallback` was read only
after its exact creation request verified `sensitive: false`. Its already-selected
`portal/internal/piproviders` code provides useful inheritance/CAS, typed failure,
finite-budget and requested-versus-applied patterns. Its pure fallback planner
and SDK component explicitly do not enable production automatic fallback. Do
not import that session's endpoint/account catalog, Pi retry framework or rollout.
Its unmerged worker-readout pair (DW `61e09a77996d8b266b13f83959a357b806c928aa`,
CW `41e634403a378eadc47b20d0813b906e93058963`) can inform the shared settings
projection; transpose only needed concepts, without old dependency pins or a
separate primary-settings subsystem. No wholesale cherry-pick is recommended.

## Selection semantics

These semantics were accepted by the lead for this plan:

| Operation | Result |
| --- | --- |
| Change one worker | Explicit provider override for that exact original worker; siblings and session default unchanged. Preserve model/effort unless an explicit replacement is part of the same request. |
| Use session default on one worker | Clear only its provider override; preserve its model/effort, subject to destination validation. |
| Switch all workers / existing session switch | Set the explicit session default and clear worker provider overrides in the same commit; route every current retained worker to that provider. Preserve each worker's model/effort unless explicitly changed. |
| Session uses workspace default | Clear the session selection and worker overrides, moving its current workers together to the workspace default. |
| Change workspace default | Change the inherited default; explicit session choices and explicit worker overrides survive. Only workers whose effective provider changes participate. |
| New worker / replacement worker | Inherit the session default; never inherit the lead's individual fallback or a removed worker's override. |
| Automatic fallback | Persist an override and chosen model only for the failing worker, including the lead, preserving its actual authoritative reasoning effort. It remains selected until a manual change; no automatic return or periodic probing. |

Worker includes lead and retained team members. Temporary native children remain
parent-owned, use the parent's route and retain existing descendant-drain rules;
they do not become durable roster entries or individual portal targets.

Keep the existing collective switch's wait/prepare/recovery behavior. An active
target is not interrupted just to satisfy a switch. Preparation failure changes
no effective route; after native intent, partial progress belongs to the accepted
journal and stays fenced until recovery. Do not report all-worker success until
the collective commit and required projections complete. Other sessions keep
working. Initial implementation may keep existing session runtime/team locks:
one-worker switching need not introduce fine-grained locks or parallel switch
operations, but it must not require unrelated siblings to stop their turns.

Explicit manual selection takes precedence over unstarted automatic work for its
selected targets through the existing `CancelAutomaticRetry(..., "settings_changed")`
path under runtime/team ownership. It does not cancel accepted provider-journal
effects or bypass pending/unknown submission recovery. A terminal failed source
can satisfy manual idle/drain admission: native metadata `systemError` alone is
insufficient, but a fresh underlying `ReadTurnState` proving the exact current
target's loaded latest failed turn permits the ordinary checks to proceed. Keep
native idle, queue/prompt/goal/submission/descendant and frozen-history checks,
including pre-intent failure/binding freshness. No implicit load/resume or bypass
of a failing native idle check is allowed. Automatic switching still requires C's
exact category/source guard; this manual predicate does not relax it. B verifies
the manual failed-source positive and unproved status/newer-turn/uncertain-outcome
negatives in its existing tests.

## Persisted state and interfaces

Extend the existing provider authority to a new schema 4, with explicit worker
selection records scoped by the full `BindingKey`: canonical workspace, session
slug/incarnation, original root, member address and original thread. Address alone
is insufficient. Provider binding rows remain the applied authority; selection
records express explicit versus inherited intent. Keep provider choice separate
from existing model/effort ownership; the switch journal records any model/effort
delta and completes the corresponding roster/lead projection before admitting
new turns. Readers never infer success from requested values.

Old schema 1–3 sessions have no worker overrides and retain their current meaning.
Reads do not migrate or create state. On the first new mutation, capture complete
original bindings, then persist versioned intent under existing locks before
effects. Even switching to the same effective provider can be a meaningful
explicit-selection change. Clearing an override and no-op requests must preserve
native IDs when no execution setting changes.

Introduce a versioned successor to `fork-v1` for partial participant scopes and
explicit target model/effort. Reuse its writer, callbacks, snapshots, lineage and
recovery; retain old decoders and recovery paths unchanged. Initialize untouched
original binding rows when the first change affects only a member; do not make
missing sibling/lead bindings look like new conversations. Evidence includes only
actual changes, with completeness checked against the declared operation scope.

Use the fork transaction also for an atomic provider-plus-model change, and for
the automatic same-provider model fallback: the unchanged provider must not turn
that request into today's provider-only no-op. This avoids publishing a provider
change followed by an unjournaled model save. A model-only manual save keeps its
existing settings path. Preserve instructions, access, working directory,
collaboration mode, plugins and environment across the fork.

Expose a small shared worker provider operation beside `ProviderInfo` in CW:
read supported choices/current selection, request a change with stable operation
ID and expected selection/binding/settings revision, and read its result. Wire targets
are opaque conversation IDs, provider IDs and optional explicit model/effort;
the adapter resolves them to trusted binding identities. Never accept native
thread IDs, sockets, endpoints or credential references from the browser.
Support means the adapter implements the operation; current unavailability is a
reported result, not a capability change. Pi can declare worker-provider mutation
unsupported until its supported runtime can prove it; do not route it to Codex.

Settled with A/B during implementation coordination:

- CW's optional `Operations.WorkerProvider` group owns `ReadWorkerProvider`,
  `ChangeWorkerProvider`, `ReadWorkerProviderOperation` and
  `WorkerProviderModels(ctx, Identity, providerID)`. Corresponding conversation
  routes are `worker-provider` GET/POST, `worker-provider/operation` GET with
  `operationId`, and `worker-provider/models` GET with `providerId`. An absent
  group returns explicit unsupported/501; ordinary read capability does not
  imply mutation support. Legacy target adaptation preserves this group.
- State contains an opaque revision, current/default provider IDs, inheritance,
  model/effort and provider choices with labels. The revision covers the original
  worker incarnation, effective selection/binding and authoritative model/effort,
  including inherited defaults. It must not expose native identities. Selection-only
  changes must invalidate applicable CAS even when native IDs stay unchanged.
- Change carries operation UUID, expected revision, either provider ID or
  `inherit: true`, and optional manual model/effort. Omitted values preserve current
  settings; explicit empty/invalid values refuse. Automatic fallback never accepts
  an effort override. After fresh authorization/current-worker checks, reconcile an
  exact duplicate immutable operation before applying stale-revision rejection;
  changed intent under the same ID conflicts.
- Results distinguish pending/waiting/running/completed/failed/recovery-required/
  cancelled, stable reason, requested change and optional confirmed applied
  selection. Completed requires confirmed applied projection; failed does not
  imply rollback. Adapter wire spelling remains owned by A's concrete types.
- The adapter reuses DW `modelsForProvider` after current-worker authorization for
  ordinary target-provider picker reads, excluding hidden models. Trusted fallback
  validation explicitly includes hidden models through CW `ListModelsWithOptions`.
  Reuse existing `codex.ResolveForkThreadSettings` for exact unique model and
  preserved source-effort validation rather than adding a duplicate validator.

A's concrete interface is in CW `conversation/backend/worker_provider.go`,
`conversation/backend/operations.go` and `conversation/worker_provider.go`.
The capability and legacy target field are both `WorkerProvider`. Missing support
returns `501 worker_provider_unsupported`. Operation states use
`pending`, `waiting`, `running`, `completed`, `failed`, `recovery_required`,
`cancelled`. Optional change strings reject explicit null as well as empty values.

The existing session/workspace endpoints remain compatible. Their session action
means all workers, and operation identity includes scope, inheritance intent,
target and expected revision. The host request path gains an exact worker target
and optional model/effort, validated against retained membership. Old request
receipts keep their original interpretation.

B's trusted host interface is `workspace-host provider request TARGET OPID
--session SLUG --worker MEMBER --expected-revision UINT`, with optional `--inherit`,
manual target `--model`/`--reasoning-effort`, and captured
`--source-model`/`--source-reasoning-effort` checks. The host resolves the complete
original `BindingKey` under locks. The adapter verifies its opaque state revision
then supplies trusted current source settings; browser requests do not provide
native identity or failure proofs. B owns selection/binding revision changes and
the `fork-v2` transaction. C owns the immutable failed-turn guard's meaning and
continuation authority, coordinated with B for final under-lock revalidation.
The settled automatic-only seam is
`codexproviders.AutomaticGuard{TransitionID, FailedTurnID, ProofDigest, RetryEpoch}`
in `Operation.Automatic`. Its trusted CLI fields are `--retry-transition`,
`--source-failed-turn`, `--source-proof-digest` and `--retry-epoch`, supplied all
together and bound into the immutable receipt/intent. They are absent from manual
CW/browser requests. C's `RequireProviderFallbackSource(ctx, current, thread,
guard)` runs under B's outer runtime/team locks at capture and every source-scope
recheck before native intent. It validates the exact durable transition, source
proof and epoch plus the fresh failed-turn code, with no pending/uncertain
submission. Only this owning transition may satisfy its own retry ownership
fence; ordinary queue/prompt/submission/goal fences remain. Recovery retains the
existing operation ID and host provider recovery path.

UI: add provider and inheritance information to the existing worker settings
dialog, including Team row access. Keep the existing provider/limits dialog for
all-worker and workspace controls; label the session scope clearly as all workers.
Use existing pending/error/recovery feedback. Update selected-worker limits,
model listing, conversation title/settings and Team readouts consistently. Show
requested versus confirmed selection during a pending switch and reject late
responses for a different worker/revision. No new settings page or policy editor.

## Nix policy and normalized errors

Add an optional `providerFallbackConfig` argument to DW `lib.mkPackage` in
`flake.nix`, installed and strictly validated by `nix/workspace-portal.nix` as
`share/dev-workspace/provider-fallback.json`. Missing configuration means no
automatic routing. Workspace `config/provider-fallback.nix` supplies rules through
its existing package override. Provider catalog/credentials remain owned by the
existing host configuration; policy contains no credentials, URLs or commands.

Proposed version-1 configuration, with exact provider IDs from the site catalog:

```nix
{
  schema = 1;
  maxTransitionsPerChain = 1;
  rules = [{
    id = "cyber-to-subscription-daybreak";
    backend = "codex";
    from = { providers = [ "codex-lb" "openai" ]; };
    on = [ "cyber_policy" ];
    target = {
      provider = "openai";
      model = "gpt-daybreak-blue-latest";
    };
    continue = true;
  }];
}
```

`codex-lb` above is an illustrative provider ID, not a verified site catalog ID
or a match on provider kind; composition must resolve and use the actual catalog
ID. Default maximum is one and this
release accepts only one automatic transition per logical failure chain. Ordered
rules use first match; exact provider/model conditions are sufficient, without
regexes, scripts, nested predicates or a graph engine. `from.models` can be an
optional exact list; omitted means any model. A target equal to the current full
provider/model/effort is skipped. Fallback targets contain only provider and model;
they do not accept a reasoning-effort override. Snapshot the failing worker's
actual authoritative effort and carry it through target validation, the switch
transaction and continuation. This applies to same-provider and cross-provider
fallbacks; unrelated manual explicit settings operations retain their behavior.
Unknown fields, invalid IDs, duplicate rule IDs,
unsupported categories, empty targets and invalid budgets fail configuration
validation. Provider/model availability is checked separately at execution.

The policy engine consumes an internal normalized `FailureEvent` carrying backend,
original worker identity/current binding revision, native thread and failed-turn
ID, provider/model, terminal category and source proof reference. The adapter owns
raw protocol fields. UI and common policy never search transcripts or branch on
backend names. Notifications only invalidate observations; a fresh authoritative
latest failed turn establishes eligibility.

| Normalized category | Evidence / first-release behavior |
| --- | --- |
| `cyber_policy` | Codex latest failed turn with exact `codexErrorInfo == "cyberPolicy"`; enabled rule can choose subscription + Daybreak Blue while preserving reasoning effort. Intermediate `willRetry` events and old failures do not qualify. |
| `usage_exhausted` | Codex latest failed turn with exact `codexErrorInfo == "usageLimitExceeded"`. Include this mapping and opt-in `on = [ "usage_exhausted" ];` through the same matcher/target mechanism in the initial implementation; no site usage rule enabled by default. |
| `rate_limited`, `overloaded` | Keep transient `rateLimitExceeded` and overload separate from exhaustion. Existing same-route capacity retry remains; no new routing rules for them in this delivery. |
| Authentication, cancellation, textual refusal, unknown, transport ambiguity | No routing in this release. Preserve error and ordinary recovery. |

Do not treat HTTP 429 or remaining-usage metrics alone as exhaustion. The generic
mechanism is the typed matcher plus target selection; implementing every future
category or a cross-backend error taxonomy is unnecessary. Selected native
0.172.0 `codex-rs/app-server-protocol/src/protocol/v2/shared.rs:74-83` declares
camelCase serialization and separate `UsageLimitExceeded`/`RateLimitExceeded`
variants. Session-budget and API-key/project/organization spend-limit codes stay
unmapped until separately evidenced and explicitly included. Site activation
remains cyber-only; usage opt-in retains the same one-transition budget, target
preflight and continuation/recovery rules.

Selected native 0.172.0 `codex-rs/models-manager/models.json` defines hidden
`gpt-daybreak-blue-latest`, with `low`, `medium`, `high`, `xhigh`, `max` and `ultra`
support. Its default is `low`; fallback must preserve the captured source effort
instead of applying that default. CW `ListModels` currently excludes hidden
entries. Add a scoped
catalog request that can include hidden models for exact configured target
validation, paginate and require exact model ID/effort. Preserve ordinary picker
defaults. Native 0.172.0 supports `modelProvider`; either use that trusted argument
or retain the existing isolated provider-specific helper with an include-hidden
option. Do not replace model-discovery infrastructure unnecessarily. Bundled
metadata is not live entitlement evidence; an unavailable target produces a clear
held result and no provider change. If the destination cannot support the captured
effort, hold before native effects with a clear reasoning-effort mismatch. Missing
authoritative source effort likewise holds. Never apply a target default, clamp,
silently downgrade or alter a retained role's access/instructions.

## Automatic transition, continuation and recovery

Reuse the existing retry scheduler, including browser-closed operation. Route
fallback precedes ordinary same-route retry for a matched eligible failure.
Honor existing session automation preferences and Stop retrying. No policy rule
revives an already consumed failure when configuration changes.

Lead-accepted usage gate: `usage_exhausted` requires both an explicit matching
Nix rule and the existing Capacity automation preference. It remains a distinct
typed failure class and never enters ordinary same-route capacity retry. The
existing control's label/help must explain capacity and configured usage fallback;
do not add a third setting. Capacity-off and Stop retrying fence usage continuation
as they fence its owning automatic chain, while uncertain outcomes retain exact
receipt reconciliation. Conservative first enrollment and configuration adoption
consume preexisting terminal failures rather than starting fallback for them.
Site configuration remains cyber-only; this gate enables the generic opt-in
mechanism without enabling a site usage rule.

1. Under ordinary admission, prove the exact latest failed turn, managed input
   and current worker settings, including the actual authoritative reasoning effort.
   Normalize the error, select one rule and validate the target provider/model with
   that unchanged effort. Existing unknown submissions get receipt-only recovery;
   they cannot initiate fallback. Freeze the policy digest, rule, source failure,
   expected binding/settings revisions, target, captured effort, original deadline
   and chain budget.
2. Record one stable provider-operation ID and transition charge in the existing
   retry authority before requesting the switch. Release retry/admission locks
   before acquiring the outer provider runtime/team locks. The provider owner
   rechecks the frozen source under those locks. A manual selection/new input,
   incarnation change or configuration drift invalidates unstarted automatic work.
   Contention waits outside locks; it does not allocate another operation.
3. Use the same one-worker switch transaction as manual selection. Preflight busy,
   queued input, active goals, pending prompts or unresolved effects leaves it
   waiting/held with a reason; do not pause goals or cancel work automatically.
   Automatic continuation must remain linked to the exact original deadline and
   scope. A stale event cannot switch a newer conversation.
4. After collective commit for that worker and settings projection, create fresh
   destination admission for a bounded continuation. It must prove the sealed
   source-to-child lineage, preserved completed history, exact failed-turn mapping,
   target settings with the captured source effort, unchanged access/instructions
   and no intervening input or
   pending work. Carry the original chain budget, quota charges and deadline;
   changing native ID does not reset them. Never transplant the old retry proof or
   pending receipt into the new thread namespace.
5. Reuse CW's durable continuation machinery with the existing fixed continuation
   instruction: inspect current state before repeating actions. This starts one
   visible continuation turn; it never replays the original prompt, rolls back
   tools or blindly reruns completed work. Store its new stable submission tuple
   before dispatch. Lost acknowledgement retains that exact tuple for lookup;
   there is no replacement send. A charged/uncertain transition is never refunded.

Because retry records and session policy entries are keyed by active native
thread, C retains the immutable source transition/operation/charge in the source
record and locates it after restart through the committed binding's exact
`ReceiptTargets`. The destination receives a fresh admitted record with proved
binding/settings and a new stable submission tuple, retaining the original chain,
attempt/deadline/quota charges and `transitions = 1`. Source and destination records
bind the same transition/proof and exact counterpart identities. This reuses the
existing ledgers and lineage; no additional index or retry subsystem is introduced.

Before destination dispatch becomes eligible, source dispatch must be durably
ineligible. Partial writes and lost acknowledgements reread and reconcile this
same handoff; inconsistent or missing evidence holds without minting another
destination or submission identity. Pending/unknown submissions never transfer,
and source admission proof is not transplanted into the destination. Preserve
deterministic source/destination lock ordering and the existing outer runtime/team
before retry-lock order. An already committed destination handoff must be recovered
even when its original policy is later disabled, but disabling never authorizes
new continuation dispatch.

The destination admission is a required implementation change, not existing
behavior. C's source investigation milestone, accepted by the lead, establishes
that native paginated fork retains the terminal failed turn's ID/status/error in
inherited lineage without appending an interruption, and that the provider
executor checks frozen history equality. Use CW's existing latest-failed-turn
predicate with the new explicit transition proof; no CW continuation widening or
new native continuation subsystem is needed. C reported these exact selected
Codex 0.172.0 anchors under `codex-rs/` (source inspection, no native execution):

- `app-server/request_processors/thread_processor.rs:5649` prepares Latest fork;
  `core/thread_manager.rs:1930` executes it. Lines 3363–3460 distinguish terminal
  `ends_mid_turn: false` snapshots and omit interruption append for them.
- `app-server-protocol/src/protocol/thread_history_projection.rs:35` maps terminal
  error to Failed with the same ID/error; `thread-store/src/local/thread_history.rs:312`
  persists it. `thread_history/segment_paging.rs:85` walks inherited child lineage
  without rewriting the stored turn ID/status/error.
- DW `portal/cmd/workspace-portal/codex_provider_scoped.go:1335` verifies complete
  frozen history equality. C retained exact anchors and source hashes in
  [package-C-evidence.md](package-C-evidence.md), Native failed-turn source proof.

The managed integration fixture must still verify
the complete switch/admission/continuation path. Switching alone must not be
described as successful automatic task recovery. Manual provider selection can
be accepted independently of automatic destination admission.

C identified a narrower context-reading limit: CW `codex/turn_context.go:29`
reads a thread's local rollout, not its paginated ancestor lineage. A child can
therefore retain the exact failed turn without a local inherited `turn_context`.
Fresh destination admission rereads the exact original source turn context against
the captured source proof, binds that historical evidence to sealed committed
source-to-child full-history/settings verification, and independently checks the
loaded child's latest inherited failed-turn predicate, actual target settings,
captured source effort and current managed policy/access/common/role instructions.
Missing or conflicting source context/evidence holds. Source context does not
authorize destination execution and is not an old admission proof transplanted
into a new namespace. No CW context-reader or continuation widening is needed.

During a reserved automatic switch, C/B's own-operation policy resolver may read
the exact source proof only after validating the accepted guard, operation stage
and original worker under the outer locks. Ordinary resolver admission remains
unchanged; this seam never implicitly resumes a thread or admits another operation.
Postcommit destination policy is freshly resolved and must reject newer input or
selection. Existing queue/prompt/goal/submission fences apply throughout. C's
existing fixture must cover a reference-backed child plus missing/conflicting
source-context negatives.

Keep the existing same-provider retry path's strict invariants. Add a narrowly
authorized transition case; do not relax provider/epoch checks globally. Completed
tool history may be preserved and continued, but uncertain submissions, pending
tool effects, approvals or questions cannot be answered or replayed by fallback.
Direct native clients remain outside the managed locking contract; existing
terminal fencing and freshness checks still apply and must be documented.

One charge per chain plus target equality checks prevents switch loops, including
repeated cyber errors on Daybreak Blue. Ordinary same-route retry can continue only
under its own unchanged limits. Fresh independent input can establish a new
chain. Duplicate notifications, scheduler workers and portal restarts reconcile
the original operation and continuation identities.

Use the existing provider operation and retry activity views to explain which
worker changed, source/target labels, rule reason and continuation status. Do not
claim completion on selection or receipt acceptance. Show distinct unavailable
target, stale request, waiting/busy, switch recovery required, continuation held,
and submission unknown outcomes. Keep raw errors/credentials out of public policy
events; retain native errors in their existing authorized transcript. A switch
that commits but cannot continue leaves the selected destination visible and
offers ordinary recovery/manual continuation, never an automatic switch back.

## Compatibility, deployment and recovery

### Review correction: committed-child execution permission

The frozen full review and B/C owner reports exposed a blocking gap: provider
projection clears session `ActiveThreads`, while C correctly requires an exact
current-child/same-socket recovery grant before fresh destination admission.
Automatic member handoff has no explicit activation to restore that grant.
C's positive wire fixture injected permission, so it established conditional
admission rather than product publication. Keep the strict guard; remove this
test assumption from the integrated automatic-success proof.

B owns the correction after the lead releases source from the frozen review.
Use the existing `RecoveryStore.Update(ctx, slug, callback)` primitive in
`portal/internal/session/recovery.go`, which locks and rereads the current record,
strictly validates a callback transform, and atomically writes/syncs it. Specialize
the `fork-v2` projection in
`portal/cmd/workspace-portal/codex_provider_scoped.go:finishProviderForkProjections`;
retain `ProjectCodexBinding`'s old clear-all behavior for `fork-v1` recovery.
There is no new grant snapshot, recovery schema, store, activation operation or
fallback-specific implicit-resume bypass.

The new trusted projection receives the exact verified original-key/source-ID to
committed-child mapping and expected socket epoch from the existing frozen
participants/journal. Its caller freshly verifies committed binding/evidence,
known verified child, loaded native state, current target settings and original
incarnation under the existing runtime/team locks. Call it after binding commit,
fresh commit verification and settings projection, before marking the session's
`Recovery` projection complete. The projection flag never substitutes for native,
binding, policy or permission proof on retry.

Within one current-record update:

1. Recheck exact root/socket identity and expected current socket epoch. A missing,
   mismatched or old-epoch authority cannot supply a grant. Never change an epoch
   while carrying old permissions into the new one. Existing route-only recovery
   may finish without permission where its ordinary contract permits; uncertain
   authority remains held.
2. Preserve untouched current worker grants. Remove affected old source IDs rather
   than clearing the whole session. Manual `fork-v2` switches receive no automatic
   child grant from this correction; their existing deliberate activation/send or
   terminal restoration owns any later grant. Selection-only no-ops do not revoke
   unchanged worker permission. Retained `fork-v1` semantics stay unchanged.
3. For an automatic transition only, replace an exact currently permitted source
   with its exact committed child if the source grant, current epoch, automatic
   intent/policy and Stop check all remain valid. Source removal and child grant
   publication are atomic. Lineage, history, a previously captured permission or
   the mere presence of a loaded child cannot create authority.
4. On retry after an uncertain write or a crash before the projection flag, freshly
   prove the same mapping and retain an exact already-present child grant. If both
   source and child grants are absent, do not reconstruct either from history or
   the journal. Missing/revoked permission leaves the committed route without
   automatic continuation. Never restore an unrelated revoked sibling grant.

Stop and grant publication need one ordering boundary: under the existing outer
runtime/team locks, hold the exact source retry admission through the fresh
uncancelled automatic-intent/policy check and the single recovery-record update.
C confirmed `WithProviderFallbackSource` cannot run unchanged after commit: its
precommit binding/source-route checks intentionally reject the new child. Keep it
unchanged. Add a distinct narrow committed-publication callback wrapper using
the existing source retry lock and `State.ValidateFallbackSource(guard)` before
source `ReleaseFallback`. That predicate requires exact source proof/epoch,
prepared or switching fallback phase, one transition, and no Cancelled/Pending/
Uncertain state. It is not preference authority alone: retain frozen boundary and
configuration checks plus `SessionPolicy.Decide`, exact captured policy revision
and current `Allows`. Hold admission until the one atomic publication returns.
`ValidateFallbackRecovery`, which ignores Stop for route-only reconciliation,
cannot authorize a new grant. No outer lock is acquired from inside the retry or
recovery-store lock. Avoid taking destination retry admission here: C's later
fresh destination admission retains its existing ownership and lock ordering.

Routine B/C typed boundary: `WithProviderFallbackCommittedPublication(ctx,
source, destination, guard, publish) error`, with source and destination typed as
`codexproviders.ResolvedBinding`, the existing `AutomaticGuard`, and
`publish func() error`. Source is the exact frozen active-source tuple; destination
is B's freshly verified committed current tuple with the same original full key.
The source ledger/proof owns the expected socket epoch and target settings.
C rechecks the exact source key/thread/proof/epoch and immutable automatic intent;
B owns the current committed revision, sealed source-to-child map and verified
native/settings proof under its outer locks. Callback execution performs only
B's single `RecoveryStore.Update`, with no native request, outer lock acquisition
or retry reentry. Equivalent routine naming/field refinements stay with B/C; the
authority, Stop and locking boundary does not change.

B/C clarified revision ownership: `ResolvedBinding.Revision` is the frozen
per-session `CurrentBinding.ExpectedRevision` and may be zero before an original
binding is recorded. Fallback `Revision` is global selection CAS, which B compares
with the accepted operation's expected revision. C's source proof has no separate
per-session revision field; do not infer equality or substitute global CAS there.
B's continuously protected frozen/committed proof owns those revision checks;
C validates the exact source key/native ID/provider/socket and its ledger/proof/
epoch/configuration/preference evidence. The store helper is
`ProjectCodexWorkerBindings`; no additional proof field or schema is needed.

If Stop wins before publication, finish only already-accepted route recovery and
publish no new child permission. If publication wins, a later Stop still fences
C's continuation; retaining an already-published permission does not clear Stop
or authorize another automatic send. Unknown child outcomes never grant or fork
again. On partial collective progress, preserve the existing all-or-nothing route
commit; no child grant appears before that committed mapping is verified. Recovery
of accepted effects is not permission to restart a stopped chain.

Correction file boundary, released by the lead after accepting this brief: B owns
`session/recovery.go` and its focused tests,
`codex_provider_scoped.go` and its projection tests, plus the already-owned
maintained provider-fork integration fixture. C owns only the narrow committed
publication wrapper and its source-admission/Stop tests in disjoint
`workspacecodex` files, and updates the wire success case to consume product
projection as needed; C's strict
`freshFallbackDestination`/`allowImplicitResume` checks remain unchanged. No D
watch/UI ownership or unrelated recovery path enters this correction.

Before committing, focused checks must establish exact source-to-child transfer,
unaffected lead/sibling grants, missing/revoked/old-epoch source refusal, wrong
worker/child/seal refusal, Stop on either side of publication, and crash after
record write before projection flag with idempotent retry. Keep manual and
retained `fork-v1` expected behavior covered. A reference-backed child's fresh
admission must succeed using actual product projection, without fixture-injected
permission. The maintained scheduler/native scenario must retain its no-seeding
contract for both provider routes. Source corrections and focused evidence are
committed before affected independent authority/recovery/verification review;
long native execution follows resolved review under the lead's release. The
frozen full review continues independently; only the lead's bounded B/C correction
release applies, with no native execution or broader recovery work authorized.

The schema-4 authority must be accompanied by explicit worker-provider capability
markers in runtime contracts, manifests/authority and strict readers. Update
`portal/internal/session/runtime-contract.json`, Go manifest/authority readers,
Ruby provider/transition admission and their shared malformed/valid corpus as one
package. Preserve old lifecycle, fork-creation and source lineage requirements.
Allocate successor manifest/journal versions in their owning codecs; old formats
must retain their meaning. A package that understands only uniform schema 3 must
refuse new state during preparation and activation rather than flatten workers or
drop overrides. Fallback continuation records likewise need a capability gate
through existing turn-retry package inspection. No bulk eager session migration.

The lead approved this exact retry-format boundary after C's writer inventory:

- An optional integer `providerFallback: 1` in the existing schema-3 retry JSON
  marker requires target capability `turnRetryProviderFallback: 1`. Synchronize
  the marker and directory under admission before writing any fallback-dependent
  metadata, separately for source and destination. C identifies only
  `Fallback`/`Transitions` and `provider-fallback-origin` proof as new content;
  ordinary old-only rewrites omit all of it, with no new enrollment fields.
- Marker publication failure prevents the new metadata write. An interruption
  after marker publication but before metadata is an honest new-format boundary
  and still requires the capability. Never strip the marker after cancellation,
  completion or other terminal state. Existing readers reject unmarked new
  fallback-dependent metadata rather than treating it as legacy.
- B's existing host preparation and activation inspection uses the marker
  predicate, not existence of any retry JSON file. Valid wholly legacy schema
  1/2/3 records retain their predecessor shape and compatibility gates. Malformed,
  unknown or unreadable markers refuse inspection outright, even when the target
  advertises fallback support. No SQLite scanner or eager migration is added.
- C owns marker/save/read and interruption tests; B owns host preparation and
  activation cases. Keep backup/recovery evidence consistent across marker and
  existing metadata; do not remove either to force an older package to load.

Stop versus native first intent is ordered under exact retry admission through
the cutoff; a known-child journal may authorize reconciliation of that already
accepted effect after Stop, without clearing Stop or authorizing another fork or
continuation. Unknown child outcomes remain held. This recovery-only validation
does not widen the ordinary execution path.

Delivery order, after later implementation and review:

1. CW shared operation/model-discovery changes and tests; publish exact feature
   revision, then pin it in DW. Keep selected native Codex unchanged.
2. DW reader/writer, transaction, controller and UI changes together, including
   compatibility gates. No live mixed old/new writers on new state.
3. Workspace feature branch adds concrete Nix rules and selects the reviewed DW
   revision through `vpsfree-dev-workspace.inputs.dev-workspace`. Extension code
   changes are not expected: the current composition uses package overrides.
4. Keep configuration repository's existing `devWorkspace` host-module channel
   aligned with the workspace nested input and run
   `bin/check-dev-workspace-deployment`. If host-side provider/helper contracts
   changed, prepare that matching configuration before user-profile activation.
   The application still comes from the workspace profile, not a system pin.
5. Only under later deployment authorization, use disposable Codex workers to
   verify actual model availability, both switch directions, fallback and restart
   recovery. Build/review off machine claims; claim only for activation and
   verification, then release under normal integrated-lineage rules. Integration
   requires its separate explicit approval.

Before new state is written, the old package remains a possible source-compatible
recovery candidate subject to ordinary package policy. After new state exists,
recover with a compatible forward package; disabling Nix rules stops new
automation but does not erase pending operations, bindings or receipt evidence.
Recover an uncertain switch with its original ID/target. A failed terminal
restoration leaves committed routing intact and uses existing sync recovery.
Do not delete records, reset histories or downgrade schemas to force rollback.
Record exact app/profile/system store paths and input graph in the later rollout
receipt; this planning turn selects or activates none.

## Proposed implementation packages

Owners are recommended from the retained roster and require lead allocation and
capacity confirmation. Each package includes its technical documentation, focused
checks, evidence and follow-up fixes. Coordinate shared-file/index windows through
the lead; no package owns another session's worktree.

| Package / proposed owner | Files and deliverable | Dependencies / acceptance / checks |
| --- | --- | --- |
| A — shared operation and target discovery; implementer0 | CW `conversation/backend/{operations,types}.go`, handler/browser API and tests; `codex/client.go` model-list option, native corpus and reference docs | Stable opaque identity/revision request, explicit unsupported capability, hidden exact-target discovery. Existing picker behavior unchanged; shared consumer tests cover both adapters' support/refusal. Quick Go/Node and exact 0.172 request-corpus validation. Can start independently from B. |
| B — worker bindings and switch; implementer1 | DW provider codecs, Ruby provider helpers, `codex_provider_scoped.go`, session authority/manifest/contract/admission, `teamruntime/runtime.go`, `workspacecodex/client.go`; provider docs/corpus/tests | All-worker/default/override rules above; migration and old-package refusal; target tuple commit and roster/lead projection; changed-worker-only effects and historical receipt continuity. Own this complete cross-language transaction boundary. Focused codec/Ruby/Go tests, same-provider model case, active sibling and partial/crash recovery. A supplies model discovery; C supplies fallback linkage requirements before shared retry hooks are edited. |
| C — policy, failure handling and continuation; implementer2 | DW new small `providerfallback` policy module, existing `turnretry`, `workspacecodex/turn_retry*`, `web/turn_retry*`, package config plumbing and retry/provider docs | A/B contracts; first prove exact forked failed-turn mapping with a bounded native fixture. Typed terminal classification, durable one-charge operation/continuation, browser-independent scheduling, stale/manual-race handling and no duplicate prompt/tool replay. Pure matcher tests then controller crash/race tests; native proof before widening continuation. Own retry schema/capability changes, coordinate B's session contract file. |
| D — worker controls and projections; implementer3 | DW `web/codex_providers.go`, `provider_models.go`, `member_conversation.go`, adapter registration, `static/{app,codex-providers}.js`, existing templates/browser tests | A/B contracts; worker settings provider/inheritance, correct worker catalog/limits, clear all-worker action, requested/applied and failure feedback. Reuse shared components, protect stale dialog responses and backend capability behavior. Go handler + Node/browser contracts, targeted Chromium fixture after review. |
| E — site composition and final evidence; implementer4 | Workspace `config/provider-fallback.nix`, `flake.nix`/lock; configuration channel pin only if required; installed site-policy/candidate composition and rollout evidence | A–D final intended heads for consolidated source pins before final review; enable only the requested cyber rule and validate matching inputs. Prepare focused package/native verification with B's maintained fixture; long runs follow review. Live target availability remains a later authorized preflight. Prepare evidence/rollout; lead retains approval, activation and integration. |

Do not assign all packages merely because members are idle. A and B have settled
independent boundaries; C's pure policy/config validator can be developed once
its exact wire contract is accepted. C's execution and D's mutations depend on
B. E follows the final composition. B owns existing schema/transaction files;
C and D propose shared changes through B or a named short edit window. A owns CW
until its interface is handed over; no unrelated SDK/provider refactor.

Before first final review, B/C/E identified a gap in maintained full-native
coverage. The lead released this bounded B follow-up: implementer1 exclusively
owns DW `portal/cmd/workspace-portal/provider_fork_integration_test.go` for the
automatic scenarios and the minimal existing `managedSmokeProvider` cyber trigger
in `portal/cmd/workspace-portal/naming_runtime_integration_test.go`. C supplies
contract inputs; E supplies installed site-policy/candidate composition. The lead
owns the short index/commit window. B adds one separate logical integration-test
commit on the released `241e76` base after native-disabled quick compilation;
E consolidates final source pins before review. No new harness or production
interface is part of this follow-up, and existing manual/default scenarios stay.

## Verification and release criteria

### Bounded Go source-check timeout correction

Decision from D's completed diagnosis at frozen DW `0cb`: set an explicit
15-minute **per-package** Go timeout in the existing source-check declaration at
`nix/workspace-portal.nix:738`. Change only the invocation from
`go test -json ./...` to:

```sh
go test -json -timeout=15m ./...
```

Preserve the surrounding command, package list, environment, logging, assertions,
coverage and test order. This replaces Go's default 10-minute package alarm with
a finite 15-minute alarm; it is not a timeout for the whole multi-package command.
Keep all test-internal timeouts and the separate native 600/660-second and Chromium
10-minute limits unchanged. No product fix, skipped test, clock/framework rewrite,
performance project or unlimited timeout is included.

Rationale from owner evidence, without repeating diagnosis: the monitored pinned
source check `c1e6...` stopped at web package 600.092 seconds. The same 792 completed
parent tests totalled 596.03 seconds against 587.24 previously, an 8.79-second
(approximately 1.5%) increase. The prior 813-parent set totalled 595.40 seconds
with package wall time 602.621 seconds including initialization/teardown; the 21
remaining parents account for 8.16 seconds. This places the maintained suite too
close to its default outer alarm. The captured resolver/foreign-test stack showed
ordinary runnable WebSocket/read work, no visible lock/cleanup cycle; the named
resolver's single bounded diagnostic passed all 20 subcases in 6.506 seconds.
That evidence supports headroom, not proof that every future slow run is harmless.
Product Go bytes are unchanged from the prior passing `1c` run; only the CJS fixture
differs. Retain the actual owner revisions/derivation and timing limits in D's packet.

The authoritative failed log is `post-review-source-check.log`, SHA-256
`ec4ef8452db1992284855a7755840ecf74333ef61cd9667ca7f4e92f8101e859`.
The architect used the supplied owner facts and has not rerun or expanded the
investigation. The 15-minute cap offers 50% headroom over the previous alarm;
passing the exact successor full source check remains mandatory.

Ownership and acceptance: D (implementer3) owns the single check-declaration
edit and focused evidence/metadata after the lead accepts/releases this brief;
E (implementer4) owns the ordinary successor source input and consolidated pins.
D's quick validation uses the repository Nix environment to parse
`nix/workspace-portal.nix` (`nix-instantiate --parse`), inspect the existing rendered
check derivation/script for exactly `-timeout=15m`, and verify the focused diff.
Use the existing output/attribute selection; no new launcher or check framework.
Confirm no native/browser/internal timeout or test-list change in the rendered
command/diff, and retain exact source and derivation identities. These are
declaration checks only, not a source-suite pass; do not repeat D's isolated test.

Commit the intended check correction and consolidate successor pins before a
focused independent review of the verification boundary: finite per-package
semantics, unchanged assertions/test scope/internal limits, rendered command and
exact source composition. Reuse earlier product review within its unchanged
scope; this configuration change needs its affected independent lane before the
long retry. Then run the same full pinned source check once under the monitoring
skill, with the exact successor inputs and all original tests. A new failure or
15-minute alarm returns to the owner for bounded diagnosis; it does not authorize
another automatic timeout increase. No native run, deployment or integration is
authorized by this brief, and source remains frozen until the lead releases it.

### Native fixture artifact hash correction

B/E's read-only provenance and measured candidate evidence identify a stale
fixture assertion, before guest execution: the constant in
`portal/cmd/workspace-portal/naming_runtime_integration_test.go:47` was introduced
by merged `c826667d16d97515787abea42cc97e1e78f959de` for the former custom Codex
0.172.0 artifact and inherited by the selected base. Current selection uses the
stock artifact from pinned llm-agents `e1a90`; E measured assembled `33v3` and
retained raw `k54` native bytes identical:

```text
SHA-256 7b396f7f81860a63bf7da45a67328b3ba61c9796f38efd05ba8ce8738c201dbe
size    508267040 bytes
mode    0555
```

The source's exact manifest-versus-constant check also runs inside the guest, so
changing only E's recipe would not fix the maintained fixture. Recommended narrow
correction, pending lead acceptance/release: B changes only that source constant
and adjacent artifact-provenance comment, and corrects its stale current-artifact
claim in package evidence without rewriting historical receipts. E updates the
recipe's exact expected assertion to the same measured stock hash and retains
complete candidate/raw/source/input identities in the existing evidence packet.
Short store-path labels here are cross-references, not substitute provenance.

Retain every manifest, source/head, resource, ELF and policy guard. Keep a single
fixed expected hash tied to the selected measured artifact; do not allow both
artifacts, derive the expected value from the submitted manifest, relax the check
or change the selected native package. This is a fixture/provenance correction,
not an inferred product defect or a Codex upgrade. The architect relies on B/E's
owner evidence and performs no duplicate measurement or investigation.

B's quick source validation is exact declaration/recipe agreement and existing
native-disabled compilation; E's ordinary preparation reasserts the measured
candidate identity without launching a guest. Commit the intended correction and
successor inputs under the lead's normal ownership windows, then obtain affected
independent verification/provenance review before the bounded native retry. Reuse
unchanged broader source-check evidence only within its actual scope. Prior
attempts ended before guest execution and were joined; they establish neither a
native test failure nor a pass. No further harness, product, review-scope or
deployment change is included.

### Pi creation contention: bounded investigation disposition

At DW `79dddb4a4d6e89da4cfae536d011cb2c10149184`, creation-only CI run
`46964734906`, attempt 2, job `143780153318` reached the real Pi Solo browser
assertion. The accepted receipt failed during initialization after about 135 ms
with `session is changing: resource temporarily unavailable`. D's
[evidence](package-D-evidence.md) owns the recovered log and hashes. The log does
not identify the contended inode, failing call site or holder. No third CI run,
product correction or change to lock waiting is justified by that message alone.

The bounded source comparison uses base
`4e996b25b662259cc01f4469579bfbaceb1b9054` and that exact final head. Pi creation
flow/proof/tests, creation-store, Pi session admission, tracking-sync and
`docs/pi-creation.md` are byte-identical. The relevant changes in
`session/authority.go`, `web/creation.go` and `web/preparation.go` add Codex binding
schema support; their Pi acquisition/handoff semantics are unchanged. This
establishes an inherited contention boundary, not the cause of this CI occurrence
or proof that changed timing elsewhere cannot expose it.

Source ownership facts, with line anchors at that final head:

- `portal/internal/web/pi_creation_flow.go:209-215` waits for admission's
  `operationMu` before starting initialization. Its local destination locks, or
  the preparation caller's locks at `preparation.go:699-709`, close before that
  mutex is released (`mutatePreparation`, lines 555-581). The original acceptance
  lock handoff therefore does not explain the failure on this source.
- `withPiCreationOwner`, `pi_creation_flow.go:324-382`, takes creation EX
  (`<AuthorityDir>/<slug>.creation.lock`) fail-fast, then runtime EX
  (`<AuthorityDir>/<slug>.lock`) with the existing context wait. Initialization
  has a four-minute operation budget. `session/authority.go:94-119` returns the
  observed EWOULDBLOCK/EAGAIN wording immediately for a nil-context caller;
  context-bound runtime contention waits or returns context cancellation/deadline.
- Running receipt polling returns cached state (`creation.go:800-805`);
  `preparationStatusFromSnapshot` reaches that reader at `preparation.go:225`.
  Pi retained proof and ordinary admission use runtime SH/context
  (`pi_creation_proof.go:67-78`, `pi_team_admission.go:153-201`), not creation EX.
  A shared runtime reader alone does not explain a fail-fast creation-lock error.
- Go releases creation/runtime ownership before awaiting each Ruby tracking child
  (`pi_creation_flow.go:478-506,777-785`). The child takes creation then runtime EX
  and rechecks generation/identity (`libexec/dev-session:943-962`). Those child
  phases are sequential in the owner. Other CLI lifecycle/creation owners can use
  the same locks, but no such concurrent owner is established by the CI evidence.

The lead released D (implementer3) for one isolated diagnostic, completed below,
with no main-source edit or published test deliverable. The bounded brief reused
`newPiCreationFixture` and
`TestPiCreationFreshAcceptanceDurablyFencesBeforeNativeCreate` (both local and
caller-owned acceptance) plus
`TestPiCreationRechecksOwnerAfterRuntimeLockWait` in
`portal/internal/web/pi_creation_test.go:1671,1819`. Use the real authority lock
APIs and synchronized holders, not a guessed pathname or an unrelated mutex.
Extend the existing fixture only enough to distinguish a held runtime SH reader
(must wait, then recheck) from a held creation EX owner (currently refuses before
the callback). Record stage, lock kind/mode, device/inode and controlled holder,
and join every worker. Existing package/changed-owner/role-contract refusal cases
and create/Send counts remain intact. This demonstrates a mechanism; it must not
be reported as identifying the historical CI holder.

D's single Nix readonly batch on an isolated exact-79dd snapshot passed in 4.400 s
under the 30 s package alarm. Runtime EX and SH holders both entered the real wait;
all six package/changed-owner/role-contract cases refused after release with zero
create/Send, and every worker joined. Controlled creation EX returned wrapped
EWOULDBLOCK before effects with a live context. After release the original owner
completed with one create/Send; replay changed neither count. Both unchanged fresh
acceptance modes passed. Only the snapshot test file changed; main source/index,
refs and pins remained untouched. The full command, diagnostic diff/log hashes
and controlled holder witnesses are in
[D's diagnostic evidence](package-D-evidence.md#isolated-pi-authority-contention-diagnostic).

This result satisfies the finite discriminator and reveals no contradiction in
the lock contract. It does not reproduce the historical acceptance overlap or
identify the CI holder. The missing witness remains the actual initialization
phase, lock kind/mode, same-inode concurrent owner and release boundary. No product
correction or further diagnostic batch follows automatically. Do not copy the
snapshot test into the shipping source, add a global lock observer, timing sleeps,
blanket wait/retry, lifecycle action or new harness. Any later evidence capture or
VM attempt remains a separate lead decision. Normal push-triggered CI is publication
feedback; a pass would not prove the prior contention was fixed.

Preserve transition SH, creation-before-runtime order, package-generation and
exact receipt/attempt/incarnation/removal-epoch/lifecycle revalidation after waits,
and the durable native-create/initial-input fences. No schema, API, migration or
recovery contract changes are proposed: paused/failed receipts retain their
ordinary exact-owner recovery, and Unknown native outcomes never authorize another
create or Send. The architect performed no application edits or checks; D's
isolated test-only diagnostic is not a VM acceptance substitute. A behavioral
correction needs its own demonstrated cause,
focused checks and affected independent review before the full acceptance retry.
B's released native-hash correction remains independent; this diagnostic boundary
does not authorize an indefinite source hold or broader Pi lifecycle refactor.

### Diagnostic driver environment and initialization bound

E's completed `stop73108` receipt establishes that the prior driver/pipeline/tee/
VDE processes are absent and no VM or fixture ran. Retained roots remain intact.
Receipt: `native-preparation/diagnostic-teamadd-42e8/stop73108/result.json`, SHA-256
`4b4039a24ef02ee47efecbd8c3e97693a1b1a3e8b460e893bf0a87cb6f25b383`.
The 138-byte runtime prefix produced a 151-byte VDE control socket pathname,
exceeding Linux's 107 pathname-byte limit. This proves an incompatible environment;
missing original VDE stderr prevents claiming a unique errno. The driver's normal
3600 s timer starts after `__enter__`, so it did not bound this initialization.

Smallest correction: E owns only the existing private launch preparation and quick
static checks. Allocate one fresh ordinary `mktemp -d /tmp/pf42.XXXXXX` directory
under umask 077; require owner UID and mode 0700. Set **both** `TMPDIR` and
`XDG_RUNTIME_DIR` to that exact short directory because the driver prefers the
latter. Keep output, log and raw `cli-failure.json` capture at fresh private long
paths under the existing diagnostic directory (0700 directories, 0600 files),
preserving earlier artifacts. Do not put socket runtime under those long paths.
Before launch, derive the configured VDE endpoint from the actual allocated path
and existing selected-driver naming: `<runtime>/vde1.ctl/ctl`. Count filesystem
encoding bytes, not characters, and require at most 107 bytes with no NUL; the
ASCII `/tmp/pf42.ABCDEF/vde1.ctl/ctl` example is 29 bytes. Check configured socket
paths using their actual naming, without binding a socket or starting VDE/VM.

Use the installed GNU coreutils `timeout` directly around the exact selected
driver, starting the clock before any driver initialization. The existing monitor
can read the private log; E confirms no live-tee requirement. Remove the pipeline
and tee from this launch to avoid a secondary process masking status or retaining
the output pipe. The literal preparation resolves these variables to the retained
exact paths; the command shape is:

```sh
exec /run/current-system/sw/bin/timeout --verbose --signal=INT --kill-after=30s 900s \
  "$diagnostic_driver" --config "$diagnostic_dir/driver-private-config.json" \
  --output_directory "$diagnostic_output" --no-interactive \
  >"$diagnostic_log" 2>&1
```

`diagnostic_driver` remains
`/nix/store/awi5zjj6g68nd5wb9p4dmnc9950gp9zm-nixos-test-driver-codex-0172-managed-naming/bin/nixos-test-driver`.
Coreutils 9.11's installed help confirms these options; its selected tool resolves
to `/nix/store/jk4zvn7jb9fcpy4qidz31z521z6p1ij0-coreutils-full-9.11/bin/coreutils`.
Keep default process-group behavior: no `--foreground` or `--preserve-status`.
At 900 s SIGINT gives the driver its existing interruption path; if the monitored
command is still running 30 s later, timeout escalates to SIGKILL. This bounds the
driver stage, including initialization, to a 900 s budget plus escalation tail;
it does not extend the unchanged Go 600 s, guest 660 s plus 30 s reporting, or
internal 8/3/1 s limits. It adds no driver/timer implementation or retry loop.

Retain the actual exit status and verbose signal record: normal driver exits pass
through; 124 reports timeout expiry, 125 timeout failure, 126/127 invocation
failure, and 137 SIGKILL. Interpret reserved statuses with the signal/log evidence,
not as test success or precise cause by themselves. SIGINT allows existing cleanup
but does not guarantee it, especially before `__enter__` completes. Process-group
signaling does not establish that detached descendants or resources are gone.
After any outcome, the execution owner joins the exact operation and checks its
owned driver/VM/VDE descendants and effects using existing receipts/observation.
Survivors or uncertain effects remain unresolved and return to the lead; do not
rerun, remove roots/runtime directories or claim cleanup from an exit code.

E's preparation acceptance is one static batch: literal script `bash -n`, exact
short-path byte counts and private modes, timeout argv/log redirection and
propagated status, unchanged corrected `--config`/Pydantic/private-capture inputs,
and presence of the already-retained exact roots. Reuse existing parser/schema
and capture evidence; repeat restoration only if an actual required path is
unavailable. No driver, VDE, VM, fixture, socket probe or build runs in preparation.
No source, selector, manifest, pins or recipe/test-script cycle is required. Lead
owns any later monitored full-scope **diagnostic** and its cost/review disposition;
this is not a prefix run, acceptance pass or permission to launch. B owns later
CLI/fixture diagnosis. The architect changed only this brief and read stock tool
help/owner evidence. No cleanup or session lifecycle action is authorized.

Planning verification was read-only source inspection plus the independent
[error/model evidence](codex-error-model-findings.md); no application tests ran.
Future quick checks use each repository's Nix environment, `go test -mod=readonly`
for changed Go packages, focused Ruby files under `test/workspace_host/`, Node
syntax/contracts, shared codec corpus and `git diff --check`. On this configured
host, use the repository's isolated `DEV_WORKSPACES_CODEX_PROVIDERS` fixture
setting for portal tests. Avoid a full VM loop for syntax/type/codec failures.

Required behavioral cases:

- One member on subscription and one on codex-lb; lead independent; Add/replacement,
  restart/terminal resume and historical receipts preserve exact selections.
- Both individual directions, clear override, all-worker reset, workspace inheritance,
  unsupported model and effort, same-provider Daybreak Blue change, no-op selection.
- Same-provider and cross-provider fallback preserve each failing worker's actual
  effort, including distinct supported efforts across workers. Reject fallback
  configuration effort overrides, and hold unsupported or unproved captured effort
  before effects; never substitute Blue's default or silently downgrade.
- Old state reads without writes; first mutation migration; old/new package admission
  refuses unsupported state; retained journals and malformed evidence remain safe.
- Exact terminal cyber failure versus transient, stale, duplicated, textual and
  unknown errors; both requested source-provider examples; no target-to-self loop.
- Exact terminal `usageLimitExceeded` maps to `usage_exhausted` and follows an
  opt-in Nix rule through the same bounded switch/continuation path. No configured
  usage rule means no usage fallback. `rateLimitExceeded`, HTTP 429 alone and other
  quota/budget codes must not match it; the shipped site policy stays cyber-only.
- Usage opt-in also requires Capacity enabled; Capacity-off/Stop prevents new
  continuation, initial enrollment/config adoption excludes already-terminal
  failures, and usage never triggers same-route capacity retry. Shared automation
  label/help accurately explains the configured usage behavior.
- Browser closed, duplicate schedulers, manual setting/input races, busy sibling,
  pending goals/queues/prompts, configuration change and exhausted deadline/budget.
- Interrupt before native intent, unknown fork response, known child before commit,
  committed route before settings projection, committed switch before continuation,
  uncertain continuation acknowledgement, and restart: one original operation,
  complete history, no original-input replay, no fabricated acceptance.
- Shared UI displays actual selected worker and consistent Team/settings feedback;
  Pi read-only behavior and unsupported mutation remain explicit.

After all intended changes are committed and quick checks pass, run mandatory
independent final review, then bounded longer native/package/browser checks.
All intended maintained integration-test source and final consolidated composition
pins belong in that pre-review committed deliverable. A quick native-disabled
compile proves compilation only; it is not native execution acceptance. Do not
start automatic early review or a long pre-review native run to fill the gap.

The accepted maintained scenario extends `TestManagedProviderForkPortalIntegration`
using the existing synthetic Responses provider. First seed a successful managed
turn and establish policy enrollment, then trigger one typed cyber failure. Let
the scheduler perform both requested routes: codex-lb to subscription + Daybreak
Blue, and subscription on another model to Daybreak Blue. Preserve source efforts
`high` and `xhigh` respectively. Assert one failing worker, one transition, one
child and one fixed continuation receipt, unaffected siblings/session default,
preserved history and no original-input replay. This must exercise the installed
site policy and candidate through the maintained native fixture; direct helper
calls do not establish scheduler recovery. Retain the existing manual/default
cases and verify source-to-child failed-turn mapping and destination admission.
No additional harness or production test interface is needed.

Use the monitoring skill for long checks. Stop and diagnose the first product or
fixture failure before another expensive run. Real subscription availability is
an authorized rollout preflight; synthetic checks do not prove entitlement.

Final acceptance requires the user's two cyber examples to select subscription
and Daybreak Blue only for the failing worker, preserve its actual reasoning effort
and safely continue, or give an accurate held/recovery explanation when a
documented safety/availability condition prevents continuation. Initial acceptance
also requires opt-in usage-exhaustion routing and its negative cases above.
Unresolved target
identity, missing continuation proof, mixed-provider resolver gaps or old-package
admission holes cannot be accepted as completed fallback.

## Settled decisions and remaining proof obligations

### Aitherdev deployment preparation: selected baseline and DW refresh

The user requests preparation through `vpsfree-cz-configuration`, not activation,
profile selection or integration. Read-only public remote inspection on 2026-12-03
selects DW master `68a6b94a20a4f35639b66b49f11ae20ebc959a06`, containing public fix
`ed4f7c866ff1235018a9407fe1497ce73d27a7f6`. The fix changes only Codex team
assignment admission to the existing `wait_for_readers` path: shared access can
drain; an already-held exclusive writer still refuses; all post-lock identity,
lifecycle/readiness and exact message-ID checks remain. Other team mutations and
Pi are unchanged. Public regressions in `test/dev_session/team_mcp_binding_test.rb`
cover shared-reader wait, exclusive refusal/exact retry, changed identity after
wait, and unchanged other mutations; `test/dev_session_test.rb` registers them.
This addresses the observed second-assignment refusal path without establishing
its historical holder or guaranteeing the maintained native scenario will pass.

**B refresh is a sufficient independent package for lead release now.** B owns the
DW feature worktree and its exclusive rebase/index/publication window. Preserve
old base `4e5bacaaf5661122d869dc2817cebad3011708ba`, core
`8b5e6357a6cfe239035d001aad0be0c60e415c16` and final
`42e8bae9e78b05d0d4d976858536f3df18e290f9` refs/results. Rebase the two intended
feature commits onto exact `68a6b94a`; do not cherry-pick only the lock fix and
discard newer upstream archive/monitor recovery. Existing objects are available;
E owns later published-baseline fetch/readback, with this selected head fixed.
An unexpected remote movement is reported, not silently chased or retargeted.

Only three files changed in both ranges: `libexec/dev-session`,
`libexec/workspace-host`, and `portal/cmd/workspace-portal/monitor.go`. Preserve the
upstream assignment and admitted archive/monitor ownership changes together with
our provider bindings, retry-marker inspection and monitor binding changes.
Routine textual conflicts stay with B; a semantic recovery/admission conflict
returns to architect/lead before altering the contract. Do not add a lock
workaround, diagnostics, waits, timeouts or native fixture changes. Retain the
existing native paste framing and complete maintained scenario.

B records old/new ranges, `git range-diff`, final file/history inventory and any
conflict resolution. No SQL or eager data migration is introduced. Existing
provider schemas 1/2/3 and fork-v1 recovery retain their meaning; new fork-v2
publishes provider schema 4, with untouched manifest6/binding3/authority3 still
readable and touched manifest7/binding4/authority4 validated against original
identity. Retry `providerFallback:1` remains synchronized before new metadata;
valid legacy-only retries retain old recovery, while marked/malformed/unknown
state keeps strict admission. New-state recovery is forward through the original
operation UUID/target; unknown native outcomes never replay, revoked/absent grants
are never reconstructed, and committed route plus held continuation remains valid.
Upstream archive recovery must retain its admitted transition/executor ownership.

Quick acceptance uses the repository Nix environment: focused assignment/team
binding Ruby regressions plus affected archive/monitor recovery Ruby tests,
focused Go monitor/communication-admission checks and compilation of the existing
native fixture with native execution disabled. Reuse unchanged worker/fallback
quick evidence only where patch/input equivalence is demonstrated; run affected
checks for an actual conflict. Include syntax, pin consistency and diff checks.
Commit the final intended two-commit stream and publish with an explicit old-head
lease after E's selected-baseline readback. This is feature publication, never a
default-branch merge. No full source/native/output suite repeat before current
commits, quick checks and affected independent review. E's downstream pin work
depends on the resulting published DW head; wider candidate planning need not
hold this source package.

### Aitherdev deployment preparation: composition, checks and candidate boundary

**E's downstream preparation contract is sufficient for lead release.** Select
public workspace master `16e8d2d6e53a1dfe0c519e9e92a11a024886615c` and configuration
master `cd4a33258877b5fca5e92ee40d35dcc005a6dfed`. Preserve old workspace
`3fc31696b546e5def74d71e13776ee6382614f55` and configuration
`a4128d9b3c40da7c6460dca3d26f56480c7e0324` refs and build evidence. E owns each
downstream worktree/index/publication window and the separately released
published-baseline fetch/readback; B alone owns DW until its window ends.
Report movement from these selected bases rather than selecting another default.
Replay the intended site policy/composition changes, preserving upstream changes;
consolidate replacement runtime pins before review. No repository claim is needed
for this feature preparation.

After the final relevant DW source is published, E changes the workspace's direct
`inputs.vpsfree-dev-workspace.inputs.dev-workspace.url` and runs the scoped
`nix flake update vpsfree-dev-workspace/dev-workspace`. Configuration uses its
existing channel in the Nix environment:
`confctl inputs channel set --commit dev-workspace devWorkspace RUNTIME_REV`.
Retain the generated history/message and inspect semantic input paths. Preserve
extension `39470c642bace7a09d25194aea30100575c5efe2`, accepted CW
`e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd`, follows paths and unrelated siblings.
Do not deduplicate nodes or update the configuration's sibling llm-agents input
merely because the runtime has its own native selection. The stock native remains
0.172.0 with SHA256
`7b396f7f81860a63bf7da45a67328b3ba61c9796f38efd05ba8ce8738c201dbe`.
Reuse its signed-cache/schema/catalog evidence only after proving the exact
selected native derivation and graph unchanged. No native build or version change
is part of this refresh.

The site remains cyber-only, routing the configured `codex-lb` and `openai`
sources to `openai` / `gpt-daybreak-blue-latest`, with one transition and actual
reasoning effort preserved. Generic usage fallback remains opt-in. E verifies the
final workspace/configuration locks with
`bin/check-dev-workspace-deployment --workspace-root WS_PATH --configuration-root CONFIG_PATH`.
The workspace user profile supplies the application; the configuration channel
supplies the matching host module/system Codex contract. A system build alone
does not install or validate the application.

Verification is ordered, with lead-owned monitoring and execution release:

1. Commit all intended source/configuration changes and pass B's affected quick
   checks plus E's Nix syntax/evaluation, semantic graph and composed deployment
   checks. Any demonstrated provider-operation correction belongs in this same
   final source before the final pins; it follows B's exclusive window.
2. Obtain affected independent review of the complete refreshed ranges, conflict
   semantics, migration/forward recovery, composition and deployment boundary.
   Reuse prior review only for proved unchanged portions; record old/new ranges
   and equivalence, not a claim that the old nonancestor feature was merged.
3. Run the exact final DW maintained source check/CI, including ordinary Ruby,
   Go and browser coverage. Reuse an identical successful derivation/result
   instead of duplicating a full local suite. The assignment fix does not resolve
   or explain the separate historical Pi creation failure; current required CI
   still needs its own outcome. Preserve the accepted Go package timeout and
   every assertion/internal timeout.
4. Build/check the final composed package, its existing component/manifest
   contracts, and the aitherdev system candidate. Changed source/input identities
   need current receipts; old builds are evidence only for their exact inputs.
   The selected configuration baseline includes inherited nixpkgs changes, so a
   fresh system build/deployment diff is necessary even though native Codex is
   unchanged. Stop unexpected kernel compilation under the verification rule.
5. After review and component acceptance, run the maintained full provider-fork
   native scenario once at the final composition. It is necessary: the new
   assignment admission changes the previously failing path, while member,
   reverse-switch and both scheduler-driven automatic cases remain unverified.
   Keep the existing Go 600-second and guest 660-second plus 30-second reporting
   bounds, and internal 8/3/1-second assertions. This is a full acceptance run,
   with VM preparation/build cost separate from guest time, not a diagnostic
   prefix. A synthetic assignment check cannot prove native history, restored
   grants or automatic continuation. Stop at the first failure and use the
   maintained recipe's bounded Go result before deciding further work; no
   automatic retry, additional tracing harness or timeout workaround is released
   here. The ordinary `runNixOSTest` recipe has no established private host handoff
   for raw CLI evidence. Its fixture environment does not enable the private sink;
   copying that sink into the derivation would publish raw output in the Nix
   store. Preserve the recipe and sanitized result. Raw capture is not an
   acceptance prerequisite, and the earlier private direct-driver experiment is
   not a maintained output facility. If a failure needs unavailable raw evidence,
   report that exact limit to the lead before any recipe change or further run.

E's concrete candidate commands, executed only in the later released preparation
package, are `nix develop --no-write-lock-file --command confctl build --yes
cz.vpsfree/machines/aitherdev` in the configuration worktree and
`nix build --no-write-lock-file --out-link ABS_OWN_RETAINED_LINK
.#packages.x86_64-linux.default` in the workspace worktree. Record clean exact
commits, effective locked graph, derivations, output paths and the exact built
configuration generation. The ordinary copy-only command is
`nix develop --no-write-lock-file --command confctl deploy --yes --copy-only
--generation EXACT_BUILT_GENERATION cz.vpsfree/machines/aitherdev`; the pinned
confctl implementation returns before activation and the explicit generation
prevents an implicit new build. Build/copy preparation needs no deployment claim.
Retain existing restoration roots and generations; no recreation or cleanup is
needed while they remain available.

Before presenting the prepared candidate, retain read-only actual system/profile
and selected application identities independently of old feature build receipts.
Recheck compatibility with retained provider/retry and upstream operation state;
no admission bypass, record deletion, state downgrade or live repair is allowed
as preparation. New feature state retains the forward-recovery contract above.
The ordinary future application command is `workspace-host switch --source
ABS_WS_PATH`, subject to the predecessor-contract exception in the continuity
brief below, under exact verified session identity and an authorized held machine
claim. If both layers change, system activation precedes the dependent application
switch. Activation, profile selection, live provider recovery, service/lifecycle
actions and master integration are outside this preparation request. Their
separate authorization and machine-retention rules remain unchanged.

The additional provider-switch hang assessment is owned by A as read-only
investigation. Its relevant generic technical conclusion may add a bounded fix
brief after B's window; no concurrent DW edits or speculative remedy is released.
This does not hold settled B refresh or independent E preparation, but final
runtime pins/candidate acceptance must include any demonstrated required fix.
Foreign session identifiers, operation details and sensitive reference evidence
stay out of tracked design and published packets.

### Provider capture readiness: durable disposition before native intent

**Sufficient bounded B correction package for lead release.** Start from refreshed
DW `c6447ec21a0f30e642e67db4d0b91ca2e724c18c` after its rebase window has ended;
E's final pins wait for the corrected published head. B owns the exclusive DW
source/index/publication window. A's read-only diagnosis is complete; no further
live observation or live operation action is needed to implement this correction.

Public source explains the gap: `requireProviderForkIdle` in
`portal/cmd/workspace-portal/codex_provider_scoped.go` can refuse inventory before
the source snapshot exists. `providerForkCommand` propagates that error through
the helper. `provider_fork_run_helper` in `libexec/workspace-provider-sessions.rb`
accepts only a verified-success acknowledgement; its rescue only records the
later terminal-restoration failure. The worker therefore exits without replacing
the original accepted status. Repeated service restart is not evidence that the
operation is waiting on a lock. The refreshed feature already admits a manual
`systemError` source only after the exact loaded failed-turn proof; preserve that
predicate and all later idle, goal, queue, submission and history fences.

Use the existing private helper/worker boundary, with this minimal contract:

- Add a typed, finite capture-readiness refusal for directly observed known
  active work and readable native state whose execution safety remains unproved.
  Explicit goal/queued-work predicates may use the same waiting disposition.
  Known active work says it is waiting for work to finish; unproved state says
  readiness cannot be verified and the switch is held. Neither means idle,
  implies eventual completion, or permits native effects. Keep identity/CWD
  mismatch, malformed records, I/O/RPC failure and unrelated errors on their
  existing error paths. Never classify by matching human error text or catch
  arbitrary capture errors as ordinary busy state.
- Preserve the exact existing success acknowledgement
  `{schema:1, operationId, verified:true}`. The bounded non-success variant is
  `{schema:1, operationId, verified:false, previousStateDigest, reason}` with a
  finite reason allowlist and the digest of the exact state bytes read for that
  capture attempt. Go emits it only when the typed refusal comes from the
  no-snapshot capture branch. It exits normally without entering `runProviderFork`
  or claiming verification. Retain the 4096-byte bound and strict shapes; do not
  include native payloads, errors, prompts, thread IDs or arbitrary strings.
- Ruby validates that variant under existing generation/worker ownership, then
  takes `provider_locked`, rereads the private state and requires the exact
  operation ID, original request/target/scope and `waiting` phase plus matching
  state digest. Confirm the snapshot and retained fork evidence are still absent;
  missing snapshot plus any journal/verified/terminal evidence is not a waiting
  proof. Cancellation, changed state or advanced operation must not be overwritten.
  A stale observation returns without rewriting state and lets ordinary worker
  control handle the current operation; it never creates another request.
- Persist existing `phase=waiting`, `stage=draining`, one fixed bounded blocker
  and `updatedAt` through `provider_write_state`; retain the original UUID,
  request, roots, expected revisions and created time. These fields/stage are
  already accepted by fork-v1/v2 readers. Release the short request lock and
  return normally to `run_provider_worker`'s existing pause/recheck loop. No
  service restart, sleep change, new scheduler or automatic resubmission is needed.
  A later fresh successful proof uses the same original operation and ordinary
  snapshot/reservation/native-intent path. Manual cancellation of unstarted
  automatic work retains its existing semantics; this is pre-native-intent,
  not a claim that capture has no local bookkeeping effects.

The existing operation view already displays blockers. If needed, add only the
missing `draining` display label, "Waiting for source readiness", in
`portal/internal/web/static/codex-providers.js` and its existing focused test.
Use distinct plain blocker text for active work and unproved readiness; do not
leave the step at "Request accepted", show fabricated progress, or claim a
provider change before confirmed application. No new UI flow or API is needed.

B's owned source scope is the Go scoped helper (and its existing inventory caller
only if required for typed propagation), Ruby provider-sessions helper, and that
small existing display mapping. Tests stay in the corresponding
`codex_provider_scoped_test.go`, `test/workspace_host/provider_sessions_test.rb`
and existing provider-operation JavaScript test; `run_provider_worker` needs no
new loop unless routine integration proves a direct adjustment necessary.
Document the durable waiting/held meaning in the existing provider operations
documentation. No CW/native dependency, storage schema, migration or package
capability change is needed for this internal result variant. Old success output
remains accepted; a mismatched older helper/parent must refuse an unfamiliar
result rather than infer success, with existing generation fences retained.

Quick acceptance in the repository Nix environment must reproduce the real seam:
synthetic capture sees active source before any snapshot, emits the strict
non-success result, and the Ruby worker writes the same operation's blocker and
returns normally. The source becoming idle or an exactly proved loaded failed
turn then permits the existing capture path, without a second operation or extra
native intent. Cover unproved native state held without effects; malformed/helper
error not swallowed; wrong operation/digest, concurrent cancellation and advanced
phase not overwritten; retained snapshot/journal or uncertain intent never
converted to ordinary waiting. Reuse existing recovery fixtures to prove known
child recovery and unknown fork non-replay unchanged. Include the small existing
view assertion if its label changes, syntax checks and native-disabled compile;
do not run a new native diagnostic campaign for this correction.

Persisted fork-v1 operations retain their original engine and recovery meaning;
fork-v2 keeps its exact worker/settings/automatic guards. Once a snapshot or native
intent exists, every error remains governed by existing journal/receipt recovery,
not the new capture disposition. Do not clear evidence, cancel or replay an
unknown fork, change accepted operation identity or transplant old proof. The
correction prepares future ordinary execution; it supplies no permission to
retry/cancel/restart or repair any live operation. B publishes the final logical
fix with exact quick results; affected independent review covers the helper union,
CAS/race boundary and old/new recovery. E then pins that head once. The existing
final source/component/full maintained native acceptance plan above remains.

### Activation continuity for a pending pre-snapshot fork-v1 request

**Preparation finding; sufficient for the candidate handoff.** Public source at
DW `88ed3835c937be85c31a4a41ebc1a9622fb2347e`, compared with predecessor `68a6b94a`,
supports continuing the same waiting fork-v1 operation under the new handler
after a compatible application selection. It does not establish a deployed
outcome. System activation alone does not replace the application worker, and
the ordinary predecessor switch command has a concrete compatibility limitation.
No live operation identifiers or foreign evidence are retained here.

The predecessor's `provider_binding_requirement?` in
`libexec/workspace-codex-providers.rb` treats a retained fork-v1 request as requiring
binding support, even before a snapshot exists. Its
`require_codex_binding_contract!` accepts exactly binding/fork/authority `[3,1,3]`;
the candidate advertises `[4,2,4]` in
`portal/internal/session/runtime-contract.json`. Therefore preparation/activation
through that predecessor's ordinary switch refuses the new contract. Backward
reading of old state by the candidate does not make the old binary forward
compatible. Do not remove the waiting request or lower the candidate contract.

Use the existing documented source-bound candidate entry when activation is later
authorized. From the exact committed workspace feature checkout, invoke the
already built **composed application candidate**, with the same absolute checkout
as source:

```text
EXACT_COMPOSED_CANDIDATE/bin/workspace-host switch --source ABS_WS_PATH --from-candidate
```

The caller supplies the ordinarily required verified session/workspace identity
and held `DEV_WORKSPACE_CLAIM_ID`. This is the public `switch --from-candidate`
entry described in `docs/workspace-portal.md` (the generic guide spells it as
`nix run .#workspace-host -- switch --source "$PWD" --from-candidate`). Using the
already identified composed output avoids selecting a generic runtime package
in place of the site application. `prepare_profile` verifies that the executing
candidate is the exact output of `ABS_WS_PATH`; `with_candidate_generation_lock`
and `validate_candidate_preparation!` retain source/profile identity, claim,
transition exclusion and ordinary session/state checks. This is neither a private
activation helper nor a new recovery protocol. If both system and application
change, retain system-before-application ordering and the existing native/plan
preflights; this finding does not waive them.

The worker path is explicit in the public source:

- `require_provider_package_transition_admission!` in the candidate accepts
  compatible legacy state and a `waiting` request. `applying` and
  `recovery-required` remain reserved and block selection. Suspension/unregistration
  have a separate waiting-request refusal; it is not the package-switch rule.
- `provider_fork_worker_ownership` holds generation SH through each helper attempt.
  Package selection takes generation EX. A predecessor attempt must finish or
  fail and release ownership before selection; an old process that later tries
  again is rejected by `with_current_generation_lock` / the selected-package
  check. No candidate handler runs inside an admitted old attempt.
- `nix/systemd/workspace-codex-provider@.service` executes the stable user-profile
  `bin/workspace-host run-provider-worker` and has `Restart=on-failure`. Thus an
  already restarting worker, or an old worker rejected at its next generation
  check, starts through the newly selected package. Activation's
  `configure_user_services` does not itself start/restart this provider unit;
  do not infer worker liveness merely from successful profile selection.
- The new worker reads the retained request and passes its original UUID and
  target to the helper selected by `preselection_session_package` (the resolved
  current profile). Before snapshot capture the request has no source-package
  pin. The new capture records its actual selected package, preserves fork-v1
  strategy and UUID, and performs all ordinary source/failed-turn checks. Busy
  or unproved sources remain waiting/held through the corrected disposition.

This applicability is **pre-snapshot**, not just `phase=waiting`. At the later
authorized activation boundary, recheck the original request, catalog/roots,
phase and actual absence of snapshot and retained fork evidence. State may have
advanced since preparation. A saved snapshot freezes `sourcePackage`;
`provider_fork_proof` and `providerForkHostCallbacks` require that exact selected
package. The generic profile preflight's waiting-phase test alone does not prove
snapshot absence or make an old snapshot portable. If evidence appears, retain
the original package/journal and resolve that operation through its supported
recovery before selection; do not rewrite its package pin, downgrade it to
capture, delete evidence or replay an unknown native intent. No atomic
cross-generation migration of such a snapshot is established by this brief.

After an authorized selection, verify worker generation and the same operation's
actual durable progress. If the worker is inactive, the existing explicit command
`workspace-host provider recover WORKSPACE_NAME ORIGINAL_UUID` validates the
retained identity and starts its worker; for a waiting request it does not allocate
another request or change its target. This is an execution/recovery action needing
its own authorization in the final handoff, not part of preparation or a reason
to restart the session. A catalog, scope, cancellation or evidence mismatch must
remain visible and fail closed. No clearing of a cyber error, automation enrollment,
manual reselection or session recreation is required by the supported pre-snapshot
continuation path.

The result is a source-supported conditional path, not a promise that an upgrade
automatically repairs every pending switch. Candidate selection, worker restart
and final application have not been executed by this investigation. These later
activation checks do not block independent final source review, builds or input
preparation. Keep the existing roots, original receipts, new-state forward-recovery
rules and machine-retention requirements; no new tests or runtime actions were
performed for this bounded trace.

### Review correction: observe a known queue before combined idle admission

**Sufficient narrow B package for lead release from final DW `88ed3835`.** The
reviewed defect is an ordering error in `requireProviderForkIdle`:
`workspacecodex.Client.RequireThreadIdle` delegates to the pinned CW combined
check, whose own `ListQueue` rejects a nonempty queue with a generic error before
the later explicit typed queue branch can run. This applies both to a source
reported idle and to an exactly proved loaded failed turn. The fixture's empty
queue response did not cover it. This correction does not change manual
after-error permission: ordinary terminal failure of any provider/error kind
remains eligible, without automation enrollment, marker, error clearing or
session restart. Independently queued work still needs preservation.

B owns the Go scoped helper and existing fixture tests, the Ruby helper's finite
reason mapping/tests, and the existing provider-operation documentation. Move the
explicit `ListQueue` observation to after source metadata/identity and exact
failed-turn validation but **before** the combined idle call. A successfully
decoded nonempty native queue produces the typed `source_queued` readiness
reason. Extend the existing strict private false-result allowlist/map with that
one value; keep the success shape, raw-state digest, same-operation CAS,
cancellation and absent-evidence checks unchanged. Persist the existing
waiting/draining state with a specific fixed blocker such as "The switch is
waiting for the source queue to empty. Queued work has not been moved or removed."
The current view already renders blockers; no new UI, public field or storage
schema is needed. A queue RPC or decode failure remains an error, never a proved
empty queue or an ordinary queued disposition.

Keep the full combined idle check after an empty observation. Its identity,
turn-idle, pending-request, second queue and submission-ledger checks remain
authoritative, together with the existing goal/export, source/history and
pre-intent rechecks. Do not replace it with a narrower call or match its human
error text. If work arrives after the early observation, the later refusal must
still fence execution; this small fix does not promise typed feedback for every
queue race. Typed errors are converted to durable waiting only in the existing
no-snapshot capture branch. Errors from saved snapshots, reservation or native
intent retain their existing recovery meaning and cannot become fresh capture.

The meaningful quick regression extends the existing real helper/host seam:
provide a valid nonempty queue for the selected participant, verify the same UUID
gets `source_queued`/waiting with no snapshot, fork, queue start/delete or provider
change, then make the simulated queue empty between ordinary attempts and verify
the same operation can complete through all later checks. Include both idle and
exact loaded-failed sources, independent of failure category and automation
state. Inspect queue payloads only inside the synthetic fixture; diagnostics and
blockers contain no queue contents. Cover malformed/RPC queue failure, an
initially empty queue becoming nonempty during the combined recheck, and retained
snapshot/intent error non-reclassification. Retain existing canceled/stale-digest
CAS and selected-worker scope evidence. Run affected focused Go/Ruby tests and
syntax checks in the repository Nix environment, with native-disabled compile;
no new native experiment, timeout, loop, selector or CW pin change is required.
Commit the logical correction before affected independent review and successor
E pins; independent input/host preparation may continue meanwhile.

Queue progress has a deliberately bounded claim. Pinned CW `ListQueue`
(`codex/client.go:4794`) is a paginated read, not a drain operation. Its combined
idle and resolved-submission checks require both an empty queue and resolved
execution evidence; disappearance alone is not delivery proof. Existing CW
reference documentation says cold queue/history reads do not load a thread and
that explicit loading can release queued work. The retained 0.172 source
`codex-rs/ext/queue/src/service.rs` supplies native idle dispatch: it tries to
start loaded-thread work, removes a valid entry only after `Started`, and retains
it on `NotSubmitted` or submission error; interrupted and unloaded paths do not
establish automatic progress. These facts explain ordinary draining when native
admission succeeds, but do not prove that every queue behind a failed provider
will drain, or that running it on that provider is what the user now wants.

Accordingly, queued-to-empty synthetic coverage proves correct disposition and
resumption **when the queue clears independently**. It is not proof of native
post-error draining. A retained queue can remain a visible independent blocker;
the narrow correction must not disguise that as completed switching or a
guaranteed eventual drain. A requirement to switch while preserving unresolved
queued work on a new native child would need proof of exact queued-message
identity, original settings/context, ownership and unknown submission outcomes
across that transfer. No such handoff contract is established here. Report that
precise remaining semantic boundary to the lead; do not invent queue migration,
silently drop/replay input, force queue execution, or make user deletion/restart
an acceptance prerequisite. This queue boundary does not restrict ordinary
manual switching after a terminal error when no independent queued/pending work
blocks safe admission.

### Existing private CLI capture for the third-assignment diagnostic

**Interface feasibility is settled; executable preparation depends on exact
artifact restoration.** This is design only. The ordinary 8c81 run's preserved
Go result (`native-preparation/guest-result-8c81.log`, SHA256
`be77382137520e25fe6a4f5a58bfe5dee480e6239247568a2649275029599c98`)
reached both manual switches and failed on the third public `team assign` without
retaining joined output. Both automatic cases remained unrun. Exit 1 does not
identify contention, dispatch, delivery or native acknowledgement. The missing
streams cannot be reconstructed from that result or by rerunning a synthetic
capture test.

The existing fixture's `MANAGED_PROVIDER_NATIVE_EVIDENCE_DIR` interface is enough
for a future private diagnostic. Keep runtime
`8c8112cd3625ed09159250b15a65629d60030027`, workspace
`f9eebf32e0023ae20e5699f0f9eaaa513d423190`, configuration
`5ab2c786dc0595300c0fc68d575f0a484a0ef1db`, recipe SHA256
`d48d7e0f3e37fd81686845eeebcd59133bed168a641b1cad0e427e831570076f`
and heads SHA256 `6d3ac4660ee22ccc03c74453423be6c8a6c8f6a353711f6d142524b3c8392bc8`
unchanged. Exact accepted constituents are:

| Constituent | Frozen identity |
| --- | --- |
| Composed package | `/nix/store/f7f7pbiiyxnp8cawn0yjhw2x5h1k6ylj-dev-workspace-0.2.0` |
| Runtime source | `/nix/store/58a8iawg00f5j9a3ngpbgmqhxr1ww5dq-source` |
| Fixture | `/nix/store/wy9i7fcx4h48qfz1z8w4yz9jnfcn27y0-codex-0172-managed-naming-fixture-1/bin/naming-runtime.test`; SHA256 `d44ff38e217c843faa711a4a4af7faa70d9348ee6fac9c9ae77ddd416c57760a` |
| Manifest | `/nix/store/wy6hcn788bm9vqn5c49fx4mh3i8aqhy0-codex-0172-managed-naming-manifest.json`; SHA256 `d34b7bb29e978e77037a43bd277bd9f693daa29e9eefff6842c6fc9a79f83278` |
| Selected driver | `/nix/store/2jv1lsfzrb6ixda856flvbjbbfidqkpx-nixos-test-driver-codex-0172-managed-naming/bin/nixos-test-driver` |
| Driver derivation | `/nix/store/qymldqfl5x1yic4r3kjiss7842gbxx1i-nixos-test-driver-codex-0172-managed-naming.drv` |

The retained top-level `207p3g1lgclcddv54pk3h7wvybkrmmdz` derivation metadata names
that exact driver. During this bounded read, the fixture, manifest and selected
driver were physically unavailable; querying the driver derivation also refused.
A subsequent physical check did not find the top-level derivation, although its
metadata query had returned. The package and runtime source were present. This
is an availability observation, not an explanation of removal. E subsequently
reconstructed the frozen graph without a build: the original config is
`/nix/store/s0iv23ld3l784hij7s80gbvnv6kglwgm-driverConfiguration.json`, the rendered
script is `/nix/store/l6qsdh9q33nwn9vbmqwqiw6v724ha6x1-test-script`, and the VM is
`/nix/store/7fys6vpv27ym5kfi7r5yi2n16krc017l-nixos-vm`. Config metadata binds those
exact script/VM paths and global timeout 3600; script metadata binds the accepted
fixture/manifest/package/source above. That reconstruction alone did not prove
physical availability; E subsequently reported root restoration PASS and exact
restored driver/config/script/VM, fixture and manifest identities.
E's `native-preparation/restore-final-8c81/run-restore-inputs.sh` (SHA256
`cecdc79d22dc7988d67e7e14848e4bff4755eb1f2a3a7ba61de65ff068847e7e`) selects only
the exact rooted driver output and its reference closure, not the VM test run.
Its reported dry run lists 10 derivations and 5 substitutes (21.6 MiB download,
108.9 MiB unpacked), with no kernel/full-test target. This identifies restoration
work, not realization or guest execution. E owns the released build-only restoration
preparation; no realization is authorized by this brief. An unavailable artifact
is a stop/dependency, not permission to rebuild product inputs or substitute the
historical 42e8 VM/fixture. Existing final composition/actual receipts retain the
authoritative hashes; do not relabel old outputs.

E's completed local preparation is
`native-preparation/diagnostic-teamadd-8c81/run-diagnostic.sh`, SHA256
`5815172176d8b384861d92196767d882a30c72de7d8da965314b8041c8d207b0`.
Its reported static checks establish the sole config replacement, exact original
script AST after removing the capture additions, private file-presence copyout,
literal argv and syntax, and installed config/parser compatibility without
constructing a Driver. Output, log and runtime paths remain unallocated. This
owner-reported preparation conforms to the brief; it is not an independent
privacy review, execution release or proof of a reproduced refusal. Root owns
the bounded final review and any one subsequent run; B retains diagnosis.

Once the exact prerequisites are available, E can prepare a fresh ignored,
untracked private diagnostic directory in this session. Derive a local config
from the **current selected driver's** original JSON, changing only `test_script`
to a local copy of its current rendered script. The supported existing override
is `--config`, not `--test-script`. Retain its exact VM launcher, network,
resources, additional paths, configuration schema and driver-global timeout.
The historical `diagnostic-teamadd-42e8/{driver-config.diff,test-script.diff,
command.json}` show this facility's use, not current input equivalence or run
authorization. The local script has only these diagnostic additions:

1. In the disposable guest, create a fresh absolute real directory owned by the
   fixture eUID (`developer`, UID 1000), mode 0700, with no existing
   `cli-failure.json`. Supply it as `MANAGED_PROVIDER_NATIVE_EVIDENCE_DIR` in the
   fixture process's existing `env -i` environment. Setting only a child CLI
   environment is insufficient. Preserve every other fixture argument, manifest
   guard, scenario and assertion.
2. In the existing command's `finally` path, use the driver's existing
   `copy_from_vm` facility to retrieve `cli-failure.json`, if available, into the
   fresh private **host** output directory before guest shutdown. Preserve the
   original command exception/status and normal Go-log copy. Copy failure yields
   a fixed unavailable category; it neither replaces the test result nor triggers
   another run. No raw file is printed, passed to the monitor, added to a Nix
   derivation/output/cache, or copied into tracked artifacts.

The fixture already joins stdout/stderr, caps their combined retained bytes at
64 KiB, writes at most 1 MiB JSON with separate base64 streams, and first-publishes
mode 0600 without overwriting an existing file while its hard-tail context is
active. Overflow retains its unavailable category rather than raw streams.
An unavailable acknowledgement does not prove no file exists after a later sync
error; copyout must inspect the expected private file without printing it. The
host directory/log/copy stay owned by the execution eUID, directories 0700 and
files 0600, with fresh paths and umask 077. Preserve the joined streams' lack of
inter-stream chronology; they do not prove execution acknowledgement or cleanup.

Use the existing short-runtime and stock-timeout preparation above: a fresh
0700 eUID `/tmp/pf8c.XXXXXX` for both `TMPDIR` and `XDG_RUNTIME_DIR`, static actual
socket-path byte validation (at most 107), and direct private log redirection
without tee/pipeline. The future command shape, from the private diagnostic
directory, is:

```text
timeout --verbose --signal=INT --kill-after=30s 900s EXACT_SELECTED_DRIVER --config ABS_PRIVATE_CONFIG --output_directory ABS_PRIVATE_OUTPUT --no-interactive
```

Resolve the already supported stock timeout and exact selected driver to literal
paths in E's command file; retain meaningful exit status. Preserve Go 600 seconds,
guest 660 seconds plus the existing reporting tail, and internal 8/3/1 assertions.
Static preparation checks are literal path/hash/closure availability, config
delta and parser binding, `bash -n`, Python syntax/config validation without
constructing a Driver, private owner/mode/no-overwrite rules and socket byte
counts. Reuse unchanged fixture capture tests and earlier parser evidence when
the actual driver implementation is identical. Do not start a VM, VDE, socket,
fixture or test during preparation, and do not add another validation framework.
Final local launcher/config changes are a test-only diagnostic delta requiring
the lead's bounded verification/privacy review and separate execution release;
they do not alter product source, recipe, pins or the maintained acceptance run.

A fresh full VM initialization is unavoidable with this interface. The existing
single full selector reaches the third assignment only after setup, durable cut,
restart/recovery, forward switch, member history, reverse switch and terminal
history. There is no maintained prefix/resume selector or saved state at that
boundary. The observed failed run spent 314.01 seconds in the Go test, with
46.60 seconds connecting the VM earlier. Budget one several-minute diagnostic,
up to the existing 900-second initialization-inclusive ceiling plus 30-second
grace, with any exact artifact restoration cost disclosed separately. If the
third assignment succeeds, the unchanged fixture continues within its original
full-case budget; adding a stop selector is outside this package.

Root owns any monitored execution, interruption decision and effect accounting;
B owns the resulting CLI diagnosis, E the frozen artifact/local preparation.
Stop at the first fixture failure or the existing deadline, with no automatic
retry. A raw refusal at the same third-assignment boundary can identify the CLI's
reported refusal for **that new execution**; it cannot retroactively establish
the old cause, exact lock holder, delivery or native outcome. An earlier failure,
missing capture or nonreproduction is reported as that result, not repaired by
rerunning or relaxing assertions. Success without a refusal supplies no prior
failure cause; root decides how any new functional coverage applies.

The execution owner must join the operation and reconcile its exact driver,
guest, VDE and descendants/effects after any outcome. Normal driver shutdown is
not proof that all descendants are absent. No automatic root/runtime/output
removal, session cleanup or lifecycle action is added; retain evidence and
unresolved effects for the lead. This brief performs no launch, restoration,
source edit, test, build, pin or commit mutation and authorizes none of them.

### Bounded lock-admission inquiry after private refusal (2026-12-03)

**Disposition: inquiry sufficient; no supported zero-change boundary observer.**
The new private diagnostic classified its third member assignment after both
manual switches as runtime-session-lock contention, with an active context and
joined CLI failure. This does not identify a holder, mode, inode, cause or native
acknowledgement, and does not attribute earlier failures. Both automatic cases
remain unrun. Required native acceptance remains outstanding; no product lock
change or unchanged acceptance retry follows from this classification.

At frozen DW `8c8112cd3625ed09159250b15a65629d60030027`, the fixture's
`assign`/`runCLI` invokes the selected package's ordinary `dev-session team
assign`. Public `libexec/dev-session:2365` selects
`with_slug_lock(wait_for_readers: true)` before `invoke_team_command`. The latter
dispatches the portal team command directly; the identically worded observation
lock at line 10303 is selected by `Runner#monitor` at line 2180. The direct team
entry therefore already selects the reader-wait correction. In `with_host_lock`
at line 9923, validated same-inode admission first tries EX|NB; when eligible,
it separately probes SH|NB and waits for EX if that probe succeeds. Those attempts
are not atomic. This source trace establishes the intended admission contract,
not an observed descriptor, holder or operation at the failed call. It does not
justify assuming an exclusive holder, changing writer exclusion, or treating
elapsed CLI time as time spent holding or waiting for the lock.

No retained source or sanitized result settles legitimate competing work versus
a product/fixture coordination violation. The existing private output seam joins
the CLI before handoff; `with_host_lock` has already unwound its File by then.
The driver's existing `machine.execute` returns after the whole fixture command;
its later private copyout has no refusal callback. A later guest `/proc/locks`
sample cannot recover the refused FD's identity or failure-time holder. A
surviving process alone cannot establish that it caused the refusal.

The closest existing mechanism is `emit_retained_start_contention` at line 9976:
one bounded, subsequent same-open-FD sample of device/inode, pathname agreement,
matching `/proc/locks` rows and bounded process identity. Its own interpretation
is explicitly non-atomic and not a cause. Only retained `start` selects it;
ordinary team assignment leaves `diagnose_contention` false. There is no existing
team/environment selector or exported fixture hook established by this bounded
trace or B's retained clarification. Selecting this helper for team would require
a caller/source change, outside this package; ordinary driver/guest access does
not provide that missing interface. No wrapper, syscall tracer, parallel sampling
loop or diagnostic framework is proposed as an implicit substitute.

**Exact next dependency:** root must decide whether to release a narrowly scoped
refusal-boundary observation interface, or retain the blocker. Its smallest
useful output would bind the actual acquisition branch and attempted modes to
the still-open refused FD, then retain a bounded same-inode owner/mode sample
before unwind. Reusing the existing helper could supply only the later sample;
it would still not prove atomic failure-time ownership, the holder's operation,
its legitimacy or release boundary. Empty, changing or unavailable observations
must remain unknown. A correction requires evidence connecting the observed
owner/operation to a concrete admission or coordination contract violation.
No such interface change or implementation package is released here.

There is consequently no executable new observation plan under the present
fixed DW/WS/config/recipe and no-source/no-fixture-change limits. Do not spend
another full VM merely on post-exit inspection. If root separately resolves the
interface dependency, preparation must first show the concrete new witness and
its causal limits, reuse the existing private 0700 eUID directory/0600 first-file
capture and copyout, and keep raw data out of Go logs, Nix outputs and caches.
It must disclose any changed source/input identity instead of calling the run
unchanged acceptance. No maintained prefix/resume selector reaches this third
assignment: the observed prefix costs about 320.99 seconds of Go execution plus
VM initialization. A separately released single diagnostic would retain the
600/660-second fixture/guest limits, internal 8/3/1 assertions and existing
initialization-inclusive 900-second bound with 30-second graceful tail; it would
stop on the first failure/deadline without retry. Root retains execution and
effect reconciliation, B diagnosis, and E any separately allocated preparation.
The previous run's reconciled effects need no repetition. This inquiry changes
only this design record: no run, test, source/pin/recipe edit, live action,
cleanup or lifecycle authority is added.

### Root-cause and resolution: applied-state visibility versus runtime admission

**First B package is sufficient for release.** The user's direction to find and
resolve the cause supersedes the preceding frozen-source restriction. B owns the
exclusive DW source/test/index/commit window released by root; architect retains
design and consequential finding/fix follow-through. This first package targets a
concrete completion/admission overlap before spending another full native run.
It does not assume that overlap caused the private third-assignment refusal.

At the current 8c81 source, `withProviderForkLocks` acquires runtime EX and team
operation locks and defers release until its callback returns
(`codex_provider_scoped.go:332-365,1564`). The final synchronous Commit calls the
Ruby projection writer, which publishes `phase=applied` when all projections are
complete (`workspace-provider-sessions.rb:742-745`). Go then finishes that
callback and rereads/verifies the committed result before returning and releasing
its locks (`codex_provider_scoped.go:2094-2105`). The managed fixture's `applied`
observes durable operation/projection state, not the helper's return. This proves
a possible visibility interval while the writer still owns runtime EX. It does
not prove how long that interval lasts, which process caused the observed
refusal, or whether the later terminal continuation had already outlasted it.

**B scope and files.** Use the existing `TestProviderForkHostComposition` and
its synchronous Commit/projector fault seams in
`portal/cmd/workspace-portal/codex_provider_scoped_test.go`, together with the
real ordinary Ruby assignment entry from
`test/dev_session/team_mcp_binding_test.rb` / `libexec/dev-session`. Inspect only
the owning provider callback/writer and completion-reader boundaries needed to
connect this order to the failing interface. Production
`libexec/workspace-provider-sessions.rb`, `workspace-codex-providers.rb` and
`portal/cmd/workspace-portal/codex_provider_scoped.go` are source references at
this stage. A product correction follows a supported finding and an updated
consequential brief; do not make a speculative lock-policy change. No unrelated
inventory, UI redesign, protocol, schema or runtime framework belongs here.

Use the cheapest existing composition seam that can execute the actual final
writer and ordinary assignment admission against the same disposable lock inode:

1. Complete the genuine sealed/projection state through the existing writer.
   At its final synchronous callback boundary, deterministically retain the
   owning EX/team locks while letting the test observe durable `applied` and
   complete projections. Use an existing fault/barrier seam, not a timed sleep,
   native VM or duplicated commit implementation.
2. Invoke the real ordinary assignment entry on that exact session while the
   known owner remains held. Record actual branch/attempted mode and same-inode
   identities as needed. Verify whether admission refuses before the portal
   command/message effect. The controlled owner, held/release boundary and
   joined worker supply causality for this reproduction; a later proc sample
   alone would not.
3. Release the controlled callback, join the owner, and establish normal
   post-release admission with the original identity/message preserved and one
   forwarding effect. A second invocation is allowed only inside this controlled
   test after proving the first had no effect; it creates no automatic retry or
   live replay policy. Preserve the existing shared-reader waiting and
   post-wait identity checks without rerunning unrelated lock matrices.

The new check must resolve more than “an EX lock excludes another writer.” It
must establish which completion observation is visible while the real operation
still owns that EX lock, identify the necessary work remaining after that
publication, and show the release boundary. B reports whether this is required
writer exclusion, an unnecessarily extended critical section, or a mismatch
between a consumer's completion assumption and the supported public contract.
If the exact ordering cannot be exercised through the existing fixture, report
that concrete seam limitation; do not build a parallel provider/lock simulator.
An artificially extended window proves a reachable ordering, not its historical
duration or the private run's holder. Source proof plus faithful reproduction may
settle a contract defect without impossible retrospective atomic attribution;
the claimed correction must explain the affected consumer and preserve all
work that still requires exclusion.

**Acceptance, checks and stopping point.** One focused Nix readonly batch for
the new composition/assignment case and directly affected existing tests is the
first check, expected seconds to a few minutes, under the repository's existing
focused-test deadline. No NixOS VM is needed for this boundary proof. Compile and
syntax checks precede it when relevant. Retain the exact source/diff, test name,
command/result, known holder/release/effect proof, and source anchors. Stop that
investigation at a supported cause/correction proposal or the precise remaining
owner uncertainty; do not repeat an unchanged test or native prefix for more
confidence. B owns resulting diagnosis, regression and correction follow-through;
root accepts consequential scope and review/run cost. No source-suite/native
rerun is implied before intended changes, quick checks and applicable review.

**Conditional diagnostic prerequisite, independent of the product fix.** If the
controlled result cannot settle the actual competing owner, the next useful
native witness is a narrow diagnostic caller change selecting the existing
same-open-FD contention helper for failed ordinary team assignment. Extend only
its bounded record with the fixed call-site tag and actual EX/SH attempt outcomes
and wait branch; preserve refusal, lock operations, validation, unlock and return
status. Sample before File unwind. Existing device/inode/path agreement,
bounded matching lock rows and PID/start-time/comm/exe observations remain
explicitly subsequent and non-atomic. Do not copy prompts, environment, arbitrary
process arguments or native payloads. The existing private joined-stderr handoff
can retain that record without changing its public Go-log categories. B must
first prove the new caller selects the helper on real refusal, captures the
known same-inode owner, preserves errors when diagnostics fail, emits nothing
on successful admission, and does not dispatch on refusal. Reuse unchanged
helper-bound/private-capture evidence for unchanged scope. Root separately
allocates this fallback only if the controlled finding leaves it necessary;
there is no authority to launch a native diagnostic from this brief.

If needed, keep diagnostic-only instrumentation on an explicitly identified
branch/source and out of the final product correction unless separately accepted
as supported behavior. E's retained recipe exposes only `workspaceRef` and
`headsFile`: changed DW requires a truthful diagnostic nested workspace pin and
matching heads, package, fixture, manifest, VM and driver. No patched file may be
substituted beneath the accepted 8c81 identity or an old snapshot/source receipt.
E can compose that graph after B releases a concrete diagnostic head and root
allocates E's separate input window; no configuration deployment pin or activation
is needed for it. Preserve stock native/CW/extension inputs unless evidence
requires their change. Reuse the existing private driver/copyout facility against
the newly selected artifacts, with 0700 eUID directories, 0600 files, no raw Go,
store or cache output, and unchanged 600/660/internal 8/3/1 limits and 900-second
initialization-inclusive bound plus 30-second tail. Full-prefix cost remains
about 321 seconds Go plus VM startup and any explicitly disclosed new build;
one separately released diagnostic stops at failure/deadline without retry.

Ordinary writer exclusion, provider grants, exact operation/request identity,
nonreplay after unknown native intent, queued-work fences and manual switching
after any provider error remain required. Do not release locks before required
identity, native, journal or projection work completes; do not add wait-all,
force, replay, timeout growth or weaker assertions to make acceptance green.
The final supported fix needs its focused regression, applicable review and
checks on the truthful final composition, including the still-required full
manual/reverse and both automatic native cases. Root owns monitored execution
and effect accounting; E owns allocated input/driver preparation; B owns evidence
and corrections. No deployment activation, merge, live user operation, cleanup
or session lifecycle authority is added. Only this design record was edited by
the architect.

### Conditional correction: publish fork completion after the helper joins

**Not selected; product implementation remains unallocated.** The proportionality
comparison below supersedes this conditional proposal. It would introduce a
stronger public completion guarantee that the current documented contract does
not establish. The supported correction is to the fixture's completion
observation, using existing parent ownership. Retain the following proposal's
recovery analysis only as rationale for avoiding its unnecessary cost; a passing
controlled ordering row alone does not release it. The historical
third-assignment owner and duration remain unproved.

The supported correction direction keeps the existing locks through every Go
epoch/state/journal/commit verification and synchronous callback. Ruby projectors
continue to durably record completed projections under that ownership, but do
not publish `applied` there. Go acknowledges the verified completed projections,
returns, and closes its locks. Only after `provider_fork_run_helper` has
successfully joined `capture_env!` and strictly validated the original operation's
`verified: true` acknowledgement may the parent publish completion. Its existing
generation/fork-worker ownership remains held across this boundary. Do not move
correctness checks outside the locks or treat callback stdout alone as process
completion. Readiness `verified: false` remains the existing waiting disposition.

The parent uses the existing provider request mutex for the final state update.
It must validate the original immutable request identity/scope/selection and
snapshot/source identity; the verified evidence, sealed committed bindings and
complete participant/projection proofs must still agree. Refuse mismatched,
superseded, canceled or malformed state rather than overwriting it. Do not
republish routes, change binding revision, alter source receipts, replay a native
operation or reconstruct a revoked grant. Reuse existing proof validation;
calling a mutating commit/projector after runtime ownership has ended is not an
equivalent substitute. Routine factoring of the existing checks is B's scope.

**Required crash semantics:** there is now a valid persisted interval with every
projection complete but final `applied` publication absent. A crash or lost helper
acknowledgement leaves this original operation recoverable. The current Go
recovery shortcut at `codex_provider_scoped.go:1650` depends on `phase=applied`;
moving only the Ruby state write would incorrectly take the child
resume/history-reverification path during that interval. Recovery must recognize
complete stored participant verification, sealed bindings and all projections
under the original operation's existing proofs, then finish without native
fork/resume/continuation or repeated projections. Later legitimate child history
must not invalidate an already completed operation. Partial projections, unknown
native outcomes or missing/changed proofs keep their existing fences and recovery
paths; an all-true projection map by itself is insufficient. Applied legacy
records remain readable and idempotent. Preserve fork-v1/v2, same-operation
forward recovery and selection-only behavior without a new state schema or
completion-marker protocol.

B's implementation boundary, if allocated, is the existing Ruby fork parent,
projector/finalization helpers, Go completion/recovery predicate and directly
related host-composition/Ruby tests. Required focused evidence covers the same
controlled row now showing nonterminal state while the original owner holds
locks and `applied` only after join, with ordinary assignment then forwarding
once; failure/lost acknowledgement before parent publication; recovery from
fully projected state after legitimate child-history advancement with zero new
native effects; unchanged incomplete/unknown-intent refusal; and rejection of a
changed operation or evidence at final publication. Keep the existing manual
any-provider-error and queued-work semantics. Use existing fault seams and one
related quick batch, not a second timing harness or general lock test campaign.

B returns the exact changed range and tests for root's correction acceptance and
independent review before long checks. E's final composition follows the accepted
product head through its ordinary pins. A separate diagnostic graph is unnecessary
if this source-established correction and required native acceptance settle the
issue; if native refusal persists, return its new evidence to the retained owner
inquiry instead of widening waiting/retry policy. Full manual/reverse and both
automatic cases remain required. This conditional brief changes no source and
authorizes no test, build, native run, live recovery, activation or merge.

### Released fixture correction: observe completion of the owning fork worker

**Sufficient for B's existing e8d7400a source/test/commit package.** Root accepted
the controlled applied-admission row (13.18 seconds) and directly related Ruby
checks (3 tests / 27 assertions). These prove reachable applied-state visibility
while the synchronous owner still excludes assignment, followed by ordinary
admission after parent/helper return. They do not identify the historical third
assignment's holder or duration. No unchanged Ruby rerun or old-log inventory is
needed for this correction.

The supported public contract describes committed provider routing/projections,
normal locking and forward recovery (`docs/codex-providers.md`, collective fork
and progress sections). It does not promise that reading `applied` joins the
helper or makes every CLI admission immediately available. The native fixture
reads the provider state file directly. Its additional assumption that this
read alone completes its own asynchronous worker is the demonstrated consumer
gap. Correct that assumption rather than moving product publication or changing
recovery. The selected boundary already exists:
`provider_fork_worker_ownership` holds the provider directory's
`fork-worker.lock` EX across `capture_env!`, helper join and strict acknowledgement
handling, and releases it on parent scope exit. The systemd worker remains
resident, so waiting for service exit is not its operation-completion interface.

**Implementation boundary:**
`portal/cmd/workspace-portal/provider_fork_integration_test.go`, with the existing
controlled row in `codex_provider_scoped_test.go` only as needed for its regression.
Extend the `applied()` observer's existing `providerForkOperationWait` predicate.
Keep `operationState()` unchanged because `waitCutResult` also uses it to detect
`applied_without_cut`. Keep all production code, provider publication/recovery,
CLI admission, scenario assertions and request sequencing unchanged.

After the existing exact operation/target/scope/inherit check yields an applied
candidate, attempt a nonblocking shared lock on the **existing** worker lock in
the same provider directory as `operationPath`. Open without creation or
truncation, refuse symlinks/nonregular files, require the fixture eUID and 0600,
and verify FD/path device+inode agreement before and after the protected read.
Use the existing syscall facilities and a small fixture-local helper; no generic
lock abstraction, new selector or protocol. A typed EWOULDBLOCK/EAGAIN means
not-ready in the existing wait. Missing/unsafe/changed ownership or inode and
other I/O/lock errors produce a fixed refusal; none count as completion.

While holding SH, reread the exact operation and move the existing journal/all-
projection validation into this protected observation. Preserve immediate
identity, terminal failure and incomplete-projection failures. Only the same
applied operation with its complete projection record may satisfy the predicate.
Release/close on every path **before** any terminal action or ordinary CLI call;
the fixture must not obstruct its own assignment with a retained SH lock. Keep
the original deadline, 20-ms ticker and expiry precedence; no new sleep, timeout,
retry loop, helper invocation, systemctl query or RPC is introduced.

This coordinates completion of the fixture's own provider work. It does not
wait for arbitrary runtime writers or retry an attempted assignment: the ordinary
CLI still runs once and retains its real writer admission. The worker-lock sample
shows release of that ownership region; it is not an independent process-exit
receipt after unexpected process death, an atomic historical holder observation,
or a promise against a new competing writer. Existing subsequent CLI, history,
binding and automatic-case assertions remain responsible for their outcomes.

**Minimal meaningful checks:** extend the existing controlled composition row,
reusing its real parent/projector/assignment setup, so the new observer is
not-ready while the parent holds EX despite durable applied/all projections,
then ready after normal parent join/release, followed by exactly one ordinary
assignment effect. Reuse its same-inode and unchanged fork/history assertions.
In the existing tagged operation-wait fixture seam, cover missing/unsafe or
changed worker identity, operation/projection drift under the acquired lock,
and expiry while busy without forwarding. Verify release on refusal and no late
ready result after expiry. Use a single affected Go batch including the new
controlled row and `TestManagedProviderForkOperationWait` cases; compile with the
existing native-test tag where required. Keep already-passing, unchanged Ruby,
CLI capture and unrelated safety evidence. B owns literal selectors, execution
preparation, regression, commit and complete finding evidence under root's
existing monitoring allocation.

After intended changes and quick checks, root accepts final independent review
before long checks. E may refresh the ordinary final composition from the accepted
feature head; no separate diagnostic graph or product recovery change is needed
for this correction. Required native manual/reverse and both automatic scenarios
remain unwaived. If assignment still refuses after this completion observation,
that is new evidence for a different remaining admission owner, not a reason to
widen waits, retry input or claim this fixture correction fixed every contention.
The existing bounded owner-diagnostic option remains conditional on that need.
No native run, build, activation, merge, live recovery or lifecycle action is
authorized by the architect's design write.

### Released automatic-wait witness: last actual predicate observation

**Sufficient for B's a2e91897 diagnostic package.** The 107 native run passed
manual/reverse switches, member histories, control/ancestor checks and fork
counts, then exhausted the first automatic-cross 60-second wait with its parent
active. Its boolean predicate retained no last stage. B's accepted assessment
establishes no selected-native emitter mismatch or product correction; do not
reopen that trace. The next witness must distinguish the existing source-ledger,
destination-ledger and child-state branches in a new execution. It cannot recover
the prior run's missing observation.

**Owner/files:** B owns the existing
`portal/cmd/workspace-portal/provider_fork_integration_test.go` automatic-fallback
predicate, its small local sample type/formatter and focused stage-fake tests in
that same test file. No production scheduler, native response emitter, ledger,
admission, policy, protocol or generic observation framework changes. Preserve
accepted DW `10714100a4ac9bc9bf8c79ca7b0b31f33e4a4143` and its accepted workspace
and configuration candidate/proofs. Use an explicitly identified diagnostic
source/branch and report its base/head/diff; never relabel changed fixture bytes
as the accepted 107 artifact.

For each invocation of the **existing** automatic-await predicate, initialize a
fresh value with all observations unset. Record only results returned by the
reads that the original predicate actually performs, in their original order.
Freeze that value on return as the single last sample, including early false
returns; do not retain references to mutable ledger/native objects or combine
fields from different iterations. If the predicate never ran, report
`unobserved`. A later first-stage error replaces the previous sample and leaves
every downstream stage unobserved, rather than borrowing prior successes.

Use a closed vocabulary for the reached stage and reason, including
`read_error`, `absent`, `no_destination`, `wrong_direction`, `child_read_error`
and `not_completed`, plus satisfied/unobserved where applicable. Distinguish an
unattempted source read from an actual absent record and an actual read failure.
Treat absence only as the reader's supported absence result or typed not-found
error; do not match human error text. Source/destination ledger states and
fallback presence/direction may be recorded only as fixed known categories;
unknown values receive a fixed unknown category. Destination identifiers,
provider strings and raw ledger/native objects are not sample fields. Child
completion is only what the existing read proves, not inferred continuation
delivery. Short-circuited reads remain explicitly unobserved.

Include only already-owned numeric source/continuation/provider counters, using
their existing in-memory synchronization. Label their actual scope and sampling
point; do not claim a cross-process atomic snapshot or add counters, file reads,
RPCs or native probes to obtain them. Counts alone prove neither native
acknowledgement, fallback eligibility nor operation-specific delivery. Output
only fixed labels/enums, booleans and bounded numeric values. Never render raw
errors, prompts, thread/operation IDs, paths, provider/authentication payloads or
server messages. Optional error distinctions must come from typed known errors
or codes and a fixed whitelist, with an unknown fallback.

Emit the frozen last sample **only when the original wait fails**, through its
existing test-log failure path, while preserving the original failure and
context/expiry precedence. Do not convert a currently suppressed predicate
read error into a new immediate fatal or a currently fatal error into a wait.
Success behavior, predicate short-circuiting, per-read parameters, call counts,
automatic assertions and request order remain identical. Keep 60-second
automatic waits, 600-second Go / 660-second guest budgets, internal 8/3/1 limits
and driver-global 3600 unchanged. No added sleep, timer, retry, command or RPC.

**Meaningful quick checks:** stage fakes drive the same predicate/sample code
through first-source read error/absence, missing fallback destination,
destination read failure/absence, wrong direction, child read failure and
not-completed/completed results. Assert the exact original reader call order
and count, including zero downstream calls after each early return. A
successive-evaluation case proves no stale fields survive a shorter later
evaluation. Exercise no-evaluation and expiry precedence without sleeping or
extending a real deadline; verify no success-path sample emission. Canary
errors/objects must not appear in the formatted sample. Existing numeric
counter values must retain their labels without prompting new reads. One
focused tagged compile/test batch for this new seam is sufficient before
commit; do not rerun unrelated Ruby, manual-failure or lock suites. B supplies
literal commands, source identity, result and a compact changed-file record.

The sample identifies the last branch actually reached and its observed
categorical state. A read-error sample does not identify the underlying cause;
a source-ledger state does not establish that the selected native received the
synthetic failure; a completed child observation does not alone prove every
fallback assertion. B owns diagnosis and supported correction follow-through
from the new result, with consequential changes returned to architect/root.

After B's intended diagnostic changes are committed and quick checks pass,
root allocates retained independent review of the completed delta. Only then
may E, under a separate input window, compose the exact diagnostic DW revision
through an isolated nested workspace runtime pin and truthful heads file. The
unchanged d48 recipe derives a new coherent package/fixture/manifest/VM/driver;
configuration a126 is not its VM input and needs no deployment-pin iteration.
Keep accepted 107/d89/a126 artifacts and proof scopes intact. No concretely
established cheaper selected-0.172 selector exists. Root's next cost decision
therefore concerns **one** meaningful full-native diagnostic with the original
manual/reverse prefix, not a prefix selector or new harness. The prior failure
took 440.31 seconds of Go execution plus VM initialization; disclose new build
cost separately and retain every existing execution bound. Stop at the first
failure/deadline without automatic rerun. Root owns monitored execution/effects,
E allocated input preparation, B resulting diagnosis/fix. This design releases
the B source/quick package only; no architect source/test/build/native/raw-capture,
live, pin, cleanup, activation, merge or lifecycle action is added.

### Released narrowed CLI witness after the 00f64 setup refusal

**Superseded by the private-capture route below; no classifier source change is
needed.** B preserved its uncommitted classifier patch privately and restored
exact 00f64 source/index before releasing ownership. The 00f64 diagnostic passed the manual/reverse/member
prefix but failed at automatic-cross `team add`, after `start` returned and
before seed, enrollment, trigger or automatic await. Joined raw refusal bytes
were not retained by that normal recipe run; neither the actual category nor
holder is established. The automatic-cross setup reuses the post-restart
fixture, prior sessions/bindings and resident work after both switches. A fresh
constructor pair would omit that context, so it is not selected as a cheaper
diagnostic. No new selector, recipe parameter, constructor path or harness is
released. Preserve the existing full scenario and automatic-wait witness.

B owns only `portal/cmd/workspace-portal/provider_fork_integration_test.go`:
add a small finite classifier beside `runCLI` and its existing synthetic CLI
wiring checks. Use only buffers and process/command facts already available
**after** the CLI and stream copies have joined. The one supported positive
category is `session_runtime_lock_contended`, matched against the complete
already-known CLI error framing and refusal template for the actual fixture-owned
command/slug. Reconstruct the expected bytes from that known template and the
original invocation, not from parsed output. Require the exact known failure
envelope (ordinary exited refusal, empty stdout, complete non-overflow stderr);
otherwise report `unclassified`. B binds the precise newline/framing to the
existing CLI formatter and retained known-template evidence. Never normalize
whitespace, match substrings, guess other error classes or interpolate captured
content into output. Extra output, a different slug/command, truncation or an
unknown process outcome cannot qualify as the exact known refusal.

The classifier returns a fixed category only. It must not emit the slug,
command arguments, raw error, IDs, paths, prompt, provider/authentication data
or payload fragments. Add this fixed observation to the existing failure-only
test logging; preserve the original failure text, process/context facts, fatal
behavior and optional private evidence handoff unchanged. Unknown output remains
unclassified; it does not become an absence/success claim. The category selects
no control flow: no retry, waiting, dispatch, recovery or product policy follows
from it. Success remains silent. No extra reads, RPCs, commands, timers, probes,
stream copies or capture files are needed.

The category establishes only that this new failed CLI invocation returned the
exact known refusal. Duplicate wording does not identify a call site, attempted
mode, FD/inode, holder, legitimacy, native acknowledgement or historical cause.
In particular, source `team add` is fail-fast EX while reader waiting is selected
for `assign`; that difference alone supports no add-wait patch. If output is
unclassified, B reports that exact remaining evidence gap rather than broadening
matching or rerunning blindly. The existing private sink remains unchanged and
available for a separately justified evidence need.

**Minimal quick evidence:** extend the existing `TestManagedProviderForkCLIWiring`
seam to show the exact known command/slug/refusal is classified with original
failure preserved, unknown/canary output is not disclosed, and success emits no
failure classification. Table cases cover another slug/unsupported invocation,
extra prefix/suffix/output, overflow and non-exited/unknown outcomes. Verify the
same one child invocation and original returned failure/private-handoff behavior;
no duplicate native/scheduler emulator. One focused tagged test/compile batch
for this delta is sufficient. Preserve the accepted automatic-wait stage-test
evidence unless those inputs change; do not repeat unrelated lock, Ruby or emitter
checks. B supplies exact diagnostic base/head, sole-file diff, command/result and
retained original-failure reference, and retains cause/fix follow-through.

Keep canonical 107 / workspace d89 / configuration a126 and the original 00f64
diagnostic proofs intact. The successor diagnostic keeps the existing finite
automatic predicate sample, so a later run can discriminate either this earlier
CLI refusal or the automatic wait if reached. Root accepts completed-delta review
after intended commits and quick checks, then separately allocates E's coherent
diagnostic input refresh through the unchanged d48 recipe and existing selected
stock native. No configuration deployment pin iteration is needed. Root alone
releases any one later meaningful full-prefix native run and owns its effects;
this is not an unchanged rerun or native acceptance waiver. Keep all existing
60-second automatic waits, 600-second Go / 660-second guest budgets, internal
8/3/1 assertions and driver-global 3600. The newest failure took 370.73 seconds
in Go before the sampler; watcher duration is a separate measurement. Build
cost remains separate. No run/build/live/pin/lifecycle action is authorized by
this design write, and no product correction is yet established.

### Released private capture of the next diagnostic CLI failure

**Operational preparation brief sufficient; no source/pin/build cycle needed.**
Root selected the existing private driver route instead of the classifier.
Reuse diagnostic DW `00f64bce72e0ab751f1676ced4da9d5f391187a2` and workspace
`4674e1eecf95574cd7428d6f76aae96068b33152`, including its automatic-await witness.
Preserve canonical 107/d89/a126 and all original results. B reports exact restored
00f64 source/index and released ownership; its saved classifier patch is not an
execution input. No new selector, recipe parameter, product behavior or public
diagnostic is selected.

E's retained actual graph supplies these exact inputs, subject to a bounded
availability check during separately allocated preparation:

| Input | Selected path |
| --- | --- |
| Driver | `/nix/store/ygfjjl6ipikb4ldz9y35xnjbnkqria7x-nixos-test-driver-codex-0172-managed-naming/bin/nixos-test-driver` |
| Original config | `/nix/store/53lvvlx0fzjvckxwb1mmr2q8lvyi22za-driverConfiguration.json` |
| Original rendered script | `/nix/store/xwslkb97ph7d30pbr5hg0x5r9g7k60xi-test-script` |
| VM | `/nix/store/apjbsirzsvy1r18j6cvc7jhi08zrqwmx-nixos-vm` |

The retained graph binds these to the current fixture (SHA256
`7df122bf0b791f8839bbd995400796b058aa9d19c167f9ea02f1258f0f0a3e07`,
35717888 bytes) and manifest (SHA256
`e38815c76c307c64c3e886f6482b7d515b23186b9a876348a3182ece52e21b68`,
9809 bytes), package/runtime and stock native through their original references.
Use the existing receipt for full constituent paths; no duplicate inventory or
old-8c artifact substitution. Missing physical inputs are a reported dependency,
not an implicit build or re-evaluation release.

**E preparation ownership:** in a fresh ignored/untracked private session area,
derive a local config whose sole change is `test_script`, pointing to a copy of
the selected original rendered script. Use supported `--config`, not
`--test-script`. Preserve the exact VM, package/source/fixture/manifest, full
selector, arguments, original statements/assertions and cleanup. The local script
adds only a fresh real guest directory owned by fixture eUID 1000, mode 0700;
`MANAGED_PROVIDER_NATIVE_EVIDENCE_DIR` in the **fixture process's** existing
`env -i`; and finally-copy of `cli-failure.json` before guest teardown, on both
normal command return and original exception. Inspect that exact file even if
the fixture reported unavailable: a post-link sync error can leave it present.
Copy errors produce fixed unavailable metadata and preserve the original command
result/exception and ordinary Go-log copy. Do not print or decode raw streams.

Launch preparation uses the exact selected driver outside the Nix builder with
private `--output_directory` and `--no-interactive`. Normal d48 Nix output has
no established private host handoff; putting raw JSON in derivation output would
publish it. Reuse the established conventional direct launcher, umask 077, fresh
real eUID-owned 0700 host directories and 0600 files, no-overwrite guards and
direct private log redirection without tee. Reuse short 0700 runtime storage for
both TMPDIR/XDG_RUNTIME_DIR, actual socket-path byte check (at most 107) and stock
initialization-inclusive 900-second INT / 30-second KILL tail. All original
600-second Go, 660-second guest plus reporting tail, 60-second automatic waits,
internal 8/3/1 assertions and driver-global 3600 remain unchanged. The existing
`copy_from_vm`/`shutil.copy` path uses private host temporary storage; verify the
resulting file's owner/mode and fresh destination, not just its parent directory.
Raw evidence never enters tool/chat stdout, ordinary Nix logs, store/cache,
tracked/published artifacts or monitor payloads.

**Executable/invocation binding:** the unchanged `runCLI` invokes only the
manifest's selected `PackageRoot/bin/dev-session`. The fixed full fixture makes
serial CLI calls; the fresh first-file sink cannot overwrite an earlier failure.
Its schema-1 record contains command label and the exact sanitized failure
metadata also emitted by Go, plus separate joined stdout/stderr. B must match
that record to the same run's complete Go failure/caller/phase and retained
fixture/manifest/executable graph before attributing it. This is sufficient
source/control-flow binding for this diagnostic, not an in-record argv or
executable receipt; no new ordinal/hash protocol is needed. A mismatch or
ambiguous earlier failure is unbound evidence, never assigned to the desired
call by assumption. Handoff runs on every failed label, including unclassified
setup/assignment failures, without relying on the discarded classifier.

**Preflight and result acceptance:** E checks current config/parser binding
without constructing a Driver; exact original script AST after removing only
sink/env/copy additions; syntax/literal argv; sink placement in the fixture
environment; finally-before-teardown and original-exception preservation;
private output/temp/copy modes and no-overwrite; and current artifact references.
Reuse unchanged 4rdc parser/copy and B capture/wiring evidence. Root reviews the
concrete local delta and literal command before any long run. No synthetic VM
or raw-output probe is required for preparation. E returns literal paths/hashes,
availability and preflight evidence promptly, then releases its preparation
ownership. Root separately owns the one monitored execution and effect accounting.

The sink retains separate bounded joined streams, at most 64 KiB combined and
1 MiB JSON, with 0600 first publication while the existing hard context remains
active. Valid start-progress events are already decoded out of stderr. Overflow
produces metadata only; hard expiry, guest loss/SIGKILL, absent file or failed
copy can prevent bytes. No route can guarantee capture through those failures.
Before interpreting output, B checks schema, process/failure match, overflow,
owner/mode and binding privately. Preserve complete raw bytes and hashes without
printing them; report only supported sanitized diagnosis. Joined streams do not
prove inter-stream chronology, native acknowledgement, holder or cleanup.

Stop after one fixture result/failure/deadline. Unavailable, overflow, unbound or
failed-copy evidence is a distinct stopped result, not a reason to retry or fall
back to public output. An ordinary bounded CLI refusal should now retain its
actual bytes regardless of known category; if the fixture reaches the automatic
wait, the existing finite sampler supplies that observation. Prior full-prefix
failures took 370.73 and 440.31 seconds of Go plus VM initialization; no prefix
shortcut is claimed. Preserve exact original exception/exit status. Root joins
and reconciles exact driver/VM/VDE/descendant effects before releasing execution;
normal driver teardown alone is not that proof. Retain private output and roots,
with no automatic deletion/session cleanup/lifecycle action. B owns diagnosis
and fix through resolution; architect handles consequential findings. This brief
releases E preparation only when root allocates it, and performs no build, run,
source/pin/live mutation, activation or merge.

### Released fixture correction: selected-native remote V2 compaction

**Sufficient independent B package; no wire observer prerequisite.** Root accepts
B's selected-source proof of a mock-provider protocol defect. On selected native
06gr, forked rollout reconstruction restores the previous TurnContext model and
compaction hash (`session/mod.rs:1891-1905`, `reconstruction.rs:402-405`,
`turn_context.rs:961`). The source `gpt-5.5` hash 2911 differs from the destination
Blue hash 3000. That difference requires previous-model pre-sampling compaction
even with short history (`session/turn.rs:1719-1789`). Selected OpenAI capability
defaults use remote V2, and its collector requires exactly one Compaction item
(`compact_remote_v2.rs:443-550`). The fixture currently returns only an assistant
message. TokenBudget defaults false and the fixture does not override features;
the selected model manager retains the bundled catalog when `/models` is absent
or fails. These retained source facts establish the required protocol branch;
no additional source hunt is needed.

This establishes an incompatibility to correct, not the historical child's
native acknowledgement or the exact reason for its blocked ledger. The existing
guard counter precedes proxy upstream.Write and remains no acknowledgement.
No product scheduler, admission, grants, recovery, model/catalog selection,
feature flag, timeout or provider-policy change is supported.

**B files and ownership:** the existing managed provider response helper and its
focused tests in `portal/cmd/workspace-portal/naming_runtime_integration_test.go`,
and the explicit focused diagnostic row in
`portal/cmd/workspace-portal/provider_fork_integration_test.go`. B owns the
released source/test/index/commit/evidence window. Preserve canonical
107/d89/a126 and original 00f64 results; record the exact successor diagnostic
base/head/diff. No production source, separate harness, new native API or
`/compact` endpoint belongs to this correction.

Recognize the actual parsed Responses request's **top-level input item** with
type `compaction_trigger` (`protocol/src/models.rs:3893-3907`). Do not match raw
request text, infer compaction from a model name, or treat a nested/string mention
as the trigger. For that branch, use the selected native's existing fixture
shape (`core/tests/suite/compact_remote.rs:299-309`): emit
`response.output_item.done` containing exactly one item
`{"type":"compaction","encrypted_content":"ANNOTATED_V2_COMPACTION_SUMMARY"}`,
then the existing valid `response.completed` framing. This fixed opaque test
value is protocol fixture data, not a claim to encrypt or summarize user input.
Emit no ordinary assistant item in the compaction response. Preserve the normal
and CyberPolicy response branches and their one-shot/control behavior; handling
compaction must not consume an ordinary/cyber turn outcome. Keep actual transport
counters truthful and retain existing semantic assertions rather than silently
changing them to ignore unexpected calls.

Add one explicit `TestManagedProviderForkContinuationDiagnostic` row that calls
the existing `newManagedProviderFork(t)`, `requireCyberFallbackPolicy`, then
`automaticCyberFallback("cross", "codex-lb", "high", 1)`. It reuses real selected
native, ordinary CLI/enrollment, production scheduler/admission/fork/
ContinueFailedTurn, source-child/provider/model/settings/CWD/socket/history
proofs and existing guards/assertions. It omits only the full test's manual,
restart and control prefix; it is an isolated automatic protocol regression.
The original full test/default remains unchanged. A focused pass validates this
protocol path and corrected mock input, not the prior post-prefix scheduler
state or complete manual/reverse/both-automatic acceptance. No fabricated grants,
raw turn/start substitute, copied native IDs, prompt replay or second uncertain
continuation is permitted.

**Quick verification:** use the repository's existing tagged provider/mock test
seam to parse the response for an actual compaction-trigger request and prove
one Compaction item followed by completion, with no assistant item; prove a
mere text/nested mention does not select it; and verify unchanged ordinary and
CyberPolicy outcomes, including that compaction does not consume their control
state. Include representative inherited-history input without logging payloads.
Compile the new diagnostic row with the existing native-test tag, but do not
execute it in the quick batch. B selects exact existing/new synthetic test names
for one focused Nix readonly batch; no old 0.163 native test or unrelated lock,
Ruby, model or scheduler suite is repeated. Retain the successful source-scope
evidence that is unchanged. Report the exact commands, result, changed range
and selected-source protocol anchors for review.

Keep the existing 00f64 finite predicate witness and private CLI capture route.
The small already-settled addition may retain destination `Reason` and
`Pending.ResultTurn`, and the composite error returned by the existing child
ReadTurnState call, from **already returned** values. If included, freeze them
with the same actual evaluation; serialize only on failure to a bounded private
first-file artifact using the existing eUID/0700-directory/0600-writer helper and
hard-tail ownership. No raw IDs/errors go to Go logs, stdout, store/cache,
monitor or published artifacts. Unknown, absent, unobserved, overflow and expired
capture remain distinct. No extra Store/RPC/database read is permitted; the
fixture has no actual submission-DB snapshot to claim. Label the child error as
the composite call's return, not a guessed inner RPC. This small addition must
not delay the independent compaction repair. Actual CW method-return observation
or a proxy response hook remains a later scoped decision only if a concrete
result needs it; neither is a release or acceptance prerequisite here.

After intended changes, quick checks and root-accepted independent review, E may
compose the truthful new diagnostic graph from B's exact head under a separately
allocated window. Preserve unchanged stock native/CW and recipe d48. The existing
external private driver route may select the new **literal test name** in its
local script cases while preserving the original full recipe/default; do not
introduce a generalized selector or new recipe/host pin. E must show that bounded
selection delta and existing private CLI/failure-file copy-before-teardown against
the newly selected config/script/fixture/manifest/VM/driver. Root separately owns
the one focused run's cost and effects. Expect tens of seconds of fixture work,
with build and full VM startup costs separate, without promising an exact timing.
Keep 600 Go / 660 guest plus reporting tail, automatic 60, internal 8/3/1,
global 3600 and initialization-inclusive 900 INT / 30 KILL limits unchanged.
Stop on one result/failure/deadline without automatic retry; retain unavailable
evidence honestly. B diagnoses the result and owns supported fixes through
resolution; architect retains consequential contract decisions. Full original
native acceptance remains mandatory afterward. This design write performs no
source edit, test, build, native/live operation, activation, merge or lifecycle
action.

### Focused automatic result and narrow fixture teardown correction

B reports the isolated automatic-cross body passed its source/child, provider,
model/effort, history, native-receipt and count assertions, including the final
single-accepted-continuation marker. The overall run failed at provider-unit
disable during fixture teardown. Root separately reconciled VM effects. Preserve
those distinct scopes: the focused body passed, the test did not, and full native
acceptance remains required. Neither the absent compaction-error marker nor the
body pass retrospectively identifies the earlier blocked reason or native reply.

**Sufficient narrow correction proposal for root allocation to B:** change only
the existing fixture `close()` provider-unit disable in
`portal/cmd/workspace-portal/provider_fork_integration_test.go` to
`systemctl --user disable --no-reload` for the same owned unit. It occurs after
the existing stop/join sequence and before owned unit-file removal and the
already-existing explicit final `daemon-reload`. Disabling without an implicit
reload batches those unit-definition changes under that final reload. Preserve
the stop/join ownership checks, unit-file removal boundary, final reload, all
failure assertions and existing command deadline. Do not ignore disable errors,
increase timeouts, alter service lifecycle outside this disposable fixture or
introduce a second cleanup mechanism. No product behavior changes.

On disable failure, retain the original generic cleanup failure and append only
the existing `managedSmokeFailureText(err)` sanitized process/context facts to
its diagnostic. The command helper currently discards stderr and the close path
also discards its returned fixed process facts. These facts suffice for public
logs, but root requires private retention of the actual disable refusal before
the next full run; the bounded extension below supersedes the earlier process-
facts-only proposal. Do not add systemctl probes or a wider observer. Confirm the
existing sanitizer's fixed-category contract for this error path; arbitrary
error text must not enter the Go log. The past failure's actual exit/deadline
class is unavailable, so this correction must not be described as a proven
timeout fix.

B should use the existing teardown/command test seam for one focused quick
batch: verify successful disable without implicit reload still reaches owned
unit-file removal and the sole final explicit reload; inject a disable failure
and verify it remains a failing/unaccounted outcome with sanitized process facts,
without leaking a canary error or claiming cleanup success. Preserve the existing
final-reload failure behavior. B identified no injectable final-teardown seam;
the accepted smallest extraction is one method receiving the existing query
signature, containing only disable, owned unit-file removal and final reload.
`close()` calls it once with the real command function and retains its existing
`t.Error`/return boundary, followed by root removal only on success. Tests use
real disposable owned files and a fake query: disable failure preserves files
and skips reload, while final-reload failure remains a failure after removals.
Do not extract prior stop/join logic or root removal. Compile the native-tagged fixture.
Unchanged automatic-body, lock and Ruby checks need no repeat.

B owns the correction, quick evidence and reviewable source range after root
allocation. Root accepts the intended committed delta and independent review;
E then binds truthful final inputs through its normal allocated stream. The next
meaningful long run is the required original full manual/reverse/both-automatic
acceptance, retaining current private failure capture, budgets, assertions and
effect accounting. Do not repeat the successful isolated body solely to verify
command arguments. This design adds no execution, cleanup, source mutation,
activation, merge or session lifecycle authority for the architect.

### Released private evidence extension for owned provider disable

**Sufficient B extension; required before the next full-run release.** Reuse the
same cleanup command, process owner and private-file path facilities. B's retained
source establishes that `managedSmokeRun` owns the sole `command.Run`/Wait and
stream join, but overwrites stderr with `io.Discard`. Its caller cannot recover
those discarded bytes. The two test files already in scope are sufficient:
`naming_runtime_integration_test.go` for the small internal capture variant and
`provider_fork_integration_test.go` for disable-only selection, private handoff
and the accepted final-teardown extraction. No production hook is needed.

Factor the existing `managedSmokeRun` body into an internal optional-output
variant; the existing signature calls it with nil and retains identical behavior.
Only a non-nil capture installs separate bounded stdout/stderr collection using
the existing `managedSmokeOutput`. Freeze both streams, overflow and process/
context facts after the **same** Run/Wait has joined its writers. Preserve
WaitDelay 2 seconds, original pre-run context check, stdout-based command result
and all existing return/error semantics. Diagnostic stderr overflow does not
turn a successful command into failure. An unstarted command or unobserved
output must not be presented as a completed command with empty streams.

Likewise retain the existing `providerForkSystemctl` query signature and its
literal `/run/current-system/sw/bin/systemctl --user` command construction and
six-second child context. A small internal optional-output variant supplies the
capture; the old wrapper passes nil. The cleanup query closure selects capture
only for `disable --no-reload` of the exact fixture-owned provider unit. Final
`daemon-reload` and all other callers retain the old path. No second command,
new process Wait owner, query, timer, retry or change to cleanup ordering is
introduced. The existing background-parent cleanup deadline is unchanged;
`f.hard` gates evidence publication only and must not extend or replace it.

On that disable failure only, write a distinct fresh `provider-disable.json`
using the existing `providerForkWriteFirstPrivate` and validated evidence
directory. Schema 1 / phase `provider_unit_disable_joined_output` identifies the
actual operation, with its literal systemctl executable, actual argument vector
including the owned unit, original sanitized process/context metadata, output
status and separate joined byte streams. These raw invocation fields stay
private. This is systemctl invocation/control-flow binding, not a dev-session
record or executable-inode attestation. B must match the record to the same
run's fixture/manifest/selected graph and cleanup failure before interpreting it.
No observation may imply the command reached systemd when it never started.

Use the existing per-stream 64-KiB bounds and retain complete bytes only if
neither stream overflowed and their combined size is at most 64 KiB. Otherwise
write fixed metadata with unavailable-overflow status and omit both streams.
JSON remains at most the existing 1-MiB limit. Require the existing absolute real
eUID-owned 0700 directory, original active hard context and first-publication
0600/no-overwrite rules. On success, publish nothing. Capture/publication errors
never replace the original disable failure, turn it into success, or trigger
another command. Log only the existing safe process facts and fixed evidence
availability. Raw stdout/stderr, unit/argv and arbitrary errors never enter chat,
tool stdout, Go/Nix logs, store/cache, monitor or tracked/published artifacts.

E's existing external-driver local script gains only this fixed filename in its
private finally-copy before guest teardown, on return and exception. Inspect
actual file presence independently of the fixture's availability label, since a
post-link sync error can leave a file. Preserve fresh host eUID0700/0600 ownership,
no overwrite, original exception/exit result and existing CLI/other failure-file
copyout. Do not copy raw data into the normal Nix derivation. E verifies the
literal path/copy/owner-mode delta with its current selected config/script inputs;
no new driver, service or selector. Hard expiry, unavailable publication,
overflow, guest loss or copy failure remain distinct stopped evidence outcomes,
not grounds for an automatic rerun. Ordinary bounded unknown disable refusals
are retained without depending on an error classifier.

**One meaningful quick batch:** exercise the accepted exact final-teardown
method with disposable owned unit files and fake query to prove disable batching,
successful removal then sole final reload, failed disable retaining files/no
reload, and failed final reload after removal. Through the existing command
subprocess seam, emit an unknown stdout/stderr refusal and verify the optional
capture preserves its joined bytes and actual invocation/process binding privately
while the original returned failure and sanitized log remain unchanged. Cover
typed and opaque error sanitization, overflow metadata without streams, missing/
expired sink and existing-file no-overwrite, and successful disable with no
capture publication. Check nil-capture callers retain their old result semantics;
do not rerun unrelated suites. These checks use no live systemctl/unit, native
probe or VM. Compile the native-tagged fixture and return exact source/check
evidence for the completed delta.

B owns source, quick checks, commits and resulting diagnosis/fix; root accepts
review and allocates E's coherent final inputs/local copy preparation. The next
long check remains required full original acceptance, not another isolated-body
run. Its release requires this capture and copyout boundary to be prepared and
reviewed with truthful identities. Preserve all prior evidence and budgets,
ordinary failure assertions and root's execution/effect reconciliation authority.
Neither the batching correction nor this capture attributes the previous disable
failure to a timeout. No live cleanup, activation, merge, profile or session
lifecycle action is authorized by this design write.

### Team-add admission against background shared observers

**Bounded consequential proposal for root allocation to B.** The new full-run
private CLI record proves that automatic-cross setup `team add` returned the
exact runtime-lock refusal with active context after the manual/reverse/member
prefix. It does not identify a holder or lock mode. B's current source trace
establishes a reachable conflict: retry observation visits active sessions and
takes runtime SH before loading a possibly absent/unenrolled retry ledger, while
ordinary `team add` attempts runtime EX without the reader-wait option already
used by `assign`. No historical-holder attribution is needed to test that
specific admission contract, and none is claimed here.

The smallest candidate is to include `add` in the existing `wait_for_readers`
selection at `Runner#team` (`libexec/dev-session:2365`), leaving the underlying
lock algorithm and observer unchanged. After failed EX|NB, the existing SH|NB
probe permits waiting for EX when shared access is available; an existing EX
holder refuses that probe. Those are separate, non-atomic attempts, so do not
promise a writer cannot arrive during an upgrade. This reuses the established
policy rather than adding wait-all, command retry or an unlocked no-ledger
observer shortcut. Avoid changing observer load/admission order merely to remove
one potential reader; that would require a separate race/authority analysis and
would not address other legitimate shared readers.

B's retained source shows successful EX acquisition precedes backend/provider
admission revalidation, tmux selection, conflicting-lifecycle/work-directory
checks, fresh creation readiness, any supplied expected-root check, and a fresh
manifest load in `invoke_team_command`. Preserve that entire order. Before
claiming the add extension safe, B should inspect only the actual Go add dispatch
path for its fresh roster/capacity/identity checks and native-effect boundary;
those details are not proved by the retained Ruby trace. A concrete stale-input
or lock-order contradiction returns to architect/root before changing the
contract. Do not invent a new validation gate or generalized lock audit.

**Owner/files:** B, after root allocation, owns the single caller-policy change
in `libexec/dev-session` and focused cases in the existing Ruby team test seam,
preferably `test/dev_session/team_mcp_binding_test.rb` beside the assign cases.
First establish current behavior with the actual `Runner#team(action: 'add')`
and the same disposable lock inode. Then verify the proposed behavior using
controlled ownership/release, not a native VM or sleeps: a real shared holder
prevents forwarding until release, after which exactly one portal team-add
dispatch retains the original arguments; a real exclusive holder still causes
immediate refusal and zero dispatch; a supported identity/creation/lifecycle
change while waiting is rechecked and refuses before dispatch. Use real
validation with the existing terminal command-capture seam. A captured dispatch
is not proof that native member creation succeeded. Join every controlled worker
and release only owned test handles through the existing test cleanup.

Run one focused Nix Ruby batch for those changed add cases and directly affected
reader-wait behavior, using existing test bounds. No new production deadline is
introduced: the general CLI's blocking reader wait has its existing semantics,
and the native fixture retains its 210-second call envelope within its original
hard deadline. Do not increase either or synthesize a retry after a refused add.
Existing effect, creation, provider-grant, lifecycle and unknown-outcome fences
remain unchanged; no schema, migration or native protocol change is involved.

Report the controlled proof, targeted Go-dispatch finding, exact patch/check
evidence and causal limit before root accepts the correction. If evidence
supports the extension, normal final source/pin/history handling and independent
review precede the required full native manual/reverse/both-automatic acceptance.
Retain the existing private CLI and cleanup captures for a new refusal. A later
exclusive-writer refusal remains legitimate under this policy and requires its
own observed cause; do not broaden waiting from a failed run. If the proposed
contract fails the controlled checks, preserve the finding and return the
concrete gap instead of choosing the observer shortcut speculatively. This
proposal performs no source edit, check, native run or live action and grants no
activation, merge or lifecycle authority.

### Priority package: reporting, monitor inventory and session-lock continuity

**Sufficient bounded investigation/check package for A0, under root allocation.**
The current operator observations establish three distinct failures: reporting
rejects current saved members, monitor caller inventory fails before submission,
and ordinary same-session CLI communication sometimes refuses or waits for
runtime admission. A point-in-time owner sample found portal shared readers;
it does not establish a historical exclusive holder or identify each reader's
operation. The team-roster lock was not held at that observation. Do not collapse
these facts into an assumed single cause. No rejected monitor start registered
an operation; do not launch a fallback watcher to compensate for that refusal.

A0 owns the bounded combined diagnosis and any subsequently released fix.
Architect owns consequential contracts; root owns current command joins,
scope/review/execution and live authority. B's canonical fast-forward/evidence
window is independent and remains exclusive. D owns frontend UI, C provider
reset-data discovery, E deployed-generation/input evidence. A0 reads the current
selected package/source and reported caller context without changing team
identity, adopting a roster, rewriting provider bindings or touching live state.
Use only already-authorized exact operator evidence; keep private/foreign details
out of this generic tracked brief. Root's UI hold, no merge and no release remain.

**First source boundaries:** report resolution in
`portal/cmd/workspace-portal/team_mcp.go` and
`portal/internal/teamruntime/reporting.go`; monitor caller resolution in
`portal/cmd/workspace-portal/{monitor_mcp.go,monitor.go}` and
`portal/internal/monitoroperation/authority.go`; their shared inventory/binding
reader only where the actual error leads. Verify the actual installed reporting
helper executable/package and native caller metadata against the selected
generation and saved original-to-current provider binding. A saved ready roster
alone does not prove that the executing helper resolves the current native child.
Distinguish inventory parse/compatibility failure, stale executable/generation,
ambiguous or stale caller, and actual inactive member. Preserve valid mixed
manifest 6/7 and provider-bound identities; malformed or contradictory state
must still refuse. Do not silently skip an inventory error to accept a caller.

**Lock boundary:** A0 maps only the actual portal readers involved in the report/
monitor/team paths to `portal/internal/session/authority.go`, the owning web
handler or background retry reader, and `libexec/dev-session` admission. Identify
where each SH file opens, which work remains protected, and all close/cancel/error
paths. Establish whether the observed wait is a leaked reader, unnecessarily
long critical section, lock-order cycle, ordinary bounded contention or a
selected-helper mismatch. Use a deterministic reproduction through the actual
owning portal consumer and CLI admission; an artificial bare shared lock alone
does not identify the real consumer defect.

Preserve these invariants in any proposed fix:

- Runtime/team ownership still covers required identity, native-effect, journal
  and projection work. Moving work outside a lock requires a fresh protected
  validation/CAS at its effect boundary; do not simply unlock early.
- Preserve the established runtime-before-team ordering for combined provider
  work and never hold provider `request.lock` while waiting for runtime/team
  ownership or a synchronous callback that needs that request lock. Investigate
  an actual conflicting path before changing an order globally.
- A reader must close its exact handle on success, error and cancellation.
  Unrelated long waits, streaming lifetime or agent completion must not retain
  runtime ownership unless an explicit correctness requirement proves it needed.
  Multiple SH holders and a queued writer must be exercised with real consumers.
- Existing assign/add reader-probe semantics are non-atomic and preserve initial
  writer refusal. Do not turn every contention into wait-all, add command retries,
  raise deadlines or remove background observations to make symptoms disappear.
  After legitimate readers finish/cancel, the controlled queued writer must make
  progress within its original budget and revalidate current authority.
- Commands waiting across generation changes retain superseded-generation
  refusal. Current caller resolution may follow a proved binding; it may not
  invent metadata, substitute another member or reconstruct revoked grants.
  Preserve original request IDs and distinguish confirmed pre-submission refusal
  from unknown delivery. Never create a second monitor operation for an uncertain
  first request or hide runtime-CI errors behind a native fallback.

**Bounded checks/evidence:** existing reporting/monitor tests must exercise the
real resolver with current bound lead/member children, valid mixed manifests,
stale generation/caller, malformed inventory and ambiguous identity. Prove zero
monitor registration/native launch on failed inventory and exact original owner
on retained operations. For the identified lock path, drive actual handler/
background-reader acquisition and cancellation/error/normal completion against
one same-inode CLI writer; cover overlapping readers, the real queue ordering,
post-wait identity/generation drift and no duplicate effect. These use disposable
state and fake native endpoints through existing seams, not live session probes,
sleep-based timing or a generic lock framework. One focused related Go/Ruby
batch follows a concrete source finding. Root accepts the specific fix/file
window before product mutation; D/C files must not be edited concurrently.

The first milestone is an exact underlying inventory/caller error and an owned
reader-lifetime/ordering explanation, with the smallest correction and regression
seam. Stop broadening once that boundary is established. No full native rerun is
implied; review and changed-input risk determine later checks. If selected
`configure_user_services` leaves an old provider worker across activation, assess
only that demonstrated service-generation path using E's retained evidence:
which selected package a resumed worker executes, the ordinary supported update
mechanism, and preservation of the same accepted operation/evidence. Do not
generalize into a service audit, restart a live unit, resubmit a provider request
or change receipts. A service-generation correction needs its own concrete
source/file boundary and root allocation before edits.

### Reset-data decision for the independent mixed-provider UI

C's bounded discovery establishes that the existing provider-specific
`GET /api/codex-limits?provider=ID` already projects reset credits intact. Pinned
CW `AccountRateLimits.ResetCredits` carries authoritative `availableCount` and a
possibly incomplete/unavailable credits list with status/type and optional
expiry. Nil snapshot differs from a reported zero. Spend credits are a separate
value. Existing details use eligible `available` / `codexRateLimits` entries and
expiry timestamps in seconds. Load-balancer quota reset times describe quota
windows, not banked reset-credit expiry, and cannot be relabeled as reset credits.

Prefer consuming this existing provider-specific limits result through the
existing provider UI/adapter refresh, deduplicated by actual provider ID, rather
than extending CW `ProviderMetrics` merely because its scoped projection drops
reset data. C does not need a backend patch on these facts. D must retain the
common UI's capability boundary: Codex-specific fetching/translation stays in its
existing adapter/provider component; absent reset capability produces truthful
unavailable state, not backend-name branches or invented zeros in shared UI.
No new polling loop, model request, provider probe or endpoint is needed. If D
finds that the actual component interface cannot consume this existing result
without breaking backend-neutral structure, return that exact interface gap
before allocating a cross-project metrics change.

Display the authoritative count alongside spend credits, including reported
zero. An unavailable snapshot is explicitly unavailable. Earliest expiry may be
shown only from eligible reset-credit data and must not imply the supplied list
is complete when it is not; C's final generated-schema semantics settle whether
the available-count/list relationship permits a definitive earliest deadline or
only the earliest **known** deadline. Do not derive count or expiry from usage
percent, quota-window reset or credit balance. The UI formatting, accessible
urgency treatment and actual provider-card refresh contract are D's next bounded
findings; this data decision is independent of reporting repair and does not
authorize backend mutation.

### A0 correction release: unavailable startup observation must not occupy runtime EX

**Sufficient independent implementation brief, root allocates A0's window.**
A0 established that retained helper schema rejection and runtime contention have
different concrete boundaries. The selected portal startup loop retries current
lead reconciliation every two seconds with a ten-second attempt context.
`portal/internal/web/server.go:801` acquires runtime EX before the full,
self-locking `ObserveRetained` at line 843. An unavailable observation can
therefore occupy EX for the attempt and repeat. Actual samples establish real
readers and writers, not attribution of an individual descriptor to this method
or a leaked SH owner. Existing add/assign shared-reader waiting already exists;
its refusal of an existing EX writer remains required.

The smallest correction is an observation preflight before runtime EX, followed
by the **unchanged protected reconciliation** when the preflight succeeds.
Resolve the exact candidate through the existing current-profile, backend,
origin/readiness, lifecycle/recovery and receipt checks needed by that observation;
run its existing self-locking retained observation without runtime ownership.
Close its team operation ownership before attempting runtime EX. An error,
unknown activity or cancellation returns through the existing attempt result;
it must not acquire runtime EX or call native reconciliation. Use the same
attempt context and existing retry cadence. Do not retain runtime or team locks
across the loop's retry timer.

A positive preflight is only a reason to try the existing locked path. Keep the
final runtime EX, repeated observation, final team operation lock and all fresh
manifest/profile/authority/tmux/binding/native/recovery/policy checks through the
existing native reconciliation and completion callback. Do not cache a positive
observation, convert it into a new receipt, move native effects outside ownership,
or substitute a stale roster for the final load. This deliberately repeats the
read-only observation on a successful startup attempt: it avoids inventing an
observation-generation token or weakening final validation. If the existing
observer has a concrete mutation that prevents this preflight use, A0 returns
that exact boundary before changing it; no generalized observer rewrite is
allocated. Existing ordinary-retained handling stays unchanged unless the same
required preflight can be reused without changing its semantics.

**Owner/files/checks:** A0 owns `portal/internal/web/server.go` and its nearest
existing startup/current-lead reconciliation tests. Factor only enough existing
candidate/observation preparation to avoid inconsistent validation. No frontend,
provider retry policy, Ruby lock algorithm, schema, timer or service changes.
Use the real reconciliation entry with disposable session authority and the
existing fake observer/native seam. A blocked or unavailable preflight must allow
an independent same-inode EX admission while observation is pending, then return
without native mutation/completion. Test normal completion and cancellation,
and show final native mutation still owns runtime/team locks. A controlled change
of candidate route/profile/readiness between preflight and final acquisition
must be caught by the final checks. Existing EX-writer-refusal and reader-wait
checks remain applicable; do not repeat unrelated native acceptance. One focused
Go batch covers these changed paths; A0 owns exact selector, results, commit and
follow-through. Root owns independent review and any subsequent runtime canary.

**Separate helper recovery boundary:** A0 proved the running retained helper
decodes newer manifest/binding/authority data before selected-package CLI
dispatch. A future parser or forwarding patch cannot update that process.
Preserve strict current inventory and original native caller metadata; never
accept an arbitrary tool-supplied member, skip malformed inventory, downgrade
state, adopt a roster or rewrite a binding. Current recovery requires an exact
supported MCP refresh/reload entry that recreates the helper with the selected
package while preserving the native server and conversation, or a separately
recorded selected public-CLI route with its actual identity semantics. A0 owns
only that bounded remaining entry proof; root owns its live disposition. No
native-server restart, helper signal, service action or invented refresh request
is authorized here. New forwarding and current recovery must be reported as
separate effects. Failed inventory still means zero monitor submission; any
later canary reuses the original rejected request identity and verifies durable
runtime-CI ownership without starting a second watcher.

Root has accepted F5's final response: correct child delivery and an idle/empty
queue were proved, but the caller/reporting blocker prevented CPU measurement.
F5's package is explicitly parked on that blocker; there is no replay, wake,
profiling or member-setting change. B's dispatch investigation is complete.
Root allocated the remaining CPU work once to B under `a07af011`, with delivery
confirmed. B owns short actual process measurements, the evidenced CPU cause,
the smallest optimization proposal and measured acceptance. Architect records
the sufficient correction brief before product edits; root sequences any overlap
with A0's server files. No further queue investigation or duplicate CPU owner is
needed. A0 and D implementation/checks proceed independently of CPU measurement,
packaging and the unresolved old-helper recovery entry.

### Final reset-credit presentation contract

C's generated/native schema finding settles the remaining detail uncertainty:
`availableCount` is authoritative, `credits: null` means details unavailable,
and a populated or empty details list does not override the count. The list can
be capped. Timestamps are Unix seconds; null per-credit expiry means that credit
does not expire, not that all details are missing. Eligible available
`codexRateLimits` rows support an **earliest reported** expiry only; the API has
no bucket-wide earliest-expiry or completeness guarantee. Do not infer list
completeness merely because its length equals the count.

Render the count beside credits whenever the reset snapshot is available,
including `0 resets`. If a known eligible finite expiry exists, qualify its
compact time as reported in visible text or an unambiguous accessible label and
details; never claim it is the global earliest expiry. Urgency color can describe
that reported expiring credit, with the same qualification, not an asserted
deadline for the entire reset balance. Missing/partial details have neutral
unknown completeness, and a count-only snapshot remains useful without an
invented expiry. Preserve the existing spend-credit and quota-window semantics.
This remains a D frontend package over the existing provider-ID cache/API; C's
read-only packet is complete and no C/CW backend patch is required on these facts.

### D frontend release: independent worker settings and provider cards

**Sufficient frontend implementation brief; root allocates D's source window
after A0's branch initialization on canonical c94.** D's read-only findings in
`package-D-evidence.md` establish the existing popup, operation renderer,
provider catalog, limits cache and browser seams. This package is independent
of A0's helper/reconciliation correction. C's reset discovery is complete; no
backend or CW change is needed for the presentation selected here.

**Two independent submits.** In `static/app.js:createSettingsPopup`, retain one
dialog and the established controls/feedback, but give Provider and
Model/reasoning separate submit buttons and separate dirty/in-flight state.
Provider selection never replaces the model draft's confirmed-provider catalog.
The model submit calls only the existing settings operation with model/effort;
it must not call worker-provider, session-provider, inheritance/default or fork
mutation, even when a different provider is merely selected in the other draft.
Provider submit calls only the existing exact-worker provider operation, omitting
model and reasoning overrides entirely. Its existing server mapping/preservation
contract determines the result; do not imply that changing provider can never
change the model required by the destination. Never follow it automatically with
a model-settings write.

Serialize real mutations through the dialog's existing busy/operation ownership:
an uncertain or pending provider result prevents a model write against an
unconfirmed route. Draft independence does not grant concurrent writes. Retain
exact original worker/target identity, request ID, generation/stale-read guards,
pending recovery and confirmed-applied requirements. Reopening or switching
workers must retire obsolete UI reads and preserve uncertain operation ownership.
After confirmed provider completion, refresh the actual settings/catalog through
the existing read cycle; any invalid draft needs explicit user correction and
submission. Preserve current settings-only uncertain-save reconciliation and
ordinary error handling. Any provider error remains eligible for an explicit
manual provider switch under the existing backend contract.

**One provider progress surface.** Reuse
`static/codex-providers.js:renderProviderOperation` for a worker's matching
catalog operation. Require its exact operation ID, session and worker scope to
match the accepted worker request before showing stage/count/elapsed data.
Unrelated global/sibling operations must not decorate that worker's popup. When
only the scoped receipt is available, show its existing truthful status once;
do not manufacture stages/counts or add polling. Remove duplicate waiting text
from settings notices while this provider surface owns it. Model-save feedback
remains its own normal inline message. Closing a dialog is not cancellation or
proof of completion. Reuse existing progress accessibility and confirmation.

**Provider cards use the existing configured catalog.** Show one card per
distinct configured `providerView.providers` ID in catalog order, with the
existing provider label; clicking the card opens the current provider-details
component for that exact ID. This is explicitly a list of configured providers,
not an asserted inventory of ready workers' effective routes. Mark a confirmed
session default or selected-worker provider only when existing exact reads prove
it. `workerOverrides` is not a provider-ID inventory. Preserve the mixed-team
notice and original-to-current worker bindings; do not guess a worker's provider
from its model or assume the entire team uses the default. Showing the configured
cards covers mixed teams without a new roster/usage endpoint. If root requires
an in-use-only filter, that is a distinct missing backend projection; do not
silently infer it in JavaScript.

Keep raw Codex limits fetching/translation inside the existing native provider
component/adapter registration. Shared backend-neutral controls remain capability
driven, and other adapters retain their supported provider UI and explicit
unavailable state. Fetch each card/details snapshot from the existing
provider-ID API using the current refresh owner and its keyed/cache-coalesced
reads. Deduplicate IDs, retire stale responses on identity/generation changes,
and preserve last-good/stale feedback. Do not start per-card interval loops,
model requests, probes, new API endpoints or parallel provider forms. A card's
click, details, credits and resets must all retain the same provider ID; changing
selected worker cannot relabel a different account's cached values.

**Compact values and resets.** Put a concise usage value in each provider card's
title/compact tab label, while keeping details one click away. For returned
percentage windows, use the lowest known remaining percentage and identify the
window in the accessible label/details. Clamp only for display and reject
non-finite/missing values. For a provider with remaining-unit quotas, use its
actual quantity/unit; use a percent only if that same quota supplies a compatible
total. Do not compare unlike units or convert spend credits into usage percent.
Use the existing warning/error color tokens consistently: known remaining
percentage <=20% warns, <=10% is critical, with the value and text available
without color. Missing usage is unavailable, not zero or a green healthy state;
stale data retains its stale label and must not imply a fresh reading.

Render the final reset-credit contract above beside spend credits, including
zero. An available snapshot with missing details still shows its authoritative
count. Finite eligible expiry uses a compact duration plus an explicit
earliest-reported qualification in the visible/accessible presentation; details
show the actual date and partial-data caveat. Use the same warning/error tokens
for a reported expiry within seven days / one day respectively, with expired
reported entries explicitly expired. This color describes reported credit data,
not a proved deadline for the whole count. Null per-credit expiry is nonexpiring;
unknown capability/data is unavailable. Do not change reset redemption,
confirmation, account verification or mutation semantics to implement a summary.

**Owned files and checks.** D owns existing
`portal/internal/web/static/{app.js,codex-providers.js,style.css}`,
`templates/{session.html,index.html}` as needed, the existing provider/read-cycle
Node cases and Team/limits/reset browser fixtures, plus owning worker/provider
documentation. No Go backend, Ruby, CW, service or pin file belongs to this
package. A0 owns `server.go`/startup tests, B's canonical adoption is complete,
C owns no backend edit and E owns later composition evidence. Root sequences
shared index/commits; do not stage peers' paths. Root's context-owning writing
pass precedes commit of user-visible copy, then independent final review.

Use the repository Nix environment for the declared Node syntax/provider/read-
cycle checks, including `node --check internal/web/static/app.js`,
`node --check internal/web/static/codex-providers.js`, and the existing
`codex_providers_browser_test.cjs` / `read_cycle_browser_test.cjs` selectors.
Extend the existing actual-popup browser fixture and limits/reset seams rather
than a new UI harness. Quick cases must assert endpoint calls and omissions for
both submits with both drafts dirty; exact request/worker/generation isolation;
pending, uncertain, stale, unsupported and error states; exactly one waiting
surface; matching/unrelated progress; distinct card IDs and out-of-order limits
reads; zero/unknown/count-only/partial/nonexpiring resets; and usage/expiry
threshold boundaries. Tests must preserve reset-action guards and prove no
provider/model mutation merely from switching cards or viewing details.

After committed quick PASS and independent review, root allocates the existing
bounded Chromium batch for keyboard/focus, desktop/mobile layout, the two real
popup actions, card/detail identity and compact accessible summaries. Synthetic
browser API outcomes prove UI behavior, not a native fork, live account grant,
deployment or paid-provider result. Preserve accepted native/recovery evidence;
no full native rerun is implied by these frontend inputs. Compatible optional
API data stays unchanged, so there is no migration or persisted-state rollback.
Root retains UI deployment hold, machine retention, no merge/no release and all
live actions. D owns implementation, quick evidence, technical docs, commit and
follow-through; return only a concrete interface contradiction before widening.

### Current retained helper refresh limit

A0's retained selected-native fact identifies `config/mcpServer/reload` as a
global reload over loaded threads, with omitted parameters and an empty-object
response. It preserves session configuration layers/overrides. Current helper
registration still names the retained executable; reload alone does not prove a
selected-package helper. No live RPC has been sent. The subsequent bounded
source/immutable-contract disposition below resolves this gap: the existing
registration cannot be hot-rebound through those interfaces while preserving
active/subscribed threads. Root owns the actual ordinary registration cutover;
no caller/roster rewrite or speculative reload is a recovery substitute.

### B CPU attribution: one bounded userspace profile

**Sufficient profiling/check brief; root owns tool cost and execution release.**
B's two short real process samples establish sustained portal user CPU near
four logical CPUs during the observed live workload. Native-server CPU was
measured separately; no child-process double count is supported. Logical read
volume is not evidence of physical disk load or a particular caller. Neither
the samples nor A0's separate reconciliation finding identify the CPU hot path.
The workspace was not declared idle. B remains the sole CPU diagnosis/correction
owner; A0's `server.go`/startup-test files remain separately owned.

Prefer the standard Linux `perf` userspace sampling tool as an ephemeral exact
package, using the existing host/pinned Nix package route. Root/B resolves a
compatible already-built or substitutable perf closure and its actual binary
before execution. This does not install a user profile, change system inputs,
restart services or require a kernel module. Tool/kernel event compatibility is
an execution fact; a matching kernel-version build is not presumed necessary
for a basic software event. Do not start a kernel build, make an unbounded tool
build, change perf sysctls or add a pprof endpoint to obtain this sample. If the
closure is unavailable at the accepted cost, return that concrete tool gap.

Immediately before attachment, B revalidates the retained portal PID, start
ticks, executable and process role using the existing rootSSH route. Stop on
identity drift; do not silently attach a reused PID or replace the target with
the native server. Use a fresh private 0700 directory, umask 077 and new 0600
outputs, verified ignored/untracked. The bounded command shape is:

```text
<exact-perf> record --no-buildid-cache --no-inherit \
  -e cpu-clock:u -F 49 --call-graph fp -p <revalidated-portal-pid> \
  -o <fresh-private-directory>/portal.data -- sleep 10
```

The PID attachment covers its existing threads; no inheritance avoids following
subsequent children/new threads, a limitation to report. Use user-mode software
CPU-clock samples and frame-pointer stacks; avoid system-wide/kernel sampling,
DWARF raw-stack dumps, tracing request payloads and recording other processes.
Do not generate workload or suspend/signal the portal. The ten-second sleep
bounds the recording; any outer launch guard or interruption must target only
the owned profiler, not its attached process. Preserve profiler exit/lost-sample
facts and the process identity after collection. This is one profile, not a
sampling loop or an automatic retry on an unhelpful result.

Keep perf data, tool diagnostics, addresses, symbols/path reports and exact
binary-binding notes private. Disable shared build-ID-cache writes. Offline
`perf report`/standard Go symbol tools may use the exact sampled executable;
check available symbols/frame quality rather than promising full Go stacks from
a stripped package. Do not rebuild or deploy a different binary and call its
addresses equivalent. A private self-sample report identifies hot leaf symbols;
an inclusive call-chain view can attribute them to callers when unwind quality
permits. Missing symbols, unknown frames, lost samples or unavailable events
remain explicit limits, not a reason to infer a cache/lock/GC cause.

Stop when the result establishes a bounded source path and its CPU contribution,
or when the capture/symbol limitation prevents that conclusion. Report only the
sanitized hot-path/call-chain summary, sample quality, exact process/tool/input
binding and observed workload scope. B then traces that implicated source path
and proposes the smallest correction with a meaningful quick regression and
comparable before/after process measurement. No cache, throttle, reduced polling,
observer suppression or product edit is justified by aggregate CPU alone.
Architect records that correction brief before edits; root resolves any A0 file
overlap and owns later review/deployment/measurement release. A0 and D checks
continue independently. No profile, tool acquisition or live action has been
performed by recording this brief.

### Monitor/helper recovery: reader compatibility and ordinary registration cutover

**Sufficient narrow correction brief, root allocates an implementer/window.**
A0's completed diagnosis remains the authority for the old helper's false
inactive-member/inventory rejection. Architect's additional reads cover only
the pinned native reconfiguration interfaces, the host's public recovery path
and immutable package contracts. No live query, RPC, reload, service action,
profile selection or source/check mutation was performed.

The immutable contracts resolve the remaining compatibility question:

| Package | Reporting policy | Codex provider binding state | Codex runtime authority |
| --- | --- | --- | --- |
| Retained c6hw3p6ikwgpcw0glsjcq1yrm9fc4n5c | 4 | 3 | 3 |
| Selected hn4893s14dkrhwx3jnp6582ldbxsf8na | 4 | 4 | 4 |

These are `workspaceReportingPolicy`, `codexProviderBindingStateSchema` and
`codexRuntimeAuthoritySchema` from each package's
`share/workspace-portal/runtime-contract.json`. The generic
`runtimeAuthoritySchema` remains 2 in both and is **not** the relevant Codex
binding reader contract. The source contract already declares the relevant
4/4 pair. This is a declared compatibility boundary, not a reason to compare
entire packages or invent a new schema/version.

**Pinned 0.172 interface proof.** In selected source 06gr:

- `app-server-protocol/src/protocol/common.rs:1354` defines a global
  `config/mcpServer/reload` with optional unit parameters, not a command/thread
  selector. `app-server/src/mcp_refresh.rs:160` and
  `config_manager.rs:302` rebuild using retained session layers;
  `core/src/config/mod.rs:2145` preserves `SessionFlags`.
- `app-server/src/config_manager_service.rs:314` restricts config writes to the
  user file; it does not replace startup CLI/session overrides. Batch reload
  does not alter this precedence.
- `app-server-protocol/src/protocol/v2/thread.rs:249` has no MCP-command field
  in `thread/settings/update`. `request_processors/thread_processor.rs:187`
  classifies supplied resume config as ignored on a running loaded thread.
  At line 4814, a resume may rebuild only a direct-input-capable idle thread
  with no subscribers, no running agent and no active turn, after successful
  shutdown. Otherwise it preserves rejoin semantics and existing configuration.
- `thread_processor.rs:1203` shows `thread/unsubscribe` removes only the calling
  connection's subscription; it does not unload the thread or detach other
  clients. There is no supported hot replacement proved for the existing
  registration while preserving these active/subscribed conversations.

DW `portal/internal/agentteams/registration.go:73` installs the immutable helper
path as a native startup `-c mcp_servers.team_reporting.command=...` override.
The selected public CLI can deliver under its own validation contract, but
does not replace this MCP process or certify native caller transport. New source
forwarding would not execute inside old c6hw. Do not inject a new identity,
add a parallel MCP server, rewrite config/state, unsubscribe other clients,
fake a resume mismatch or use a cold resume to bypass busy/queue ownership.

**Minimal source correction.** `libexec/workspace-host:2254` currently treats
same-policy/tool/authority registrations as equivalent after discarding their
package-dependent command path. The special policy-3/4 cutover does not help:
both actual packages declare policy 4. Extend that existing equivalence decision
to include the helper's declared Codex provider-binding/runtime-authority reader
contract before accepting a package-path-only difference. A retained 3/3 helper
must not be treated as compatible with a selected 4/4 reader generation. Same
valid reader contract and identical authorities/tools retain existing path-only
compatibility. Missing, malformed or unsupported contract data must not be used
as affirmative proof of compatibility; preserve the explicitly supported legacy
startup-policy validation and exact launch proofs. Do not substitute generic
authority schema 2 or infer compatibility from a current ready roster.

Reuse the existing bounded runtime-contract parser/validation and exact launch
marker. Do not rewrite the marker to the selected package before a real native
launch, alter persisted member/provider identities, increment reporting policy
merely to force a restart, or compare unrelated feature fields. No new native
RPC, helper forwarding protocol, CW change or reporting-policy-5 bridge is
needed. The selected helper already has the required strict decoder; this fix
ensures the old executable is actually replaced when that decoder is required.

**Owner/files/checks:** propose A0 after root accepts its completed preflight
receipt and allocates this separate package. Files are `libexec/workspace-host`,
`test/workspace_host/agent_team_registration_test.rb` and the owning
`docs/team-reporting-upgrade.md`; add a directly implicated existing host test
only if its public reconciliation seam requires it. D's frontend/docs and B's
CPU work remain independent; root sequences index/commit windows. Runtime
contract values and A0's released server patch stay unchanged.

Focused disposable Ruby checks must prove same-policy-4 3/3 -> 4/4 requires
registration replacement even with identical native executable/tools/arguments;
same-valid-contract path-only changes remain compatible; malformed/unsupported
reader data refuses compatibility; retained startup policies/tools keep their
strict checks; and the actual launch marker is preserved before cutover. Through
the existing fake-service reconciliation seam, verify busy admission retains the
pending target/restores drained portal services without native replacement, and
idle admission performs one ordinary replacement and validates its exact marker.
No live unit, native process or caller is used for these tests. A0 supplies the
focused Nix Ruby selector, quick results, commit and review evidence. If an
existing legacy contract lacks the relevant fields, preserve its documented
handling explicitly rather than treating missing values as matching new readers.

**Required live disposition, separately root-owned.** The supported public entry
is `workspace-host reconcile-codex` (`libexec/workspace-host:2429`) in a selected
reviewed generation containing the correction. Without it, current same-policy
comparison can report compatibility and leave c6hw running. The normal profile
transition may invoke the same reconciliation; a separate invocation must not
duplicate an existing pending operation. Preserve original operation ownership,
source/target packages, selected token and machine claim. No source edit or
successful build alone establishes live replacement.

This entry's scope is the host registry, **not one session or one MCP server**.
It rejects unfinished lifecycle ownership, drains registered portal services,
quiesces sessions using the existing package-transition admission, writes its
ordinary pending forward target, restarts registered native and portal services,
waits for sockets, validates launch markers, then restores quiesced terminals.
Busy/unprovable admission restores drained portals and retains the pending
target; do not force idle or repeat uncertain native work. Root must choose an
actual idle window across that scope, or the separately authorized existing
maintenance pause/interruption/resume workflow. Existing live turns, queues,
goals, submission/provider journals and monitor owners keep their normal fences.
No server restart or maintenance transition is authorized by this design.

After mutation begins, failures retain ordinary forward recovery; never restore
an older decoder against newer state or erase a pending marker. Terminal restore
failure uses the documented `dev-session sync` recovery, not another native
restart. Machine retention, matching system/profile preparation, final review
and root's deployment/UI hold remain in force. This explicitly changes the
native process generation; it cannot be claimed to preserve PID 2331552.

Acceptance must include actual refreshed-helper provenance and successful
`report_to_lead` calls originating from retained native members with their exact
current bindings, including stable-ID duplicate handling and one resulting lead
delivery. An operator's CLI message is not that proof. Then retry the original
pre-submission-rejected CI monitor request unchanged and verify its durable
`runtime-ci` registration/acknowledgement; start no second watcher. Preserve the
original no-operation failure and distinguish current CI status from transport
acceptance. Root owns these exact canaries after review/coherent inputs and the
authorized cutover. Until then, monitor/helper acceptance remains open rather
than declaring the CLI fallback a permanent resolution.

### D reset scope correction: use the guarded native detail snapshot

**Sufficient narrow frontend extension; root releases D's existing package.**
D's final source/fixture finding is confirmed at `static/app.js:1990`: detail
buttons are admitted using the native provider preview snapshot, but `redeem`
reads `limitsSnapshot.accountScope`. On a session page that common scoped
snapshot has no account scope. Passing the button's guard therefore does not
currently supply the same verified account to the existing reset action.

Bind each reset click to the exact detail snapshot/context used to render and
enable it. Pass that snapshot (or its existing validated context plus captured
scope) to `redeem` for both a named credit and next-available credit. Before
entering `resetAction.use`, verify it is still the current admitted provider/card/
worker/generation detail context, with the existing can-reset, active-provider,
operation-state and credit eligibility guards. A stale/different-provider/context
event refuses without creating an attempt or sending a POST. Use **that native
snapshot's accountScope**; never substitute the common usage snapshot, another
card's cache, a DOM-supplied scope or a newly selected account.

Once admitted, freeze the selected scope/credit as the existing action input.
Keep confirmation, origin-scoped browser locking, durable idempotency/pending
attempt handling, server account/credit verification and retry semantics exactly
as they are. In particular, a pending attempt retains its original scope;
refresh/navigation must not silently rebind it to a new snapshot. This is a
correction to the application's input selection, not a new account-scope DTO,
endpoint, reset behavior or backend capability. Native-controls gating stays
intact, and unrelated provider cards remain read-only where existing guards say
so. Do not remove the exposed session action or omit its mutation coverage.

**Owner/files/checks:** D changes the existing app detail/click wiring and its
current session usability/reset fixtures within its frontend window; no backend,
CW or generic reset-action redesign is needed. Add one regression through the
real session-card path: the scoped/common snapshot intentionally lacks scope,
the admitted raw preview supplies a valid account scope, confirmation runs and
exactly one existing reset POST uses that scope and credit/idempotency data.
Exercise a stale detail handler and a different-provider/context case: zero
new attempt/POST, with no scope borrowing. Preserve existing pending-retry and
server-refusal assertions. Update the fixture's initial scoped provider read to
the path the real session page uses; do not make a mock-only raw session read
hide the gap. Run only the affected quick cases/syntax before final commit and
include this real session mutation case in the already planned reviewed browser
batch. Root's writing pass, commit window and final review remain; A0/CPU/helper
work is independent. No live redemption or extra provider/native call is part
of this brief or its preparation.

### B measured CPU continuation: communication decode/dispatch boundary

B's one authorized profile completed with the same portal identity, resolved Go
symbols and no reported lost samples. Its live CPU sample remained near four
logical CPUs; workload was uncontrolled. The measured inclusive communication
worker/pass share is about 31%, state unmarshal about 25%, dispatch about 24%,
store read about 23%, mixed communication decode about 22%, binding-state decode
about 21%, and background GC about 18%. These shares overlap and must not be
summed. JSON scanning/validation/allocation is prominent in leaf samples. This
attributes a bounded path; it does not yet prove which decoding is redundant or
that A0's instruction reconciliation accounts for this CPU.

B retains the existing CPU diagnosis package. The shortest next source trace is
`portal/internal/web/communication.go:227,259` ->
`portal/internal/communication/service.go:179`, `store.go:154` and
`pi_records.go:176,187`. Establish which unchanged state is read/decoded per pass,
per candidate and per effect, and whether mixed-record discrimination decodes the
same bytes repeatedly. Follow `codexproviders/bindings.go:144` only from a proved
caller in this measured path; do not generalize to all binding consumers. A0's
completed `server.go` correction and proposed host reporting-compatibility files
are separate. Root resolves any actual overlap before edits; no duplicate CPU
trace or further queue investigation is needed.

Separate candidate enumeration from the final locked authority/effect boundary.
A snapshot suitable for finding candidate IDs is not permission to dispatch.
Preserve fresh consent/grant, source/destination identity, provider binding,
generation, cancellation, lifecycle/monitor admission, unknown-outcome and
durable idempotency checks at their current required boundaries. Never optimize
by reusing a formerly authorized dispatch decision, suppressing ordinary
observers, increasing a timer or reducing validation coverage. Decoder changes
must preserve supported mixed/legacy record interpretation and strict malformed,
unknown-schema/backend, identity, size and trailing-data rejection. Public or
private payloads must not become profiling/log output.

Stop the trace at one concrete redundant read/decode/allocation mechanism and
the smallest compatible correction, or one necessary validation cost that
cannot be removed. B supplies the exact source explanation, proposed owned files
and affected existing test seam; architect then records the implementation
brief before edits. Meaningful checks should exercise real decode/dispatch
semantics and a grant/binding/cancellation change between enumeration and effect,
plus the implicated mixed/malformed inputs. A bounded disposable count/benchmark
may demonstrate removed redundant work; it does not replace correct dispatch
behavior or require a new benchmark framework. Root retains quick/review/input/
deployment sequencing and B's comparable post-change CPU measurement, with
workload differences stated. No optimization or new live profile is authorized
by this finding alone; D/A checks and helper recovery remain independent.

### Provider-worker generation gap: activation must replace the retained service

**Disposition: the planned native/portal cutover alone does not cover this
service.** `libexec/workspace-host:1598` installs/reloads user units and
try-restarts router/portal/coordinator services, but omits
`workspace-codex-provider@<registered-name>.service`.
`restart_codex_consumers` at line 4062 also restarts only native and portal
units. The provider unit's `ExecStart` goes through the stable selected profile
and has `Restart=on-failure`; changing that profile does not replace an already
running Ruby worker. Eventual failure/restart is a possible recovery path, not
proof of selected-worker liveness. This refines the earlier retained note at
line 1363; the operator's successful explicit restart must not be relabelled as
coverage by the ordinary native cutover.

**Sufficient minimal extension, root allocates/sequences with A0's host window.**
Extend the existing service reconciliation in `configure_user_services` with
`try-restart` for exact registered provider-worker units whose provider state
exists, using the existing `provider_worker_unit(entry)` naming helper. This
replaces an active worker through its existing stable-profile `ExecStart` and
leaves inactive/nonexistent workers inactive. Do not enable/start every provider
worker, infer a new request, add a daemon/scheduler or change unit restart policy.
No generation registry or live process scan is required for this bounded fix.

The restart must remain inside the existing selected-generation/transition-EX
activation or resume boundary, after target selection and unit reload. The
ordinary provider transition admission and compatibility checks stay intact.
Fork attempts hold generation SH through the synchronous helper and callbacks
(`workspace-provider-sessions.rb:589`); canceled-fork terminal restoration also
reacquires generation SH at line 225. Scoped/legacy execution uses the same
generation admission (`workspace-codex-providers.rb:477`). Therefore transition
EX must join an admitted attempt before service replacement; never issue a
control-group restart outside that exclusion or use it to interrupt uncertain
native effects. A newly started worker still has to acquire generation admission
and pass the existing maintenance/native readiness checks before any effect.
Preserve deferred-native/portal activation ordering; restart must not open a
provider effect path before those existing guards permit it.

Keep the original provider UUID, target, catalog, request/receipt and snapshot
contents. `applying`/`recovery-required` continue to reserve package selection.
Pre-snapshot waiting requests retain their existing compatible handoff, while a
saved source-package snapshot keeps its exact recovery ownership; do not make
it portable by restarting or rewrite it to the new package. Service replacement
is not permission to replay an uncertain helper/native intent. A restart failure
is an activation failure under the existing forward-recovery contract, not a
warning that can be ignored to claim a usable selected package.

Owner boundary is A0's already allocated `libexec/workspace-host`, with root
acceptance of this extension before edits; B's measured communication CPU path
and D's frontend remain separate. Use the existing service/profile-transition
test seam in `test/workspace_host/services_registration_test.rb` or
`profile_transition_test.rb` and the owning provider upgrade paragraph. Quick
checks cover exact registered units, state absence, the `try-restart` command
semantics, preserved deferred portal handling and propagation of service errors.
Use the existing generation-lock fixture to prove an admitted helper is joined
before replacement and a post-selection worker cannot perform an effect while
transition ownership remains held. No actual systemd/native action is needed.
Preserve original provider request/receipt values across the disposable
activation test; do not create a substitute UUID to obtain success.

After reviewed coherent inputs, root's live acceptance must separately verify
the provider worker's new selected executable/generation, in addition to native
and portal provenance. If the operation is still retained, observe the same
original operation through ordinary recovery without a new provider request;
do not manufacture another switch merely to test replacement. The earlier
operator result remains evidence for its actual same-operation recovery only.
This design authorizes no live restart, profile/lifecycle action or new provider
request. Root retains the held machine, deployment/maintenance decision, review
and exact effect reconciliation.

### B CPU correction release: detached IDs for communication scheduling

**Sufficient implementation brief; root releases B's existing CPU package.**
B's completed source trace and root's targeted acceptance identify one concrete
redundancy: even on a warm unchanged selection, `Store.pendingMessages` marshals
and unmarshals all pending records to detach payload/options/endpoints, whereas
`runCommunicationPass` consumes only each record's ID. This is removable work
inside the measured path; it does not establish that the full inclusive profile
share or unrelated authoritative decoding can be removed.

Add the specific `Service.PendingEndpointIDs(ctx) ([]string, error)` scheduling
projection backed by the same store selection as `PendingEndpoints`. Factor one
private store helper that owns the existing pending mutex, state-file SH lock,
context handling, stamp comparison, strict reload, before/after drift check,
cache publication and exact actionable-status/delivery predicate. Invoke either
the existing full-record detachment or the ID projection before releasing that
ownership. This is one internal selection shared by two projections, not a
generic projection/cache framework. No pointers or mutable record/slice aliases
may escape its ownership.

The full-record API keeps its current return/error/nil, ordering and detached
payload semantics, including its existing JSON detachment. The new ID result
allocates a fresh slice and copies IDs in exactly that same selection order;
Go string values need no record JSON round-trip. Caller edits to the returned
slice cannot alter the cached selection or later results. Empty selection stays
empty/nil as currently specified; changed/invalid state must not return stale
cached IDs. Do not retain a second ID cache, change stamp logic or skip strict
reloads on file change.

Change only the worker's enumeration to this method and dispatch the returned
IDs. Preserve the limit of 16 attempts per pass, existing rotating `next` index,
context checks, first-error return, timer/readiness retry and external recipient
readiness observation even with no file change. An ID is a candidate, not an
authorization receipt. `Dispatch`, its fresh final authority/effect path,
state codecs, provider-binding decoding and all admission/cancellation/grant/
native submission logic remain **literally unchanged**. No state format,
endpoint, polling policy, lock ordering, retry or durable operation behavior is
changed by this optimization.

**B owns** `portal/internal/communication/{store.go,service.go}`,
`portal/internal/web/communication.go` and the directly implicated existing
communication/store/worker tests and standard benchmark. No A0 host or D UI
file overlaps; root still sequences index/commit windows. If a correctness
finding would require editing dispatch or a codec, return that exact deviation
instead of folding it into this allocation.

**Focused acceptance:** compare ordered IDs with the existing full projection
for mixed supported records and actionable/terminal delivery states. Mutate the
returned ID slice and returned full records, then prove later enumerations are
unchanged. Exercise warm unchanged reads, file replacement/stamp drift,
malformed/oversized/trailing state and canceled lock acquisition through the
shared selection; no stale IDs escape a failed refresh. Keep the existing
16-item rotation, empty selection, readiness retry and error/cancellation cases
through the real worker pass.

Using the existing actual service/dispatch seam, enumerate a candidate, then
revoke its grant, change its authoritative binding or cancel it before dispatch.
Each applicable case must retain its ordinary refusal/held/canceled result and
produce zero new external submission. Do not replace these with a fake that
merely asserts the passed ID. Retain valid delivery/idempotency checks. A small
existing-style Go benchmark with representative bounded pending payloads should
compare warm full projection against warm ID enumeration, reporting allocations
and time; no arbitrary speed threshold or new benchmark harness is required.
Run the affected focused Go batch in the repository Nix environment, with exact
selectors, baseline/final source and benchmark inputs in B's evidence.

After B's committed quick PASS, root owns composed final review and coherent
build/deployment. B's later comparable process measurement determines actual
live CPU improvement; acknowledge uncontrolled workload and remaining hot paths.
No additional live profile is needed to implement this already demonstrated
redundancy. Rollback changes only scheduling projection code and requires no
state migration. This brief grants no native/helper/service cutover, deployment,
merge or machine release; those remain separate root-owned operations.

Settled: Codex first; reuse existing transaction and retry ownership; per-worker
identity/inheritance and all-worker semantics; typed `cyberPolicy` and opt-in
`usageLimitExceeded`; cyber-only site activation; configurable subscription +
exact Daybreak Blue target; preserve actual reasoning effort; one transition per
chain; persisted
choice; shared capability UI; versioned compatibility boundary; no raw prompt
replay, automatic switch-back or Pi runtime expansion.

No product decision requires the user now. C established native failed-turn
representation after fork by source inspection. Implementation must verify that
mapping through the managed fixture and establish destination continuation proof, complete
mixed-provider reader coverage and hidden-model target discovery. Live account
availability and exact final deployment inputs are later verification facts.
These obligations do not require more planning-only investigation or prevent
the lead from presenting this implementation sequence.

### Maintenance inventory: preserve origins and freeze current provider bindings

**Sufficient source brief, independent of the operator entry below.** A0 owns
the correction, focused checks, technical documentation, commit and fixes after
root releases its source window. A0's retained diagnosis and root's one passive
snapshot establish an ownership-reader defect: inventory recognizes original
manifest/roster threads but rejects an authoritative current provider child
before inspecting its status. The same original-only assumption occurs in
`retainedIdentity`. No further live inventory or child cleanup is needed to
establish this defect. The failed preparation stopped before `Store.Create`;
there is no maintenance operation to resume or rewrite from that attempt.

Use the existing `teamruntime.Store.ResolveConversation` execution resolver for
the original lead and every eligible original roster member. Its current
manifest, ready-member, applied-authority, binding-required, revision, provider
and unfinished-transition checks remain authoritative. Do not use the historical
receipt resolver. Keep the manifest root, roster entries, saved member settings,
tracking incarnation, CWD and socket/service identity unchanged. `Participant.Root`
continues to identify the original session root; `Member` identifies the original
role/address; `Thread` becomes the resolved current native effect target.

Add one optional typed participant binding proof, populated by this resolution,
not by request-supplied native IDs. Freeze the complete existing `BindingKey`
(including original member thread and binding incarnation), current thread,
provider, authoritative revision and socket path, together with the required-
binding disposition validated from the same authoritative session context.
Tracking incarnation and binding incarnation are distinct and both remain
checked. Reuse the resolver's actual revision contract: it is the session
binding revision, not a new per-member counter. A sibling change can therefore
conservatively invalidate the frozen proof. Do not follow drift by refreshing
the saved proof or silently substituting a later child.

The adapter may project the required-binding disposition from the same fresh
manifest used by the existing resolver, with consistency checked on return;
do not infer it from `Thread != Root` or add a new public resolver framework.
No-provider-state legacy resolution retains the original target. A missing
proof retains legacy decoding, but must never authorize a different current
target or bypass a now-required binding. A0 should use one small capture/check
helper shared by inventory and retained identity, with exact comparisons and
fixed refusal reasons. Validate proof completeness and internal correspondence
when reading the private operation; reject malformed/partial proofs.

Build the retained actor map from the resolved current targets, preserving
duplicate/utility-overlap checks and existing bounded native-descendant handling.
Keep original IDs as logical origins, not additional effect targets. Do not
relax unknown-loaded rejection or infer ownership from an idle status, CWD,
native fork parent alone, or a stale history receipt. An owned idle current
actor is recognized but receives no pause/continuation participant; an active
actor freezes its actual SourceTurn and the existing stable notice/continuation
IDs against that current thread. Existing independently retained descendants
and monitor utilities keep their existing ownership rules.

Retained original threads may still be loaded after a provider fork. Keep them
recognizable as exact logical origins of a freshly validated binding, separately
from the current effect-target map. An idle original is not an unknown thread;
an active superseded original must refuse admission rather than receive effects
authorized for its current child. This is not permission to accept arbitrary
historical receipt targets. The pause-time protection set for independent roots
and members must also include their resolved current targets even when they
were idle at capture, so ancestry cannot turn an independent provider-bound
member into an interruptible generic child. Cover both cases in the same focused
inventory/pause batch.

Re-resolve and compare the frozen tuple wherever the existing maintenance flow
checks participant identity before notice, interrupt, pause completion,
continuation, cancellation recovery and destination recovery. Retain the
existing authority/team/package lock and generation protections; this is not
permission to move native effects outside their current protections. Preserve
StopRevision, stable submission IDs, pending/unknown receipt reconciliation,
and the original SourceTurn. Destination process/socket epoch checks change
only through the existing cutover contract; binding origin/provider/revision
does not become a destination epoch or get rewritten after restart.

Terminal synchronization stays keyed by the original root and tracking
incarnation. Match a bound lead participant by its logical lead/root identity,
not `participant.Thread == originalRoot`; apply its frozen binding and Stop
state before publishing terminal restoration permission. Keep the recovery
record's original root while recording current native active threads through
the existing recovery representation. For an idle lead with no participant,
retain the original terminal identity checks and freshly validate its current
authoritative route; do not fabricate an active participant or a saved turn.
No participant's proof may be replaced by another member's binding.

**Private-format compatibility.** Retain operation schema 2 and transport 1;
the new optional private field is owned by the exact immutable `SourcePackage`
executor. Existing proof-free records and schema-1 owner routing stay supported.
Do not migrate an old operation or claim that old strict readers accept the new
field. They reject it rather than silently treating a current child as an
original actor. Preserve envelope-before-private-decode owner routing. Before
live use, the operator entry must establish a corrected immutable owner and
compatible control/admission/Stop readers for its operation; rollback cannot
hand an unfinished bound record to an older semantic reader. Recovery retains
the corrected owner until the operation is terminal. This is an explicit
mixed-generation constraint, not forward compatibility. If preserving existing
Stop/status routing requires a small directly related owner-reader change, A0
returns that concrete boundary before widening the implementation.

**Owned files and checks.** A0 owns `portal/cmd/workspace-portal/maintenance_control.go`,
directly affected `maintenance_pause.go` / `maintenance_cutover.go` checks,
`portal/internal/maintenance/{types.go,store.go}` and their nearest existing
tests, plus the relevant paragraphs of `docs/workspace-updates.md`. Existing
teamruntime/provider resolver logic and schemas remain unchanged. Other files
require a concrete dependency report to root; no general maintenance rewrite.

One disposable focused Go batch in the repository Nix environment must cover:

- Legacy unbound lead/member behavior; valid bound lead and member with distinct
  original/current IDs; mixed providers; idle recognition and actual active
  participant capture; duplicate targets, unfinished binding, and a genuinely
  unknown loaded thread still refusing before operation creation.
- Original root/member removal or retirement, tracking/binding incarnation,
  provider/revision/current-thread or socket change after capture: refuse before
  native effects, with no silent retarget. Include sibling revision drift.
- The real pause/continuation seams target only the frozen current thread and
  preserve SourceTurn, Stop suppression and uncertain-submission reconciliation.
  Cancellation and destination recovery use the same proof; terminal sync
  checks the bound lead while retaining the original recovery root.
- Private proof round-trip and malformed/partial rejection; old proof-free
  record loading, legacy source-owner forwarding, old strict-reader refusal,
  and corrected-owner status/Stop/cancel/recovery through existing control seams.

Use fixed disposable identities, no live native calls, provider requests or
new timers. Record exact selectors/results with A0's source package. The source
brief is sufficient for implementation now; operational entry is a separate
dependency for live acceptance, not a reason to hold the correction.

**Operator boundary still to settle.** Ordinary candidate preparation forwards
to the currently selected source package before inventory. Invoking a corrected
candidate or `--from-candidate` alone therefore repeats the old reader.
Existing cancellation/activation/startup repairs require their own real saved
operation/intent and do not apply to a pre-Create inventory refusal. The next
design step is one exact operator-owned entry for the corrected reader or a
controlled supported idle cutover, preserving profile/claim/generation and
recovery ownership. No source identity, roster, binding or journal may be
fabricated. Root alone releases and launches that entry after review/coherent
inputs; this source brief authorizes no live service/native/package action,
utility cleanup, lifecycle action, merge or machine release.

### Operator entry: candidate idle preparation bridge, then ordinary cutover

**Narrow operational disposition for root's release.** There is no demonstrated
existing public pre-Create repair flag. The selected source remains the immutable
owner of ordinary preparation; merely invoking the corrected candidate cannot
repair it. Do not select the new package by hand, relabel the old source as the
candidate, edit the store, or stop native first to remove the disputed loaded
thread. Existing cancellation/activation repairs retain their existing scope.

**Corrected entry after root's actual-flow clarification:** use the existing
direct public `workspace-host switch --source SOURCE --from-candidate` under its
already held typed machine claim. The earlier candidate-job route does not fit
this operation and is superseded here. Do not introduce a legacy profile job,
reservation, admitted attempt, saved artifact or new approval token. The failed
pre-Create invocation created none of those inputs.

Source trace: `workspace-host:switch` skips `coordinated_profile_switch` when
`DEV_WORKSPACE_CLAIM_ID` is supplied. `prepare_profile` builds the exact source,
requires that output to equal this unselected candidate executable, and returns
the real in-memory preparation. `start_maintenance_switch` retains that object,
checks source/token under transition EX, and calls
`require_coordination_profile_claim!`. Its claim branch calls `profile_claim!`,
which proves the actual owning session, held claim and typed physical-machine
mapping. It does not need a job or reservation. Existing
`maintenance_retained_claim?` handles this same saved claim after owned native
shutdown; its current native-unavailable exception remains limited to that
already journaled phase.

Add one explicit direct-switch option, `--repair-idle-preparation`, legal only
with `--from-candidate` and the real typed claim. Carry it as invocation-local
context from `switch` into this single `start_maintenance_switch` call; do not
serialize a new preparation field for the old owner. The root-owned invocation
is the existing command plus this one proposed option:

```sh
"$CANDIDATE/bin/workspace-host" switch --source "$SOURCE" --from-candidate --repair-idle-preparation
```

The operator service supplies the already verified `DEV_WORKSPACE_CLAIM_ID`,
`DEV_WORKSPACE_NAME`, `DEV_SESSION_SLUG` and `DEV_SESSION_WORKSPACE` values and
the same actual caller/host environment required by the existing direct switch.
These are retained actual identities, not adopted or manufactured ones. This
option is a proposed small extension, not currently installed behavior. A0
owns it and disposable checks only after root extends the allocation; E binds
source/build/claim inputs and root launches.

For that exact call only, Ruby passes internal
`maintenance-control --repair-idle-preparation-source SOURCE_PACKAGE` to its
corrected candidate binary. The internal exception bypasses owner forwarding
only for `--worker` + initial `prepare`; every other action refuses it. No ambient
environment switch or ordinary selected-source override is added. Normal calls
retain their forwarding. Existing cancel/activation/startup repairs are unchanged.

Under the existing exclusive transition lock, bind all of the following before
the exception can run: actual selected source package and profile token;
exact clean source/build and candidate executable package; actual session owner,
held typed claim and verified physical-machine mapping; preparation's
registry, source and registration-plan identity; and absence of an existing
operation directory, active conflicting operation or pending startup recovery.
Reuse existing checks rather than introduce a new approval token. Candidate and
selected source must differ, the current executor must equal the prepared
candidate, and the explicit source must equal the selected source and the
unchanged operation/preparation `SourcePackage`. Preserve actual source
process/native/socket capture and every normal candidate contract check.
Reject partial existing records; never overwrite or adopt one.

The corrected reader then performs its ordinary strict inventory with the new
authoritative current-binding resolution. Unknown loaded threads, ambiguous
ownership, missing/malformed bindings, unfinished provider state and failed
native/monitor evidence still refuse before `Store.Create`. The adapter must
also establish the idle-only precondition through the existing native/monitor
proof seams: no active participant and no active owned descendant or utility
requiring pause/interrupt/resume. Do not infer this from process CPU, empty
roster, a stale snapshot, or the absence of an active root. Preserve the existing
finite proof budgets. Idle retained descendants/utilities need not be deleted,
archived or finalized merely to pass this check.

If the inventory would create even one active participant, the exception
refuses before creating anything. It must never publish an optional bound-proof
record for the old owner. Only a genuinely empty participant set is eligible.
Persist the normal schema-2 operation with **actual old `SourcePackage`**, exact
original preparation/token/claim, captured services and existing-format owned
children. Ensure the encoded record uses only fields accepted by that original
source. No alternate source identity, semantic owner, binding proof sidecar or
synthetic operation is introduced. Root's prior failed invocation remains terminal
evidence; changed source requires its own coherent direct-switch preparation and
new switch operation ID, not rewriting or replaying that old failure.

After successful creation, release the prepare-only exception. The original
source's worker and original recovery commands own the ordinary pause/drain/
cutover/startup/restoration phases. With no participants they send no maintenance
notice or model continuation. Normal writer fencing and native idle checks must
still reject work that appeared in the interval; the adapter cannot certify
future idleness or suppress such refusal. Keep original held-completion,
profile-token, source-exit, registration/startup and exact claim checks.

This operation intentionally contains no new private proof, so the old source's
strict status, Stop, admission and recovery readers keep their existing schema.
The corrected package becomes the actual selected source only through the
ordinary successful profile cutover. New bound-proof operations may be created
only after compatible control/admission/Stop readers and the retained corrected
immutable owner are established. Thus the bridge does not pretend an old source
can execute the new participant contract. It also does not rewrite an existing
operation to a different owner. Rollback/recovery remains with the actual saved
source and ordinary forward-selection rules for this proof-free operation.

**Minimal implementation/check boundary.** Add only the internal preparation
exception in `maintenance_control.go`, its candidate-side selection in
`libexec/workspace-maintenance.rb` and the direct-switch option/context in
`libexec/workspace-host`, nearest existing Ruby/Go maintenance tests, and documented first-upgrade
instructions. The new selector is prepare-only and refuses every other action.
Keep it separate from the independently released participant correction.
If the existing candidate invocation cannot carry its already validated
preparation context without weakening the owner/claim check, return that precise
boundary; do not broaden it to arbitrary maintenance requests.

Disposable checks must execute the real routing and creation seams: exact
candidate/old-source empty operation accepted; wrong executor/source/profile
token/claim/preparation, existing/partial directory, active participant or child,
unknown loaded thread and incomplete binding rejected before creation. Feed the
successful encoded operation to the actual retained source-compatible strict
decoder/worker fixture; prove status, admission, cancellation and cutover need no
new proof field and cannot fall into an effectful participant branch. Preserve
ordinary owner forwarding when the exception is absent and verify the exception
cannot be reused after creation. Cover a new activity/refusal after preparation
with the existing idle/recovery contract. Any discovered old-worker incompatibility
is a concrete blocker for this bridge, not permission to hide it or force cutover.
The Ruby test must traverse the actual typed-claim direct-switch branch with no
legacy jobs/reservations present, preserving `profile_claim!` and its saved claim
across the existing native-shutdown recovery boundary. Reject missing/foreign/
nonheld claims and changed typed mapping. No source-owner identity or approval
may be invented merely to enter the test.

Root must arrange the quiet window for the affected registered service set and
launch outside the native service being replaced. This permits necessary
service/package repair under the user's operator instruction, not stopping or
archiving sessions/utilities or altering their saved state. Do not add a model
probe or cleanup prerequisite. One exact prepared execution is the acceptance
unit: on refusal, reconcile its actual effects and stop; on a created journal,
recover only that journal. After cutover, E/root verify selected package/token,
native/helper registration and executable generations, provider-worker
generation, portal health, preserved original/current bindings and real
monitor/reporting caller continuity. B's already assigned CPU measurement stays
separate. No merge, default integration or machine release is implied.

#### Outside-native handoff for the idle bridge

**Settled simplification:** use one externally scheduled attempt and fresh strict
idle admission. The earlier proposed notification/Subscribe/Freeze driver is
superseded and is not an implementation or acceptance requirement. No custom
observer, completion reducer, RPC race handler or notification test harness is
needed for this operator cutover.

**Active-participant exception is not established.** An unchanged target ID does
not remove a schema-required provider binding. The retained old owner's
`retainedIdentity` checks original root/member/tracking/socket but not applied
binding/provider/revision; `clientForSocket` has no provider lifecycle resolver.
Its source/destination generation checks, saved SourceTurn, StopRevision and
stable continuation IDs remain valuable, but do not freeze that missing route.
The browser and automatic retry paths have maintenance admission. The direct
provider request and fork-worker paths in `workspace-provider-sessions.rb`
instead acquire shared generation ownership without a foreign-maintenance check.
Preparation's exclusive generation lock ends before the ordinary pause interval.
Thus those retained paths do not prove that the route cannot change while an
old active participant is paused. This is a source-contract limit, not a claim
that such a race happened. Do not omit a required proof merely because
`resolved.ThreadID == original`. Active redirected actors also remain refused.
The known idle redirected member can still be recognized by corrected inventory
without being made a participant.

Root, A0 and architect finish their source/check/review checkpoints and release
handles. Preparation owners complete their turns before the launch is armed;
the lead ends its launching turn normally after the external service receipt.
This is turn completion, not a session stop, archive, provider switch or utility
cleanup. The active lead cannot satisfy the idle check merely by launching a
tool and remaining in its native turn.

Use the existing session service launcher with a saved resource UUID and a
small reviewed operator script in the private shared host area:

```sh
dev-session service run SESSION --as-is --id RESOURCE_UUID --name maintenance-idle-cutover --cwd VERIFIED_WORKSPACE --json -- PRIVATE_SCRIPT
```

The launcher uses a separate `app.slice` user unit with `Type=exec`, `Restart=no`,
`RemainAfterExit=yes` and retained registration. The script performs one
operator-chosen finite scheduling delay, then the exact frozen typed-claim
candidate switch **once**. A short ordinary `sleep` in that registered service
is sufficient; no nested unit, native watcher or new scheduler is needed.
The delay gives the launching lead time to finish its turn; elapsed time is
never evidence of idleness. If that turn, another actor or a descendant remains
active, the bridge's fresh strict inventory must refuse before creation. There
is no automatic retry, second delay, periodic native read, prompt injection or
cleanup to make admission succeed.

E/root bind the reviewed script and command to the actual candidate/source
build, selected source/profile token, verified workspace and real held typed
claim/session environment. Preserve normal revalidation under transition EX.
Keep private inputs/output/result in an owned 0700 ignored/untracked host area,
0600 data/log files and an owned executable script. Do not expose raw private
state in chat, ordinary Nix logs, store/cache or published artifacts. The script
can record fixed started/completed metadata and the actual command exit without
parsing native turn history. Do not fabricate an operation ID: retain the real
one only if preparation creates it.

Once invoked, the original source's normal worker owns any created journal and
the cutover. The operator script must not kill it because its own launching
conversation disappeared. Command failure or missing result remains failure or
unknown; one subsequent bounded effects read decides whether no operation was
created or the actual journal requires recovery. Retry only the original
supported recovery when such a journal exists, never the switch as an idle wait.

This preserves existing service/status and maintenance recovery semantics, but
an empty operation intentionally has no lead continuation. Do not promise an
automatic native wake or manufacture a successful result notification. Root's
handoff states that execution is scheduled, where its service/result will be
available, and that actual selection/health/caller continuity remains to be
verified. The next ordinary operator/lead read uses that saved service/result
and actual journal; no new model utility is needed just to watch it.

Before launch, E/root inspect the short script's exact argv/environment,
single-invocation behavior, output modes and status preservation using ordinary
syntax checks or a harmless command substitute. The application's focused
bridge tests own active/unknown/claim/input refusal and old-owner compatibility.
No live native probe or second profile execution is required by this planning
checkpoint. Root retains launch/effects/recovery ownership and the held machine;
this design performs no service, session or native action.

### D composer correction: seed the exact current execution target

**Sufficient narrow implementation brief; root releases D's disjoint source
window.** D's bounded findings establish a server-rendered identity mismatch:
session/member page setup puts the original retained thread in
`SelectedThreadID`; interactivity validation resolves the current provider
child, but leaves that original page field unchanged. The browser freezes the
initial dispatch target, then transcript rendering supplies the current child.
Its existing equality guard correctly refuses the mismatched submission, and
refresh repeats the incorrect server seed. No peer repair was found to import;
no cross-session message, mutation or identifying private detail is needed.

Correct only the page's selected execution-target projection in
`portal/internal/web/server.go`. For the selected lead, start from the immutable
session root; for a selected member, start from that exact address and original
ready, nonremoved/nonretiring roster entry. Reuse the authoritative current
execution-binding resolver already used by the interactivity path, with its
existing current manifest, applied authority, provider/binding revision, socket,
eligibility and unfinished-transition checks. Use its resolved current native
thread as `SelectedThreadID` before emitting an interactive page. The lead and
member paths must apply the same rule; do not infer a child from history, model,
provider label, last transcript response, fork ancestry or a different worker.

This is a read of execution eligibility, not permission to submit during page
rendering. Do not use the historical/receipt read resolver to enable a composer:
being allowed to display an old conversation does not grant current execution.
Prefer passing through the existing interactivity resolution result where that
avoids inconsistent duplicate resolution. Keep the existing backend-neutral page
contract and unaffected adapter behavior; no new API, DTO, native call, model
request, resolver framework or browser polling is needed.

Keep `Summary.Codex.ThreadID`, lifecycle/recovery root, original roster identity,
member selection and stored provider binding unchanged. A current target is a
page projection, not a rewritten session or adopted caller. Ordinary unbound
pages retain their original target through the existing supported legacy
resolution. Missing, stale, malformed, ineligible or transitioning authority
must follow the existing unavailable/noninteractive result; never restore an
enabled composer by falling back to the original root or another current
thread. Preserve the existing truthful error/read-only behavior and UI feedback.

The initial server target, browser's frozen dispatch target and freshly loaded
transcript must agree for a send to proceed. Preserve the existing generation,
selected-worker/provider, stale-response, dispatch-thread, receipt, pending
request and idempotency guards. A binding change after rendering may make the
page stale; its send must still refuse without a request or implicit retarget.
Do not weaken the equality check, overwrite an in-flight dispatch identity,
replay a draft automatically, retry an uncertain submission or clear pending
receipts. Existing ordinary refresh/reopen obtains the new valid page target.

**D owns** the minimal server page/interactivity projection and nearest existing
bound-page/resolver and submission-guard fixtures. Expected production edit is
`server.go`; use the smallest directly relevant existing tests. No A0 maintenance
source overlap is expected. Root sequences index/commit/publication windows;
D must preserve A0's concurrent files and return any actual overlapping test
path before editing it. No frontend rewrite is authorized by this server cause.
If the existing UI fixture requires a small assertion to exercise the strict
submit path, that is test coverage, not permission to change its guards.

**One focused acceptance batch:** render a provider-switched lead and an exact
selected ready member with distinct original/current IDs. Assert the emitted
selected/composer target is the current child while original session/member and
lifecycle identities remain unchanged. Load the transcript through the existing
bound resolver fixture and exercise the real submission path: one valid submit
uses the same current target and existing idempotency/receipt identity. Include
the unchanged legacy/unbound page, and unavailable/unfinished binding or retired/
wrong-member refusal with no enabled send. Between page render and submission,
change the bound target or selected worker/generation; the existing stale guard
must refuse with zero new send and preserve any pending request. Use the existing
fixture's hooks, not a mock-only target overwrite or new browser harness.

Run the directly affected Go/UI quick selectors in the repository Nix environment
and record exact source, selectors, results and scope. No unchanged full browser,
native or provider campaign is required for this narrow correction. D supplies
the final patch/check evidence and concise technical rationale for root review.
Root owns composed final review, exact build/pins and operator activation; live
acceptance first verifies that refreshed lead/member pages agree with their
current transcript and ordinary controls. No unrequested paid test message or
foreign session mutation is implied. Rollback is a code-only page projection
change with no stored-state migration, but the prior renderer retains the known
unsendable switched-page limitation. A0's failed maintenance-attempt diagnosis
is independent and must settle before another activation attempt.

### A0 maintenance ancestry correction: retain original and current anchors

**Sufficient narrow continuation brief; root conditionally releases A0's
disjoint maintenance source window.** A0 confirms that `maintenanceChildren`
enumerates only current actor keys. Original logical IDs are retained in a
separate origins set but never used as native descendant anchors. The saved
passive evidence shows idle children of a validated original lead that current
anchors do not cover. This demonstrates the enumeration gap; it is not an
at-failure loaded-thread trace or proof identifying the exact historical
rejected threads. Actual private identities remain in the verified ignored,
untracked evidence and are not copied into this design or project fixtures.

Derive one bounded ancestry-anchor union from each already validated actor:
its current target and, when present, its frozen
`Participant.Binding.Current.Key.OriginalThreadID`. Both anchors map to the
same retained logical actor. For legacy unbound actors they coincide. Use only
these authoritative original/current identities; do not enumerate arbitrary
history receipts, earlier intermediate provider children or unrelated ancestors.
Keep the current effect-target map and participant `Thread` unchanged. An
ancestry anchor permits ownership discovery, not a native effect against the
anchor or permission to resume a superseded original.

Use the existing native descendant enumeration for both anchors, with its same
service/socket/session/incarnation/freshness checks, finite page/result bounds
and invocation budgets. Share the anchor rule between inventory and pause-time
descendant discovery so the two phases cannot disagree after capture. Reuse an
anchor query when original and current are identical; do not add a separate
recursive ancestry scan, live probe, timeout increase or retry policy.

Deduplicate repeated discovery of the same child under anchors belonging to the
same validated actor, retaining deterministic existing output/parent-owner
semantics. The same child claimed by different independent actors remains an
ownership ambiguity and refuses. Independently retained original/current lead
or member IDs and established utilities retain priority over generic descendant
classification; ancestry cannot make an idle independent worker interruptible.
Preserve the existing `Child` representation and old-owner interpretation; no
new operation field, schema, owner override or proof sidecar is needed.

An idle child under the validated original or current anchor is now recognized.
An active original-parent child must still fail the empty-only preparation
bridge before `Store.Create`, just as an active current-parent child does.
Unknown loaded threads outside the proved union still refuse. Keep the existing
provider binding, idle, Stop, generation, private-format and fresh-activity
fences and the actual old `SourcePackage` recovery owner. No archive, unload,
thread cleanup, roster/binding rewrite or broadened historical ownership is
part of this correction. The failed no-journal attempt remains terminal evidence;
this source change must not trigger an unchanged switch retry.

**Owner/files/checks:** A0 owns `maintenanceChildren` and directly affected
inventory/pause callers in the existing maintenance files, plus the nearest
`maintenanceBindingFixture` tests and concise owning technical explanation if
needed. D's `server.go` and composer fixtures remain untouched. D receives the
first index/commit/publication window; A0 follows only after D releases it and
root sequences the next window. Source edits may proceed independently within
those disjoint paths.

Extend the existing bound-root/child fixture with distinct child pages for
original and current anchors. Prove recognition of both idle children, active
original-child refusal before creation, one result for duplicate same-actor
discovery, protection of an independent sibling and utility, cross-actor
ambiguity refusal, and continued unrelated-unknown refusal. Exercise the shared
rule through inventory and pause with existing fixtures; retain legacy
single-anchor behavior and original/current participant effect-target assertions.
Run the directly affected Go quick batch in the repository Nix environment and
record exact selectors/head/results. No additional live inventory, native probe,
full browser campaign or second operator attempt belongs to this design check.
Root owns composed review/coherent final inputs and the next one-shot activation
only after these changed inputs are accepted.

### Activation after the idle refusal: one bounded completion-triggered attempt

**CANCELLED by the user's subsequent correction.** No completion observer,
idle-window driver, wait adapter or portal-only fallback is to be allocated or
launched from this section. The required path is built-in automated pause,
upgrade and resume for active bound workers. The material below is retained
only as superseded rationale; no adapter was implemented or launched.

**Sufficient operator continuation brief; no product-source change selected.**
A0's saved metadata/timeline conclusion establishes legitimate active retained
work and an owned active child spanning the latest attempted preparation. It
does not demonstrate a new source defect, an exact historical RPC actor trace,
or a known completion time. The later lead/diagnostic turns must not be used to
explain that earlier interval. Private foreign identities and activity details
remain only in the verified ignored/untracked evidence. E's effect reconciliation
establishes no created operation and unchanged application selection for that
attempt. The subsequent ordinary notification was actually delivered; it is
distinct from maintenance continuation and is not inferred from a scheduled wake.

Select **one finite observation of the exact outstanding turns, then at most
one strict bridge invocation**. Keep the final reviewed/built application and
system inputs. No source, pin, product build, native acceptance or unchanged CI
redo follows from an idle refusal. Do not select a portal-only backport now:
these facts identify concrete outstanding turns, but do not establish that
ordinary global idleness is unattainable. Nor do they prove that the full
candidate can be applied as a compatible portal-only update. The retained
helper incompatibility and native-restart requirement remain truthful.

The earlier fixed-delay driver is insufficient for this next attempt. Reuse E's
existing registered outside-native service, wrapper outcome handling and exact
normal-notification semantics, with a new exact service/request identity where
the launch contract requires one. Its invocation must run outside the native
cgroup being replaced. Replace only the blind delay with a small disposable
consumer of the **existing pinned Codex client observation API**. There is no
proved packaged completion-wait CLI to invoke; the supported reusable seam is
`ObserverOnly`, `ObserveEvent`, `Subscribe`, one setup `ReadTurnState` per target,
and `FreezeObserverWrites`. This is an operator adapter, not a new installed
command, persistent observer, protocol, product framework or verification
utility/model turn. E owns preparation within root's allocation; root alone
owns launch and cost. Architect writes no adapter or application source.

Bind the private input to the actual selected source/profile token, native
process/socket epoch, existing typed claim and exact final source/candidate
build. Freeze only the known outstanding thread/turn pairs from A0's evidence
and the final own checkpoint turns that are still active when root arms the
service. A0 and other preparation owners finish ordinary work and return before
the final arm where possible; the launching root turn is explicitly included.
Do not treat observer subscriptions or a wrapper receipt as completion. No
member settings, queued work, goals, provider binding or session state changes
are needed. Root's handoff then ends its turn normally.

The observer uses one connection and one absolute ten-minute observation
deadline. Establish that each requested thread is still the exact already-loaded
target on the captured native epoch. Use the existing `Subscribe` attachment,
which sends no prompt or thread-setting override in observer mode; refuse absent,
archived, rebound or otherwise unproved targets. After subscriptions are ready,
one bounded `ReadTurnState` per target reconciles completion during setup. It
must report the same saved turn; a different latest turn refuses rather than
being adopted. Join setup calls, freeze observer writes on that generation and
publish a fixed ready result. Keep ordinary SDK RPC bounds; the observation
deadline does not increase native-call timeouts.

Consume only exact `turn/completed` notifications for the frozen target/turn
pairs and connection generation. A normal completed turn satisfies its target.
Failed/interrupted completion, a replacement turn, lost/invalid coverage,
disconnect before dispatch, changed input identity or the absolute deadline
ends observation without invoking the switch. No reconnect, polling read,
history-content retention, automatic restart or retry loop is permitted. The
callback is bounded and memory-only; it must not call the SDK or retain/print
unrelated notification content. Setup completion and event completion share
the same tiny pending-target set; no durable completion ledger is introduced.

When every frozen target is normally complete, invoke the existing exact
typed-claim direct candidate switch with `--repair-idle-preparation` **once**.
The observation only chooses when to try: it grants no maintenance admission.
The candidate's fresh complete inventory, strict unknown/idle checks, transition
lock, source/profile token, claim, provider authority and old-owner format checks
remain authoritative for the whole registered service set. A new task or
unobserved actor can still cause refusal; do not broaden the watched set or
repeat the switch automatically. The absolute observation deadline stops
governing once the ordinary switch has been invoked; its own worker, budgets,
status and recovery then own the result.

After dispatch starts, expected native shutdown is owned by the real operation,
not an observer failure that may kill or relaunch it. Close the observer through
ordinary SDK cleanup and retain the wrapper's actual exit/result. Preserve
0700 host-area/0600 ignored-untracked input/log/result files and no raw private
output in chat, ordinary Nix logs, store/cache or published artifacts. Distinguish
observation-refused/no-switch, command-refused/no-journal, journal-owned and
command-completed outcomes; absence remains unknown. Retain the actual new
operation ID only if preparation creates one. Recover only that original
journal; no synthetic owner/record or forced cleanup is permitted.

Reuse the already demonstrated ordinary root-notification path after a terminal
wrapper result, with its one stable message ID and existing idempotent semantics.
Do not promise a wake until its real receipt is observed, and do not confuse it
with an empty maintenance operation sending a continuation. A missing/busy
notification never retries activation. Retain the service and private result
for a later ordinary operator read if notification is unavailable.

**Acceptance and stopping condition:** E prepares this one adapter against the
existing pinned client in the normal environment; no candidate package rebuild
is needed. Inspect exact argv/input binding and exercise a compact disposable
event fixture plus harmless command substitute: setup-completion race and valid
completion launch once; wrong/replaced turn, failed completion, coverage loss
and deadline launch zero times. Keep all logs private. Do not rerun existing
application suites to validate this operator glue. Root releases one observation
window and at most one switch. Observation expiry or a fresh idle refusal ends
this attempt with its evidence and no automatic follow-up. If legitimate work
still prevents activation, that result is the concrete boundary for a separate
bounded proof of an ordinary compatible portal-only recovery update; such a
route is not assumed or authorized by this brief.

After actual successful selection, root/E verify package/profile and native/
helper/provider-worker generations, portal health, preserved original/current
bindings, refreshed composer/transcript agreement and genuine monitor/reporting
caller continuity. B retains its already assigned CPU acceptance. The final
source/build/review evidence remains valid for its actual scope until relevant
inputs change. This design grants no session interruption, archive/unload/delete,
model/settings change, default integration, merge or machine release.

### Automated active upgrade: compatible control-plane repair, then managed cutover

**Sufficient implementation brief; root accepted this two-phase direction.**
This supersedes idle-only activation, completion observation and legacy-active
exceptions for the current recovery. The outcome is built-in automated pause,
upgrade and resume of active current-bound workers. Legitimate unrelated work
need not finish first. A0 owns both necessary source changes, quick checks,
technical documentation, commits and fixes; E owns exact source/build composition
and later operations under root's release. No new maintenance framework, journal
owner rewrite, public observer or synthetic roster/binding is required.

**Source bases and immutable interface.** Phase 1 is a minimal control-plane
repair on the actual selected-source lineage, retained as
`c94fc0d88154f8b7c2077f679e5e49ed63f97650`. E binds this full source identity to
the already saved selected-package/build evidence before consuming the branch;
if that evidence differs, return the exact mismatch rather than substituting
the full final target. Phase 2 starts from the reviewed final
`6a144c79055dc9f3d328f1a4e21cfe85360f231e`, adding only the provider-fence correction
needed below. A0 supplies distinct exact committed heads and source diffs for
the two packages. E keeps the selected-source dependency graph/native package
for phase 1 and the accepted final graph for phase 2. Source/build outputs,
profile tokens and package paths must not be interchanged. No source branch,
profile, service or package action is performed by this design.

**Why two phases are necessary.** Old schema-2 `Store.Active/loadStatus` readers
directly decode the operation, and old `SuppressActive` can directly update it.
Command owner forwarding before decoding does not repair those already-running
readers. Giving a new operation a different `SourcePackage` alone is therefore
insufficient. Moving binding proofs into opaque preparation would additionally
require changing source/restoration semantics and cannot be treated as an
already compatible format. Instead, first select corrected readers through the
ordinary compatible profile switch; then create the active bound operation
with the genuinely selected, immutable corrected source as its actual owner.

**Phase 1 content and native compatibility.** Backport only the accepted
maintenance current-binding inventory/ancestry, frozen participant proof,
identity/Stop/controller/status/admission and terminal/cancellation/recovery
corrections needed to own active bound operations. Retain the source's supported
legacy formats and historical immutable owners. Add the provider mutation fence
and exact existing provider-worker generation refresh described below. Keep
Codex/CW versions, model catalog, startup policy, reporting/helper registration
arguments and contracts, storage, native capacity and all unrelated product
changes at the actual selected-source versions. In particular, do not backport
the final helper-reader equivalence change into this intermediate package.

The selected-source host already has an ordinary native-preserving profile
switch: unchanged native, reporting policy and complete normalized registration
arguments allow the package-path change, while the actual launch marker remains
unchanged. Its normal activation refreshes portal/router/coordinator services.
Phase 1 adds no new native/helper requirement; the running older helper retains
its exact executable, arguments and known reporting limitation throughout this
short prerequisite. Do not claim that helper refresh occurred or that its old
reader supports current bindings. This is a bounded compatibility statement
about this maintenance-only delta, not permission to select the full final
package using the older permissive equivalence check.

Prove phase-1 compatibility at the actual public switch and candidate `_activate`
seams using the saved complete launch tuple: exact native path, reporting policy,
complete normalized argv, capacity/storage and immutable launch marker. Both
preselection and activation must take the ordinary no-native-restart path.
There is no force, skipped validation, temporary registration override or
rewritten launch marker. The selected profile actually advances to phase 1,
portal readers actually restart onto that package, and provider workers actually
join/restart onto its fenced implementation under the transition exclusion.
Existing generation checks make retained old host commands refuse after waiting
across selection. No bound maintenance operation may be created until these
reader/worker generation effects are established.

**Provider fence in both packages.** Add the existing foreign-maintenance
admission check to every supported entry that can accept a new provider switch
or change its effective route. Use `require_no_foreign_maintenance!` after
acquiring the existing current-generation shared lock and validating its token,
before taking request/worker/creation/runtime/team locks or writing a new intent.
Preserve the public request's existing nonblocking shared-generation acquisition;
do not turn exclusive writers into wait-all behavior. The fork-worker entry
must make the same check before `fork-worker.lock` and before any snapshot,
native effect or binding projection. Cover the existing reserve/first-intent/
commit callbacks, selection-only/creation-binding paths and legacy scoped/recovery
entries according to their real caller contract. Reuse an already-proved parent
guard only where the same generation ownership spans the complete effect;
otherwise add the same local guard before the effect. Do not take a provider
request lock and then wait for generation EX, or acquire a new long-held lock.

Preparation's normal generation EX joins already admitted provider work before
publishing the maintenance journal; unfinished provider operations retain their
ordinary preparation refusal. After publication, a new request/worker acquiring
generation SH observes the nonterminal maintenance record and refuses/holds
without route mutation. Cancellation and recovery do not exempt provider work
from this fence. Maintain truthful existing worker held/error handling without
timers, spinning or hidden retries; a maintenance hold must not mutate a provider
operation into fabricated success or consume its request. Read-only status stays
available; existing cancellation/bookkeeping may remain available only where it
cannot change a route or issue native effects. A0 supplies a compact entry-to-
guard table from these already implicated functions, not a general provider audit.

The retained running provider worker would otherwise continue executing old
Ruby code. Backport the already accepted `configure_user_services` exact-unit
`try-restart` for existing provider state, under the same transition ownership;
do not start a second worker, change settings, or drop an existing provider
operation. Its original recovery state remains authoritative. Phase-1 activation
must prove the new worker generation before maintenance begins. Phase 2 also
contains these guards so provider requests cannot enter during target startup
or continuation intervals. This small delta means the final application output
changes; previous UI/CPU/native results remain evidence for their unchanged
scope, not proof of the new source head.

**Phase 2 entry and owner.** Invoke the final corrected candidate through the
existing typed-claim public `switch --source FINAL_SOURCE --from-candidate`,
without an idle-repair option. The final candidate's corrected reporting-reader
comparison must select managed restart for the actual retained helper tuple.
This choice must not be delegated to the intermediate source's older equivalence
predicate, which was deliberately preserved for phase 1. The ordinary
`start_maintenance_switch` records phase 1 as `SourcePackage` and the real source
profile token, and dispatches preparation to that selected corrected owner.
Preparation preserves the actual source/native/service identities and freezes
current bindings for active lead/member participants. No field stands for a
different package and no existing operation is adopted or rewritten.

The normal source worker then owns notices, bounded grace, interruption of
remaining work, writer drain, source exit, full-target activation, destination
proof and stable-ID resume. Its saved operation remains the protocol owner even
after final selection. The final activation's held path uses the existing startup
grants; it must not fall through generic idle reconciliation. Current effect
threads, original roots/members/incarnations, provider revisions, source turns,
StopRevision and uncertain submission receipts retain the accepted bound-proof
contract. Original/current aliases must address one Stop participant. A change
of binding or authority refuses effects; it never retargets a continuation.

**Cancel and recovery.** Before phase 1 selection, the original source remains
selected. A partial phase-1 selection follows the existing forward profile/
pending recovery, with no bound operation created until readers are ready.
Once phase 1 is selected, it is the real source, not a temporary overlay. A
pre-cutover Cancel of phase 2 restores/resumes under that exact source and its
saved token; it does not pretend the older original application is still selected.
After source shutdown or final selection, the existing operation-owned startup/
activation/restoration recovery continues from its saved real phase. Retain
source/candidate roots, operation ID and worker invocation. Do not roll back an
unfinished bound record to an old strict reader. Do not start a replacement
operation to clear uncertain effects. Old failed no-journal attempts remain
terminal evidence and do not become this new operation's owner.

**Files and sequencing.** A0 backports the directly required
`portal/cmd/workspace-portal/maintenance_{control,pause,cutover}.go` changes and
`portal/internal/maintenance/{types,store,admission,controller,restoration}.go`
changes only where needed, plus their nearest existing fixtures. Existing
source-compatible supporting maintenance files may be included only for a
concrete compile/behavior dependency. Provider guards belong in
`libexec/workspace-provider-sessions.rb` and the directly implicated legacy
paths in `workspace-codex-providers.rb`; the accepted provider-generation refresh
belongs in `libexec/workspace-host`. Update `docs/workspace-updates.md` with the
source-bound first-upgrade procedure and explicit phase-1 helper limitation.
Do not include composer/CPU/UI or broad host registration changes in phase 1.
Apply the provider fence to the final branch as well. Root sequences branch/
index/publication windows; E may prepare exact phase-1 consumers as soon as the
immutable source/build interface is released, but activation waits for review.

**Focused acceptance.** One related disposable batch must prove phase 1's actual
old-source public switch plus target `_activate` preserves native/helper launch
and refreshes portal/provider worker generations. It must then exercise the
actual final-candidate entry selecting managed maintenance, with phase 1 as the
immutable owner, for an active bound lead/member and active legacy member/child.
Use the existing host/maintenance/binding fixtures, not a new harness. Verify
pause and resume on exact current targets, original/root preservation, Stop
before/after admission, Cancel on the real phase-1 source, drift refusal, and
uncertain-send reconciliation with no duplicate effect. Preserve genuine
unknown-thread refusal and original/current descendant protection.

Exercise direct provider request, worker and internal-effect entry guards with
maintenance published between generation-lock acquisitions: no new request
intent/route/native effect may pass; pre-admitted work joins before preparation.
Include old-generation waiter refusal, ordinary valid operation after terminal
maintenance, and retained provider recovery state. Prove lock order through the
actual host seams, without live unit probes or blanket timeout growth. Old
proof-free journals keep their original owners and loading behavior; new bound
records are read only by compatible live readers and the retained corrected
source. A0 records exact heads, selectors and results; root commissions final
independent review before the necessary composed builds/integration.

**Deployment acceptance.** E/root perform the two exact ordinary selections under
the held typed claim. Phase 1 must show unchanged native PID/start identity/
socket/launch marker and changed portal/provider worker generations; it is not
the final repaired application. Phase 2 must create and finish the real managed
operation with active participants, replacement native/helper provenance and
ordinary stable resumes. Verify final profile/package, portal health, composer/
transcript agreement and caller continuity; retain B's CPU acceptance ownership.
No global idle window, completion observer, model-setting change, foreign-session
stop/archive/delete/unload, default integration, merge or machine release is
authorized or required by this brief.

#### Phase-1 launch evidence: actual marker, not selected-package plan

The saved selected-package registration plan is a complete candidate input, but
it is not the retained native launch. Their package paths and digests differ.
The saved launch-marker projection omits `launch.argv` and `launch.storage`;
the helper projection records selected flags without proving the complete
invocation. Neither omission may be filled from the selected-package plan or
the invoking shell's environment. This is a fixture/preflight evidence gap;
A0's independently released source implementation and disposable checks continue.

The selected source's `launch_codex` writes `registration_marker` immediately
before native exec. That marker contains the complete registration argv,
registration policy, capacity, native/package paths and registry-owned storage.
`decode_registration_marker` validates the complete argv against the owning
package's reporting contract; `marker_has_semantics?` compares native, storage,
policy, capacity and `registration_argv_equivalent?`. The latter permits only
the already supported reporting-command package-path difference after checking
both complete invocations. It does not infer argv equality from digest equality
or project a selected-package plan backward onto an older launch.

**Bounded evidence contract.** First use any already retained full marker and
process evidence that actually contain these fields and are bound to the saved
launch identity. A0 may identify that evidence directly. The currently supplied
projections do not contain it. If no such full record exists, E may, after root's
execution allocation, take one passive snapshot of the exact registered native
unit/process and launch-marker path already identified in its private input
packet. This is not a native inventory or an RPC. Read only:

- The complete marker, using its existing private-file and size rules. Preserve
  its hash, workspace, complete `launch` object and immutable package contract;
  require the hash to match the saved launch or return a drift result. Validate
  reporting argv before retaining it, so unexpected values are never printed.
- The unit's `MainPID` and active/substate, and the same process's UID, start
  ticks, executable and complete NUL-delimited command line. Bind these to the
  saved native identity and read identity again after collection. A changed or
  vanished process makes the sample unavailable; do not select another process
  or signal anything. Wrapper versus native executable resolution must use the
  existing immutable package relationship, not basename equality.
- In memory, verify the command line's complete registration prefix against
  the marker, its storage overrides against `launch.storage`, and its final
  `app-server --listen` endpoint against the registered socket. Retain the
  complete argument count/hash and comparison outcomes. Keep provider argument
  values private; their count/hash can establish preservation without claiming
  that the native launch's provider is every worker's current provider.
- From that process's environment, retain only `CODEX_HOME`,
  `CODEX_SQLITE_HOME` and `DEV_WORKSPACE_CODEX_HOME`, including explicit absence,
  and compare them with the launch source and marker storage. Do not retain or
  print the full environment, provider credentials, auth-file contents, config
  contents, thread data or history. Read bounded proc files without truncation;
  overflow or inaccessible data is unavailable, not a successful comparison.

This establishes the registered reporting command and its entire argument list
from the marker and the actual native configuration arguments. It does not
claim that every retained per-thread helper process was independently inspected
or refreshed. The already observed older helper executable and its known reader
limitation remain unchanged. No helper enumeration is needed for this fixture:
phase 1 changes neither native launch configuration nor that helper requirement.
If A0's actual compatibility seam depends on a specific helper-process field
outside this contract, identify that exact dependency before widening the read.

E saves only the required safe fields and comparison results in its existing
ignored/untracked private rollout area, using private directory/file modes;
chat and tracked design receive hashes, outcomes and field names, not raw proc
contents. No new monitor, sampling loop, service action or live package selection
is part of this read. No general environment-equivalence claim is necessary:
the source delta leaves launch construction unchanged, and phase-1 acceptance
must prove the native PID/start identity, socket, marker and launch inputs were
preserved while the portal/provider worker generations changed.

**Fixture consumption and stopping condition.** A0 consumes the actual complete
old marker separately from the selected-package plan and the eventual phase-1
plan. Exercise the real old-source public switch and phase-1 `_activate`
comparison; both must preserve native. Changed reporting args/policy/capacity,
storage or native path must still require the existing refusal/restart path.
Then the final candidate must select managed restart using its stricter reader
contract. Use disposable sanitized identities in tracked fixtures; preserve the
actual private input binding in E's evidence. Missing fields or a mismatch block
phase-1 native-preservation acceptance, not independent source work. No temporary
marker/registration override, force flag or implicit equivalence is permitted.

#### Two-phase build recipe correction: override the package source argument

B's saved derivation evidence establishes a concrete packaging error in the
earlier `overrideAttrs { src = repair; }` recipe: `postInstall` already contains
absolute references interpolated from the original Nix function's `src`.
Changing only the derivation attribute would build the repaired Go source while
installing older Ruby control-plane/provider files. That recipe is superseded
for both repair packages.

Use the inherited exact-base package's supported
`override { src = repair; }` instead. `nix/workspace-portal.nix` exposes `src`
through the existing `callPackage` interface, so this regenerates source-derived
phases while retaining the inherited dependency/configuration arguments and
extension composition. This is a necessary recipe correction within the released
source-only build scope, not a new packaging feature or target-flake selection.
The saved phase-1 recipe asserts its original base derivation and selects exact
repair head `e27703bf486d567bd6b032f0c73aac72111052ae`; phase 2 separately asserts
its accepted base derivation and selects
`d20f8e619289dc2f627bd2924eebfd5fffee2c82`. Neither imports the repair head's flake.
B's retained source guards show unchanged packaging and lock inputs for both.

No concrete design objection remains to that source-argument mechanism. B owns
the literal root-run recipes and evidence; root owns build launch and cost.
Actual evaluation/build must still bind the resulting derivation to the asserted
base, exact repair source and unchanged native/CW/catalog/extension/configuration
inputs. Check regenerated source references and installed changed Ruby files,
including maintenance and provider files, rather than accepting a new Go binary
as proof. Compare plain installed libraries byte-for-byte; account explicitly
for the existing shebang substitution and wrapper when checking the host command.
Do not compare the wrapper itself directly with the source script or normalize
away any other repair content. No repair code may come from the old source path.

Actual output, NAR and closure identities remain unproved until the authorized
build. A different dependency graph, lost extension composition or stale install
reference is a concrete build failure to resolve before activation, not permission
to import another flake or patch generated phases by hand. No system rebuild,
consumer repin, new source edit or live action follows from this clarification.

#### Consumed phase-1 source and cancelled first managed cutover

Root reports phase 1 actually selected and verified: the repaired portal and
provider worker run the new package, while the original native launch remains
unchanged. The following ordinary managed operation delivered pause notices,
then cancelled before source shutdown or cutover/activation intent and completed
normal restoration and continuation settlement. The final package, native/helper
replacement, composer and live CPU acceptance are still pending. Exact operation,
process and package identifiers remain in the private rollout evidence.

The selected `e27703bf486d567bd6b032f0c73aac72111052ae` source and its immutable
operation owner are now consumed recovery boundaries. Preserve their refs and
original journal; implement a necessary correction as successors on that source
stream and `d20f8e619289dc2f627bd2924eebfd5fffee2c82`. A0 owns the original-worker
causal diagnosis and correction; E owns the separately assigned effects check.
No unchanged new attempt follows this cancellation.

The recorded descendant count alone is not a cause. The next sufficient brief
depends only on A0's exact cancellation gate, failing pause/interrupt call and
nearest existing fixture. If retained historical descendants consume the pause
budget, distinguish ancestry ownership evidence from fresh loaded/active effect
targets without weakening late-child, unknown-thread, current-binding, Stop,
Cancel or stable-submission checks. If another gate or legitimate cancellation
caused it, follow that finding instead. No timeout increase, authority cache,
observer framework, unload/archive action or idle workaround is implied. This
checkpoint releases no speculative implementation and requires no repeated
inventory, packaging investigation or unchanged verification campaign.

#### Loaded-child pause correction after the first managed cancellation

**Sufficient implementation brief.** A0's accepted original-worker finding
resolves the preceding checkpoint: automatic `pause-interrupt-timeout` cancelled
the operation before source shutdown/cutover. The selected pause implementation
serially calls `turns/list` for all 1,135 saved children, including unloaded
historical descendants. The exact slow RPC is unknown; this finding does not
claim a complete rollout replay or prove that every saved child was slow. The
correction removes unnecessary historical-child turn reads from the bounded
pause path while preserving its existing deadlines and safety checks.

**Owner, files and streams.** A0 owns implementation, focused tests, technical
documentation, commits and fixes in both successor streams. Limit source edits
to `portal/cmd/workspace-portal/maintenance_pause.go` and its nearest existing
tests. Change an inventory helper only if the existing interface cannot provide
the required fresh loaded set or validated ancestry; report that concrete
dependency before expanding the file boundary. Do not redesign inventory or
maintenance. Root sequences one coherent publication window; B later prepares
the exact application builds and E retains effects/rollout ownership.

**Selection rule.** On every existing pause pass, obtain a fresh, complete loaded
thread set from the existing native listing interface under the original context
and deadline. Form child activity/effect candidates by intersecting that set
with the operation's saved children and the already validated original/current
ancestry mapping. Also classify newly loaded owned descendants through the same
existing ownership path so children loaded after preparation or an earlier
pass are included. A saved child ID is ownership evidence only within its frozen
actor/socket/session/incarnation context; it is not proof that the child is
currently loaded or active. Do not cache a prior loaded set or infer successful
enumeration from a partial response, error or expired context.

Keep the established precedence for independently retained actors and utilities:
their own participant/activity obligations win over another actor's descendant
classification. Deduplicate original/current ancestry aliases only when they
resolve to the same validated actor. Cross-actor ambiguity and an actually
loaded thread without accepted ownership remain refusals. Do not treat every
loaded thread as owned merely because its ID appeared in historical data, or
broaden ancestry through unrelated receipts/history.

Only loaded owned child candidates receive child `turns/list` and existing
bounded interrupt checks. An unloaded historical child must cause no child
turn read, resume/load or interrupt request in that pass. Preserve its journal
entry and ancestry evidence; omission from a pass is not terminal completion,
revocation of ownership or permission to delete it. Top-level participants,
independent workers/utilities and their frozen-authority checks retain their
ordinary semantics. Do not apply a blanket loaded filter to those separate
obligations or change continuation targets.

**Freshness and effects.** Keep the existing final quiescence check using fresh
loaded discovery and current participant/activity checks. A late owned loaded
child must be checked before successful pause; a late unknown loaded child must
block it. A child unloading between enumeration and its turn query uses the
existing explicit disappearance/error handling; do not convert arbitrary RPC
failure into idle. Reuse existing generation/provider admission fences and
effect-boundary revalidation of the frozen binding, actor identity, native
socket and StopRevision. Binding drift must refuse an effect rather than follow
the new route. Cancellation and timeout remain effective throughout listing,
classification, queries and interruption, with the original cancellation and
restoration paths. No longer timeout, authority cache, observer, new retry loop,
forced unload/archive or requirement for legitimate work to finish is added.

**Focused acceptance.** Extend the existing disposable pause fixture with a
large saved historical-child set and a small changing loaded set. Its fake
native client must fail the test on any `turns/list` or interrupt for an
unloaded historical child; assert the loaded owned child and active participant
checks actually occur and the pause can finish within the existing fixture
budget. Use synthetic identities, no live or foreign data. In the same related
batch prove:

- A late owned loaded child is discovered on a subsequent/final pass and prevents
  quiescence until handled; a late unknown loaded child still refuses pause.
- Original/current ancestry aliases deduplicate for one actor, while an
  independently active worker or utility retains its own checks and cross-actor
  ambiguity remains a refusal.
- Incomplete/failed loaded listing, child-query errors, cancellation and deadline
  expiry retain failure/cancel semantics without unloaded-history RPCs or a
  fabricated successful pause.
- Frozen binding/authority or StopRevision changes between enumeration and an
  effect are caught by existing effect guards; there is no stale-target effect.
  Existing source restoration and stable/uncertain continuation regressions
  remain passing, with no duplicate resume or changed original/current targets.

Use the nearest existing selectors, fake client and cancellation/deadline seams;
do not add a live inventory, real timeout wait, full native replay or new harness.
A0 reports the exact selectors and which guarantees are directly exercised
versus retained unchanged. Broader checks follow only a concrete changed input
or failure; previous passing evidence remains scoped to its original inputs.

**Compatibility, recovery and rollout.** No persisted schema, participant proof,
public command or operation-owner change is needed. Retain the consumed
`e27703bf486d567bd6b032f0c73aac72111052ae` source and
`d20f8e619289dc2f627bd2924eebfd5fffee2c82` target refs and packages, and leave the
original cancelled journal with its immutable owner and completed restoration.
Publish additive successors, not replacements of consumed history. Root must
select and verify the corrected native-preserving control-plane successor before
the final candidate creates a new ordinary managed operation: changing only
the final target would leave the old selected pause owner executing this bug.
Then use the ordinary bound-aware pause/upgrade/resume path with the corrected
selected source as the new immutable owner. Existing claim, exact package/input,
native-preservation and provider-worker generation checks remain mandatory;
reuse their accepted recipe without reopening packaging investigation. Final
success still requires actual managed cutover, helper replacement and ordinary
stable continuation, followed by the remaining portal/CPU acceptance. No
unchanged retry, journal rewrite, live action, merge or release is authorized by
this design entry.

#### Pause utility precedence: local classification, existing final live proof

**Settled same-package clarification.** Remove the provisional complete
`MaintenanceInventoryWithView` proof from every pause pass. For the selected
workspace/session/root, use the existing strict
`monitoroperation.Store.Inventory(ctx, slug, originalRoot)` once per pass within
the existing context/allowance. Add its validated utility thread IDs to the
protected set before descendant classification and immediate unknown-loaded
checking. Use the original retained root, not its provider-switched current
child. Local read, strict decode, root mismatch or ambiguous identity errors
refuse the pass; do not silently use an empty inventory.

This projection establishes only that an ID has a separate retained utility
record. It neither proves live native identity/activity nor authorizes a native
effect. A protected utility must not become an ordinary owned child, receive a
child interrupt or count as proved quiescent because it was excluded from child
checks. Independent participant precedence remains unchanged. Loaded IDs outside
the validated actor/child/utility classifications still fail immediately; no
general unknown-thread exemption is introduced.

Keep the existing mandatory final native utility quiescence/admission proof
before cutover, with its fresh identity/activity/receipt checks and unchanged
handling of `Unresolved` and `Blockers`. The pause projection must not clear or
reinterpret those fields as success. Classification is read anew each pass;
there is no cached authority, new schema or stored proof. Late utilities or record
drift are still subject to the existing final fresh check. Do not retain the
provisional prepared-view/full-proof path merely to populate protected IDs.

A0 can implement this in the existing released pause/test window in both streams.
Run only the changed focused utility-precedence regression: a strict retained
utility must be protected from child classification/interrupt and not rejected
as unknown, an unrelated loaded ID must remain refused, and the existing final
live utility obligation must still block cutover when unresolved or active.
Reuse the passing unchanged cold-history, cancellation, frozen-binding and
continuation scopes already reported; expand checks only for a concrete failure.
No additional native inventory, harness, timeout or publication permission gate
is needed. The first affected batch's reported pass remains scoped to its exact
selectors; its internal package matched no tests and is not an internal-test pass.

#### Review remediation: enforce utility proof at production stop admission

**Correction to the preceding assumption.** The accepted Important review
finding establishes that the required final live utility proof was not invoked
by production. Initial preparation and a test's explicit helper call do not
satisfy that requirement. The actual sequence is pause, writer drain, terminal
quiescence, `stop-intent`, `source-current`, native stop. Retain all other accepted
loaded-child/ownership conclusions and quick results; remediate this integration
gap directly, without restoring a full proof to every pause pass.

**Exact production boundary.** In
`portal/cmd/workspace-portal/maintenance_control.go`, the worker's existing
`case "stop-intent"` must invoke the existing strict native monitor/utility
proof before its first update setting `CutoverIntent=true` and
`Phase="stopping-native"`. The ordinary Ruby worker already calls this action
under transition exclusion after draining portals and quiescing terminals, and
only calls `source-current`/native stop after it succeeds. This requires no new
RPC/action or Ruby sequencing layer. Check existing phase/Cancel admissibility
before doing native work; recheck it in the existing journal update afterward.
Run native proof outside the store-update lock. Existing worker, source,
generation/provider and frozen participant/Stop protections remain intact.

Use the existing `maintenanceMonitorInventoryWithView` proof and its original
30-second owner/5-second complete-utility limits, capped by the caller context;
do not wrap the entire registry proof in one five-second `pauseNative` call or
renew the pause deadline. For each captured source service, validate its saved
process/socket identity and enumerate its current relevant session summaries
using the same original-root/socket selection as preparation. Include utility
owners without an active maintenance participant. Pass each summary's immutable
original root, not its provider-switched effect target. A fresh existing local
prepared view may be created once per service for this one proof invocation;
no view or live result survives into another invocation.

Reuse the strict helper's native identity, receipt, observer and execution-idle
assessment, including its `Unresolved`/`Blockers` semantics and error propagation.
A local ID list or a nil classification error is not proof of utility safety.
Any unresolved execution/delivery, active utility, ownership mismatch,
incomplete/unavailable proof or deadline/cancellation must prevent stop
admission. Do not clear blocker fields, manufacture termination, or call the
whole preparation inventory, which rebuilds participant/child state. The helper
may be factored into a small caller-specific loop in `maintenance_monitor.go`;
its proof contract and limits stay unchanged.

This proof runs once on the normal transition into cutover, not in every pause
pass. A later fresh attempt before cutover must prove again. An already persisted
`CutoverIntent` keeps the existing idempotent recovery path: native may already
be gone, so do not impose a new source-native proof on that recovery. Cancellation
observed before or after proof must retain its ordinary outcome. On refusal,
leave `CutoverIntent`, `SourcesStopped` and `ActivationIntent` unset, preserve
the saved drained-portal/terminal restoration set, and propagate through the
existing recovery-required/Cancel restoration path for this same operation.
Do not claim automatic restoration merely from proof refusal or create a new
operation to bypass it.

**Owner and one changed regression.** A0 owns both streams, with the necessary
`maintenance_control.go`, small monitor-proof caller helper and nearest fixture
files added to its already released correction window. Replace the test-only
manual proof call in `TestMaintenancePauseUtilityProjectionKeepsFinalLiveProof`
with the actual worker `stop-intent` request after the fixture's pause/drain
checkpoint. Use that single focused selector with subcases: a utility becomes
unresolved or active after preparation and the production request refuses with
cutover/stop/activation flags unchanged; an ordinarily safe utility permits the
same production request and ordinary next-state sequence. Assert proof-call
placement/count so removing the production call fails the regression. Preserve
the existing unknown-loaded classification assertion and utility no-child-effect
assertion; the test must not compensate by separately invoking the helper.
Reuse the existing fixture's source/worker identity setup rather than weakening
production admission. No real wait, native inventory or extra harness is needed.

Run that changed regression only, retaining the otherwise passing quick scopes
and independent review conclusions. Root applies its narrow review-remediation
disposition; no second full campaign follows from this wiring. Unconsumed
loaded-child commits may be folded as root authorized, preserving old refs and
expected-old publication leases. Consumed original source/target boundaries and
the terminal cancelled journal remain immutable. B awaits genuine corrected
heads before building; no packaging, schema, owner, claim, budget or live-action
change is introduced by this brief.

#### Urgent portal delivery independent of the remaining managed-pause failure

**Changed strategy after two actual failures.** Root reports the second managed
attempt again failed with `pause-interrupt-timeout` before cutover/native stop/
activation and completed terminal cancellation and source restoration. Counts
and worker CPU/wall time do not identify the failing call. The actual selected
source is now `633fa9cb438774b2ba4d600897ec5d61d345fa0d`. Preserve both consumed
repair sources, final target `ffecb940983131ea6b8d240b3481f9554f9f21be`, their
packages and the original terminal journals/owners. No third unchanged managed
attempt or idle-window workaround follows.

The urgent portal/composer and measured CPU fixes can be delivered separately
through the already demonstrated native-preserving package selection. This is
an explicitly scoped intermediate delivery after the two failures, not completion
of the full helper upgrade or removal of automated active pause/resume from the
user's requirements. It supersedes the earlier requirement to hold those portal
fixes behind the managed native/helper rollout. A0 remains source/test owner;
B owns exact application build preparation, E effects and root allocation,
review disposition and activation. No architect source or live action occurs.

**Sufficient source package.** Add only the reviewed behavior from
`1b965cb19a8d50fdba8cd38425fde44daa6c275c` (pending communication ID projection)
and `8adc45af9a11f060ecc88805d9841605d5579099` (composer current-binding page
projection), with their direct tests, as an additive successor of the actual
selected `633fa9cb438774b2ba4d600897ec5d61d345fa0d`. Preserve that selected
lineage and all maintenance/provider guards. Do not copy the full final package,
its broader UI changes or its stricter reporting-reader comparator.

The bounded dependency check found the communication patch's preceding store,
service and worker code already identical at the selected source. Its resulting
production files also match the reviewed final equivalent. Composer rendering
already has `normalizeInteractivity` proving and rechecking the current lead
target in `Summary.Tmux.CodexThreadID`, `ResolveConversation` for ready members,
and the existing bound-worker fixture. Its patch needs no new backend/native
API. Differences elsewhere in `server.go`/`server_test.go` are the separate
instruction-reconciliation change; preserve the selected implementation there
rather than importing or replacing the whole files. The relevant packaging,
lock and Go dependency declarations show no required change for these patches.
This establishes a sufficient source plan, not an already applied/compiled build.

Files are `portal/internal/communication/{store,service}.go`,
`pending_selection_test.go`, `portal/internal/web/{communication,server}.go`,
their direct test additions and `composer_handoff_contract_test.cjs`. Carry only
the owning commit hunks. CPU enumeration keeps the existing lock/stamp/strict-load
selection, detached ID slice, 16-message rotation and readiness retry; Dispatch,
codecs and final authority/effect checks remain unchanged. Composer rendering
uses the verified current effect target for the selected lead/ready member while
preserving original roots, provider binding, generation, stale-page refusal and
idempotent receipt/submission rules. An unavailable or changed selection remains
noninteractive. Do not weaken dispatch to make the old original-thread seed work.

**Checks and review scope.** Run one affected batch on the new base containing
`TestPendingSelectionRefreshAndReconciliation`, the three `TestPendingEndpointIDs`
cases, `TestCommunicationPassIDRotationAndCancellation`,
`TestSessionPageSeedsCurrentComposerTarget` and
`TestSessionPageRefusesUnprovedComposerTarget`, plus the changed existing Node
composer-handoff contract. These cover the actual new-base dependency and target/
receipt seam; no full native/browser campaign or repeated benchmark/profile is
required to select this package. Reuse earlier independent conclusions for the
unchanged patches; root reviews the additive backport and exact dependency/native
compatibility boundary under the mandatory procedure before activation. A real
CPU improvement remains a later measured acceptance, not a consequence inferred
from compilation or the earlier microbenchmark.

**Build interface and ordinary activation.** B derives exactly one application
from the existing saved phase-1 base composition and its asserted derivation,
using the supported `inherited.override { src = exactPublishedPortalRepair; }`
recipe. Preserve its native, CW, catalog, extension, config and service contracts;
do not import the final target's flake or rebuild/repin the system. Bind the new
source/output and unchanged dependency identities in the existing receipt. The
selected host and candidate activation must retain the ordinary no-native-restart
decision for the actual saved launch tuple. This is justified by the restricted
source delta and unchanged old comparator, not by using that comparator to admit
the full final package.

After E's existing exact-effects check confirms the original attempt is terminal
and no pending transition conflicts, root uses the ordinary typed-claim compatible
selection from the actual selected source. The expected effects are the new
portal/service generation and unchanged native PID/start/socket/argv/marker and
retained helper executable. Existing provider worker refresh and generation fences
remain in force. A refusal is a new concrete compatibility result to reconcile;
never force equivalence or rewrite a launch marker, owner or journal. Keep the
old immutable package for ordinary package/recovery handling.

**Visible acceptance and truthful residuals.** Verify the new portal profile and
health, then have D perform the already owned read-only refreshed composer versus
current transcript check on the affected page. Do not replay a production message
to demonstrate submission. B performs the already assigned bounded comparable
portal CPU measurement and reports workload/measurement limits. Native/helper
replacement, old-helper reporting/monitor limitations and the full managed upgrade
remain explicitly unresolved. No unrelated UI feature is claimed live.

**Managed-pause disposition.** A0's already assigned original-worker cause packet
is the sole next input for a separate minimal correction. The repeated timeout
does not prove a specific child, ownership read, decoder or RPC caused it. No
faithful next correction is released until that packet identifies the remaining
call/controlflow and a nearest disposable regression that reproduces it. That
decision does not hold this sufficient independent portal package. Retain the
existing budgets, loaded/late/unknown and frozen-authority protections, final
utility stop admission and original source restoration/stable continuation. No
budget growth, authority cache, observer framework, cleanup or full-rollout retry
is authorized as a substitute for the remaining causal proof.

#### Deployed portal hotfix: CPU remains open; managed diagnosis parked

Root reports the ordinary native-preserving hotfix actually selected as profile
322. Its source is now consumed:
`b525352010bc0147065dd1a4fa0243ecb133d421`, containing the reviewed CPU ID-projection
and composer backports. E/D retain live acceptance. B's one exact six-second
sample of the new portal measured 587.982% CPU; uncontrolled workload prevents a
same-workload regression claim, and the user's CPU issue remains unresolved.
Future source changes must be additive successors of this deployed head and
preserve its native/CW/reporting/comparator/helper graph and composer behavior.

B owns the single newly assigned bounded actual profile and nearest-hotpath
attribution. The architect will consume that result and release only a
source-supported minimal CPU correction and its focused check. No second profile,
duplicate source audit, speculative cache/throttle or new observer framework is
part of this design checkpoint. The successful ID-projection backport is not
evidence that the remaining CPU cost has been explained or fixed.

A0's saved second-attempt conclusion proves automatic cancellation/restoration
after `pause-interrupt-timeout`, with no native stop or cutover. It does not
identify the failing call: the recorded worker wall/CPU duration includes
restoration, and the timeout reason covers several pause branches. The final
`stop-intent` utility proof was never reached and cannot be attributed as that
failure. The smallest missing evidence is a static stage plus monotonic timing
at the failing existing pause boundary/final allowance check; no thread/history
payload is required. The managed issue remains open and parked. This statement
does not release diagnostic edits, another native inventory or a third managed
attempt. Original consumed packages, terminal journals, immutable owners and
source-restoration evidence remain intact, independently of urgent CPU delivery.

#### CPU correction: skip unchanged captured-delivery persistence

**Sufficient implementation brief.** B's one accepted profile of the actually
deployed portal shows the communication worker, `Dispatch`, strict ledger reads
and `reconcileCapturedPi` on the measured CPU path. The sampled shares overlap;
binding decoding also has other callers. Source confirms the reconciliation
callback always reconstructs and saves the whole aggregate after setting its
outcome/status/detail, even when the complete resulting record is unchanged.
That write also changes the pending-selection file stamp. No current queue or
outcome distribution was inspected, so neither the frequency of these no-op
writes nor the total removable CPU is proved. This finding is sufficient for
the following narrow correction; stop investigation and implement it.

**Owner and boundary.** B owns source, focused tests/benchmark, commit/publication
and fixes in an additive successor of consumed
`b525352010bc0147065dd1a4fa0243ecb133d421`. Production changes are confined to
`portal/internal/communication/endpoints.go`, specifically the existing
`reconcileCapturedPi` writer callback. Direct regression/standard benchmark
additions belong in `endpoints_test.go`; the existing `pi_recovery_test.go`
authority regression is retained. No store format, schema, public API, scheduler,
general cache, decoder, provider protocol or maintenance change is needed.

**Exact no-op rule.** Preserve the initial fresh read, original captured record,
existing terminal early-return semantics, expected-input proof and each ordinary
`Pi.Lookup`. Enter the same `writeEndpoints` admission and exclusive locked fresh
read, then require the existing full original-record equality/CAS and non-nil
captured delivery. Only after these checks, compute the complete next record
using exactly the current outcome/status/detail rules. If the complete next
record is equal to the current locked record, return success from that callback
without aggregate serialization, transition reconstruction, replacement or save.
Equality must include all record fields and exact nil/pointer contents; it is
not a status-only, outcome-only or digest-only comparison. Do not use a previous
lookup result or pending enumeration as authority to take the shortcut.

Construct the candidate without mutating the locked record or its aliased
delivery first: copy the message and the `PiDelivery` value whose `Outcome`
changes, leaving the original comparison baseline intact. Nested values that
this callback does not change remain unchanged. The existing full-record
comparison is sufficient; do not JSON-clone the whole aggregate to detect a
no-op. Move the old-aggregate serialization to the real-change branch, before
assigning the candidate into the aggregate, so transition validation receives
the true prior state. Every real change still runs the original transition
validation, `replaceAggregate` and `Store.save`. Missing record, changed original,
invalid strictly loaded state, cancelled context, refused writer admission or
unavailable lock keep their existing outcomes and cannot become no-op success.
Expected-input or lookup failures still map to `unknown` exactly as before; an
unchanged resulting record may skip persistence without claiming a positive receipt.

All lookup/retry opportunities, authority and generation admission, cancellation,
locks and native effect rules remain in place. In particular, repeated unresolved
lookup still occurs on each ordinary reconciliation; this change suppresses only
identical persistence. Captured deliveries cannot resend after lost replies or
revocation. The no-op path leaves both ledger bytes and file identity/stamp
unchanged, preserving pending-selection reuse without caching authority. Actual
accepted, negative, detail/status or receipt-related changes continue to persist
through the same validated path.

**Focused acceptance.** Extend the existing captured-Pi/lost-reply fixture and
run one related package batch proving:

- Repeated identical unknown results still call `Lookup` each time and never
  resend, while ledger bytes, identity and the existing file stamp stay unchanged.
  Assert this through the production reconciliation/admission path, including
  that admission and fresh CAS were not skipped.
- Unknown-to-accepted and unknown-to-`not_submitted` changes persist; a changed
  `Detail` or status is not mistaken for an unchanged outcome. After saving,
  ordinary strict reload and terminal/retry semantics remain valid.
- Original-record drift while lookup is outstanding still conflicts, even if
  the eventual proposed status/outcome would appear unchanged. Preserve existing
  cancelled-lock/admission and lost-reply/revocation authority regressions.

Use the existing test doubles and selectors, including
`TestTypedPiCaptureIsLookupOnlyAfterLostReplyAndRevocation` and
`TestPiCommunicationLostReplyOriginalLookupAndNegativeHoldNeverSend`; B names
the minimal new regression selectors in its evidence. Add/run an ordinary Go
benchmark of the full unchanged captured-delivery reconciliation on bounded
disposable state, using the same fixture for baseline and candidate. Report
time, allocations and actual writes/stamp changes without an arbitrary pass
threshold or a hand-copied alternative production implementation. Do not rerun
unrelated browser/native tests, sample live outcomes, add another profile, or
weaken the benchmark path by bypassing fresh admission/read/CAS/lookup.

**Build, activation and remaining acceptance.** Root handles focused review,
the existing exact inherited phase-1 source-argument build and ordinary compatible
selection. Preserve the deployed composer correction and all host/native/CW/
catalog/reporting/comparator/helper inputs. No full-target import, system repin,
managed attempt or change to terminal journal ownership follows. After actual
selection and ordinary health/native-preservation checks, B performs the required
bounded postdeployment CPU measurement against the exact new process identity,
reporting uncontrolled-workload limits. The benchmark and no-op regression prove
the avoided work, not resolution of total portal CPU. Other profiled costs and
the separately parked managed/helper issue remain truthful residuals unless
actual acceptance establishes otherwise.

#### Current CPU acceptance and next evidence boundary

Root reports source `11a174a7c2a83a02a82a34d3538698fc58a4695b` actually selected
as profile 323, with E's generation, native-preservation and health checks passing.
The no-op correction is valid, but the single six-second live acceptance measured
585.665% CPU on the stable new portal process. No improvement or controlled
causal comparison is claimed; CPU remains open. This deployed source is the
next consumed additive baseline, with composer and native/helper contracts intact.

B now owns one profile of this changed binary and one already-bound ledger
metadata snapshot. Root specifically permits nonidentifying byte sizes and
family/status/outcome counts needed to establish data amplification, superseding
the earlier no-queue-read constraint only for that bounded snapshot. IDs, message
content, receipts and history are not retained; no native RPC or generated
workload is authorized. The next brief requires B's coherent current dominant
caller/data mechanism and a faithful disposable fixture predicting the avoided
work. Do not select another isolated optimization from the older overlapping
profile shares or add speculative caching. No architect duplicate investigation
or implementation is released. The managed/helper issue stays open and parked,
with no third attempt; it does not hold this independent CPU package.

#### Current dominant decode work: reuse strict validation of identical bytes

**Sufficient implementation brief from B's completed finding.** The current
profile and sole nonidentifying ledger snapshot establish repeated whole-domain
decoding on two major caller paths: communication dispatch/reconciliation and
provider binding reads for activity/recovery. The ledger contains 592 messages,
591 delivered and one held, with 8.55 MB total bytes dominated by settled payload
and options. Captured dispatch performs four full reads. The snapshot is a
bounded opened-file observer read, not an SH/admission proof; its stable metadata
does not establish a write-count history. Binding-file size was not inspected.
Inclusive CPU shares overlap and are not additive or a promised saving.

The exact source shows both strict codecs build a generic token/shape structure
before constructing the typed state. Fresh repeated input pays that strict
wire-validation allocation cost again. B also ruled out a self-wake caused by
write intent: only the existing send/reply API wakes communication; the worker
otherwise selects its existing two-second tick. Leave scheduling unchanged.
Dispatch creates a new Store per invocation, so a Store-local parsed-state cache
would not address its lifetime. Select the following fixed decoder-level
optimization instead of a general cache or another isolated persistence change.

**Owner and exact files.** B owns source, focused regression/benchmark, commit,
publication and fixes as an additive successor of consumed
`11a174a7c2a83a02a82a34d3538698fc58a4695b`. Production integration is at
`portal/internal/codexproviders/bindings.go` at `DecodeBindingState` and
`portal/internal/communication/pi_records.go` at `DecodePiCommunication`, with
their nearest existing tests and standard full-caller benchmarks. Put the one
shared byte-slot implementation in the existing low-level
`portal/internal/userstate` package (`wire_validation.go` and its direct test).
That package already owns private user-state helpers and imports no domain
packages, so both decoder owners can use it without a dependency cycle. Keep generic
`decodeBindingJSON`, `monitoroperation.DecodeMixedPiRecord`/`DecodePiRecord` and
other owning domains unchanged. No new package, external API, protocol,
configuration or reader framework is required.

**Bounded exact-byte validation reuse.** Give each of these two concrete top-level
decoders one private process-local slot containing an owned immutable copy of
the last successfully decoded input bytes. Scope is fixed by the decoder and
its concrete target type/strict policy; never share the slot with nested endpoint
decoders, binding evidence or arbitrary generic targets. Capacity is one entry
per domain, bounded by its existing input limit (binding state 1 MiB,
communication 16 MiB), with replacement rather than a growing per-workspace map.
There is no TTL, disk sidecar, authority entry or background refresh.

Both slots use the same small internal `userstate` byte-certification type;
do not duplicate comparison, ownership, bound or synchronization rules in the
two domains. Its responsibility is only bounded exact-byte match and publication
of an owned copy, not parsing or choosing validation policy. Each owner creates
one private instance with an immutable byte bound and uses it only for its
fixed top-level target and validator. That instance identity is the validator
key; there is no caller-supplied policy/type string or shared default slot.
Only the owning codec can publish after its original successful validation.
The helper returns no decoded object, remembered error, decision or authority.
Do not add an eviction manager, callback runner, filesystem reader, background
worker or configuration surface. This shared-helper clarification supersedes
any reading of the earlier two-file boundary as requiring duplicate slot code.

Every call still obtains its current bounded input through the unchanged reader.
On a cold or different input, execute the entire original strict decoder and
normal typed/domain validation. Publish a cloned byte slice only after successful
completion. Never certify malformed, oversized, invalid UTF-8, unknown-field,
duplicate-key, null/presence/shape, trailing-input or semantically rejected data.
On exact length and byte-for-byte equality with the owned slot, skip only the
redundant generic strict token/shape prevalidation and perform a NEW typed
`json.Unmarshal` into a zero/new result, followed by every existing semantic
check. A hash, path, inode, mtime, length or previous successful caller alone
cannot establish this equality. Do not retain or return a prior typed state.

For bindings, keep legacy binding-field presence checks, expected workspace/root/
socket matching and `ValidateBindings` with the CURRENT catalog on every call.
For communication, keep `PiCommunicationState.Validate`, nested endpoint/delivery
decoders and the store's workspace/schema/size checks on every call. Current
source ownership, file identity/drift checks, package/generation admission,
locks, cancellation, full original-record CAS and final native-effect validation
are unchanged. Identical bytes under a changed catalog or caller identity may
still refuse. Fresh typed results keep maps, slices, pointers and nested values
detached across callers; no cached grant, outcome, receipt or resolved route
authorizes anything.

Use a private mutex for slot comparison/publication. Do not expose the slot
buffer or alias caller input; caller modification after return must not alter
certification. Keep expensive decode and semantic work outside that mutex;
concurrent cold misses may independently validate rather than serialize unrelated
callers behind a whole-domain parse. Replacement races can reduce hits but cannot
change correctness because a hit always compares all actual bytes. Do not log,
persist or export those retained bytes. The two fixed slots add at most 17 MiB
of retained input bytes, apart from transient/current reader allocations; all
content remains within the existing process and disappears on replacement/exit.
This memory tradeoff must be explicit, not disguised as cached authority.

**One faithful verification package.** Extend the owning existing corpus/codec
tests to cover cold and warm decoding, changed bytes, and mutation of both the
input buffer and a returned typed state. Warm success must not contaminate the
next caller's result. Alternate inputs/concurrent calls through the same decoder
and confirm the same valid results/refusals with no buffer alias or growing
entry count. Exercise changed malformed inputs, duplicate/unknown/null/missing
fields, trailing data, size/UTF-8/depth limits and legacy/prospective-presence
cases through the real original miss path. Identical binding bytes with changed
workspace/root/socket/catalog must still refuse; communication grant/binding/
CAS/cancel/lost-reply and no-resend checks remain authoritative.

Use existing `TestBindingSharedCorpus`,
`TestBindingProductionAdmissionUsesStrictCodec`,
`TestBindingBoundsAndAtomicFailure` and the nearest communication strict/retained
delivery selectors. Retain the worker wake/recovery, settled-history and
ID-rotation/cancellation tests; do not modify their scheduler expectations.
Use the existing test-only seams/counters as needed to prove that a warm exact
input skips only strict prevalidation while typed/semantic validation still runs;
no production telemetry or public test hook is needed.

Benchmark the full caller work, not only a decoder hit: standard Go benchmarks
for communication Dispatch/pass with synthetic 592-message state (591 settled,
one captured unknown, approximately 8.55 MB of bounded settled options), and
repeated ordinary `ReadBindingState`/current activity-validation fixture work.
Use synthetic content and the same workload on consumed baseline and candidate
through the existing standard overlay mechanism. Preserve fresh file reads,
lookup, writer admission, CAS, semantic validation and effects in the fixture;
report their call counts alongside time/allocations. Do not substitute a decoded
fixture or bypass authority to produce a favorable result. The benchmark must
show that the actual repeated strict parse/DOM work is removed across both
measured paths; if it does not, return that concrete result before another live
selection. No arbitrary performance threshold, new harness, repeated live
profile/snapshot, or full browser/native campaign is added.

**Deployment and limits.** Root handles the scoped review, existing inherited
phase-1 source-argument application build and ordinary native-preserving
selection. Preserve composer, host, native, CW, reporting, old comparator and
helper contracts. Existing histories/receipts/journals and both cancelled managed
operations remain untouched. After genuine selection, B retains the required
bounded CPU acceptance on the exact new process and workload-qualified report.
This design targets the current common decode mechanism; fresh typed decoding,
semantic validation and other workloads remain real costs, so neither the
benchmark nor overlapping profile percentages alone close the user's CPU issue.
Full managed/helper work remains open and parked; no third attempt is implied.

#### Consumed strict-validation repair and source-only residual analysis

Root reports `983868ab817c06f0ffb255bea5c651e37b48793c` actually selected as
profile 324, with source/check/review/build/activation and E's minimal
generation/native/health acceptance passing. The one new six-second portal
sample measured 399.8687% CPU, below the earlier uncontrolled observation but
still unacceptable. It proves neither sustained improvement nor an upper bound
on user-reported peaks. This head is consumed; any correction is an additive
successor preserving the current composer and host/native/CW/reporting/old
comparator/helper graph.

B owns the next bounded source-only residual finding using the existing actual
profile, aggregate and faithful benchmarks. Remaining benchmark cost (roughly
1.4 seconds/227 MB per full Dispatch and 26 ms/1.95 MB per binding caller) warrants
examining repeated whole-state work across both established paths. No new profile,
snapshot or sample is authorized. The next sufficient brief awaits B's exact safe
source boundary and faithful regression; it must retain necessary fresh reads,
current semantic/catalog/workspace checks, authority, CAS, effects and cancellation.
No speculative cache, scheduling change, history pruning, format migration or
new framework is selected here. The managed/helper issue stays separately parked
without another attempt or journal rewrite.

#### Residual hydration correction: immutable wire templates, detached results

**Sufficient implementation brief; root accepted this consequential revision.**
B's completed `cpu-wire-11a/residual-source-finding.json` establishes that the
983 repair still rebuilds all typed strings and containers on every unchanged
input. The same full-caller benchmarks retain about 1.4 seconds/227 MB per large
Dispatch and 26 ms/1.95 MB per binding read. Reuse the parsed WIRE representation
as specified below. This explicitly supersedes the earlier requirement for a new
`json.Unmarshal` on every hit and the ban on retaining any typed representation.
It does not permit reuse of semantic decisions, authority or resolved targets.
B's existing source/index/commit/publication/application-preparation window is
released upon this recorded brief; no further root permission checkpoint is needed.

**Source and file boundary.** B owns an additive successor of consumed
`983868ab817c06f0ffb255bea5c651e37b48793c`. Integrate only in the two existing
top-level decoder owners (`codexproviders/bindings.go` and
`communication/pi_records.go`), explicit owner-local clone helpers and direct
tests/benchmarks. Extend the existing `userstate/wire_validation.go` helper and
its test only for the small shared atomic byte/template pairing mechanism.
Do not create a generic deep-clone, reflection serializer, object-cache framework,
new package, durable format, migration, scheduler, history pruning or graph change.

**Atomic pairing and ownership.** Each concrete validator retains exactly one
pair: an owned immutable copy of certified input bytes and its owner-private
parsed wire template. Keep the existing distinct binding/communication slots and
immutable 1 MiB/16 MiB input bounds. Publish an immutable pair pointer under the
owner mutex and capture that SAME pair pointer under the mutex for a hit. Exact
comparison may then use that captured pair's owned byte certificate outside the
owner mutex; its bytes and template never change after publication. Separate
`Matches` then unrelated template loads are forbidden: replacement could pair
one caller's bytes with another caller's template. The existing byte-only
`WireValidation` helper can remain unchanged: construct its owned certificate
while building the private pair, then never call its publication method again
for that pair. This keeps byte-comparison/ownership rules shared without adding
generic typed storage; each owner's mutex only swaps/captures its concrete pair.

A hit obtains a reference to that immutable pair, releases the slot mutex, then
performs the owning explicit clone and EVERY current semantic/context check.
An intervening replacement cannot mutate or invalidate the captured immutable
template; no domain or native/effect lock is added or widened. Cold/changed input
uses the complete original strict decoder. Capture only wire data, run current
validation normally, and publish only after success. Publication owns a separate
clone from the cold result returned to its caller, so later caller mutation or
sidecar overlay cannot poison the slot. Conversely, never return the stored
template on a hit or miss. Errors are not cached; an unsuitable input keeps the
original refusal. Concurrent cold validation may duplicate work rather than
serializing the decoder under the slot mutex. No TTL, path/stamp/digest substitute
for exact-byte matching, or growing key map is introduced.

**Complete explicit mutable-field clones.** Share immutable Go strings and scalar
value fields only; allocate every mutable container/pointer and preserve exact
nil-versus-empty shape. Do not normalize missing maps, nil slices or optional
pointers into empty values. The finite clone contract at the pinned types is:

- Binding `State`: new `Receipts`, `Sessions`, `Bindings` and `Workers` maps when
  non-nil. Each `SessionBinding.Conversations` map is independent. Receipt
  `Worker` and `Automatic` pointers are copied. The optional `Operation` is
  copied with independent `Blockers`/`Sessions` slices, `Roots` map, `Worker`
  and `Automatic` pointers. `Selection`, `WorkerSelection`, `BindingKey`,
  `ConversationBinding` and `AutomaticGuard` otherwise contain value/string
  fields and may be copied as values. Clone all existing operation scalars;
  cached templates originate solely from wire decoding, never a sidecar overlay.
- Communication `PiCommunicationState`: new `Grants` and `Messages` slices,
  separately copied `EndpointRecord.Codex`/`.Pi` pointers for each grant/message,
  grant `RevokedAt` pointer, message `Options`, `Receipt` and `PiDelivery`
  pointers. `TurnOptions.AdditionalContext` gets its own map of value entries;
  `ThreadPolicy.MCPServer` gets its own struct and `Args` slice. Current receipt,
  Pi delivery/settings/input/conversation/session and endpoint structs otherwise
  contain value/string fields. Copy timestamps as values and optional timestamp
  pointers separately; do not attempt to mutate standard immutable time locations.

Keep these clone functions alongside their owning types/decoder. Any additional
mutable field encountered in the pinned actual type must be added explicitly,
not silently shared or handled by a generic fallback. A field-coverage regression
may inspect type shape in tests to expose future mutable-field additions; no
reflection-based production cloning or JSON roundtrip belongs on the warm path.

**Current validation and sidecars.** The selected template is untrusted parsed
wire data. Every returned clone still passes existing domain validation,
legacy/presence rules, CURRENT catalog, workspace/root/socket and caller checks.
All ordinary fresh bounded private-file reads, identity/drift checks, package and
generation admission, sorted locks, original-record CAS, cancellation, readiness,
lookup/retry and final effect validation remain unchanged. Sharing immutable
parsed fields must not turn a past valid grant, receipt or route into current
authority. Identical bytes with changed catalog or caller identity may refuse.

`ReadState` continues reading/applying the current operation-control sidecar to
its newly returned state. `CancelRequested`/`Dismissed` overlays are never stored
in a template, never used to key it and never reused from another result. Preserve
the distinct existing `ReadBindingState`/`ReadState` behavior rather than adding
a sidecar shortcut or applying it to readers that did not previously use it.
The no-op persistence and ID projection repairs remain intact.

**Retained memory and privacy.** Retention is one raw input plus one decoded
wire graph per domain, not merely the former 17 MiB byte allowance. Raw retained
inputs remain bounded to 1 MiB plus 16 MiB; decoded strings, maps, slice backing
arrays, endpoint/options/operation pointers and their runtime overhead are
additional. Their number/content is bounded by that single accepted, size- and
depth-limited input for each fixed schema; no history of templates or entries is
retained. Do not lower supported input limits to satisfy retention, and do not
claim 17 MiB as a total heap bound. Old pairs may remain transiently reachable
by in-flight clones during replacement, and caller results/validation scratch
are separate from cache-owned retention.

Report the cache-owned bytes plus decoded graph/container/string footprint and
the measured retained-heap effect for the SAME existing fixtures in benchmark
evidence, with allocator/GC limits stated. Keep accounting test/benchmark-local;
do not add production telemetry or a memory-management subsystem. Avoid retaining
duplicate template graphs or input buffers inside one slot. Templates and raw
bytes remain private process memory, never logged, exported or persisted. An
input buffer reused/mutated after decode must not affect its published pair.

**One focused proof and faithful benchmark batch.** Reuse the SAME existing
592-message/591-settled/one-unknown approximately 8.49 MB full-Dispatch fixture
and 256-session/1,024-conversation approximately 148 KB ordinary binding-reader/
current-resolution fixture. Compare consumed983 and candidate using the existing
standard overlay, without favorable workload substitutions. Assert the existing
four actual file reads/two admissions/one lookup/zero writes for unchanged
captured delivery and all current binding resolution/semantic behavior. Report
time, allocations, clone cost and retained memory; no arbitrary threshold or
new live profile/snapshot is required to establish the implementation.

Extend the existing owning corpus/detachment tests with nested mutation coverage
for EVERY field family listed above, input mutation after cold publication,
cold-result mutation, warm-result mutation, nil/empty shapes and alternating
concurrent inputs. A concurrent reader must get the template matching its exact
bytes, never a mixed pair; run the targeted race-enabled subset. Changed strict
bad inputs still use/refuse through the original decoder. Identical bytes under
changed workspace/root/socket/catalog still refuse; changing only operation
control sidecar flags is observed on the next appropriate read and cannot alter
the cached wire state. Retain the existing captured-original CAS, revocation,
lost-reply/no-resend, cancellation and worker wake/readiness/16-entry rotation
selectors. Do not repeat unrelated browser/native/full-review campaigns.

**Delivery.** Root handles affected review, one existing inherited-graph
application build and ordinary native-preserving selection. Preserve the current
composer and host/native/CW/reporting/old-comparator/helper contracts, consumed
refs and terminal journals. B retains actual postdeployment CPU acceptance;
benchmark improvement alone does not close the user issue. Full managed/helper
work stays independently open/parked without a third attempt. This recorded
contract is sufficient for B to execute the already released package now.

#### Same-package reader extension: reach the certified template before redundant work

**Sufficient subbrief; released under root's existing authorization.** B's
complete `cpu-template-983/reader-gap.txt` establishes remaining full-input work
before template hits and a premature aggregate snapshot on captured delivery.
The local, unpublished and unconsumed template head
`3f7343d8266c487d968f54884229ebe652b29ef8` has passing quick/race evidence. Its
same-caller comparison against consumed983 reduces Dispatch from 1.341 s/227.12 MB
to 0.838 s/171.43 MB, and binding reads from 27.03 ms/1.604 MB to
18.66 ms/1.734 MB. These are fixture results, not live CPU acceptance or measured
fractions attributable to the extra passes. This extension completes that same
coherent correction; no new profile, metadata read or source investigation is
needed before implementation.

**Owner and files.** B retains the complete source/check/commit/publication/app
preparation package on additive consumed
`983868ab817c06f0ffb255bea5c651e37b48793c`. Extend the preceding template brief
only into `portal/internal/communication/store.go`, `endpoints.go`,
`portal/internal/codexproviders/catalog.go`, the existing two decoder owners and
nearest direct reader/mutation tests. Keep explicit domain clones and the same
two immutable pair slots. No second template cache or general reader framework
is needed. No implementation permission checkpoint remains.

**Fresh bounded acquisition.** Presize the existing readers from their checked
file size; use that size only as an allocation hint. Retain each reader's existing
open/stat or lstat order, regular-file/private-mode checks, missing-file behavior,
read-error propagation, read accounting, lock/admission context and supported
1 MiB/16 MiB bounds. The two readers' permission policies need not be made equal.
Continue reading actual bytes through EOF, capped at the existing limit plus one
for overflow detection; reject overflow before any template use or decoding.
Do not treat reaching the stat size, an early short read, or filling an allocated
buffer as EOF. Do not ignore a non-EOF read failure or accept a truncated prefix
after growth. Shrink/growth within bounds retains the established whole-read
behavior; do not introduce a requirement for an unchanged stat size. Allocate
only from a checked nonnegative bounded hint. Preserve existing file identity,
drift and final effect guards without substituting a cached descriptor, stamp,
length or digest for the fresh bytes.

**Early exact-pair hit, unchanged fallback.** On fully acquired fresh bytes,
attempt the SAME owner-private immutable byte/template pair before the redundant
communication outer decoder/schema-header scan or `ReadState` preliminary full
decode. Capture one pair pointer atomically, compare its owned bytes and clone
only its matching graph, as already specified. A miss takes the original strict
cold path, including schema/header/presence classification, unknown fields,
trailing JSON/EOF handling and all legacy fallback behavior. Malformed or changed
bytes cannot inherit any certification. No errors are cached.

Communication may take this early path only for the pair certified for its
schema-2 aggregate route; preserve the detached projection into the existing
`state`, workspace/schema checks and every current domain validation. The
binding reader may bypass preliminary parsing only when that pair's certified
wire shape selects the same binding route that the original `ReadState` would
select. A template from another entry point must not turn a legacy routing
state into a binding state merely because its bytes match. Route/presence facts
are immutable wire facts, never catalog or authority decisions. Keep existing
missing/default behavior and the `ReadState` versus `ReadBindingState` contract.

Every hit still executes the current semantic, catalog, workspace, root/socket,
identity and caller checks at their existing stage. `ReadState` still reads and
applies operation-control sidecars on every applicable call after the detached
wire result; overlays never enter the pair. Share the owner validation path so
the early hit neither omits checks nor needlessly validates/clones twice.
The preceding cold-result/input/warm-result isolation, nil shapes, atomic
pairing, concurrency and honest retained-memory contract remains unchanged.

**Dispatch snapshot ordering.** In `dispatchEndpoint`, preserve the admitted
locked read, original record lookup, endpoint/grant/route and terminal checks.
Move creation of the old aggregate JSON snapshot past the existing captured-Pi
lookup handoff (`errPiLookupRequired`), before the first possible mutation of
that aggregate or anything it aliases. The captured branch still performs its
ordinary lookup/retry and later fresh locked CAS path. Every real mutation keeps
an old-before-new snapshot and existing transition validation, replacement/save
and subsequent snapshot refresh. Do not weaken transition checks or move the
snapshot after mutation just to avoid serialization. Other no-op branches need
no additional optimization in this package.

**Canonical-size certification is a wire property.** The binding pair may retain
the successful full cold validator's canonical encoded-size result for its
exact immutable graph. A private warm decode of the unchanged, faithful clone
may reuse ONLY that pure property instead of serializing the same graph again.
All current contents/catalog/identity validation still runs. Separate the
size-only tail from current validation with a narrow owner-private helper if
needed; do not expose a caller-controlled skip flag, certificate or bypass API.
Raw input size alone does not prove canonical encoded size. A changed input,
caller-mutated value or validation step that changes serialized fields cannot
use the old proof. The exported `ValidateBindings` and every mutating validation
entry retain their complete serialization/size checks. Sidecar overlay flags
remain outside wire data and are freshly applied after decoding as before.

**Focused verification and delivery.** Use the nearest existing reader/dispatch
fixtures for one changed-scope batch: cold and exact warm paths, legacy/missing
behavior, current workspace/catalog/sidecar changes, strict malformed/trailing
input, and bounded reader EOF/overflow/read-error behavior including growth and
shrink. Prove a changed malformed file cannot hit the pair. Exercise captured
lookup without the premature snapshot and a real transition that still compares
the original pre-mutation aggregate; retain CAS/cancel/authority/no-resend checks.
Prove exported validation still refuses a caller-mutated oversize binding value,
and changed bytes cannot reuse the prior canonical-size result. Reuse unchanged
passing template detachment/corpus/race evidence; rerun only directly affected
concurrency selectors if pair access/publication changes. No full campaign is
added.

Run the SAME full-caller benchmarks once for the completed extension, preserving
fixtures, all fresh reads, call counts and production validation. Keep clone
accounting, retained-heap accounting and explicit GC outside the timed loop.
Report elapsed time/allocations and memory tradeoffs, without extrapolating a
live CPU result. Fold unconsumed3f and this extension into one logical additive
commit on consumed983, preserving the old local recovery ref/evidence and all
consumed history. Use ordinary hooks and SSH feature publication, then prepare
one application recipe on the unchanged inherited graph. Root retains affected
review/build/ordinary selection and B's actual postselection CPU acceptance.
Current profile324 remains healthy; CPU remains open. Composer, host, native,
CW, reporting, old comparator, helper contracts and terminal journals remain
unchanged. Full managed/helper recovery stays separately parked without a third
attempt. No outstanding design decision blocks B's released package.

#### Current518 residual: submission-proof projection and exact client composition

**Sufficient package from the current trace.** Consumed
`5184fbdf2b5a7fb381ecdf07424576f2d34d8b34` is healthy as profile325. Its one
six-second CPU observation remains unacceptable. B's sole subsequent ten-second
capture identifies retained-instruction reconciliation through
`RequireSubmissionAttemptsKnown`/`walkThreadItems` as a current cost: submission
proof eagerly hydrates arbitrary item payloads before selecting user-message
identity/text. Communication Dispatch is now only 1.94% inclusive in that
capture. Old profiles cannot rank this residual, and overlapping JSON/GC shares
are not removable totals. B's saved `cpu-template-983/cpu-profile-01/`
`hotpath-summary.json` is the accepted causal input; no additional live read,
profile, content snapshot or native RPC is needed for this package.

Select one conventional correction: a private submission-proof page projection
in the currently selected codex-web source, composed into the existing repaired
application. Do not combine an unproved roster read-view, instruction retry
change or page-metadata cache change. The precise current reconciliation failure
is unknown; reaching its proof path does not establish that retries are needless.
This package removes a demonstrated class of history hydration across callers
of the same proof function; it does not promise to remove all remaining CPU.

**Owner, bases and paths.** B owns source, focused checks, publication and exact
application preparation. Start the isolated codex-web delta at selected
`e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd`: `codex/client.go` and nearest existing
submission/history-paging tests, with a small private helper file only if useful
for that same projection. Keep every other client, native catalog/policy,
protocol, skill, browser and dependency file unchanged. Do not import a newer
whole codex-web branch. The dev-workspace successor of consumed518 changes only
its required codex-web input/module/vendor metadata: `flake.nix`, `flake.lock`,
`portal/go.mod`, `portal/go.sum` and `nix/workspace-portal.nix`'s vendor hash.
No workspace/configuration/extension/host-system consumer pin is part of this
package. Publish the exact client source before its consumer. Preserve all
consumed source refs and terminal operation journals.

**Projection contract.** Keep the same admitted `thread/items/list` requests,
thread ID, limit, sort order, cursor progression, transport/generation handling
and cancellation. Decode the page envelope and only item/turn identity, type,
client identity and deferred user-message content needed by submission proof.
Do not construct generic maps for unrelated assistant/tool payloads. Parse the
content of a tracked user message under the existing `userMessageText` rules;
its text digest and conflict checks remain unchanged. Other consumers of
`threadItemEntry`, `nextThreadItems` and `walkThreadItems` retain full payloads.
Use the existing JSON decoder and narrow private representations; no general
parser, exported interface or native protocol change is required.

Preserve original field-shape behavior: missing/null data, invalid/nonobject item,
missing/non-string item identity, invalid turn identity, malformed JSON and
page/cursor failures still refuse. Fields formerly ignored must not become
required merely because a typed projection uses string fields. In particular,
non-user entries and untracked client IDs must not trigger user-content parsing;
non-string type/client values retain the old `stringValue` interpretation.
Preserve decoder error behavior and duplicate-field interpretation. If a rare
wire shape cannot use the narrow representation with those semantics, retain
the original decoder for that shape rather than broadening acceptance or adding
a parser framework. Do not retain response bodies beyond the current walk or
introduce receipt, authority, result or history caches.

Validate the WHOLE fetched page's required identities and duplicates before its
visitor can succeed. Preserve cross-page duplicate detection, empty/repeated
cursors, empty continuing pages, and commit of cursor/seen identities only at the
existing successful boundary. The pinned visitor already stops after its tracked
history match makes `len(resolved) == len(queueAttempts)`; preserve that existing
completion contract and required traversal exactly. Add no earlier success
because a native queue already contains all attempts, and do not silently widen
the existing traversal into a mandatory full-history scan. Queued/history text
conflicts, unresolved attempts, prepared-send exclusion, current durable ledger
reads and submission transaction scopes remain unchanged. No writes, effects,
new RPCs or scheduler/timeout changes are authorized by this projection.

**Supported build composition, established from the inherited source.** The
existing `pdx...` base still selects asserted derivation
`/nix/store/z391gjcil0ykk0gkgv2alcwc5w2hmq5y-dev-workspace-0.2.0.drv`.
Its actual generic source `q8i7.../nix/workspace-portal.nix` declares `src`,
`codexWebSrc`, `codexWebVersion` and `buildGoModule` as package arguments.
The build calls that supplied builder with its fixed vendor hash. Its postPatch
checks the exact Go pseudo-version and forbids a replacement/exclusion; its
postInstall installs client source and protocol coverage from `codexWebSrc`.
Therefore changing `src` alone, or only changing installed `codexWebSrc`, cannot
deliver a coherent compiled client update.

Use the same inherited package and its supported argument override. Set `src`
to the immutable published DW518 successor, `codexWebSrc` to the immutable
published e1c19 successor and `codexWebVersion` to that exact commit's normal Go
pseudo-version. Supply the newly verified vendor hash to the inherited builder
through the already existing `buildGoModule` argument; the concrete shape is:

```nix
inherited.override (previous: {
  src = exactDWSource;
  codexWebSrc = exactCWSource;
  codexWebVersion = exactCWVersion;
  buildGoModule = arguments:
    previous.buildGoModule (arguments // { vendorHash = exactVendorHash; });
})
```

These names stand for B's bound immutable inputs, not mutable paths or guessed
attributes. This one local builder override replaces only the fixed-output
dependency hash; all other builder arguments and dependencies are inherited.
Retain the base derivation assertion and the existing module-pin guard. Generate
the exact Go sum and vendor output normally, verify the fresh dependency output
instead of accepting an old cached hash, and bind the module contents to the
same published CW revision used for installed source. Update only DW's own CW
lock/module/vendor entries; preserve sibling locks/follows and all native inputs.
Do not import the final target flake, disable the pin check, use a Go replace,
vendor source under the old version, or rebuild/repin a host/system. B owns this
one application recipe and its normal preparation; architect performed no eval,
build or mutation of those inputs.

**Native-preservation proof and limit.** The source delta is private Go response
projection only. Native methods, request shapes, app-server executable/wrapper,
model catalog, ephemeral policy, team/reporting registration implementation,
runtime contracts and host comparator are unchanged. Leave `codex`,
`codexModelCatalog`, Pi worker, configuration, extensions and remaining package
arguments inherited. The changed installed client source and built portal are
intentional; they are not whole-package byte equivalence. The selected host's
existing `codex_restart_required?`/`marker_has_semantics?` compare the actual
native executable/storage/policy/registration argv/child requirement and live
switch policy, not the CW revision. The isolated delta changes none of those
inputs. Its registration projection has the same behavior and ordinary
package-path normalization; no comparator or marker repair is needed.

Carry the saved actual native/helper launch evidence forward with these source
and build-input constraints. The retained c6hw helper does not acquire the new
client or reporting behavior through this application update. Its known caller/
reporting limitation remains open. Root/E retain ordinary fresh activation
admission and minimal effects checks: new application/services healthy, original
native identity/launch tuple unchanged and no pending transition. A real refusal
is a blocker to reconcile, never a reason to force equivalence or rewrite state.
Keep the prior immutable package for ordinary recovery. This proves a supported
source/composition boundary; it is not a claim that the unbuilt output is selected.

**One faithful changed-scope proof.** Extend the nearest mocked-wire submission
fixture and standard full `RequireSubmissionAttemptsKnown` benchmark with large
irrelevant tool/assistant payloads and tracked user content across pages. Compare
e1c19 with its candidate using identical request/page counts, ledger setup,
digest/conflict results and completion point; include admission/transport decoding
in the measured caller, not only a projection helper. Assert full-payload consumers
still receive their data. Use the existing paging/refusal/prepared-send cases for
invalid entries, same-page/cross-page duplicates, missing/empty/repeated cursors,
wrong or conflicting text, malformed tracked content, queued-only resolution,
unresolved attempts, cancellation and transport/generation failure. Add direct
differential field-shape cases for the new projection, including ignored content
on untracked/non-user items and a bad later entry in an otherwise resolvable page.
No native history read is necessary to construct synthetic fixtures.

Run only the affected client checks and the consumer's existing focused
submission/observation contract checks, plus unchanged module/packaging guards.
Reuse prior template/communication/composer/host findings within their unchanged
scope; no full benchmark, browser, native or verification campaign is added.
Root retains affected independent review, one application build and ordinary
native-preserving selection. Actual postselection CPU acceptance is still needed;
no fixture percentage or overlapping profile share establishes the final user
outcome. Full managed/helper recovery stays independently open/parked, with no
third attempt. This brief settles the conditional source/dependency boundary for
root's package release; no unrelated investigation or new user approval is needed.

#### Consumed operator repair supersedes the pending projection composition

**Changed baseline; adaptation awaits the current CPU result.** Root reports
the operator repair already selected as package `dhhcc6vpwf836l8j03z63m3ns322pxr0`:
DW `c989216cbb383f786b06cdc076f0b134e173fd80` is a literal successor of consumed518,
and CW `842ba1681ab7c18747a6d7df1d02f5775fc4b932` is a literal successor of e1c19.
The repair replaces presentation/citation-based binding-receipt discovery with
read-only native identity lookup while retaining lineage, conflict, options and
replay protections. Root reports health200 and unchanged native identity. These
consumed repairs must survive every later composition; no receipt/history/state
rewrite or submission replay follows from this update.

B's published but unbuilt projection heads
CW `b045941efb7bbac47cb9d4ccb30fdaf8d889e026` and
DW `897ff94d87476297f9120dbe8a3f829a5bc76421` retain their source/check/benchmark
evidence. Their old composition is excluded from build/selection because it
omits the consumed operator repair. Preserve these refs and evidence, but do not
treat them as successors of the current application. The earlier518 profile
cannot rank CPU after this newly selected identity-lookup change.

Root owns authorization of one passive six-second CPU observation on the actual
selected package. Until B returns that result, do not inspect/adapt source overlap,
launch another profile or content read, or build the undeployed optimization.
If current CPU is acceptable, park the projection with its refs/evidence intact.
If it remains high and root continues this package, settle only the combined
client seam on additive CW842 and DWc989 successors in this session's own
worktrees/refs. Operator repair worktrees and branches remain untouched.

Any resulting sufficient continuation must preserve both repairs, pair the
exact new CW source with fresh DW module/lock/vendor metadata, and cover combined
identity-lookup plus submission-paging/refusal behavior in the nearest existing
fixture. Retain the declared native-preserving package factory from the preceding
brief, all current authority/CAS/effect/sidecar/read/format guards and the actual
old-helper limitation. Reuse unchanged proof; completed new commits and quick
checks still require affected independent review before build/selection. No
target-flake/system change, false package equivalence, additional managed attempt
or journal rewrite is implied. B remains execution owner; root owns release and
operations. This is a preservation/dependency update, not source-release or a
claim that the current CPU issue is resolved.

#### Current-dhh correction: one fresh route read per local lookup or batch

**Sufficient implementation brief; root's exclusive B window releases now.**
B's completed current-dhh capture and source finding establish duplicate route
reads in activity and recovery: ready-member selection loads the roster and
`ResolveConversation` loads it again; recovery repeatedly reloads that roster
and the full current binding/catalog/authority for candidate members. Current
activity/readSnapshotValidated and roster/recovery/semantic-validation shares
overlap; none is a promised removable CPU total. The accepted finding is
`cpu-submission-518/current-repair-cpu/profile-01/hotpath-summary.json`, SHA256
`2eaadceb1b6ce5326b3aa3972825378c1b42362c8d2c6d54abe0e87ff28b6112`.
No additional attribution or live observation is needed to implement this
bounded correction. Diagnostic error classes do not identify a retry defect.
Do not change retries or revive the parked CW projection.

**Source ownership.** B owns an additive DW successor of consumed
`c989216cbb383f786b06cdc076f0b134e173fd80` in this session's own worktree/ref.
Preserve operator source, tests and docs literally, including
`workspacecodex/turn_retry.go` and its `bindingNativeSendPresent` implementation.
CW remains exactly consumed `842ba1681ab7c18747a6d7df1d02f5775fc4b932`, including
its read-only message-identity lookup. No CW change or module/lock/vendor update
is needed. Preserve parked b045/897 refs/evidence; do not modify operator
worktrees. Scope is `portal/internal/teamruntime/runtime.go` (a small private
route-reader file alongside it is acceptable), `web/activity.go`,
`web/recovery.go` and their nearest direct tests/benchmarks. Do not refactor all
member-conversation consumers or widen to provider-watch/history readers.

**Small API and ownership.** Put one private, synchronous read operation in
`teamruntime`, owning freshly read manifest, optional validated roster and
optional validated binding/catalog/runtime-authority values. Load each required
input at most once during that operation; load lazily to retain legacy and
lead-only behavior. No mutable inputs supplied by a caller may establish current
membership or authority. Keep all strict bounded readers and existing
`RuntimeAuthority.ResolveCodexBinding`/`State.ResolveCurrent` checks. Every member
resolution still validates its own origin/key/incarnation/provider/revision and
the required active lead. Reuse parsing and common input validation, not a
previous member's resolved decision.

Expose only narrow synchronous value-returning methods, with these semantics
(equivalent local names are routine implementation choice):

- `ResolveReadyConversation(slug, root, member)` derives the original thread
  from the SAME fresh ready roster row used for current resolution; lead derives
  from the exact manifest root. Return a `ResolvedBinding` value, not the reader,
  roster, binding graph or a reusable authority token. Preserve nonempty thread,
  ready state, absent removal and absent retire intent. Legacy schema behavior
  stays unchanged and does not suddenly require a provider catalog/authority.
- `ResolveCurrentThread(slug, root, target)` resolves the lead first, returns its
  resolved value immediately when it matches, otherwise loads the roster once
  and walks eligible members in the existing order from the same local inputs.
  Return the current lead only after an exact current-target match; otherwise
  preserve the original error/refusal. Resolve candidates lazily: an unrelated
  later invalid candidate must not turn a prior successful lead/member match
  into a failure, and an earlier candidate error must not be silently skipped.

The original `ResolveConversation(slug, root, member, original)` retains its
explicit expected-original contract. If it shares the private implementation,
each public call creates a NEW operation and still rejects a changed original;
do not make it silently derive/accept a replacement roster origin. No reader
escapes a method, is stored on Server/Store/monitor, crosses a goroutine, or is
placed in a callback. No global, request-duration, TTL or stamp authority cache,
new framework, generic batch interface or public bypass flag is needed.

In `activityTarget`, replace only the nested ready-member plus resolve reads;
keep its session/archive/root checks. In `recoveryCurrentTarget`, replace the
same nested reads. In `requireRecoveryCurrentThread`, use one local lead/member
matching operation rather than calling the single-target reader inside the
roster loop. This removes the quadratic reread/scan mechanism without reducing
the number of externally meaningful validations. Do not batch loops containing
native `VerifyThread` or other I/O merely because they also enumerate members.

**Locks and freshness are separate from reuse.** The helper does not acquire,
upgrade or retain any lock. Preserve the existing observation order: runtime
SH, then team operation ownership, then per-thread read gate/slot; `readMu`
continues protecting only the monitor's existing short cache bookkeeping.
Never acquire another team operation lock from a caller already holding it,
and never move file reads or expensive validation under `readMu`. The existing
roster reader is unlocked and updates replace its file atomically; this private
read operation is not a new atomic multi-file snapshot or independent permission
to act. Read-only callers retain their existing semantics; mutating callers
retain their external locks and fresh final admission.

Create a separate operation at EVERY existing boundary: ownership validation,
each validation before a read/wait, validation after native I/O, presentation,
and recovery publication. Do not capture the operation in `validate`/`present`
closures; each invocation opens fresh inputs. Even while observation ownership
locks remain held, the before/after checks are not collapsed. Cache hits, stale
fallback and canceled/woken waits retain their original validation points.
`publishRecovery`'s outer `requireRecoveryCurrentThread` and its check INSIDE
`RecoveryStore.Update` must use different operations. Keep its saved root/socket,
socket epoch and record mutation checks unchanged. No resolved input crosses
activation, lock release/reacquisition, ownership handoff, retry or effect.

Keep `allowActivityFinalPersistence` and `providerWatchState` literally on their
current fresh path, including selected-profile/runtime-contract checks and
snapshot/operation admission. Keep baseline/seal/digest reads in
`providerForkActivityBaseline`; no frozen-baseline/runtime-contract cache is
part of this fix. Existing sidecar overlays, provider reservations, final CAS,
generation, cancellation, submission/receipt and effect checks remain fresh at
their existing owners. No new sidecar read is invented where the original route
reader used `ReadBindingState`; existing sidecar readers are not substituted
with this operation. Missing/malformed/stale input still refuses as before.

**One faithful changed-scope verification package.** Compare actual c989 with
the candidate through the FULL observation and recovery callers, using existing
synthetic bound multi-member/provider-fork fixtures and representative large
valid rosters/bindings/baselines. Measure elapsed time and allocations together
with actual roster, manifest, binding, catalog and authority read counts, native
observer calls and persistence/effect counts. The single route lookup must use
one ready-row roster read; a root-to-member recovery scan must use one roster and
one binding/catalog/authority context rather than one per candidate. Overall
caller counts remain greater than one where separate freshness boundaries demand
it. Do not benchmark only a preloaded resolver or reuse a read operation across
iterations to manufacture a gain.

Retain `TestProviderForkActivityUsesDisjointImmutableSegments`,
`FrozenBaselineSurvivesRefreshAndRestart` and existing watch/final-persistence
eligibility checks at the affected scope. Extend their existing mutation seams
to change retirement/removal/original thread, current thread/provider/incarnation/
revision, manifest/runtime authority or catalog between the before/after read,
presentation and final publication checks. A stale target must be refused and
must not produce a native effect or final record write; the already-established
stale display fallback remains display-only. Change sidecar/admission state and
baseline digests at their existing seams to prove those independent checks still
run. Cover root-only missing-roster success, member missing/malformed roster,
legacy routing, early matching member versus later error, earlier error before
match, unknown target and cancellation/lock release. Use the existing mutation
hook/test counters; no production telemetry or reader framework. Run one affected
quick/race subset and the faithful activity/recovery benchmark batch, reuse
unaffected repair/codec/composer evidence. No new live data or profile is needed.

**Exact current composition, not the superseded source-only recipe.** Read-only
inspection of consumed dhh's local immutable derivation
`93i9mim7g4pypn4cjzcl2lmsr4f2n61k-dev-workspace-0.2.0.drv` confirms:
source `9g05w5p16zf83nnl0lnl7pz9ygsnkcgf-source`, module guard
`v0.0.0-20261204232524-842ba1681ab7`, CW installed source
`mabygdscwxhrm7i9blxy3pfh237xpjwf-source`, and vendor hash
`sha256-4ZTCE9nNQe0qYZUqmkd/e35U5Qm4HzWskFDFiaL6uMQ=` with existing Go modules
`6bfhwk9zi71rlcy8bjw73034rbzzn72h-dev-workspace-0.2.0-go-modules`.
The exact c989 source independently declares that same CW revision/version/hash.
The native package remains `33v3lpaqnandzm1y5b649w3f3y4anknr-codex-package-0.172.0`;
the inherited model catalog remains sourced from `cqvnb56y2229mm4c0wdhlkqd87xcpxgf-source`.
These are immutable composition identities, not new live process observations.

B prepares one application using the already proved declared factory interface
from brief5269 and its existing asserted inherited base. Explicitly bind the new
immutable additive DW source AND exact consumed CW842 source/version and the
consumed vendor hash above through `src`, `codexWebSrc`, `codexWebVersion` and
the existing `buildGoModule` argument wrapper. A plain old-pdx `override { src =
...; }` is forbidden: it would reinstall e1c19. Do not infer the final DW flake
overrides the inherited package's closed arguments. The route-only source delta
leaves Go/module/lock/vendor inputs unchanged, so reuse the consumed module
output within that exact identity; do not run a new pin/hash-refresh campaign.
Bind the candidate's actual inputs/output in B's normal preparation and preserve
the postPatch pin guard and matching compiled/installed CW source. Other factory
arguments, native/catalog/reporting/comparator/helper/config/extension/host graph
stay inherited. No target-flake/system import, helper refresh or false package
equivalence follows.

The complete source/tests/commit/publication/one-app-preparation package is
released to B under root's stated exclusive window on this recorded brief, with
ordinary hooks and preserved consumed/parked refs. No further permission gate.
Root retains affected independent review after completed commits/quick checks,
build, ordinary native-preserving selection and actual CPU acceptance; E retains
effects. The current repair remains usable until that delivery. Existing journals
and ordinary recovery ownership remain intact. This package does not claim to
remove all remaining CPU. Full managed/helper recovery stays independently
parked, with no third attempt, cleanup, merge, machine release or lifecycle change.

#### Current-lg6 opaque observation failure: existing entry refusal and minimal exposure

**Bounded inquiry complete; no live reproduction or source implementation released.**
Consumed DW `cd67f34a8b92bb942232bc50075b1b283054f7ef` with unchanged CW842 is
healthy as profile327. Its one six-second CPU observation remains unacceptable.
The next question is the actual retained-observation failure, not another
optimization inferred from older profiles. B remains the execution/diagnosis
owner. The following conclusion comes only from the exact selected command,
caller and observation source; no native RPC, current log read, inventory or
operator-worktree mutation occurred.

**Existing public entry is insufficient for the requested passive reproduction.**
`workspace-portal session observe --workspace W --session-slug S --socket C
--user-state-root U --authority-dir A --codex-home H` exists in
`portal/cmd/workspace-portal/session_observation.go`. It requires canonical
host-selected coordinates and `DEV_WORKSPACE_CODEX_HOME=H`, derives the original
root/observation identity from tracking, checks retained readiness/receipts and
authority, then calls the same `Service.ObserveRetained`. Do not execute it for
this investigation. It calls `newCodexClient`, whose `cold=false` construction
does NOT set `ObserverOnly`, and its context is one minute rather than the
startup attempt's ten seconds. It also lacks that caller's transition SH/runtime
EX ownership and selected-generation admission. There is no observer/deadline
flag in this command. Supplying archive/revive/start coordinates to imitate
another lifecycle caller would not fix these differences and is forbidden.

The existing `newTransitionClient`/`workspacecodex.NewTransitionClient` does set
`ObserverOnly` and disables implicit resume, but the public observation command
does not select it. CW842's ObserverOnly contract explicitly prevents native
responses, unsupported-request rejections and thread-setting overrides; it is
not safe to infer those properties for a normal client merely from the method
name `observe`. A normal command may have connection-wide effects even when its
requested methods are reads. No environment trick, guessed RPC, direct socket
script or invocation of instruction reconciliation is selected as a substitute.
The latter can reach settings/resume after successful proof. Consequently no
supported exact passive argv with the required caller/lock/deadline behavior
has been established at this entry.

**Two concrete loss boundaries.** In
`teamruntime/observation.go:observeRetained`, the operation callback's error is
converted into an unknown observation and a diagnostic. Typed
`workspacecodex.ObservationError.Code` survives, but other failures become
`retained_set_unverified`; the function then returns the result with a nil error.
Within `workspacecodex.observationReadFailure`, transport classification can also
discard the operation-specific code and deadline/cancel cause. Finally
`web/server.go:reconcileCurrentLeadInstructions` discards both the error and the
observation diagnostics at its `!ActivityKnown` boundary and returns the fixed
retained-observation-unavailable message. Merely wrapping `err` at server.go842
cannot recover the missing evidence.

**Selected smallest exposure, proposed for root allocation only.** Instrument
these existing return boundaries with a finite, process-local safe tuple; add no
new command, endpoint, observer service, persistent record or public JSON field.
Files are `portal/internal/workspacecodex/observation.go`,
`portal/internal/teamruntime/observation.go`, `portal/internal/web/server.go` and
nearest existing tests. The tuple carries only an allowlisted retained stage,
existing observation code and safe cause class. Carry it on internal result/error
metadata excluded from JSON (`json:"-"` or an accessor over private fields).
Do not retain raw causes, strings, thread IDs, addresses, paths, prompts, native
responses, receipts or history in that tuple.

In `observeRetained`, track the current operation boundary with a small local
stage value: team ownership, initial roster, route/lineage resolution, route
identity, route activity, monitor inventory/identity/activity, exact-active-set
proof, and the final monitor/roster/routes/route-identity checks. Assign the stage
immediately before the existing call; never infer it by parsing `err.Error()`.
If needed distinguish subject kind only as lead/member/history/monitor, without
an address or identifier. Preserve the first failure and the original control
flow. No new read or duplicated proof is introduced.

At `observationReadFailure`, retain the already supplied operation-specific code
as safe substage before it becomes `transport_unavailable`. Classify only typed
facts already available there: deadline, canceled, transport, typed observation
refusal, or unclassified. Preserve the existing `ObservationError.Code`,
`Error()` message and current error-matching behavior; diagnostic metadata must
not turn a refusal into a retryable result or change `errors.Is/As` outcomes.
For failures that already discarded their cause at a deeper boundary, report
unclassified with the precise last known stage instead of fabricating a cause.
No broad instrumentation of archive, submission or native methods is authorized.

At server.go's swallowed boundary, construct the failure text from a closed
allowlist of these tuple values, retaining the existing generic fallback when
metadata is absent. Preserve the caller's existing pending map, same-subject
duplicate suppression and ten-second context/two-second retry behavior. Do not
log a raw error with `%v`, serialize an Observation, or add identity fields.
Existing caller subject correlation remains local; B's eventual diagnostic
extraction strips it and retains only the finite tuple/count/elapsed facts.
Diagnostic details do not change ActivityKnown/Idle, success removal, locks,
receipts, authority, settings, resume or other effects.

**Focused proof before any delivery.** In the existing fixtures, inject distinct
errors at roster/routes, native identity/activity/submission, monitor and final
drift boundaries. Assert the exact safe tuple and unchanged unknown/refusal,
duplicate-log suppression and zero new calls/effects. A submission-proof timeout
must remain identifiable as submission plus deadline/transport where the typed
cause exists. Include raw secret-like IDs/error text in injected errors and prove
they are absent from new diagnostic text/JSON. Existing observations must keep
their JSON shape, tokens and idle semantics. An unclassified cause must remain
explicitly unknown. This is one small changed-boundary batch, not another full
review or performance campaign. Root still owns implementation allocation,
affected review and any build/selection; none is authorized by this design note.

**One eventual diagnostic observation, not an automatic new attempt.** After root
chooses and releases the exposure, the preferred evidence is one naturally
occurring failed startup attempt in its actual portal caller, which already owns
transition SH, runtime EX and the retained observer's team operation lock. Do not
invoke reconciliation to generate a workload or call settings/resume. A bounded
current-PID journal extraction may select one failing subject in memory and emit
only its stage/code/class; identifiers and raw text are discarded, or stay solely
in a verified ignored/untracked private file when needed for exact correlation.
No cross-session identity is adopted, no peer message is sent, and no content is
published. Root must bind the actual selected package/PID/window and release the
single diagnostic read; it is not released here. No polling/retry loop or timeout
increase is introduced. If no qualifying failure is observed, report that precise
remaining input rather than forcing one.

The current exact failed subject/stage remains UNKNOWN until that evidence is
obtained. If a safe tuple identifies only a coarse source stage, that is the
precise next input boundary for B, not grounds to suppress observation/retry.
Consumed c989/CW842 repair, cd67 route correction, native/reporting/helper inputs
and all journals remain preserved. The parked projection and full managed/helper
work stay parked; no build, lifecycle action or third managed attempt follows.

#### Exact route-identity discriminator: one private pinned proof harness

**Sufficient preparation/reproduction brief for root release; nothing live is
released by this note.** The one natural result from consumed
`8f90f0407979f35a2b84eed0a6ba3daeffd4d26d`/CW842 proves only
`route_identity / retained_set_unverified / unclassified`. B's offline
interpretation is accepted, including its corrected encounter-order timestamp
labels. It proves neither a deadline nor a route kind, missing rollout, drift or
retry defect. The remaining question is which exact route-identity constructor
refuses now. Use one temporary owner-private pinned harness; do not deploy
another coarse diagnostic layer or optimize this path before the result.

**Concrete safe seam and owner.** B prepares a private scratch copy of exact
DW8f90 and exact consumed CW842 module inputs, outside operator worktrees, under
this session's verified ignored/untracked evidence directory. Existing source
files remain byte-equal to those commits. Add only a same-package web test entry
and a small normal `.go` file in the scratch `teamruntime` package exposing its
private route-proof helper to that test. A `teamruntime` `_test.go` helper would
not be importable from the web test. No tracked product API, installed command,
application build, module/pin change or service registration is needed for this
one short foreground diagnostic process. Record scratch inputs and binary hash;
no operator branch/worktree or consumed source is amended.

Compile the pinned private test binary with the existing Go/module environment:
`go test -c -mod=readonly -o PRIVATE/route-proof.test ./internal/web` from the
scratch `portal` directory. Only after root releases the exact selected package,
target-selection window and one execution, invoke:

```text
PRIVATE/route-proof.test -test.run=^TestOwnerPrivateRouteIdentityOnce$ -test.count=1 -test.timeout=15s
```

Supply the private runtime/target descriptor through an already-open inherited
FD3, not argv, a target-session environment override or test-name interpolation.
Write only the finite result to a private output FD/file. The real proof has ONE
ten-second context created before any admission lock; the test's fifteen-second
outer limit is cleanup supervision, not extra proof time. No automatic retry,
second target, context renewal or per-RPC fresh ten-second allowance. A failed
compile/mock preflight is not a live attempt. Root release must distinguish
private preparation from the single authorized live run.

**Selecting one subject, without claiming it is still failing.** B may make one
bounded current-PID journal extraction only when root releases it, using the
actual selected portal PID/start identity and a frozen startup-to-selection
window. Reuse the established at-most-12,000-record/16-MiB extractor. Match the
exact existing tuple, select the greatest timestamp in that window, and keep
only that record's session slug in memory for the descriptor. Journal enumeration
order is not chronological order. No match means stop with `no_matching_subject`;
do not select an arbitrary session or broaden the window. A historical log
selects a candidate for reproduction, not proof of its current failure.

The descriptor binds expected DW8f90/CW842 package identity, current profile
token and immutable package path, native process/start/socket identity, workspace
and workspace name, authority/state/home/catalog locations, transition lock,
RecoverSessions setting and selected subject. Populate coordinates from the
actual selected caller's established configuration/receipts, not guessed path
defaults or a different session's environment. Freshly check only these exact
identities within root's release; no roster-wide/native inventory. If a necessary
coordinate is unavailable, report that field and stop before native connection.
Keep the initiating B/session identity unchanged. The subject is a read-only
target under operator authority, never a new caller, native lead or lifecycle
owner. Any descriptor that must be retained stays 0600 in the verified ignored,
untracked private directory; raw journal text and content are discarded.

**Reuse original caller admission without starting the server.** The web test
instantiates a `Server` literal with the bound configuration and profile-token
baseline; it does not call `web.New`/Server startup, listen, launch workers or
invoke `reconcileCurrentLeadInstructions`. Use the real package-private admission
methods in the same order as that caller: transition SH, current profile/provider
admission, runtime EX for the selected slug, current profile/provider admission
again, maintenance admission, backend guard, exact manifest/root/retained-ready
check, pending-lifecycle check, applicable recovery hold check and
`RequireObservationReceipts`. Resolve the original root from that manifest;
accept only the HasCreation branch that reaches the known ObserveRetained seam.
Do not invoke the ordinary-retained mutation branch as a fallback. Form the
ordinary observation identity; construct `teamService` using the existing method.

The helper takes the original team operation lock once, after runtime EX, and
uses the original roster loader and `retainedObservationRoutes`. Load/validate
the same authoritative data; do not accept caller-supplied native route IDs.
Recheck selected generation, original manifest/authority, roster/routes and
socket identity at the final local boundary before accepting a discriminator;
if any changed, emit only `context_changed`. Do not perform extra native rechecks
solely to validate the harness. All locks release on refusal, timeout or return.
The existing lock APIs use directory MkdirAll/Chmod and an O_CREATE|O_RDWR team
lock file. These normal lock-metadata writes are explicitly in scope; this is
not a literally zero-filesystem-write process. They authorize no roster,
authority, receipt, journal, queue or settings mutation and no stale-lock removal.

**Passive native client proof.** Construct the real
`workspacecodex.NewTransitionClient` at the pinned source with the exact selected
socket/workspace/CodexHome/package context. Use an honest diagnostic ClientInfo;
never impersonate a source session's member identity. The constructor sets
ObserverOnly and `AllowImplicitResume=false`; the pinned CW constructor allocates
state only. Ensure connects to the existing Unix socket and performs the normal
initialize/initialized handshake. The only native operation used by the selected
proof methods is `thread/read`. ObserverOnly rejects mutations/responses and
ignores response-bearing incoming requests; the harness installs no Watch,
ObserveEvent, subscription, activity recorder or delivery callback. An empty
watch set means no restored subscription. Do not call Bootstrap, resume, queue,
submission proof, monitor, turns/items listing, retry scope or preparation APIs.
No submission-store read/migration is needed by these proof methods.

Use the existing `ProveArchivedRootThread`, `ProveArchivedThread`,
`ProveMaterializedActiveThread` and HeadlessThreadMaterialized implementations.
Their selected paths perform metadata reads plus local stat/bounded archive-header
proof; they do not inject history, answer requests or change settings. Raw
metadata/header values stay only in the existing proof stack and are never logged
or retained. Close the private client on completion/context cancellation; close
FDs and join the one command handle so no diagnostic process remains. No signal
is sent to portal, native, helper or provider processes. Process cleanup never
extends the ten-second proof deadline.

**Exact dispatch and complete finite discriminator.** Walk only this one
session's validated retained routes, in their original order, stopping at the
first route-identity failure or deadline. Reuse `retainedMemberArchiveState` for
the member path; do not reimplement archive/materialization algorithms. Preserve
lead-before-history dispatch: lead history still calls ProveArchivedRootThread;
current members use the original member copy with `Thread = route.Thread`;
non-lead history uses ProveArchivedThread. Do not correct that substitution as
part of diagnosis. Skipping activity/monitor proofs is deliberate: this is a
route-identity reproduction, not a successful ObserveRetained result, idle proof
or authority to execute. Earlier routes' activity is not fabricated.

Capture method return facts in a thin client wrapper, or directly at the real
route boundary. Go embedding does not make calls inside the embedded concrete
client dispatch through wrapper overrides: explicitly capture
ProveArchivedRootThread as well as ProveArchivedThread, and both materialization
methods. Never infer calls/results that the wrapper did not actually see.
For each current member, the observed ordered archive/materialization returns
plus the validated member fields identify these complete outer branches:

- `member_disappeared`: no matching current roster row at route dispatch.
- `member_identity_unstable`: empty thread/native, retirement intent, or state
  other than ready/archived before proof.
- `member_archive_proof`: ProveArchivedThread returned an error.
- `member_archived_state_mismatch`: archived member with non-archived proof.
- `member_active_state_mismatch`: non-archived result is not ArchiveActive.
- `member_materialization_error`: project member materialization returned error.
- `member_materialization_absent`: project member materialization returned false
  with nil error.
- `member_legacy_materialization_error`: legacy active-file proof returned error.
- `member_legacy_active_mismatch`: legacy proof returned non-ArchiveActive.

Record `lead_archive_proof` or `history_archive_proof` for the other two dispatch
arms. Distinguish route kind as `lead_current`, `lead_history`, `member_current`
or `member_history` without address/thread identifiers. Successful proof,
selection refusal, cancellation, deadline and context drift have separate finite
outcomes; a failure not matching the observed branch facts is `unclassified`,
never a parsed error string.

For an actual `ArchiveProofError`, use `errors.As` and copy only its allowlisted
existing Substep: identity, home, metadata-initial, metadata-identity,
rollout-path, active-file, metadata-active-recheck, active-file-recheck,
archive-directory, archive-file, archive-open, archive-header,
archive-header-identity, cancel-check, archive-file-recheck,
metadata-archive-recheck, metadata-equality or archive-final-file. Preserve its
original error/unwrap during the call. Safe cause may distinguish typed deadline,
cancellation, transport, not-found or permission; otherwise it is unclassified.
No raw-error matching. A `materialization_error` with no deeper typed detail is
an exact outer branch plus a precise remaining subcause, not evidence of an
absent rollout. A false/nil materialization result is also not a repair mandate.

**Preparation checks and output.** Before the one live run, B uses existing
mocked metadata/archive/member fixtures to exercise every outer branch, both
lead/history dispatch cases and all existing archive substep classes. Assert
the same return/error matching and native calls as the original methods; wrapper
capture must not add another read. Test cancellation while acquiring ownership
and during a silent metadata reply, generation/route drift, and unsolicited
response-bearing native requests: no answer/resume/settings/injection is sent.
Prove no activity/monitor/submission operation or server worker starts. Inject
secret-like values and verify output contains only finite reason/kind/substep/
cause, counts, elapsed time and package/binary proof identities. One focused
mock batch suffices; no full CI/browser/application-build campaign.

Return one bounded result. If it identifies a refusal under unchanged context,
report it as a harness-time failure of the actual selected source; it does not
automatically identify the earlier natural failure because activity phases and
time differ. If all route proofs succeed, return `not_reproduced` and stop.
If the deadline is exhausted before the failing branch, report the exact last
stage/count; do not increase the budget or repeat. Root then chooses any actual
correction from that evidence. No alternate source discriminator deployment is
automatically queued. Existing application selection, CW842/operator repair,
cd67/8f90, native/helper/reporting graph and journals remain unchanged; CPU and
the separately parked managed/helper work remain open.

## Incomplete route-proof attempt: offline harness evidence repair

**Disposition and limit.** The one allocated route-proof invocation completed,
but its diagnostic is INCOMPLETE. The child exited zero and the wrapper then
failed while sanitizing its result; the finite child envelope was not retained.
The scratch source explains a compatible failure sequence: panic recovery emits
a null `proof_method_calls`, and the wrapper calls `.items()` on that value.
This indicates a harness panic, but does not establish its stage, frame, cause,
any completed native calls, or the portal's route discriminator. Stable process
identities do not replace the unavailable final authority/roster/routes check.
Preserve the original run and interpretation unchanged in
`portal-hotfix-633/cpu-observation-cd67/route-proof-01/`. CPU remains open; this
attempt supplies no evidence for changing observation, materialization or retry
behavior.

**Sufficient repair scope.** B owns one offline correction to the existing
private web entry, private teamruntime helper and Python result sanitizer, plus
their nearest fixtures. Root allocates execution; this brief authorizes no new
journal selection, target lookup, live harness invocation or native connection.
Keep the exact consumed DW8f90/CW842 inputs and all original product files
unchanged. No application deployment or product diagnostic framework is needed.
The prior proof algorithm, admission order, one ten-second context, ObserverOnly
client, final-context checks and cleanup contract remain the acceptance boundary.

1. Keep a small invocation-owned progress record outside the call that can
   panic. Set the finite last-started stage immediately BEFORE each existing
   admission/proof/final-check operation, including the helper's team lock,
   roster/routes and route dispatch. A refusal label assigned only after a call
   returns cannot locate a panic. Preserve that record through recovery instead
   of replacing it with a new zero-value result. This tracking adds no operation,
   additional read, changed dispatch, lock or context renewal.
2. Keep `harness_error` distinct from a route refusal. In the recovery handler,
   obtain only a bounded safe source frame using `runtime.CallersFrames` and a
   fixed mapping of relevant pinned function symbols to finite labels, with a
   source line number. Skip the diagnostic collector/recover frames; if no
   allowed frame exists, report unavailable. Do not format the panic value,
   dump a stack, retain absolute paths, arguments, identifiers or raw error text.
   This is scratch-only evidence, never a successful proof. Final context stays
   explicitly unavailable unless the original final checks actually completed;
   `context_unchanged` must remain false on panic.
3. Initialize the counter map on all new result paths and retain its observed
   values on panic. Preserve the existing meaning: counts are captured proof
   method RETURNS, not native RPCs or necessarily started calls. Add a finite
   completeness indicator. Missing/null counters from the old envelope mean
   unavailable; a panic may leave partial counts. Never normalize null to
   evidence of zero calls, and never reconstruct counts from elapsed time.
4. Separate safe capture from interpretation in the actual Python wrapper.
   Accept one bounded prefixed envelope; validate a closed set of field names,
   finite enum values, exact value types and bounded nonnegative counters before
   retaining anything. Reject booleans as integer counts, nonfinite numbers,
   duplicates, unknown fields and extra envelopes. Handle missing/null counters
   explicitly without an exception. Persist the canonical safe envelope and
   child exit status in the verified private directory BEFORE later semantic
   interpretation or post-run guards. Do not persist arbitrary stdout, stderr or
   a rejected field's value. Invalid output gets only a finite parser-failure
   code. A later interpretation/guard exception must retain the safe envelope
   while marking the overall diagnostic incomplete; exit zero alone cannot
   change that status. Retain the original receipt separately, not by overwrite.

**One meaningful offline batch.** Exercise the actual FD3 test entry, literal
Server admission construction and the real Python sanitizer using disposable
local state and a fake native endpoint only. Include a normal admitted route
result and a deterministic panic through the admitted call path. The panic must
retain the correct last-started stage/safe frame, partial or unavailable counters
and unavailable final context without escaping raw secret-like input. Feed the
original null-map envelope shape to the sanitizer and prove it is retained as a
harness failure, not zero calls or a successful route proof. Also cover malformed
or unexpected fields and an interpretation exception AFTER safe persistence.
Verify lock/client/FD cleanup and joined handles in this same batch. Reuse the
unchanged archive/materialization/ObserverOnly fixtures; another whole mock,
profile, application-build or review campaign is not required by this planning
addendum.

Use the literal-admission fixture to expose any missing constructor dependency
offline. If it proves an omitted inert initialization, correct that scratch
construction using the existing source contract. Do not bypass an admission
guard or start server workers to make the harness pass. If the precise panic
cannot be reproduced or safely localized offline, return that remaining input
with the corrected private binary/envelope interface; do not infer a production
cause. B reports the affected checks and original-file equality after all handles
join. Root then decides whether ONE further bounded reproduction is necessary.
No live retry is implied by preparation success. Preserve current selection,
operator repairs, journals and the separately parked full managed/helper work.

## Current-f823 headless materialization: complete private inner discriminator

**Sufficient brief; B owns execution after root release.** Accept the completed
f823 packet at its stated scope: one unchanged-context harness-time refusal was
`route_identity/member_current/member_materialization_error/unclassified`.
The archive result was active with nil error; the materialization call returned
an error. This is not evidence of false/nil materialization, a legacy/archive
failure, deadline, cancellation, drift or the historical CPU cause. Do not repeat
its evidence collection. Preserve exact consumed DW
`f823af013ea54ea81153bf98322b7e1a8b7dcd20` (including both provider history/snapshot
16-MiB repairs) and CW `842ba1681ab7c18747a6d7df1d02f5775fc4b932`. The current
selected application and operator worktrees are outside this package.

**Chosen seam and simpler alternative.** CW842 `codex/headless.go:27-62`
contains the whole selected headless proof. `ReadThreadMetadata` in
`codex/client.go:3876` adds only Request/error classification and returned-ID
validation. `threadSource` is a string/type plus configured-membership check;
`statusValue` is a pure projection. There is no additional headless validator
whose result can be recovered by another read. Original error retention alone
is insufficient: the identity and fresh-idle error constructors each collapse
several independent predicates into one message. Therefore use one scratch-only
finite observer at these existing return boundaries, plus bounded private
original-error retention for an otherwise opaque nested Request/stat error.
This explicitly supersedes the earlier self-imposed no-raw-error restriction
ONLY for that separate private sink; ordinary output remains closed and finite.

**Exact files/interface.** B derives a private CW842 scratch copy and adds a
small `codex/owner_private_headless.go` context-scoped collector, with narrow
observation hooks in the existing `headlessThreadMaterialized` and
`ReadThreadMetadata` bodies. Use a private `go.work` or modfile replacement to
bind that copy into the existing f823 harness; no project go.mod/go.sum/vendor,
published ref or application input is changed. Record the scratch diff and
binary/module identities. Only the harness's
`teamruntime/owner_private_route_proof.go`, web test entry, finite Python
sanitizer/runner and direct new fixtures need corresponding glue. No general
client logger, global collector or product API is introduced.

Install the collector on a context derived from the SAME original ten-second
context only around the wrapper's existing HeadlessThreadMaterialized call.
Reset it per call and retain the facts of the actual failing call, not a prior
successful route. The real routine and nested metadata reader still execute;
do not replace them with a copied algorithm, a second query or a new caller.
Record facts from already obtained inputs/response/stat results. Hooks neither
change returned values nor wrap/replace errors: preserve the exact original
error and all existing Error/Unwrap/Is/As behavior. Preserve request parameters,
including `excludeTurns=false`, dispatch, evaluation order, stat semantics,
deadline, lock order and cleanup. No additional read/native request is allowed.

**Complete finite coverage for this proof.** Keep one finite `headless_branch`
and a bounded set of failed-predicate labels from the reached return. Evaluate
additional nil-safe pure comparisons only on the already captured value; do not
run later proof stages after an earlier failure. Not-reached checks remain
not-evaluated, never passed. Cover every existing return:

- Origin: `origin_neither` or `origin_both` for the exactly-one-origin guard.
- Metadata: `metadata_request_error` retains typed deadline/cancel/transport/
  not-found/permission and JSON syntax/type classification where available;
  `metadata_id_mismatch` records equality failure without either ID. For a JSON
  type error, expose a field label only if it matches the fixed ThreadMetadata
  schema; otherwise use `unknown_field`. Do not parse raw messages for the
  ordinary finite result. Request errors remain original, including the
  reader's ThreadNotFoundError wrapper.
- Identity: distinct failed labels for `cwd_mismatch`,
  `project_present_mismatch`, `unexpected_fork`, `fork_source_mismatch`,
  `source_not_string`, `source_kind_unaccepted`, `ephemeral_missing`,
  `ephemeral_true` and `history_mode_not_paginated`. Project absence alone is
  NOT an identity failure here; the original function permits it until the
  materialized-file branch. Do not expose CWD/project/source strings, configured
  source kinds, source IDs or history-mode values.
- Path: `path_missing`, `path_empty`, `path_relative`, `path_not_clean`, using
  the original checks and no realpath/symlink-policy substitution.
- Stat: `rollout_stat_error` with a finite typed OS cause; after successful stat,
  `rollout_nonregular`, `materialized_project_missing`, or `materialized`.
  Preserve os.Stat's existing symlink-following behavior and no extra file read.
- Missing-file freshness: distinct labels `preview_nonempty`, `turns_missing`,
  `turns_nonempty`, `status_not_idle_or_not_loaded`; if none fail, record
  `fresh_unmaterialized` and preserve false,nil. No preview/turn/status payload
  or content-derived identifier leaves the proof stack.

For compound failed conditions, retain all failed predicates from that reached
condition, in fixed order. This prevents another generic identity/freshness
substage from becoming the next required live run. Counts remain method returns,
not native-RPC counts. Existing safe outer stage/kind/reason/context fields and
original proof results remain intact.

**Conventional private error sink.** Capture only the one failing headless
call's original error, not metadata, request/response bodies, stack, environment,
descriptor or route history. After ordinary proof unwinding, write at most
64 KiB of original error text to a separately opened 0600 regular file under a
verified ignored AND untracked private directory, supplied through a separate
inherited FD (FD4; FD3 keeps its existing descriptor contract). Create with
exclusive/no-follow semantics; verify owner/mode, never reuse the old receipt.
If the text exceeds the bound, record unavailable/oversize rather than a
misleading complete error. The file may contain sensitive IDs/paths or native
error details and must never enter stdout, sanitizer envelopes, tracked notes,
team messages or ordinary reports. B reads it locally only when finite facts do
not settle a nested failure, maps it against the exact pinned constructor, and
reports only the necessary safe conclusion or precise remaining input. This
is evidence, not authority to change state. Ordinary output adds only finite
branch/predicate/type labels and private-error availability/completeness; sink
failure makes that evidence unavailable without altering the real proof result.

**Focused acceptance.** Reuse the completed literal admission, FD/parser,
ObserverOnly, native-tuple and route proofs unchanged. One new table-driven
mock batch covers cold materialized and fresh-unmaterialized success, the
distinct compound identity/freshness predicates, each path/stat branch and
nested metadata-ID/request/typed-decode failures. Compare original return/error
semantics, Request/stat counts and absence of diagnostic extra reads, including
nil project and nil turns. Test collector isolation between successive calls,
the new closed output and 0600 bounded sink using secret-like error values;
prove those values never reach ordinary output. No full upstream conformance,
application build, CI, existing operator-repair recheck or performance campaign.

**One proof, only after root's release.** Reuse the existing invocation
`route-proof.test -test.run=^TestOwnerPrivateRouteIdentityOnce$ -test.count=1
-test.timeout=15s`, now with the recorded f823/CW842 scratch binary and private
FD4. Root may release one current-PID bounded journal selection and one
in-memory/FD3 target using the already proved greatest-timestamp rule; a past
subject is not a claim of current failure. Bind current actual selected package,
generation/provider admission, native tuple/socket and own caller identity.
Keep transition SH, runtime EX, original team ownership, route ordering,
original final authority/roster/routes/generation checks and the one ten-second
context begun before locks. ObserverOnly/no implicit resume and the sole
existing thread/read/local stat path remain unchanged. No model/workload,
subscription, replay, settings, effect, lifecycle or app-selection action.
No match, drift, timeout, harness failure or not_reproduced ends the allocation;
no second target, retry or longer deadline. A usable discriminator requires the
existing final unchanged-context proof. Close/join all handles and return the
finite failing predicate plus private safe interpretation, or the exact remaining
input. This brief is sufficient for B's narrow preparation/root allocation, not
an authorization for architect live work. CPU and full managed/helper recovery
remain open; the latter stays parked with all journals intact.

## Current-f823 product correction: retain sealed parent in observation dispatch

**Settled supported scope and material correction.** The accepted private proof
establishes one current member's sole headless identity failure as
`unexpected_fork`, under unchanged context. No further live diagnosis is needed
to establish the dispatch defect. In `observation.go`, the current route replaces
the copied member's logical Thread with its selected route Thread; subsequently
`runtime.go:memberThreadMaterialized` sees equal native/member Thread and selects
the project-origin verifier. That loses the distinction between an original
member and its provider child. The product fix retains the existing selected
thread and passes its already-validated immediate-parent provenance separately.

The requested `ForkSource` shortcut is not a proved substitute for that sealed
provenance. At f823, ForkSource belongs to Roster, not Member.
`ForkSourceSnapshot.UnmarshalJSON` validates optional native-source shape;
`Roster.Validate` checks its header, not its member uniqueness, matching
destination child, or digest against those rows. The digest is computed from
the original source roster at fork creation. The snapshot contains source member
IDs but no destination member ID. Creation/recovery checks (`forkLocked`,
`savedForkDestination`, `savedForkOwner`, `finishForkMember`) prove the association
under their own ownership; ordinary observation does not possess that completed
creation proof. Applying their `SourceNativeThreadID`/old Thread fallback to an
arbitrary current row by address would not exclude later replacement or changed
snapshot rows. Do not invent a seal, load the source session or require an active
creation journal for completed observation.

Thus this brief is sufficient for the **sealed provider-lineage correction**
below, subject to root's scope release. Snapshot-only originals remain on their
existing verifier/refusal path. The exact unresolved dependency for a separate
snapshot-only extension is a retained, validated association from this original
destination member thread to its frozen source member and source native ID; it
is not supplied by the current loader. No SourceNativeThreadID/fallback success
claim is made for this package. The live result alone does not distinguish these
provenance classes. Return a material mismatch if B's existing saved facts show
only a snapshot-original case; do not broaden source work or acquire new live
data. Root receives this correction explicitly rather than an unsafe release.

**Source authority already available, without another read.**
`Store.retainedObservationRoutes` obtains each member's `targets` through
`State.ReceiptTargets` before creating routes. That function starts at the exact
selected binding, checks evidence digest/workspace/socket/revision, participant
key, NewThreadID/provider and decreasing prior linkage, and walks to the original
thread with cycle/duplicate bounds. `targets[1]` is therefore the immediate parent
of a non-original `targets[0]`; it is not an arbitrary earlier receipt or the
source session's ancestor. Use this ordered, validated local slice at route
construction. No second call to historyConversationTargets, roster Load,
ResolveHistoryConversation, native metadata or file reader is introduced.

**Files and internal interface.** B owns the additive DWf823 successor in its
own worktree: `portal/internal/teamruntime/observation.go`, the smallest shared
materialization helper adjustment in `runtime.go`, and nearest existing
`observation_test.go`/`runtime_test.go` fixtures only. CW842 is unchanged.

- Add one unexported observation-route parent field, populated only for the
  current nonlead route when its selected Thread differs from the original
  roster member Thread and the SAME validated targets slice supplies the next
  nonempty, distinct same-key ancestor. Assert the existing selected binding
  and original/member key correspond to this row. Missing or contradictory
  ancestry fails before materialization; no fresh-verifier fallback for a
  known child. An original route has no parent override. Do not derive it from
  native `forkedFromId`, a global thread map, another actor or a utility.
- Keep current-member matching, ready/archived/retirement checks, route order,
  copied `member.Thread = route.Thread`, archive proof and archived short-circuit.
  Pass the internal proved parent separately to the existing materialization
  branch. The branch calls `ForkedHeadlessThreadMaterialized` for that parent;
  otherwise it retains its previous project-origin or legacy behavior. Share
  the existing archival/error handling with the helper; do not copy the full
  algorithm or alter the default behavior of assignment/fork/lifecycle callers.
  No new exported API, persisted field, schema or protocol is needed.
- Preserve the original materialization return and error wrapping/Is/As behavior.
  False,nil still refuses retained materialization. A missing/wrong native parent
  is rejected by the unchanged CW verifier. That verifier performs the same one
  `ReadThreadMetadata(..., false)` and existing stat path as the project verifier;
  changing the expected-origin kind adds no native request, observation or effect.
  Do not relax CW's unexpected_fork check.
- Keep the new field in the ordinary full route equality comparison at the
  existing final routes boundary. The fresh final route reconstruction must
  reproduce the exact selected thread and parent; any source/evidence/key change
  refuses. Keep all existing roster identities, runtime/authority/generation,
  socket, ownership, cancellation/deadline and final proof boundaries. Do not
  share evidence across calls or move a check across native I/O.

**Boundary cases.** A late ordinary member has no provider-parent override and
uses the original project verifier. A creating/removed/retiring current member
is never promoted by fork ancestry; existing route eligibility still applies.
An archived current member retains its archive proof. An archived historical
native parent can remain valid sealed provenance for its descendant: this does
not grant it current execution authority or require resurrecting it. Lead and
noncurrent history dispatch remain unchanged, as do monitor utility inventory,
independent actor ownership and exact-active-set checks. A fork-source snapshot
with absent native IDs does not gain a guessed fallback; original ordinary
behavior is preserved pending the separate mapping proof described above.

**One focused verification batch.** Extend the existing
`TestBoundRetainedObservationUsesCurrentAndSealedHistoryOnly` and
`boundLineageFixture` using the already present strict fresh/fork-origin test
client pattern (`memberOriginTestClient`). Cover one and two provider hops: the
current member selects the exact immediate parent in both observation passes;
history remains on archive proof and the logical roster is byte-unchanged.
Include ordinary project-origin success, wrong native parent, missing/unsealed
or mismatched/ambiguous evidence and original-key mismatch, retired current row,
and final parent/evidence drift. A frozen-snapshot-only row must not acquire an
unproved override, with or without SourceNativeThreadID. Reuse unchanged
cancel/error/unknown/utility cases and extend only one necessary case where the
new parameter crosses them. Assert verifier/read counts and zero mutation calls;
use the nearest local fake native fixture if needed to demonstrate the selected
real CW method still issues exactly one thread/read, not an upstream suite.
Run the bounded teamruntime selector in the repository Nix environment with
`-mod=readonly`; no browser, full suite, CI or CPU profile is selected here.

**Delivery and recovery.** One logical additive commit on exact
DWf823af013ea54ea81153bf98322b7e1a8b7dcd20, normal hooks and SSH publication.
Preserve both provider-history size repairs, delivery/composer corrections,
CW842 and all settings/claims/journals. A nearby source comment should explain
why replacing the member thread cannot discard the parent's proof; no product
guide/API update is necessary for this internal verifier correction. B supplies
complete base/head/diff/check evidence and explicitly no migrations; root runs
the required independent all-four review before its build/selection. Reuse the
accepted f823 application composition interface with the current exact CW842
module/vendor inputs and native/reporting/comparator/helper graph. Change only
the application source to the reviewed successor; no old-base src-only override,
target flake, system pin or helper-refresh claim. Existing package rollback can
still read all state because this package writes no new format or repair data.
Root owns any deployment, effects and one justified postdeployment natural
usability/CPU acceptance. No claim this fixes every observation or all CPU.
Full managed/helper work stays parked; no third attempt, journal rewrite,
integration, lifecycle or cleanup is authorized.

## Current-385 CPU: one peak-triggered passive attribution

**Sufficient design release; B owns one bounded execution/analysis allocation.**
The accepted profile334/l945, DW385/CW083bd deployment is healthy with exact
native continuity. One six-second observation near 199% does not refute the
user's 600-800% peaks. The old unexpected_fork tuple did not recur in the accepted
natural window, but no positive retained-observation success receipt exists.
Later route_activity deadline tuples establish neither a retry defect nor CPU
causality. Existing successful state-reader/template/local-route corrections
remain accepted. No current evidence proves the dominant peak mechanism, so
source edits are NOT released. This brief needs no further architecture gate;
root supplies B's execution allocation, not another design/approval campaign.
Architect performs no live read, sampling, profiling or product edit.

**Trigger and finite stop.** Bind the accepted portal PID855983/start307530109,
UID, full l945 executable/package path and exact source identities from B's
existing accepted selection/effects receipt. Expand labels from that receipt,
never guess a store path or silently retarget to a newer process. Open a pidfd
where supported and check process liveness/start/executable at entry, each
trigger interval, immediately before attachment and after capture. Abort on
exit/replacement/identity mismatch, inaccessible counters, canceled ownership or
missing exact expected coordinates. Do not locate a replacement PID or signal
the portal/native/provider.

Read only this process's stat counters at one-second monotonic intervals for at
most **120 seconds** from the initial counter read. Compute
`CPU% = 100 * delta(utime + stime) / CLK_TCK / actual_monotonic_seconds`;
100% means one core, without dividing by the host CPU count. Retain separate
user/system deltas. **Trigger once at >=600%** in an actual interval of
0.8-1.5 seconds; an unexpectedly long polling gap is recorded as a gap and cannot
trigger or extend the deadline. The first qualifying interval ends the wait.
No second consecutive high interval is required. If none qualifies, return
`no_peak_observed`, the finite sampled timing/CPU aggregates and observed maximum,
with zero perf launches; stop. This says nothing about shorter or later peaks.
No generated workload, request replay, average-sample rerun or automatic retry.

**One exact capture.** Reuse the proven immutable instrument:
`/nix/store/zgjyk39qs775prf7isxwpv5q9l47x8fk-perf-linux-7.3.7/bin/perf`,
binary SHA256 `d39ee5d50f82ab5d1b2e038dfccafbb9f8b4431c4099ce03323919efc0ed05b1`,
NAR `sha256-MpJasBZzl/vjS4IBEPF/ku4C2iCTZLMgOPSFaNVX0Bs=`.
Reuse its existing verified cache restoration only if absent, with builds,
fallback and remote builders disabled as in the retained tool receipt; inability
to obtain those exact bytes ends this allocation. Launch at the first trigger:

```text
perf record --no-buildid-cache --no-inherit -e cpu-clock:u -F 49 --call-graph fp -p 855983 -o PRIVATE/portal.data -- /run/current-system/sw/bin/sleep 10
```

This is one ten-second userspace capture, not a system-wide trace or native RPC.
Continue the same one-second process counters through the capture solely to
identify peak overlap; record trigger-end, actual record-start/end and launch
lag. A peak that ends before useful samples yields `peak_not_captured`, not
another attempt. Keep the existing fifteen-second profiler supervisor and
bounded two-second graceful shutdown before terminating only the owned collector
if necessary. Close/join collector and timer handles. The maximum wait is not
renewed by tool delays or failed capture. No persistent profiler/service or
configuration change. `--no-inherit` excludes new threads: retain initial/final
thread counts and report churn/omission, lost samples and truncated callchains
honestly rather than claiming complete attribution. Retain total/user/system
CPU during capture; a system-dominated peak cannot be explained by userspace
samples alone.

**Privacy and output.** Use only PID-scoped `cpu-clock:u` and frame-pointer
callchains: no DWARF/raw stack dump, register/argument samples, tracepoint payload,
memory inspection, native RPC, content/ledger/history/receipt/settings read or
environment dump. Use a minimal explicit collector environment with
`DEBUGINFOD_URLS` empty; resolve symbols offline from the exact selected binary
and existing local store inputs, with no external debug lookup. Perf's transient
data includes instruction addresses and mapping metadata; keep it in a fresh
0700 verified ignored/untracked private directory with 0600 files. Do not expose
raw perf/mapping/comm output, arbitrary paths or session-derived labels. Offline
analysis retains only allowlisted program/module symbols, aggregate samples,
monotonic relative bins, process identity/timing and completeness facts. Replace
unknown mapping/name values with a finite unknown label. Discard transient raw
capture after those aggregates are saved within this same owner allocation;
this is scoped data handling, not session/worktree/journal cleanup. No raw
messages, options, IDs, history, credentials or foreign-session details enter
tracked evidence, tool output or reports.

**Optional correlation, narrowly conditional.** Default to no journal read.
Only if an actually sampled dominant reconciliation/observation caller needs
stage attribution, B may use already available safe tuple metadata, or one
bounded extraction from the exact portal PID/start's capture interval. Filter
to fixed existing stage/code/cause tokens in memory, retain only counts in the
same relative time bins, and discard raw lines/subject prefixes immediately.
Cap input at 256 KiB/256 matching records; saturation means incomplete, with no
wider window or retry. Never retain identifiers or error text and never read a
ledger to explain the count. Correlated deadlines are context, not proof that
retry frequency or deadlines cause the peak. Omit this read if it cannot resolve
a concrete distinction in the measured caller tree.

**Evidence-to-fix stopping rule.** B returns one compact packet: exact source/
binary/instrument identity; trigger and capture CPU timing; sample/loss/thread
coverage; inclusive AND self-cost of dominant caller paths (overlap is not
additive); and one bounded source-level explanation connecting a measured path
to avoidable work. Distinguish peak bins from post-peak bins when timestamps
permit. No useful samples, no peak overlap, system-dominated cost or unresolved
caller identity ends with that precise limitation, not guessed optimization.
Do not reuse an old profile to rank this changed binary. B may inspect only the
owning functions revealed by this capture and their nearest caller/test seam;
no re-audit of already accepted fixes or new whole-state inventory.

A source proposal must identify the redundant operation, its required authority/
freshness/effect boundary, and a faithful whole-caller regression/benchmark that
would predict removing that work on the observed path. Root then releases the
smallest owning source/test package against exact consumed DW385/CW083bd; there
is no automatic source authorization from a high sample share. Use one targeted
quick batch and same-caller time/allocation/read-or-call counters. Do not add a
cache, framework, throttle, history pruning, scheduling or timeout change unless
the evidence specifically establishes its necessity and preserves the contracts.
Benchmark success is separate from later actual CPU acceptance after reviewed
delivery. Preserve operator f0/db1/CW083bd, sealed-parent385, native/helper and
reporting contracts, settings, claim and every consumed ref/journal. Full
managed/native/helper work stays parked: no third attempt, default integration,
lifecycle, claim release or unrelated cleanup.

## Current-385 timing preservation and reviewed provider UI delivery

**Sufficient combined brief; released to implementer1 for one source window.**
B owns the additive CW correction and DW implementation, focused checks,
normal-hook commits, SSH publication and one application preparation. Root owns
final copy, independent final review, build/selection and live acceptance. Bases
are exact DW `38525cb8d5c18eb090b8f5f920feec51a8ae9244` and CW
`083bd1b313acfa9a8e706d0047be56b7a5f4b006`. Preserve all current operator,
provider-history/delivery, composer/current-child, sealed-parent and reporting
repairs. No operator worktree edits or application tests/live actions by architect.
The outstanding peak-CPU allocation is separate; timing is not a CPU fix.

### Timing cause and ownership

The source establishes the all-or-nothing loss: CW
`activity_recording.go:activityTurnRecord.applyMetadata` marks `BoundsUnknown`
when a completed turn's ThroughMS exceeds the server's second-precision end and
the retained final-second bucket cannot clip it exactly. In
`activity_snapshot.go:snapshotContextCached`, that flag or the overrun excludes
ALL WorkingMS/WaitingMS from the turn, including previously observed hours.
Starting the next turn makes the lost completed contribution conspicuous. A
bounded read-only inspection of compact timing records supports this specific
mechanism; sensitive reference details remain in chat, not in this design or
fixtures. This is not a proven client accumulation or provider-routing reset.

The recorder owns observed per-native-thread/per-turn durations and sequence
deduplication. Snapshot aggregation owns the sum of eligible history turns;
current/open fields still belong only to the latest turn. DW
`composeProviderForkActivity` adds exactly one immutable predecessor baseline
to the current child's disjoint sinceFork segment, with the switch gap unknown.
The browser displays that authoritative total plus only the existing bounded
fresh open-state projection. It must not accumulate successive payloads, persist
projected time, clamp totals to their historic maximum, or copy another thread's
display to establish authority. A real reverted/removed turn may disappear from
eligible history; preserving it indiscriminately would invent time.

### Minimal backward-compatible timing correction

Change only CW `codex/activity_snapshot.go` and nearest existing
`activity_storage_test.go`/`activity_history_test.go` fixtures. Use a small pure
record-projection helper shared by the existing snapshot path; do not change
recording, writer/flush ownership, schema, persisted data, RPCs or history
selection. Preserve the existing exact-bound case unchanged. For the specific
legacy/future completed-record overrun case, retain only mathematically supported
lower bounds:

- Require a valid record for this exact turn, Final and terminal metadata,
  nonzero matching StartedAtMS/CompletedAtMS, start <= FirstMS <= end < ThroughMS,
  and BoundsUnknown whose geometry matches trailing overrun rather than a
  leading boundary violation. Check all existing field invariants. Nonnegative
  work+wait must fit inside ThroughMS-FirstMS, with overflow-safe arithmetic;
  malformed counters, changed identities/times, missing endpoints, start overlap
  or unexplained geometry retain the existing unknown/refusal behavior.
- Let excess = ThroughMS-end. Without assuming which category occupied that
  excess, use working = max(0, WorkingMS-excess) and
  waiting = max(0, WaitingMS-excess). These are independent guaranteed lower
  bounds; subtracting the excess from both deliberately leaves the ambiguous
  classification unknown. Require their sum to fit inside the actual turn
  interval; do not hide malformed input by clipping an impossible sum. Do not
  extrapolate gaps or use completedAt-startedAt as working time.
- Add those supported quantities once to the aggregate. Put the remaining
  actual turn duration in UnclassifiedMS using the existing accounting path.
  Keep CoverageComplete=false and TimingApproximate=true, even if a degenerate
  case would otherwise look complete. Existing coverage reason/partial display
  is sufficient; do not invent exact recovered categories. Current open wait,
  live state and latest-turn fields are unchanged. Cache/fold only the same
  immutable projected contribution through the existing prefix logic.

This read projection makes already-saved affected turn records useful without
rewriting or reopening the reported session. Reload and repeated identical
payloads deterministically produce the same total. This does not reconstruct
coverage that was never observed or repair an immutable provider baseline that
already lacks evidence. Provider baselines remain sealed and immutable; missing
coverage stays explicit. There is no new persisted format, migration, timing
store, cumulative browser cache or native/helper dependency.

### Existing loading and refresh presentation

DW `templates/session.html` already renders the root-owned literal
`Loading timing…`. The defect is in `static/app.js:updateCodexWork`: both
shown.loading branches overwrite that with `Timing unavailable`. Use the same
literal for `codex-work-elapsed` and `codex-duration` when shown.loading is true,
including matching accessible text. The existing
`createActivityPresentation`/refreshActivity read owner already distinguishes
pending-first-read, retained refresh, failure and target retirement. Retain that
state machine and polling. No new timer, request, screen or framework.

The first pending response shows loading, not resolved unavailability. During
refresh of a value on the same display binding, retain the previous rendered
value and existing aria-busy/Refreshing activity presentation. A completed
unsupported/error/no-timing result may display Timing unavailable; after a prior
value, retain historical totals with Update unavailable and the existing
Timing update unavailable work-line distinction. A failed retry must not revert
to misleading initial loading. Invalid/changed bindings still fence late reads;
loading never grants composer/input authority. Main lead owns final text review;
no duplicate wording change is needed elsewhere.

The monitor status row has a different user-requested initial contract. In
`static/monitors.mjs`, an unresolved first read (`saved == null` and
`availability == "loading"`) is not a warning and renders no status text. Keep
the row hidden/empty in the initial session template as well, so pre-module
paint cannot flash either `Monitor status unavailable` or a loading message.
After the request resolves, retain the existing truthful states: an actual
failed/unavailable result may show `Monitor status unavailable.`, unsupported
servers retain their supported explanation, stale last-good data retains its
stale warning, and active/ready monitor indicators and tables are unchanged.
Do not treat pending as failed, suppress a real failure, add polling, or change
monitor admission. Extend the nearest mounted monitor browser/Node fixture to
hold the first response and assert an empty status, then release one unavailable
result and assert the warning appears. This small frontend addition belongs in
the same DW commit and review/build/deployment; no backend or documentation
change is needed.

### Exact reviewed UI transplant and overlap

Replay ONLY the reviewed delta `d06b134236a6a3b3b505587a01a9c862062ed03b^..d06b134236a6a3b3b505587a01a9c862062ed03b`,
which contains ef5b plus the accepted browser-fixture and asset corrections.
Do not replay its parent series or whole historical tree. Source-only comparison
against current385 found ten complete files byte-identical to d06b's parent:

- `docs/worker-provider-settings.md`
- `portal/internal/web/static/{app.js,codex-providers.js,style.css}`
- `portal/internal/web/{codex_providers_browser_test.cjs,team_settings_browser_test.cjs,usability_browser_test.cjs}`
- `portal/internal/web/templates/{index.html,session.html,automatic-archival.html}`

The eleventh file, `docs/codex-providers.md`, has newer operator documentation.
Its single reviewed UI hunk still matches exactly once; retain all other current
paragraphs, including identity lookup, full snapshot support and reporting/helper
limits. Every historical hunk's old context matches current385 exactly once and
its new context is absent. Thus no textual conflict is identified by the static
comparison; this is not a claim that a Git replay has been executed. B confirms
the actual resulting diff in its source window. The timing renderer near
updateCodexWork is outside the transplanted popup/sidebar hunks. Apply the UI
delta first, then the two loading-label changes; keep the folded asset-version
updates consistent for all three existing app.js consumers.

Preserve the reviewed behavior: independent provider and model/reasoning
submissions; a draft provider cannot redirect model submission; scoped
operation identity/progress and one worker status surface; pending/unknown/error
recovery retains its original operation and confirmed route; configured-provider
cards each open exact provider details; reported usage/reset count/earliest
reported expiry retain unknown-vs-zero and partial-data distinctions, urgency
text/color and accessibility. Provider failure uses the existing guarded retry,
never clearing intent, changing settings or adding a new retry loop. Existing
native reset detail/account/provider/revision admission and frozen confirmation
inputs remain unchanged. No obsolete host, monitor, maintenance or CPU commit,
stale module pin or old selected package enters this transplant.

The reviewed worker/provider guide text remains appropriate for the restored
controls and current guarded recovery. Preserve its qualifications on reported
expiry, confirmed routes and destination model support. No member-facing KB
page/screenshots are implicated by this internal workspace portal correction;
the two owning project guides are the appropriate docs. Existing accepted
operator monitor/reporting/lock repairs stay in the current base; this package
does not launch a monitor, claim helper replacement, or import old monitor code.
Root retains actual monitor/usability acceptance, separately from source review.

### Focused checks and acceptance

One coherent quick batch, in each repository's declared Nix environment:

1. CW: extend the existing delayed-terminal fixture with a SYNTHETIC recorded
   overrun crossing a whole second before the completion metadata arrives.
   Accrue a long first turn, complete it, start a second turn and prove the sum
   is the first turn's safe work/wait lower bounds plus the second turn's
   observed contribution. Exercise notification and reconciliation completion,
   restart/loading an already-final BoundsUnknown record, repeated snapshots,
   prefix folding and exact normal completion. Include malformed/mismatched
   bounds, unknown leading time, mixed work/wait excess and canceled/failed
   storage; preserve honest unclassified coverage and byte-unchanged old files.
   Use the nearest `TestActivityDelayedTerminalMetadataClipsAtServerBoundary`,
   compaction/restart and reverted-turn selectors plus the new focused cases,
   not the full CW suite or native integration.
2. DW Go: extend `TestProviderForkActivityUsesDisjointImmutableSegments` with
   the corrected completed aggregate plus active child, repeated composition
   and a second provider handoff. Assert source inputs unchanged, one baseline,
   child-only current turn, no inherited open projection and partial switch
   coverage. Retain current-route drift guards. Run that selector and
   `TestBrowserAssetVersionsForRetryAndQuestionUI` with `-mod=readonly`.
3. DW Node: add to the existing mounted actual renderer in
   `read_cycle_browser_test.cjs`: delayed first response displays Loading timing…
   in both timing nodes, resolved first failure/unavailable stays unavailable,
   prior totals remain during refresh, refresh failure uses update-unavailable,
   and the normal new-turn/repeated-payload/reload path preserves authoritative
   totals without addition. Keep Pi parity and late-response/binding tests.
   Run this file and the restored `codex_providers_browser_test.cjs` plus
   `reset_credits_browser_test.cjs`; syntax-check changed JS and the two existing
   browser scripts. No duplicate test implementation or broad browser campaign.
4. Reuse historical review/check evidence only for literally equivalent UI
   behavior. Current integration still requires the affected quick batch and
   mandatory final review on the completed commits. After review, the existing
   Team settings and usability Chromium scenarios are the bounded browser
   selection for the restored UI: include worker-provider failure/pending
   recovery, independent submits, one status surface and exact provider/reset
   details. Reuse their folded fixture fixes. No live provider/reset mutation,
   native campaign, full CI or CPU profile is selected by this design.

### One delivery and recovery boundary

B makes ONE logical CW commit on literal083bd, then ONE logical DW commit on
literal385 combining the reviewed UI transplant, timing-loading correction,
tests and exact CW module/go.sum/vendor binding. Coherent ownership/file overlap
makes another DW commit unnecessary. Retain d06b/ef5b and all consumed references
as provenance; do not rebase or amend consumed/operator commits. Normal hooks,
SSH feature publication, full current-base-to-head diff/history and explicit
no-migration evidence precede root's mandatory all-four final review. Old UI
review is supporting scoped evidence, not final review of this combined package.

Use the already proved inherited factory interface for one application build:
override src with exact new DW, codexWebSrc/codexWebVersion with exact083bd
successor, and buildGoModule's vendorHash with the verified corresponding module
closure. Inherit native, host, extension, reporting, comparator and helper inputs;
no target flake/system/configuration update or stale src-only override. Preserve
f0/db1/operator repairs, sealed-parent385, composer b525, settings, held claim and
all journals. Root selects once after review/build and checks natural timing/UI
usability; CPU acceptance is separate. Rollback retains all formats and records
but may restore the old display defect; no state rollback or record repair is
needed. No default merge, full managed attempt, lifecycle or cleanup is included.


## Current-d314 provider tabs, effective member counts and Session actions

Settled implementation release for implementer1 (B). Exact additive DW base is
`d314e4543259f913d600ca5616c22088f70dcdde`; retain exact CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39` and its current module, lock and vendor
inputs. This is one coherent DW implementation/check/docs/publication/app-prep
package. No CW change, live investigation or additional architecture approval
is needed. Root retains final copy, independent final review, application build,
selection and effects acceptance. This brief itself executes none of those steps.

### Source findings and owning interface

At this base, `web/codex_providers.go`'s `providerView` exposes configured
providers, defaults and operation recovery, but no authoritative in-use counts.
`static/app.js:renderProviderCards` renders every full card and uses default/
selected-worker badges. Neither those badges nor `team_stats.go` supplies this
count: stats include historical members and perform native reads. The existing
`teamruntime/current_routes.go:currentRouteRead` already shares one fresh roster,
manifest and validated binding/authority context within one synchronous lookup.
Use that owner for one complete local aggregate; do not resolve each member
through a separately opened public route call or query native activity.

Extend the existing GET `/api/codex-providers`, leaving its existing `session`
parameter and all mutation/operation response semantics intact. Add optional
paired `memberSession` and `memberIdentity` query parameters. The session page
supplies its fixed slug and existing `data-session-observation` identity;
workspace pages omit both. These parameters are independent of the dialog's
mutable session/workspace switching scope. Validate the slug and identity shape,
then compare the requested identity with fresh `session.ObservationIdentity` for
the retained root and directory. A different selected worker must not change this
scope. Do not expose counts through every `providerSessionView` call: attach them
only at this explicit GET enrichment, so worker reads and accepted mutations do
not acquire extra locks or lose their existing recovery results.

Add optional `memberCounts` to `providerView`, with this finite contract:

- `session`, `identity`: the requested and verified session observation scope.
- `state`: `known`, `unavailable` or `unsupported`; only `known` has `counts`.
- For a known result, `counts` maps every configured provider ID to a nonnegative
  integer, including a real zero. `rosterRevision` and `bindingRevision` are the
  exact roster and session-binding revisions, encoded as decimal strings to
  preserve uint64 identity in JavaScript. No fabricated revision increments.
- `generation` binds that result to the admitted package identity and runtime
  incarnation, represented by a small opaque digest of those existing facts.
  This is response identity, not a new persisted generation or permission token.
- A finite `reason` on a non-known result distinguishes unsupported scope from
  busy/unfinished transition, changed identity or failed validation. No raw
  errors, member IDs, thread IDs, paths or private catalog facts are returned.

Old readers ignore the additive object. New readers with an old server omit the
count and show one scoped unsupported explanation; missing is never zero. A count
failure leaves the existing catalog and operation/recovery projection usable.
Invalid query syntax keeps the ordinary HTTP 400 contract; a valid scope that
cannot currently be proved gets a non-known count object, not a guessed total.

### Exact counting and freshness boundary

Count the lead once, plus every authoritative roster row with `State == ready`,
`RemovedAt == nil`, empty `RetireIntent`, and a nonempty original thread. Include
idle/unloaded retained ready members: this is effective configured membership,
not the number currently executing. Exclude creating/failed/retiring/removed
members, old provider children/history routes, independently registered utilities
and non-roster actors. A ready row with missing identity is invalid, not silently
skipped. A provider child replaces its logical member's current route and never
adds a member. Count the committed provider returned by current binding resolution,
not a default, model, pending target, historical receipt or native metadata.

Add one narrow `Store.CurrentProviderMemberCounts` method beside the existing
current-route methods, using one `currentRouteRead`. Resolve the lead and each
eligible row with the existing `RuntimeAuthority.ResolveCodexBinding`/
`State.ResolveCurrent` path; preserve catalog, workspace, socket, original,
incarnation, revision and active-lead checks. Require every included route to
resolve to a configured provider; reject ambiguous/duplicate logical identities
or a current destination shared by different members rather than deduplicating
an invalid roster. Return an all-or-nothing aggregate plus its read identity,
not individual members. No cached authority or state across requests.

The web enrichment owns the existing lock order: workspace transition SH,
current-host/profile/provider admission, session runtime SH, then existing
fail-fast team operation lock. Use the existing fail-fast runtime shared lock
where appropriate for this optional display read; contention yields a scoped
non-known count immediately. Respect request cancellation and the existing read
budget; add no timeout or retry loop. Repeat current admission after acquiring
ownership; read the manifest, roster, binding/catalog and runtime authority under
that ownership. Keep locks through final identity/revision validation and creation
of the detached result, then release before writing the HTTP response. Existing
lock metadata creation is permitted by the ordinary lock helpers; there is no
session, roster, binding, receipt or native mutation.

Before returning known, confirm the same observation/root/socket, roster
revision, session binding revision/incarnation, runtime active identity and
current package/admission still apply using the existing readers. Changes or
unfinished provider controls refuse the aggregate. This is one bounded batch
and its final check, not one full-state read per member. No `Server.New`,
interactivity normalization, team stats, native proof or effectful readiness
helper is part of this display projection. Provider/runtime writers retain their
normal lock and final-effect checks without change.

An absent roster counts as a solo lead only when the validated marked binding
contains no non-lead conversation and the existing creation/lifecycle gates are
clear. A malformed roster or absent roster with retained member bindings is
unavailable, not an empty team. This package supports known counts for current
marked Codex routes. Legacy unmarked routes return unsupported: the existing
current reader deliberately returns an empty provider there, so assigning the
workspace default would invent evidence. Archived, threadless or unsupported
backend scopes never get fabricated active membership. Pi retains its declared
provider/capability UI; do not fall back to Codex global routes or show Codex
member counts for Pi. Do not change legacy route behavior to add this display.

### One provider read owner and real tabs

Extend `createProviderPreview` in `static/codex-providers.js` with the fixed
membership scope. Its existing catalog request carries the two new parameters;
its generation, abort, coalescing, provider-ID cache and visibility/freshness
owner remain the only read owner. No per-tab request loop, independent poller,
localStorage authority or team-stats request. Existing worker/provider-operation
refresh events refresh this same aggregate. A scope change retires pending reads;
late or aborted responses cannot replace current counts. Validate the echoed
scope, provider-ID coverage, finite nonnegative integer counts and decimal
revisions. Within one generation, reject revision regression. For an admitted
new generation, discard the previous aggregate before accepting the new coherent
snapshot; request-generation checks still reject late results from the old read.

Keep the last known same-scope count during refresh with explicit updating/stale
status, as for provider limits. A failed refresh must not present old counts as
fresh. Clear previous counts on identity mismatch or changed membership scope.
Before a first answer, show one loading status; resolved unsupported/failure has
one scoped explanation outside the provider values. Never render `0 members`
from absent data. Provider operations in progress may show the last confirmed
counts marked stale; only a newly proved committed route changes the totals.

Replace `renderProviderCards` with a tab strip and one selected detail panel in
`static/app.js` and shared `templates/index.html`'s `codex-limits` template.
All configured provider tabs stay visible. Each contains the provider label,
known remaining percentage, and authoritative `1 member`/`N members`; omit only
unknown metrics, with the scoped status above. Remove the old card badges and
the session-default badge. User addendum: keep a visible `Selected member`
marker on the tab for the currently selected member's authoritative committed
provider. On member change with a known route, initially activate that provider
tab. Subsequent manual tab browsing only inspects providers; it does not switch
the member or provider, move the marker, or change the session-wide counts.
Ordinary refresh preserves that manual tab selection while the provider exists.
Unknown or refused member routes clear the marker and never guess a provider
from defaults, models, drafts or the previously selected member. Existing
member identity/generation guards reject late route responses. If an inspected
provider disappears, the catalog default may select a details panel only; it
does not establish a member route or marker. An explicit details control opens
the exact inspected provider using the existing ID-bound dialog and guarded
reset/switch operations. This addendum supersedes only the earlier removal of
selected-worker badges: the old card badge is removed, this tab marker is required.

Use the existing settings-tab pattern: `tablist`, one selected `tab`, roving
`tabindex`, ArrowLeft/ArrowRight/Home/End and normal click/focus; each tab's
`aria-controls` addresses its panel, with only the selected panel visible and
labelled by its tab. Stable provider-keyed nodes preserve focus across refresh.
Keep the section heading `Provider and limits`; remove the redundant large
account/provider heading above the strip. Provider identity remains clear in the
tabs and selected panel. Do not convert tabs into a provider-selection dropdown.

Extend `providerUsageSummary` with structured known percentage/window/reset facts
rather than parsing its formatted string. Preserve the lowest known remaining
percentage: choose the window with greatest reported used percentage and clamp
remaining to 0..100. Use the existing `<meter min=0 max=100>` presentation in the
selected panel, with explicit window and remaining text/aria/title. Preserve
warning at <=20%, critical at <=10%, and no invented meter when unknown. A known
quota quantity remains a quantity in details; it is never labelled a percentage
or used to size a percentage bar.

For each displayed known usage window, show its reported reset using compact
relative text and a `<time datetime>` with precise absolute timestamp including
time zone in title/accessible text. The summary meter's reset must belong to
that same window; do not choose a different window's earlier reset. Missing or
invalid reset timestamps omit that row; past timestamps do not imply an observed
reset or new quota. Reuse normal refresh/render cadence, with no reset timer.

Absent credit balance/credit facts, reset-credit data and usage-window data have
no value row, placeholder, question mark or `Unavailable` label. Explicit zero,
known no credits and unlimited credits remain real values. Keep real failed
fetch/update status outside the value rows, scoped to the affected provider;
retain a previous value only as stale. Preserve admission/recovery warnings and
reset confirmation controls in the details dialog. Apply omission consistently
where the shared selected-provider renderer appears, without hiding an actual
failed request or unsupported action.

Change only visible reset expiry suffix from `(8d reported)` to `(8d)` in
`providerResetSummary`; retain the exact reported expiry and existing partial-data
qualification in title/accessible text. It is the earliest *reported* eligible
expiry, not a proven deadline for every reset credit. Preserve zero, nonexpiring,
expired and warning/critical cases and keep reset credits distinct from usage
window resets. Root owns final concise user-facing wording/humanization.

### Session actions, files and verification

In `templates/session.html`, wrap the existing Fork/Archive/Delete buttons in one
`Session actions` disclosure using the established `.sidebar-menu` native
`popover="auto"` convention from `templates/index.html`. Preserve their IDs and
handlers, conditional visibility, title/aria updates, busy/disabled states,
Retry archive/Retry delete labels, destructive class and original confirmation
flows. Include the existing conditional Revive/Retry revive entries in that same
container so archived/recovering sessions lose no capability. Keep lifecycle and
sensitivity badges outside. No duplicate action buttons or new endpoint.

Reuse the existing viewport-aware popover positioning and keyboard focus
convention. This is a disclosure of ordinary buttons, not a new ARIA menu widget.
Enter/Space opens it, focus enters the first visible enabled action, Tab works,
Escape/outside click closes it, and Escape restores trigger focus. Close before
opening an action's existing dialog; closing that dialog restores focus to the
visible Session actions trigger, not its hidden inner action. Keep the trigger
usable for inspecting disabled actions; individual authority/busy guards retain
effect control. Compact-sidebar styling must not hide action labels inside the
open popover. In the expanded provider panel, all tab names/percentages/counts
remain visible on compact/mobile layouts; wrap the strip rather than clipping
providers or showing only the selected one.

Owned source paths are `portal/internal/teamruntime/current_routes.go`,
`portal/internal/web/codex_providers.go`, `static/{app.js,codex-providers.js,style.css}`
and `templates/{index,session}.html` beneath `portal/internal/web`, plus their
nearest tests and existing asset-version declarations. No runtime, host, native,
provider transaction, CW or lifecycle implementation change is required.
Update `docs/worker-provider-settings.md`'s obsolete cards/badges/unknown-value
paragraphs and its reset summary; add the concise Session actions placement to
the existing portal guide. Preserve the provider authority/recovery paragraphs.
Internal portal UI has no affected vpsAdmin/KB contract or production KB edit.

B's focused quick batch, in the repository Nix environment, is:

1. Extend `current_routes_test.go` with `TestCurrentProviderMemberCounts` using
   the existing bound fixture: mixed providers, lead included, ready idle member,
   creating/retiring/removed exclusions, committed current-child substitution,
   switch success/failure, solo absence vs malformed/missing team, and unknown
   provider/refused authority. Prove batch hydration rather than per-member
   reload and zero native/effect calls. Preserve existing `TestCurrentRouteRead*`.
2. Add `TestProviderMemberCounts*` in `codex_providers_test.go` for the HTTP
   optional scope, identity/generation/revision and final-drift guards,
   contention/cancellation, legacy/Pi/archived outcomes, and operation/recovery
   response preservation when count enrichment refuses. Run these with existing
   `TestProviderPreviewUsesIndependentLimitsAndHidesPrivateCatalog`,
   `TestWorkerProviderMixedWorkerReadsAndNewWorkerDefault` and
   `TestBrowserAssetVersionsForRetryAndQuestionUI` using `go test -mod=readonly`
   in the two owning packages with exact selectors. No full Go/native suite.
3. Extend/run `codex_providers_browser_test.cjs` and
   `reset_credits_browser_test.cjs`: fixed member scope across workspace preview
   and worker selection, late/stale/refused responses, all tab labels and one
   panel. Assert a known worker change initially activates and marks its committed
   provider; manual browsing changes only the inspected panel, retaining that
   marker and the session-wide counts without a provider/member mutation;
   unknown/refused routes leave no marker or guessed activation, and a late old
   member response cannot restore one. Cover exact provider details, unknown
   omission vs real refresh failure,
   remaining meter/urgency/unknown, reset relative+absolute, `(8d)` with partial
   expiry tooltip and repeated identical responses. Syntax-check changed JS.
   Prefer mounting the actual renderer to a copied implementation.
4. After final review, one bounded Chromium selection in the existing
   `usability_browser_test.cjs` fixture covers the rendered provider panel and
   Session actions together: desktop/compact/mobile, tab keys/focus, all tabs
   visible, one panel, exact-provider reset guard, popover placement/outside click/
   Escape, no duplicate buttons, each existing dialog, disabled/destructive and
   pending retry/archived visibility. Mock every mutation, limits/account read
   and lifecycle response. Reuse `page_lifecycle_browser_test.cjs`'s established
   popover assertions; do not run its unrelated two-engine campaign. Preserve
   unsupported/Pi coverage in the nearest existing fixture. No live action,
   broad browser campaign, performance profile or new polling test harness.

### Delivery, compatibility and recovery

B owns one own-session source/index window, focused checks, docs, one logical
additive DW commit on exact d314, normal hooks, SSH feature publication and one
application preparation recipe. Preserve consumed/operator commits and refs;
consolidate only this package's unconsumed fixes. Supply complete current-base
history/diff and an explicit no-migration conclusion for mandatory all-four final
review. Unchanged evidence retains its original scope; this new aggregate and
rendering receive affected review. Planning here adds no separate review gate.

No persisted formats, schema, receipts, settings, provider operations, protocol,
CW pin or native/helper contracts change. Mixed HTTP readers tolerate the
additive optional response; missing counts never authorize anything. Preserve
provider and lifecycle auth/CSRF/origin checks and all existing action confirmations.
One application build uses the accepted inherited factory with new exact DW src
and the unchanged exact CW2cd source/version/vendor closure. Copy the genuine
current recipe inputs; do not use an older src-only override that restores stale
CW, a target flake/system pin or another native/helper graph. Retain all operator,
composer, timing and sealed-parent repairs, profile335 recovery, held claim and
terminal journals. Root later selects once and checks natural UI usability and
native continuity. Ordinary recovery may select retained d314/CW2cd without data
migration; this reverts the UI only, never provider receipts or lifecycle state.
No default merge, full managed attempt, claim release, lifecycle or cleanup is
part of this package. The screenshot stays outside version control.


## Current-0587 quiet provider overview and compact session action correction

Sufficient bounded correction package for implementer1, additive on consumed DW
`0587a74aad558b4e17dfd409ce9c100cbd6c0e6d` (parent review correction
`714c0e598baf4ed1f95bbd70eaa8acc5c757c212`), retaining exact CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. This supersedes the current-d314
brief's tab/single-panel, auto-activation and visible count-status presentation.
It preserves its authoritative count interface and selected-member route guards.
One DW UI/check/docs/publication/app-prep package is sufficient; no backend or
CW change, new diagnosis, API, polling, framework or additional release gate.

### Bounded comparison and settled presentation

Compared exact d314 -> 714c -> 0587 source. The last 0587 commit changes only
browser-fixture references; the deployed renderer/CSS is the 714c implementation.
The earlier screenshot description retained in session state shows stacked
providers and the unwanted unavailable placeholders. No screenshot pathname was
supplied with this assignment, so this brief does not claim another image
inspection; the exact pre-tabs d314 styling is the source reference.

Three concrete source causes explain the requested correction. In
`static/app.js:renderProviderCards`, the `memberCountStatus` branch changes a
normal-flow paragraph between loading/updating/failure/hidden on every catalog
refresh. `nodes.panel.hidden = !selected` swaps differently sized provider
panels; the extra `Provider details` button duplicates the existing info icon.
In `style.css`, Archive/Revive retain the global button text `#062117`, while
`.session-actions-popover button:hover` changes their background to dark
`--panel-2`. The quiet/destructive variants have explicit foregrounds but these
ordinary actions do not. Fix these owning seams without investigating counts,
provider transactions or runtime state again.

Render every configured provider at once, in stable catalog order, as compact
noninteractive provider groups. Reuse d314's two-column name/remaining-percentage
layout, `.45rem` group gap and small secondary text. Remove tablist/tab/tabpanel
roles, selection styles, tab key handlers, selected-panel hiding, full-card click
behavior and the per-panel details buttons. Keep stable provider-keyed DOM nodes;
refresh updates their contents without reordering or replacing whole groups.
Use quiet transparent groups, with at most a single subtle separator between
providers, not nested bordered panels or boxed credit/reset rows. Keep `Provider
and limits` and omit the redundant large account/provider heading.

Each group has its provider name, known remaining percentage and confirmed
session-wide member count. Below it, show the existing remaining meter/window
label and known usage reset relative text plus precise absolute title/accessible
time. Restore the original `.limits-account-summary` treatment for credits and
reset credits: muted `.68rem`, normal weight, compact `.2rem` gaps and plain
spans, with no background, border, rounded box or button affordance. Preserve
warning/critical accents, `(8d)` visible expiry, exact earliest-reported/partial
expiry qualification and the distinction between usage reset and reset credits.
The bar remains lowest known remaining percentage, never usage consumed or a
quantity converted to percent. Keep zero/no-credit/unlimited values when actually
reported; omit absent/invalid usage, quantity, credit, reset-credit and reset-time
rows, including for codex-lb. An empty object is not proof of no credits. Do not
restore d314's `Unavailable`/`Not reported` placeholders while reusing its style.

Remove `data-provider-count-status` and its render/CSS branch completely. Count
loading, refresh, unsupported and failure states produce no banner, extra row,
spinner, toast, live announcement or replacement text. Keep a last confirmed
same-scope count when the current reader permits it; an absent count renders
nothing and never zero. Keep the existing identity/generation/revision and
scope-retirement rules: silence does not allow stale cross-session data or an
unvalidated result. A constant title/accessibility description may identify the
number as the last confirmed session membership (including lead); it must not
change between loading/error states or imply a fresh observation. The internal
failure flags and server response stay intact. Actual provider limits failures
still use the existing scoped limits-error/stale treatment, separate from count
availability; provider-operation errors/recovery controls remain visible.

Keep `Selected member` as a small visible text marker on the group matching the
selected member's authoritative committed provider. Reuse
`applySelectedMemberProvider` and the existing scoped reader's identity/generation
checks; remove only tab activation/manual-inspection state. Clear the marker on
member identity change before the new route is known, and on refused/unknown
route. Reject old-member responses. Neither catalog defaults, counts, models,
drafts nor detail-dialog preview may supply the marker. Member change moves only
this marker; it must not select/hide/reorder groups, change counts, scroll/focus
the page or switch any provider. Reserve the marker in the existing compact
metadata line so moving it does not change group height; don't conditionally add
a new block for the selected member. Stable layout is required across selection,
identical payloads and count refresh/failure; newly reported metrics may naturally
change content size without artificial placeholders or a measured-height system.

Retain the single existing heading info icon (`data-limits-details`) and its
existing dialog/popover path as the configured panel's sole details affordance.
No extra text button, clickable provider group or additional per-provider icon.
The existing labelled provider preview selector inside that dialog still opens
exact provider data and preserves reset/account/operation guards; changing the
preview is inspection, and switching still requires its existing explicit
submit. Member refresh must not overwrite an open dialog's preview/draft. Keep
the info icon reachable in compact/mobile mode rather than hiding it with the
old compact heading rule. Unsupported/Pi fallback presentation remains capability
based, without pretending Codex data exists. Missing metrics are omitted there
too; an actually unsupported action or failed request remains explicit.

### Compact session action control and accessibility

Replace the wide text `Session actions` trigger with the portal's existing quiet
icon-button treatment: a compact ellipsis control using the neighboring workspace
menu glyph, `title` and `aria-label="Session actions"`, retaining
`id="session-actions-toggle"` and its native `popovertarget`. Keep it in the
session action/footer area so it remains distinct from the workspace menu. No
new visible label, custom menu framework or replacement action endpoint.

Retain `session-actions`, every existing action ID/listener and the established
positioning, autofocus, Tab, Escape/outside-click and dialog-return focus rules.
Preserve conditional Fork/Archive/Delete/Revive/Retry revive entries, Retry
archive/delete labels, pending state, disabled/busy checks, original confirmations
and destructive styling. Give ordinary popover buttons explicit transparent
background plus `var(--text)` foreground and a `var(--panel-2)` hover/focus
background; retain `var(--danger)` for Delete, including hover/focus. Scope this
to the popover and exclude disabled buttons from active hover styling. Do not
alter global button colors. Keep visible focus outline and readable labels in
compact mode. Verify Archive's actual computed foreground/background in normal,
hover and keyboard focus states, with at least 4.5:1 text contrast.

### Exact files, focused checks and delivery

Owned product edits: `portal/internal/web/static/app.js`, `static/style.css`,
`templates/index.html`, `templates/session.html`; `templates/automatic-archival.html`
only for the shared app cache URL. Preserve `static/codex-providers.js`'s current
reader and helper semantics; no change is needed there unless removing genuinely
unused presentation glue. Remove unused tab/count-status CSS and state rather
than leaving an alternate rendering path. Bump all three app consumers from
v95 to v96, session CSS v34 to v35 and index CSS v22 to v23. If the provider module
actually changes, bump all its import URLs from v9 to v10; otherwise keep v9.
No CW assets or unrelated stylesheet consumers need a mechanical version churn.

Update the existing `codex_providers_browser_test.cjs` mounted-renderer case from
tabs to the actual overview: both providers visible; stable node order/height
when selection or count loading/error changes; known counts retained silently,
no-count omitted, and no fabricated zero. Assert Selected member changes only
with a valid current route, clears on unknown/refusal, ignores late old responses
and never calls provider selection/mutation. Cover known/absent/zero values,
remaining meters, exact reset titles, partial expiry, scoped real limits errors,
no details text button and info-only access to the unchanged guarded dialog.
Run this file and `reset_credits_browser_test.cjs` in the repository Nix
environment; syntax-check changed JS and the affected browser fixture. Preserve
passing current-reader/backend evidence; there is no reason to repeat its Go
route-count suite unchanged.

Update/run `TestBrowserAssetVersionsForRetryAndQuestionUI` with `go test
-mod=readonly ./internal/web -run '^TestBrowserAssetVersionsForRetryAndQuestionUI$'
from `portal/`: remove obsolete required-tab/status-node assertions, verify new
asset versions, one provider container/info icon and retained unique action IDs.
This is the focused Go check; no new backend behavior or full Go/native suite.

After committed quick checks and mandatory final review, one bounded Chromium
selection in `usability_browser_test.cjs` covers the real rendered overview and
action popover together. Reuse its current fixtures and mutation interception:
normal/390px compact layouts, both providers present at once, quiet unboxed
credit/reset text, no metric placeholders/count-status flash, selected-member
marker with no selection-height jump, sole info control and exact provider
preview/reset refusal, compact action trigger/keyboard/outside click/focus return,
Archive hover/focus contrast and original confirmations/retry/destructive/Revive
states. Preserve the corrected 0587 saved-reset/reload checks and adapt selectors
once. Save only session-local visual evidence if useful; do not version the user
screenshot. No live provider/reset/lifecycle action, full browser campaign,
performance profile, new polling or test framework is selected by this brief.

Update `docs/worker-provider-settings.md` from tabs to the simultaneous overview,
selected-member marker and silent last-confirmed membership behavior; preserve
all operation, recovery and reset qualifications. Update `docs/workspace-portal.md`
to describe the compact Session actions icon. Root owns final user-facing copy.
No public KB contract is affected. No wire/persisted schema, migration, settings,
receipt, journal, native/helper or backend-capability change.

B owns one logical additive current-0587 commit, normal hooks, SSH publication,
complete diff/history/no-migration evidence and one ordinary app preparation.
Keep d314/a5a9/714c/0587 consumed refs and their evidence; do not rewrite or replay
old implementation commits. Root conducts affected final review, one ordinary
build/selection and natural UI/effects acceptance. Reuse the genuine current
inherited factory with new DW src and unchanged exact CW2cd module/version/vendor
closure, native/host/reporting/comparator/helper inputs. Preserve operator,
timing, sealed-parent and delivery fixes, held claim and all journals. Recovery
retains exact 0587/CW2cd selected input/receipts and uses ordinary profile recovery;
there is no data rollback. Full managed/native/helper remains parked. No default
merge, claim release, lifecycle, replay or cleanup is authorized.


## Current-3255 roomy provider layout, route dot and Archive split action

Sufficient package released to implementer1 on exact consumed DW
`3255daa6f6d08937c2b004ef4a080fcd33928dbf`, with unchanged CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. This supersedes the preceding
brief's compact provider grid, visible Selected member text and ellipsis-only
active-session control. It preserves simultaneous providers, silent counts,
unknown-value omission, authoritative routes, all action/recovery semantics and
the sole provider-details info icon. One DW UI/check/docs/publication/app-prep
package; no product changes or checks were executed by architect.

### Reference comparison and provider presentation

The supplied local `file.png` reference was inspected, without copying or
versioning it. It has a clear provider-name block, a separate window/remaining
line, full-width thin meter, then quiet reset and credit lines with substantial
vertical separation. It contains one provider; apply that hierarchy independently
to every configured provider rather than copying its single-provider scope or
its literal values. Current3255 instead uses a `.75rem` two-column name/percentage
grid with `.2rem` row gaps, a separate metadata line, duplicate usage summary,
and account `margin-top:0`. These presentation rules account for the cramped
result; no new API or read investigation is needed.

In `static/app.js:renderProviderCards` and `static/style.css`, use one vertical
provider group per stable provider ID, in catalog order. Give the name its own
block (`1rem`, medium/normal weight, muted foreground like the reference), with
the route dot beside it and any known session count as quiet secondary metadata.
Do not repeat the percentage alongside the name. Below that block, reuse
`.limits-window-heading`: window name left, known percentage remaining right,
followed by the existing full-width `.45rem` meter. Keep existing lowest-known-
remaining-window selection, clamping, warning/critical thresholds and meter
aria description; quantities are never converted into percentages.

Use the reference's vertical hierarchy at ordinary CSS scale: about `1rem`
between provider heading/metadata and the meter section, `.4rem` around the
meter, `.5rem` before its reset line, `.8rem` before the quiet account summary,
`.4rem` between known credit/reset-credit lines and `1.25rem` between providers.
Remove the dense two-column card layout and compact `.2rem` line overrides.
Use inherited portal fonts/tokens and the existing muted `.68rem` reset/account
text; no card background, nested border, oversized metric badge or new type
system. A divider between provider groups may retain the existing subtle line.
No fixed pixel height, layout measuring, animation or selection-driven hiding.

Keep all configured groups visible together, without tabs, clickable cards or
provider switching in the overview. Render only known metrics, retaining real
zero, explicit no-credit and unlimited values. Omit unknown usage/reset/credit
rows, notably for codex-lb. Preserve the relative usage-reset text with exact
absolute timestamp/time zone in title/accessible text and `(8d)` reset-credit
text with the exact earliest-reported/partial-data qualification. Counts remain
session-wide and silent during refresh/failure; retain only permissible same-
scope confirmed numbers. A real limits fetch failure keeps its scoped status.
The info icon remains the only provider-details control, using the existing
exact-provider preview and guarded reset/switch dialog.

Replace visible `Selected member` text with a small fixed-size green dot next to
the corresponding provider name (approximately `.45rem`, `var(--accent)`, no
pulse). Reuse the current `selectedMemberProviderID`/`applySelectedMemberProvider`
authority and stale-response path without changing its inputs or decisions.
Expose `Selected member's provider` as the dot's tooltip and accessible label,
with the provider group named by its provider label. A noninteractive labelled
indicator is sufficient; do not make a status dot a button or add a tab stop.
It denotes route selection, not worker activity or health. Reserve the dot's
inline space so moving it does not change name wrapping/group height; an
unknown/refused route has no visible dot, tooltip or accessible selected-state
claim. Clear it at member identity change, reject late old-member results, and
never derive it from counts/defaults/models/dialog preview. Preserve exact
composer/current-child and scoped generation checks, including the3255 fixture
correction. Dot changes must not reorder groups, focus the UI or mutate routes.

The existing compact sidebar is only58px wide; squeezing these groups back into
its `.62rem` centered cards would defeat the requested layout. Reuse the existing
`.codex-limits-toggle` and `.codex-limits-panel[popover]` overview presentation for
compact mode: the toggle opens the same full-width overview with all providers
stacked, then the existing info icon opens details. Expanded sidebar keeps that
same overview inline. Bound the popover to the viewport using existing positioning
and scrolling rules (about260px wide, viewport-constrained, normal text sizes).
Remove the current compact force-display/shrinking overrides. Change only this
configured-provider mode's toggle wiring, which currently opens the details
dialog directly; preserve unsupported/Pi capability behavior. Reflect open state
with `aria-expanded`/`aria-controls`, support Escape/outside click and return
focus to the overview toggle. When opening details, close the overview popover;
on dialog close, focus an actually visible opener (the toggle in compact mode,
info icon when inline). On breakpoint change close/remove popover mode safely;
keep one set of DOM nodes/read owner, no duplicate panel, new poller or snapshot.

### Existing-convention split action and state matrix

The scoped source comparison found no existing complete split-action component.
The nearest established pieces are `.mode-toggle`'s joined adjacent-button
border/divider/radius treatment and `.sidebar-menu[popover]`'s disclosure,
positioning and keyboard behavior. Compose those locally for session actions;
do not repurpose the mode control's semantic role/state or add a generic widget.

In `templates/session.html`, move the existing `archive-session-open` button out
of the popover into the primary segment of one joined control; keep its actual
ID/handler, not a proxy or second Archive button. Its normal visible label is
`Archive session`, with the existing archive icon and ordinary confirmation.
Place `session-actions-toggle` beside it as a chevron dropdown, accessible name
`More session actions`, opening existing `session-actions`. For an ordinary
active session the dropdown contains Fork session when eligible and Delete
session. Opening the dropdown never triggers Archive. Keep Delete destructive
and confirmed; this is presentation, not a new default effect or action endpoint.

Use the existing state conditions without weakening or guessing eligibility:

- Active/no pending operation: Archive primary; Fork/Delete in the dropdown.
- Pending/retry Archive: the same primary shows its existing Retry archive or
  busy label and executes the original retry path; never starts a fresh archive.
- Archived/no pending operation: existing `revive-session-open` is the primary
  `Revive session` action; preserve eligible Fork and Delete in the dropdown.
- Pending Revive: existing `revive-session-retry` is the primary; ordinary
  Revive/Archive visibility remains unchanged.
- Pending Delete or another state where no original primary action is visible:
  show only the dropdown segment, with the original Retry delete/other available
  entries. Never promote Delete to an automatic/default primary action and never
  show an Archive action that existing lifecycle rules hide.

Keep each original ID exactly once, including hidden primary alternatives, and
retain `refreshLifecycleTarget`, pending labels and `setLifecycleActionsDisabled`
as the visibility/busy authorities. Apply presentation from those facts instead
of creating another lifecycle state machine. Fork still follows its own current
eligibility guard. Preserve the current Retry delete label, every confirmation,
unknown-operation recovery, journal/target checks, Revive warnings and returned
status. Keep sensitive/lifecycle badges outside the split control.

Both segments are real buttons. Tab visits each enabled segment; Enter/Space on
the primary invokes its existing handler, and on the chevron opens the native
popover. Retain first-enabled-item focus, outside-click/Escape closing, and
Escape returns to the chevron. Close before a menu action opens its dialog.
Update the current blanket dialog-close focus handler: Archive/Revive dialogs
opened from the primary return to that still-visible primary; Fork/Delete menu
dialogs return to the chevron. If the initiating control disappeared/disabled,
use the remaining enabled segment. Preserve backend-neutral behavior.

Use quiet foreground/background tokens for both segments, the existing divider
and rounded outer corners, and an unclipped visible focus outline. Retain the
3255 explicit `--text` on ordinary buttons and `--danger` on Delete during
hover/focus; no return to dark text on a dark background. Disabled actions must
not gain active hover styling. In the compact rail, use the existing Archive/
Revive icon with its full accessible name and hide only the visual primary label;
keep the chevron adjacent and both targets at least24px, fitting inside the58px
rail. Desktop displays the full requested main label. No full-width ellipsis-only
replacement on active expanded sessions and no hidden primary confirmation path.

### Files, acceptance, docs and delivery

Owned files: `portal/internal/web/static/app.js`, `static/style.css`,
`templates/{session,index}.html`; `templates/automatic-archival.html` only for the
shared app version. Update current app v96 -> v97 in all three consumers,
session CSS v35 -> v36 and index CSS v23 -> v24. No provider helper/module or CW
asset change is needed; retain provider module v9 and current source graph.
Nearest tests are `codex_providers_browser_test.cjs`,
`composer_handoff_contract_test.cjs`, `browser_asset_versions_test.go` and the
existing `usability_browser_test.cjs`. Do not edit Go route/count/action services.

B's focused quick batch in the repository Nix environment covers the actual
provider renderer: both groups present, single percentage in its window line,
known/missing/zero rows, dot tooltip/accessibility and no visible Selected member
text, authoritative member changes/unknown/refused/late reads, stable nodes,
silent counts and no provider/mutation call. Run the existing provider Node test
file, reset-credit contract file and composer-handoff contract fixture; adapt
only affected source-extraction/selectors, preserving3255's identity assertions.
Syntax-check changed JS. Update/run
`TestBrowserAssetVersionsForRetryAndQuestionUI` with `go test -mod=readonly` in
`portal/internal/web` to check cache identities and unique retained controls.
No full Go/native suite or backend revalidation is justified by this UI change.

After committed quick checks and mandatory final review, one bounded Chromium
usability selection checks the same two-provider fixture at1280px and390px plus
an expanded sidebar with constrained height. Compare a local rendered capture
with the supplied reference's hierarchy/spacing, without expecting literal
values or screenshot pixels. Assert name above window/meter, quiet unboxed
reset/credit lines and their spacing; selected dot only for the exact route;
no overflow, hidden provider switch or duplicate details affordance. Compact
mode opens all groups in the existing overview popover, remains readable and
scrollable, and resize/focus/Escape work. All provider/lifecycle mutations stay
intercepted. Exercise primary Archive confirmation/cancel and focus return,
chevron Fork/Delete, Retry archive/delete, busy/disabled cases, archived Revive
and pending Revive, unique IDs and no accidental primary dispatch from chevron.
Check actual normal/hover/focus text contrast >=4.5:1 and dot/control indicator
contrast >=3:1. Keep the saved reset/reload and current-provider refusal checks;
no broad browser campaign or live action. Screenshot stays outside version control.

Update `docs/worker-provider-settings.md` from text marker to dot/tooltip and note
the compact overview disclosure. Update the Session actions paragraph in
`docs/workspace-portal.md` for Archive/Revive primary plus adjacent other actions,
retaining all authority/recovery qualifications. Root owns final copy. This
internal portal change affects no public KB contract and requires no wire,
persisted schema, migration, settings or receipt change.

B owns one logical additive3255 successor, hooks, SSH publication, focused evidence,
complete history/no-migration disposition and ordinary app preparation. Preserve
all consumed/operator references, including0587/3255 and their fixture evidence;
no replay/rewrite of old UI commits. Root owns affected mandatory final review,
one ordinary build/selection and natural UI/effects acceptance. Inherit the genuine
current factory inputs with the new DW source and unchanged exact CW2cd module,
version/vendor closure, native/host/reporting/comparator/helper graph. Retain
operator, timing, sealed-parent and delivery fixes, held claim and all journals.
Ordinary recovery may select retained3255/CW2cd without data migration; no receipt
rollback. Managed/native/helper work remains parked; no default merge, lifecycle,
claim release, replay or cleanup. No additional architecture approval checkpoint.


## Current-2a68 provider separators and shared credit line; count authority retained

Sufficient minimal package released to implementer1 on deployed profile338/DW
`2a68d03aa95284e8de24527f2d42060a17c82a6a`, preserving CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. The supplied local screenshot was
inspected in place, outside Git. It shows the divider directly below the preceding
reset-credit text and credits/reset credits on separate lines. The roomy provider
heading/meter hierarchy, route dot and Archive split action remain accepted.

### Updated count conclusion and unchanged contract

The lead's material update supersedes the initial missing-count diagnosis:
the user observed authoritative counts appear after at least tens of seconds.
Earlier postacceptance `memberCounts: unavailable` is a point-in-time result,
not proof that the count interface cannot serve the session. No exact failure
reason or latency contribution is established by that evidence.

Narrow source inspection confirms the current flow: on a visible page,
`app.js` calls `providers.refresh()` as soon as the existing provider owner is
constructed. `createProviderPreview.refresh` requests the catalog/count response
before it awaits provider-limit reads; it processes/publishes the count object
before the limits `Promise.all`. It does not deliberately wait for native usage
or a polling tick before its first catalog read. The web count enrichment has
existing admission/identity checks and fail-fast runtime/team ownership, so a
legitimate transient refusal is possible; the actual refusal here is not proved.
Normal existing refreshes can later obtain a complete result. Moving those
checks, weakening lock ownership or inventing an additional fast retry would not
be an evidence-backed latency correction.

Therefore this package makes NO count/backend/read-scheduling change. It retains
silent initial omission and delayed arrival as existing backend behavior, without
claiming a latency fix. Page reload requires a new authoritative count: no browser
storage, server persisted aggregate, default-provider inference, selected-worker
multiplication, partial sum, cached authority or synthetic zero. Same-scope last
confirmed counts remain under the existing reader's identity/generation/revision
rules; invalid/retired scopes clear them. The eventual complete known aggregate
still includes lead plus eligible ready non-retiring members, substitutes current
provider children exactly once, and excludes historical/removed/creating/utility
rows. Unknown/refused route remains unmarked. Existing request cancellation,
final drift checks and provider-operation recovery are unchanged. No flickering
count warning, loading row or new endpoint is added. A future count latency fix
requires a concrete owning-stage finding; it does not hold this bounded UI change.

### Two local presentation changes

In `portal/internal/web/static/style.css`, give each non-first `.provider-card`
an explicit `1rem` margin ABOVE its border and `1rem` padding BELOW it. Keep the
first provider without the divider/extra leading gap. The current rule provides
only padding below the border, explaining why the line touches the previous
text. Preserve the existing subtle `--line` divider and roomy internal spacing;
no card border box, background or extra panel.

Show `.provider-card-account` as one muted inline-flow summary instead of the
inherited grid: credits first, reset-credit count second, separated by a quiet
middle dot only when both spans are visible. Reuse the current two spans and
hidden-state rules; a narrow adjacent-visible-span selector can supply the
separator without changing the renderer. Example shape: `26,019 credits ·
2 resets (8d)`. At normal sidebar/popover width these are one line; allow natural
wrapping at narrow widths/zoom rather than clipping, shrinking fonts or forcing
horizontal overflow. Preserve muted color/font/weight, the `.8rem` space before
the account summary and reset-credit urgency/title/accessibility qualification.
If only one value exists, show only that value with no orphan separator; if
neither exists, keep the whole account summary hidden. Preserve genuine zero,
unlimited and explicitly no-credit values. Unknown codex-lb values stay omitted.

The weekly/other usage reset remains beside its own window, below the meter,
with existing relative text and precise absolute timestamp. It is not part of
the shared spend-credit/reset-credit line. No wording or semantics change to
remaining usage, reset redemption, provider/member authority or the green dot.
All providers remain simultaneous in stable order; compact overview, sole info
icon/details and split Archive/Revive action behavior are unchanged.

### Exact package, checks and recovery

Expected product diff is CSS plus its consumers' cache versions:
`templates/session.html` CSS v36 -> v37 and `templates/index.html` CSS v24 -> v25.
Retain app v98 and provider module v9 because their bytes need no change. No
`app.js`, Go count service, teamruntime, CW, polling or lifecycle edit is needed.
Only if the actual renderer requires a tiny separator span may B change its
markup, with the corresponding app cache bump; prefer the existing spans/CSS.
No broader refactor or alternate count source is released.

Update nearest existing `usability_browser_test.cjs` layout assertions: a gap
above the divider and below it, credit/reset-credit same baseline at ordinary
width, graceful wrap at390px/zoom, weekly-reset row still with its window,
missing-one/missing-both values without separators, exact expiry tooltip, no
boxing/overflow and unchanged green dot/split controls. Use one bounded Chromium
selection with intercepted provider/lifecycle requests after committed quick
checks and mandatory final review. Reuse unchanged saved-reset, action and route
evidence; do not repeat broad browser/native campaigns or live effects.

Focused quick checks in the repository Nix environment: updated asset-version
Go selector `TestBrowserAssetVersionsForRetryAndQuestionUI` with `-mod=readonly`,
plus the existing Node provider tests selected for `member counts keep their
fixed scope` and `actual configured provider overview` as the count-preservation
contract. Extend the latter only if necessary to model first unavailable then
complete known response while remaining silent, with page reload starting empty
and late/wrong-scope data refused. No wall-clock sleep or new latency benchmark.
Syntax-check changed fixture JS. Preserve all unchanged backend check conclusions;
this package does not claim to improve their latency.

In `docs/worker-provider-settings.md`, at most clarify that counts appear after a
successful authoritative read and remain omitted before that; no instant/reload
availability promise. Existing credit/reset semantics remain correct, so no new
guide, public KB change or screenshot publication is needed. Root owns final copy.
No wire or persistent schema, migration, settings or receipt change.

B owns one logical additive2a68 successor, hooks, SSH feature publication,
complete current-base diff/history/no-migration evidence and one ordinary app
preparation. Keep consumed2a68/profile338 and all earlier operator/UI refs as
recovery boundaries. Root owns affected mandatory review, ordinary build/selection
and natural UI/effects acceptance. Inherit the genuine current factory's exact
CW2cd module/version/vendor, native/host/reporting/comparator/helper graph; only
DW src changes. Preserve roomy layout, dot, split actions, operator/timing/
sealed-parent/delivery repairs, held claim and all journals. Ordinary recovery
selects retained2a68/CW2cd without data rollback. Full managed/helper remains
parked; no default merge, lifecycle, claim release or cleanup. No additional
architecture checkpoint; the count contract is settled as unchanged.


## Current-abbb sidebar shows only confirmed in-use providers

Sufficient additive package for implementer1 on exact reviewed/built but
UNDEPLOYED DW `abbb6e91b9b7c663c379e0385c8588668b085a63`, retaining CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. Actual selected recovery boundary
remains profile338/DW `2a68d03aa95284e8de24527f2d42060a17c82a6a`.
The existing abbb artifact remains held and must not be activated unchanged.
This addendum supersedes only the session sidebar's all-configured-provider
presentation and its retention after a resolved unavailable count. It preserves
abbb's separator/shared-credit-line correction and the prior roomy layout, dot,
compact overview, info dialog and split actions. One complete B implementation/
checks/docs/publication/app-prep package is released; no further architecture gate.

### Authoritative filtering contract: no backend change

Exact source comparison shows abbb adds only CSS/cache/docs/fixture changes over
2a68. The existing provider GET already supplies a complete per-configured-ID
`memberCounts` object, with all current-route/roster/authority/final-drift guards.
The count includes lead and eligible ready non-retiring members, substitutes
current provider children once, and excludes historical/removed/creating/utility
rows. `createProviderPreview` validates scope, identity, generation, full provider
coverage and revisions. It exposes both a retained object and its current status:
`memberCounts` may remain populated after a busy/error/regressed response while
`memberCountsState` is `unavailable`. Therefore filtering merely on the retained
map would incorrectly treat stale data as a current confirmed result.

For a session sidebar, render groups only from a successfully accepted complete
aggregate whose `memberCountsState` is `known` and whose session/observation
identity matches the page's fixed membership scope. Use the existing owner-
validated map, not defaults, worker settings, model names, the selected route
alone, limits availability or a sum of separately loaded rows. Every visible
provider must have count >0. Preserve configured catalog order among that subset.
If all members use one provider, exactly one provider group appears; a configured
provider with confirmed zero members has no sidebar group, meter or placeholder.
Counts remain session-wide irrespective of selected conversation or dialog scope.

The precise state policy is:

- Before the first complete result, after reload, or for unsupported/missing/
  malformed/identity-mismatched count data: show no sidebar provider groups.
  Keep `Provider and limits`, its info control and the compact overview opener
  available. Do not say there are no providers, render configured defaults,
  guess zero or display a count-loading/error warning.
- While a new request is pending after a known same-scope result, keep its
  last-confirmed positive subset in stable order. Starting a request alone does
  not add/remove groups. Existing scope retirement clears them immediately.
- Once a count read resolves unavailable/refused or the current catalog read
  fails, suppress the groups silently until another complete known result.
  This includes busy, changed identity/generation/route, malformed or revision-
  regressed data. Do not use the internally retained stale aggregate as a filter
  fallback. It can remain in the reader for its existing comparison semantics;
  the sidebar does not present it as confirmed. No new cache or retention field.
- A new admitted generation or current revision replaces the subset atomically;
  late/aborted responses retain the existing request-generation fence. Removal
  or replacement of a provider cannot leave an old group or marker on screen.

This policy intentionally permits an initially empty overview until the existing
count path succeeds; user evidence already shows that can take tens of seconds.
No instant availability or latency improvement is claimed. There is no new retry,
polling cadence, persisted aggregate, native read or weaker authority path.
A complete aggregate cannot legitimately total zero for a supported active scope
because it includes the lead; do not turn an invalid all-zero payload into a
claim that the session uses no provider. Continue refusing incomplete coverage.

Keep the selected-member dot sourced only from the existing authoritative scoped
provider reader. It is rendered only inside a currently visible provider group;
it never adds a provider to the subset, changes counts or chooses a default.
Unknown/refused selected-member route has no dot. If an independently accepted
selected-member provider contradicts the aggregate's zero/missing provider,
suppress the sidebar subset until a fresh coherent aggregate arrives rather than
joining partial observations into invented counts. Member selection otherwise
moves only the dot and never reorders or filters the session aggregate. Preserve
current-child identity and late-response checks unchanged.

### Separate configured details from the session summary

Filter only `renderProviderCards`' session overview. Keep `preview.catalog`,
`preview.cards`, its provider-ID cache/read owner, `providers.select`, and the
dialog's provider preview/options intact. The info dialog must continue to offer
ALL configured providers, including currently unused ones, with exact provider
limits and the existing explicit switch/inheritance/cancel/recovery/reset flows.
Inspecting unused-provider details does not insert that provider into the sidebar
or move the member dot. No new action endpoint, hidden mutation or per-group poller.
The workspace index has no session membership scope and may retain its existing
configured-provider overview; it must not label those as session-use counts.
Pi/unsupported routes retain their capability-based surfaces without a fabricated
Codex membership fallback.

In `app.js`, derive the visible list once per render from the existing accepted
count status/map and fixed page scope, then render the stable ordered subset.
Detach/exclude unused groups from the overview container rather than leaving a
hidden preceding element that makes abbb's `.provider-card:first-child` spacing
wrong. Existing provider-keyed nodes may be reused, but the first visible group
has no separator and each later group retains abbb's margin-above/padding-below
line. On unavailable state the container is empty/hidden only as needed; the
heading/info/compact opener must remain reachable. Do not resurrect the raw
selected-thread/default limits fallback when this subset is empty.

Preserve known-metric omission, remaining-window meter semantics, same muted
credit/reset-credit line and conditional separator, exact/partial expiry titles,
weekly usage-reset placement, roomy typography, and all Archive/Revive split
control behavior. No CSS redesign or provider-selection tabs are included.

### Exact files, focused acceptance and delivery

Expected edits are `portal/internal/web/static/app.js`, nearest existing Node/
Chromium fixtures and docs, plus app cache URL v98 -> v99 in
`templates/{session,index,automatic-archival}.html`. Keep abbb CSS versions
session37/index25 and provider helper v9 when their bytes are unchanged. Existing
`memberCountsState` and scope fields are sufficient; no Go/API/helper change is
required. If B demonstrates a local presentation-helper extraction is smaller,
it must retain these same statuses/guards and use the normal module cache bump,
without altering authority or scheduling. No source investigation expansion.

Focused quick checks in the repository Nix environment:

1. Adapt the existing actual-overview case in `codex_providers_browser_test.cjs`:
   one provider with all members, mixed positive counts, confirmed zero excluded,
   stable configured order and current member dot. First unavailable -> known
   -> pending refresh -> known changed subset -> resolved busy/failure -> known
   must follow the above state policy silently, with no manufactured count.
   Cover same-scope dialog/workspace preview independence, wrong identity,
   malformed/partial/all-zero data, generation/revision rejection and late
   results using existing reader fixtures. Assert no selection/mutation from
   filtering and no unused-provider insertion from dot/details.
2. Retain the current helper's count/revision/scope and reset-guard tests. Run
   the provider Node file and existing composer-handoff contract fixture for
   marker/current-child integration; syntax-check changed JS/fixture. Run the
   updated `TestBrowserAssetVersionsForRetryAndQuestionUI` Go selector with
   `-mod=readonly`. No unchanged Go backend/native campaign.
3. After committed quick checks and mandatory final review, one bounded
   Chromium usability selection verifies session-one-provider and mixed-provider
   views, empty-before-count without misleading text, unused provider still
   available in info dialog, exact dot, first-visible divider and shared credit
   line, desktop/390px compact popover, refresh/subset changes and preserved
   split controls. Mock all action/provider/lifecycle requests. Reuse unchanged
   abbb spacing/tooltip/reset and prior action evidence at its actual scope;
   no duplicate live read, profile or broad browser campaign.

Update `docs/worker-provider-settings.md` from every-configured sidebar to only
confirmed in-use providers; distinguish the complete configured info dialog.
Explain silent delayed count availability without promising an immediate count
on reload, while preserving all authority/operation/recovery qualifiers. No
public KB change, schema, migration, receipt, settings or durable format change.
Root owns final user-facing copy.

B produces one complete additive successor on exact abbb, normal hooks and SSH
publication, current-base/full-series diff and no-migration evidence, then one
application preparation. Preserve the reviewed/built abbb source/artifact/evidence
as provenance while retaining the activation hold on that obsolete artifact.
Do not overwrite consumed2a68/operator refs or claim abbb was deployed. Root owns
affected mandatory review, one corrected app build and ordinary selection/effects
acceptance; the held build is not sufficient for changed JS. Inherit exact CW2cd
module/version/vendor and the current native/host/reporting/comparator/helper
factory inputs. Preserve operator/timing/sealed-parent/delivery/roomy UI fixes,
profile338 native continuity, held claim and all journals. Recovery remains the
actual profile338/2a68/CW2cd source graph, not
the unselected abbb artifact. No state rollback, default merge, full managed
attempt, lifecycle, claim release or cleanup.


## Current-a69 mixed-provider reset: use the workspace account scope

Sufficient implementation addendum for implementer1, based on the completed,
published test-only checkpoint DW
`a69f3f3ab971d04fdd5dc94c37f1ff70c8dd6696`, parent
`60ae84a983507883efeec10a50f5092c5abc1c97`, as recorded in
`portal-hotfix-633/provider-in-use-abbb/ready.json`. Preserve its in-use-provider
filter, Pi summary correction, and corrected one-provider browser assertion,
plus abbb's separator/shared-credit line. These heads remain unconsumed;
profile338/DW `2a68d03aa95284e8de24527f2d42060a17c82a6a` is the deployed
recovery boundary. Exact CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39` remains unchanged. This recorded
brief releases one complete B source/check/docs/publication/app-preparation
package after that checkpoint, without another architecture approval. Root's
deployment hold remains until the corrected package passes its affected checks
and review. Architect performed source/fixture inspection only, with no reset,
native RPC, live catalog read, product edit or test execution.

### Proven defect and smallest correction

`portal/internal/web/codex_providers.go:providerSessionView` sets public
`default` from workspace `state.Active`, while a session request replaces public
`active` with that session's provider selection. They have different scopes.
`loadProviderLimits` permits a subscription reset only when the raw snapshot's
provider is workspace `state.Active`, native reset capability/account identity
are present, and no provider operation is reserved. The public raw `canReset`
already carries this backend decision.

In `portal/internal/web/static/app.js`, both `renderAccountDetails`' `canReset`
expression and `currentResetDetail` instead require the raw provider ID to equal
`preview.catalog.active`. A session whose default is another provider therefore
disables the workspace subscription account's permitted reset, including retry
of its saved attempt. This same comparison exists in d314/0587 and deployed2a68;
their previously passing fixtures used matching workspace/session defaults.
The newer sidebar subset does not change the reset dialog's configured-provider
selection or this guard. Counts, sidebar membership and selected-member dots
are not reset authority. This is a deterministic source-proven defect; the
user's live catalog and individual disabled predicate were not independently read.

Change those two comparisons to exact `preview.catalog.default`, with a short
comment explaining workspace account versus session default. Keep the existing
no-catalog legacy path. A present catalog without a verified matching `default`
must not fall back to `active` or any sidebar/member provider. Do not remove the
raw `canReset` check, infer subscription support from names, or enable reset for
an external provider. No backend, reset protocol, provider-reader, count cache,
polling, schema, CW or layout change is needed.

Preserve all other admission checks: exact preview-selected/raw provider ID,
raw snapshot object and account scope, successful read, current dialog/revision,
current conversation/thread/generation context, native capability, and reserved
operation exclusions. Preserve busy/storage/lock/credit validity checks and the
existing frozen primitive input before asynchronous confirmation/lock waits.
Retain the origin lock, durable saved request ID before POST, single pending
attempt, exact-account retry, uncertain outcome recovery and limits invalidation.
The unchanged server remains the final authority: original/retry requests take
the existing transition/provider admission and reset lock, read the current
native account, compare its exact scope, and use the original credit/request ID.
Neither browsing another provider nor changing a worker can retarget an attempt.
No new reset endpoint or provider-ID field is added to the existing body.

### Focused acceptance and owning files

Extend the actual-handler/render fixture in
`portal/internal/web/codex_providers_browser_test.cjs`, rather than testing a
copied predicate. Its catalog mocks must carry the real `default` field.

- Reproduce with workspace `default=openai`, session `active=pool`, configured
  providers openai/pool, preview-selected/raw provider openai, raw `canReset=true`,
  an exact account scope and eligible reset credit. Both named-credit and
  next-available controls enable and, after existing confirmation, POST exactly
  the frozen account/credit/request ID. Missing sidebar counts or subscription
  absence from the in-use summary must not disable the configured details action.
- A saved uncertain attempt for that same account enables retry despite session
  `active=pool`; its ID and scope stay unchanged and it creates no second attempt.
  Keep the existing frozen-input and saved-other-account refusal assertions.
- Workspace default mismatch/missing, raw `canReset=false`, other preview/raw
  provider, failed read, expired credit, applying/recovery-required operation,
  stale dialog/worker/generation handler, busy/unavailable storage and another
  account remain refused. No confirmation or new POST follows a refused handler.
  Keep existing matching-default and no-catalog behavior covered.

Only `static/app.js`, nearest fixtures, `browser_asset_versions_test.go`,
`templates/{session,index,automatic-archival}.html`, and a concise clarification
in `docs/worker-provider-settings.md` need changes. Increment app URL v99 to v100
in all owning templates and asset expectations. CSS session37/index25,
codex-providers.js v9 and reset-credits.js stay at their current versions when
their bytes are unchanged. The docs clarification belongs beside reset behavior:
redemption uses the verified workspace subscription account independently of the
session's provider default; retain all confirmation/recovery qualifications.
No new interface copy, public KB page or screenshot update is necessary.

B runs one focused quick batch in the repository Nix environment: syntax checks
for changed JavaScript, the provider Node contracts and existing reset-credit
Node contracts, then `go test -mod=readonly ./internal/web -run
'^(TestResetCreditsOriginAccountAndIdempotency|TestResetInvalidationFencesAnOlderRead|TestBrowserAssetVersionsForRetryAndQuestionUI)$'`
from `portal/`. The Node reset file is already the direct contract exercised by
`TestResetCreditBrowserContracts`; do not run it twice solely through its wrapper.
After committed quick checks and required final review, one bounded affected
Chromium usability selection covers the mixed-default raw subscription details,
enabled control/confirmation, lost-response reload/retry and other-provider
refusal. All account/reset/lifecycle requests use fixtures, never production.
Extend the existing usability fixture without undoing a69's confirmed subset or
unused-provider dialog case. Reuse unchanged authority, multi-tab lock and UI
evidence at its actual scope. Resolve the already reported missing Playwright
runner through the existing declared environment once; no blind retry or new
browser framework. Architect does not execute this batch.

### Delivery, compatibility and recovery

B owns one additive current-lineage correction, normal hooks/SSH publication,
updated ready evidence and one application preparation. Preserve the checkpoint
refs and test-failure evidence. The final review packet includes the complete
intended current series, superseded-history disposition and explicit no-migration
conclusion; never describe abbb/a69 as consumed. Root owns affected mandatory
review, corrected application build, ordinary activation and acceptance. Earlier
builds cannot certify the changed script. No extra source-release checkpoint.

Use the ready packet's existing native-preserving factory interface with the
new DW source and unchanged exact CW2cd module/version/source/vendor inputs;
no old src-only recipe, target flake, system pin or helper refresh. Preserve
operator, timing, delivery, composer, sealed-parent and roomy/split-action
ancestry, native/reporting/comparator contracts, held claim and all journals.
Wire requests, durable attempts and saved account scopes remain compatible with
old/new clients. Recovery selects retained profile338/2a68/CW2cd without clearing
saved attempts or rolling back data; it restores the prior UI limitation.
No reset is part of deployment acceptance. No default merge, lifecycle,
claim release, managed attempt or cleanup is authorized by this addendum.


## Current-840 provider-count latency: recover the existing read promptly

Sufficient bounded implementation package for implementer1 on deployed DW
`8407792c866fa7ad5131860ddb2862b20a4ec241`, profile339, with unchanged CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. Source inspection establishes a
specific failure-recovery delay, not a measured slow aggregate or the user's
actual first failure reason. Correct that demonstrated mechanism now; no new
live diagnosis is required to reproduce it. This releases B's complete source,
focused checks/docs/publication/app-preparation package without another product
gate. Architect performed no live provider/count read, native RPC, product edit,
test or build. Preserve the completed reset correction and in-use-only sidebar.

### Exact request path and causal limit

`web/codex_providers.go:codexProviders` first builds `providerSessionView`, then
enriches it with `providerMemberCounts`. The count reader takes transition SH,
checks host/provider admission, reads manifest and observation identity, takes
runtime SH and fail-fast team operation EX, then repeats current admission. It
calls `teamruntime.CurrentProviderMemberCounts` and retains final manifest/
observation identity, `ValidateCurrentProviderMemberCounts` and host/provider
admission checks before returning the complete map. Runtime/team contention
returns `memberCounts.state=unavailable, reason=busy` without waiting. Transition
SH can wait within the HTTP request context; the client aborts at ten seconds.
Do not change lock order, waiting policy, operation ownership or any refusal.

`teamruntime/current_routes.go` already consumes the deployed cd67 correction:
one `currentRouteRead` loads one manifest, roster, binding/catalog and runtime
authority for the whole aggregate. Every eligible member uses `resolveEligible`
and the existing `RuntimeAuthority.ResolveCodexBinding`/`State.ResolveCurrent`.
These are in-memory current-identity/provider/revision checks, not history reads,
native calls or per-member file hydration. Lead inclusion, eligible ready-member
selection, current-child substitution, uniqueness and complete refusal stay
unchanged. The final validator opens a separate fresh read, as intended.

For a successful marked-session GET, the visible source contains six binding/
catalog loads: public catalog view, three admission boundaries, aggregate and
final validator. Roster and runtime authority are loaded twice. These are
constant with member count. Full contents validation remains in the binding
reader; that fact alone does not establish a tens-of-seconds bottleneck. Reuse
the existing exact-byte templates and call-local route ownership; do not merge
freshness boundaries or add another cache, runtime-contract/baseline projection,
provider-state framework or backend rewrite on this evidence.

The demonstrated wait is in `static/codex-providers.js:createProviderPreview`
and `static/app.js:providerPoll`. The first catalog request starts immediately,
before the scoped selected-member limits request. A resolved unavailable count
or failed catalog request has no failure-recovery schedule. The one-second
provider poll is enabled only for open dialogs or waiting/applying provider
operations; a normal closed sidebar waits for CW2cd's `limitsMs=60000` interval.
A momentary busy response can therefore leave the sidebar blank for nearly a
minute after the lock is free. This is a faithful source-level reproduction of
delayed arrival; it is not proof that the user's initial request was busy.

Raw per-provider limits start after the catalog response and run in parallel,
not serially per member. However, `catalogRead.promise` currently remains the
coalescing gate until all those limits settle. An unrelated slow provider limit
can therefore also delay the next complete count read. Neither dependency is
needed to prove current membership. Fix both parts of this same recovery path.

### Small conventional correction within the existing owner

Keep the same GET, complete response validation and one provider-ID limits
cache/read owner. Add only in-memory retry scheduling metadata to
`createProviderPreview`, using the existing shared policy's 2s initial retry and
30s maximum with exponential backoff. Feed a small `retryIfDue`-style method from
the already existing one-second `providerPoll`; do not create another interval,
independent count reader or per-provider poller. Initial read remains immediate.
At most one catalog GET may be in flight for the current generation. Existing
dialog/operation refreshes and the normal 60s refresh consume the same owner and
cancel/coalesce a due attempt; they must not launch a duplicate recovery request.

Schedule recovery after an accepted same-scope `unavailable` count, or transient
catalog/network failure, including a request deadline while the page is active.
Reuse the established limits reader's auth exclusion: 401/403 do not fast retry.
Explicit unsupported/legacy absence and identity_changed/generation_changed
refusals do not fast retry a stale page identity. A mismatched response remains
rejected and must never establish a different membership scope. Other rejected
incomplete/regressed count responses may retry under the same bounded backoff,
without admitting any portion. A fully accepted `known` aggregate clears the
retry schedule and resets backoff. Consequently the closed, healthy sidebar
returns to the existing normal refresh cadence, not one GET per second.

Retire the catalog in-flight gate and its request deadline once the catalog
HTTP result is processed, independently of outstanding raw limit requests.
An unavailable-count retry must be able to start while an unrelated provider
limit is pending. Keep existing `refresh()` promise expectations where callers
await raw limits; separate its returned completion promise from the catalog
coalescing lifetime if needed. Old completion/finally handlers must never clear
a newer catalog read or a newer count-loading state. Preserve each raw limit
read's own abort, generation, provider-ID cache and single-flight checks; no
forced limit refresh or cache invalidation solely for a count retry. Pending or
fresh successful limits are reused by that existing owner, not requested twice.
This changes scheduling metadata only, never cached count authority.

Pause/pagehide/stop and member-scope retirement clear due work and cancel the
owning reads; late completions cannot rearm it. Resume uses the existing fresh
read path. Dialog workspace/session scope remains independent of the fixed
member scope. Preserve all generation/revision/identity and raw-provider checks,
complete positive subset filtering, selected-member route dot, silent unknown/
refused state, pending-refresh retention and Pi capability behavior. No guessed
zero, stale cross-session fallback, persisted counts or partially visible set.
No action/reset/switch handler, timer deadline or server permission changes.

### Faithful checks and speed acceptance

Expected product edits: `portal/internal/web/static/{codex-providers.js,app.js}`
and the existing three app-owning templates/cache assertions. Extend nearest
`codex_providers_browser_test.cjs` and `codex_providers_test.go` fixtures, reusing
`current_routes_test.go:newCurrentRouteFixture` and `watchRouteFiles`; do not add
production instrumentation hooks. Update helper v9 -> v10 and app v100 -> v101
in actual import/template/asset expectations; unchanged CSS/reset assets stay
unchanged. No Go production, CW, API, schema or migration change is justified.

1. Exercise the shipped app provider-poll wiring and real preview owner with
   closed dialogs, no provider operation and a controllable clock. First count
   response is same-scope busy; make the synthetic backend ready before 2s.
   Baseline840 waits until the normal 60s tick. The corrected owner must issue
   the next GET at the first existing poll tick at/after 2s, accept the entire
   map and render only its positive providers immediately on completion. Timing
   acceptance is 2s plus at most the existing 1s tick and request duration, not
   a flaky wall-clock threshold. Keep one provider's limits unresolved during
   this sequence to prove it cannot block count recovery; no duplicate limits
   request, mutation or extra native call is allowed for that pending provider.
2. Cover 2/4/8/16/30s failure backoff, single-flight/due-tick coalescing, deadline,
   successful recovery returning to normal cadence, auth/unsupported/hard-scope
   refusals, hidden/pagehide/stop/resume, dialog scope change, generation change,
   stale count and late raw-limit completion. Retain the current subset, count,
   selected-member, Pi and reset tests; there is no new warning surface.
3. Add a whole `/api/codex-providers?session=...&memberSession=...&memberIdentity=...`
   Go fixture/ordinary benchmark using synthetic 1- and 47-worker current rosters,
   two providers and current children, real admission/locks/final validation and
   all request handling. Report elapsed time/allocations, actual roster/manifest/
   binding/catalog/authority/contract file opens, native/history calls and
   persistence. Confirm constant read counts with member count, complete totals,
   zero native/history reads and no product persistence; ordinary lock metadata
   is separate. Include one held-team-lock -> busy -> released-lock -> known
   request pair. Reuse existing current-route and membership drift/refusal tests.
   Bench setup, file-counter draining and synthetic record writes stay outside
   timed loops. This measures the actual backend caller once against exact840
   and verifies the unchanged path, rather than inventing a per-member speedup.

B runs the changed Node provider contracts plus existing reset contracts and
syntax checks, and exact Go `TestProviderMemberCounts*`,
`TestCurrentProviderMemberCounts`, existing `TestCurrentRouteRead*` and asset
selectors with `-mod=readonly` in the owning packages. Run the new whole-caller
benchmark once with a bounded ordinary Go benchmark duration; no full suite or
CPU profile. Preserve actual commands/results and any failed-check diagnosis.
After committed quick checks and mandatory final affected review, one bounded
mocked Chromium selection checks a closed sidebar's initial busy recovery,
complete usage display, late response rejection and no visible warning. Use the
established pinned runner, not a new browser environment or production actions.

The acceptance claim is elimination of the demonstrated minute-long recovery
gap while retaining complete authority. It does not claim that a continuously
slow server request, sustained contention or upstream limits outage is solved.
If the whole-caller fixture contradicts the constant-read source model, B returns
the exact discrepancy before broadening source scope; do not hide it with a
longer timeout. Root's later natural-page acceptance must distinguish time to
first request, request duration/result and idle recovery gap. If a separate live
delay remains, the next necessary fact is that finite timing/result distinction,
not another route inventory, native/history read or guessed cache.

### Documentation, delivery and recovery

Clarify only the internal provider guide's delayed-count paragraph: temporary
count failures recover through the existing bounded reader while unknown groups
remain hidden. Do not promise immediate availability or constant live latency.
No public KB/copy redesign. B owns one additive840 successor, normal hooks/SSH
publication, complete current-series/history and no-migration evidence, then one
application preparation. Root owns affected review, build and ordinary profile
selection/acceptance. Preserve exact CW2cd module/vendor/factory inputs, every
operator/timing/delivery/composer/sealed-parent/usage/reset repair, native/helper/
reporting/comparator contracts, held claim and journals. Recovery selects actual
profile339/840/CW2cd without clearing browser attempts or rolling back data.
No default merge, lifecycle, claim release, cleanup or full-managed attempt.


## Current-4930 stable provider overview and validated reload cache

Sufficient complete package RELEASED to implementer1 on deployed DW
`4930a925cb56ac1b8a0dd5ab142a1c7655648df4`, profile340, unchanged CW
`2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. Preserve4930's retry/single-flight
correction and every840 reset/filter/layout/operator ancestor. This user-requested
cache and stability correction supersedes the earlier instruction to hide a
previously confirmed sidebar subset after every resolved unavailable count.
It does not authorize stale authority for an action. No further architecture
gate; B owns source/check/docs/publication/application preparation, root owns
final review/build/selection. Architect has inspected source and existing
receipts only; no live requests, clicks, product edits, tests or builds.

### Exact disappearance and cache choice

In4930 `app.js:openDetails` calls both scoped limits refresh and
`providers.refresh`; the existing one-second poll continues while the dialog is
open. `createProviderPreview` retains the last `memberCounts` object on a
same-scope unavailable response but changes `memberCountsState` to unavailable
and sets `memberCountsFailed`. `renderProviderCards` requires known/nonfailed
and consequently removes all groups. Dialog close only restores focus. Thus
a temporary refresh refusal can remove previously visible usage; closing the
dialog neither clears the limits cache nor restores the rejected count map.
The user's exact refusal reason has not been read. The new retry eventually
repairs it but does not prevent this display transition.

Reload discards the entire closure. Reuse the accepted whole-caller evidence in
`provider-count-latency-840/ready.json`: synthetic47-worker GET18.38ms, constant
file reads, zero native/history reads. Do not redesign member traversal or infer
a new CPU bottleneck. Select two cooperating, narrowly owned layers:

- The existing browser closure retains one last confirmed complete aggregate
  for its fixed member scope during transient refresh failure. This is display
  state, separate from the current request outcome and all mutation admission.
- A bounded portal-process cache retains complete authoritative aggregates and
  their private validation identity. Fresh validation permits reuse by the GET
  and initial page projection. It survives page reloads, not process restart or
  package selection. No browser local/session storage is added: those stores
  cannot independently prove current roster/binding/generation on reload, and
  would need another server validation interface. No member-to-provider list is
  exposed or persisted; the complete per-provider count map is sufficient.

### Owner-private process cache and freshness contract

Keep the cache in the existing web provider owner, preferably a small
`provider_member_counts.go` if it keeps `codex_providers.go` readable. Store at
most64 session entries per Server, one current entry per workspace/slug. Each
entry owns detached counts, the original private `ProviderMemberCounts`
validation tuple (root/incarnation/roster and binding revisions), observation
identity, package generation, configured provider-ID set and observation time.
Workspace is the Server's exact configured root; never key only by slug or by
dialog/session-default provider. Deterministic bounded eviction is sufficient;
no background collector, TTL authority, disk format or general cache framework.
There is no retained raw account, options, history, member/thread list or mutable
binding graph. Mutexes protect lookup/publication only; no filesystem work,
native work or rendering while held. Copy maps on publication/return.

Publish only after a complete ordinary aggregate passes ALL existing final
checks. Failed, partial, unsupported or superseded reads never populate it.
Concurrent publication cannot regress either revision within a generation,
replace a newer admitted incarnation with an older completion, or resurrect an
entry invalidated after that request began. Use a small per-entry publication
token/CAS with the existing revision comparisons; do not hold a lock across the
reader. Bound any bookkeeping by the same64-entry limit. An evicted/missing
entry is simply cold; preserve all cold-path behavior.

A warm hit must be validated against current source before it is returned as
known or embedded in a new page. Reuse the existing
`Store.ValidateCurrentProviderMemberCounts` plus the owning web admission and
identity checks: fresh strict manifest, observation identity, current selected
package/host and provider admission, strict binding/catalog contents, runtime
authority/active lead, roster eligibility version and exact provider coverage.
The cached incarnation/binding/roster revisions must match; archived, replaced,
unsupported, reserved or ambiguous scope refuses. A catalog provider-set change
misses the cache. Fresh catalog labels/order/default/operation controls come
from the current public view, never from cached dialog state. The cache stores
the result of the full member checks, and unchanged committed revisions prove
that result's inputs remain the same; it never replaces current admission.

For this read-only projection, a validated cache hit may precede the team
operation EX attempt: hold the existing transition SH and runtime SH, run the
existing fresh final roster/binding validator and final manifest/observation/
host/provider checks, then return the immutable validated aggregate. It does
not perform a new membership traversal or grant execution ownership. This is
the deliberate narrow ownership distinction: team EX remains mandatory for
the cold aggregate; a previously complete immutable aggregate with freshly
matching committed versions need not wait for an unrelated team operation.
Do not broaden this path to route execution, effects, reset/switch, recovery,
native observation, or other users of current-route readers. Existing controlled
roster updates increment revision and binding commits update the matching
binding/authority revision; preserve those contracts. No revision-only
shortcut may bypass strict contents/authority/catalog checks.

Recheck manifest/observation and host/provider admission after validating the
cached tuple, just as on the cold path. A changed tuple invalidates the entry
and attempts the ordinary cold path under its existing locks, within the same
request context. If a changed-input rebuild then meets contention, preserve
the proven invalidation in the response (`route_changed`/existing applicable
hard reason); do not downgrade it to a soft busy result that restores the old
display. Cancellation stops the read; no timeout extension or internal retry
loop. Source-error/strict-malformed failures cannot serve a cache hit.

### Reload hydration and browser state

Add an optional initial provider-overview value to `pageData` and the session
template: a JSON string `ProviderOverviewJSON` exposed as optional
`data-provider-overview` on the existing limits panel. Follow the escaped
JSON-in-data-attribute convention already used for `PiCreation.ModelsJSON`;
use normal `encoding/json` and `html/template`, never trusted HTML/JS casts.
The seed is the existing public `providerView` with its complete `memberCounts`.
An optional additive `observedAt` on a known count view may carry its latest
successful validation time for the last-confirmed tooltip; absent legacy times
do not fabricate an observation timestamp. At
the end of normal Codex session page preparation, try only a warm validated
entry through the same provider owner and request context. No cold aggregate,
native RPC, server worker, usage request or blocking team EX is started merely
to seed HTML. Reuse a freshly built public provider view for the seed; never
seed private catalog fields. A miss/refusal omits the seed and leaves the normal
immediate GET/retry behavior. Lifecycle-only/Pi/unsupported pages do not seed a
Codex map. This does not bypass page authentication or expose other sessions.

Pass the optional seed into the real preview owner, validating the same complete
shape, fixed session/observation identity, generation, revision and provider
coverage rules as a GET. A malformed seed is ignored. Render the confirmed
positive subset immediately when the owner is initialized and start ordinary
per-provider limit reads through the existing cache/single-flight owner; do not
wait for a redundant count GET before starting those reads. Normal initial
refresh still performs current checks. The seed contains no `canReset` or raw
account scope and authorizes no action. Usage values still come from their own
current reader; this package makes no promise that an unavailable upstream limit
becomes instant. It removes membership as the warm reload dependency.

Keep separate current-read state and a usable last-confirmed display snapshot.
Pending refresh, same-scope busy, request timeout or transient transport/5xx
failure retains the last complete map and existing provider-limit values. It
does not relabel an unsuccessful read as known. No count warning, zero, partial
set or placeholder appears. If the read is temporarily unconfirmed, a stable
title/accessible description may say `Last confirmed session membership` with
its observation time; no visible warning banner or layout change. This is
explicit last-confirmed presentation, not a guarantee of unobserved changes.
No new time-based authority or poller; keep4930's bounded retry owner.

Hard invalidation clears usable counts immediately: fixed scope/observation
change, admitted generation/incarnation change until a new full map arrives,
401/403, unsupported/malformed data, explicit identity/generation/route/provider
change or route-unavailable refusal, and observed selected-member/provider
contradiction. Do not revive the discarded map when a later request is merely
busy. Same-generation regressed responses cannot replace a newer snapshot.
Every accepted catalog must still cover exactly the retained map's provider-ID
set; changed coverage invalidates it even if that response also says busy.
Late responses from a retired scope must neither restore display nor rearm
retry. Known new complete revisions atomically replace all counts. Preserve
pending refresh retention; selecting a different member alone moves the dot
only after its existing authoritative route proof and does not change totals.

Invalidate on existing confirmed provider-switch/member-add/remove/current-route
change events affecting the fixed session, and when a reserved operation is
proved to affect it. Inspecting dialog providers or changing only its preview
scope must not invalidate session membership. A soft timeout cannot prove an
unseen server change; the displayed value remains explicitly last confirmed
until a current response or existing change event supplies that proof. Server
version validation handles reloads and other-tab/CLI changes without trusting
browser event coverage. Do not add mutation hooks across lifecycle/native code.

Catalog/count refresh failure must not mark every provider's successful raw
limits read as failed. Keep actual raw-provider update failures scoped to their
existing value/error surface; count-only refusal is silent. Preserve the raw
dialog admission failure flags and exact840 reset guards, confirmations, saved
request IDs, account checks and recovery. No cached membership or initial seed
may enable provider mutation or reset controls.

### Focused acceptance, files and delivery

Expected files: web `codex_providers.go`, small owner-local cache file/tests if
needed, `server.go` pageData/session projection, session template, static
`codex-providers.js`/`app.js`, nearest provider/asset/Node/usability fixtures and
`docs/worker-provider-settings.md`. Reuse teamruntime's validator unchanged
unless a narrow private validation-result exposure is actually required; do
not create a second resolver or export cached authority. Increment helper10->11
and app101->102 plus all owning template/cache expectations. CSS/reset assets,
CW module/vendor and native inputs remain unchanged. No wire request changes;
optional initial presentation data is compatible with old assets and missing
seeds. No migration or durable cache.

Required focused checks, one coherent batch owned by B:

- Execute the shipped Account-details open/poll/close wiring with the real
  preview/overview renderer. Start with known mixed-provider counts and values,
  return a soft busy refresh while open, close, and prove identical groups,
  counts and usage stay visible without a warning. A subsequent hard drift
  removes them and cannot be undone by another busy response; a fresh complete
  map restores them. Dialog provider/workspace browsing stays independent.
- Seed a fresh page from a warm server cache. Before resolving the browser's
  count GET, prove the complete positive subset is visible and existing limit
  reads started exactly once. Change roster revision/member eligibility,
  binding/current child/provider revision, incarnation, observation directory,
  package, catalog provider set, authority or reservation and prove no old seed
  or warm known result is accepted. Cold/restarted/evicted cache stays silent
  and follows the current bounded retry path; never invent zero.
- Extend the real whole-provider-GET fixture: cold success populates; warm
  matched version succeeds even with team operation EX held without a state
  change; changed versions plus held EX hard-refuse the old map; malformed or
  removed source, runtime/package ownership refusal and cancellation fail.
  Confirm immutable map ownership, bounded entries and concurrent publish/read/
  invalidation with a focused race selector. Keep native/history/effect counts
  zero; only existing admitted lock metadata may be written.
- Measure warm complete GET and the seed helper using the existing47-worker
  fixture, counting reads and elapsed time/allocations outside setup. Speed
  acceptance is warm display before the delayed count request resolves, no
  repeated full membership rebuild and no team-EX wait for an unchanged warm
  tuple. Reuse4930's cold benchmark evidence; no new CPU profile or full suite.

Run the relevant `TestProviderMemberCounts*`, new cache/seed selectors, existing
current-route/count guards and asset test with `-mod=readonly`, changed Node
provider/overview contracts plus the existing reset contracts, and syntax/diff
checks. Commit intended changes before mandatory final affected review. Then
one bounded mocked Chromium selection covers the exact open/close sequence,
warm reload, hard change and compact/mobile stability. All API/native effects
are fixtures; no production reset, switch or replay. Main lead owns final copy.

Update the internal provider guide to distinguish confirmed/last-confirmed
display, warm process-cache validation, hard invalidation and cold reload; no
public KB or broad documentation campaign. B publishes one logical additive4930
successor with normal hooks/SSH, whole-current-series/history and no-migration
evidence, then prepares one exact application recipe. Root reviews/builds and
selects ordinarily, with natural usability acceptance of open/close and reload
timing. Retain the actual340/4930/CW2cd recovery graph, all source refs, operator/
native/helper/reporting/comparator contracts, held claim and journals. Recovery
needs no data rollback; the process cache is disposable. No default merge,
lifecycle, claim release, cleanup or full-managed attempt.

## Coordinated Codex 0.172.0 to 0.174.0: source and deployment brief (2026-12-06)

Status: sufficient design; cache admission proved; implementation and deployment
have not run. This supersedes older update proposals only for the next coordinated
Codex version update. The lead accepted the optional `logs_client` adaptation
and reuse of the identical 0.172 Luna resource in the current assignment. No
further design approval is needed for those choices. B/implementer1 owns the
dependency-ordered implementation/check/publication package when the lead assigns
it. This architect allocation permits investigation, cache substitution and this
record only. It does not release product edits, commits, ordinary builds, native
execution or activation. No CPU improvement is established or promised.

### Baseline and preserved graph

- Runtime: merged/current `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` in
  `worktrees/2026-12-02-codex-provider-fallback/dev-workspace-control-repair`.
- Client: merged/current `2cd41c4f32b71179eae80ff1f6c2fc749195cb39` in the
  explicitly supplied `codex-web` worktree. Preserve all delivery, provider
  history, sealed-parent, timing, composer, overview/cache and operator repairs.
- Configuration inquiry base: `8944bada2c0b2b306ce7f8550580b5592d35c047` in
  the supplied `vpsfree-cz-configuration` worktree. Its `devWorkspace` lock still
  selects `6a144c79055dc9f3d328f1a4e21cfe85360f231e`. Its sibling llm-agents
  channel is not the system Codex owner.
- Accepted live receipt: profile341,
  `/nix/store/da9kq3ppbl8nzdnwgx92qy0mm6s0wr64-dev-workspace-0.2.0`, with
  retained Codex 0.172.0 native/helper launch. No fresh native or service read was
  made for this brief. Reuse the accepted postacceptance receipt; validate live
  identities again only in the subsequently authorized rollout.
- The shared workspace flake still names runtime
  `68a6b94a20a4f35639b66b49f11ae20ebc959a06` and extension
  `39470c642bace7a09d25194aea30100575c5efe2`. It does not by itself reproduce
  profile341's supplied repaired source. The new direct nested runtime pin must
  select the final **ced7 successor**, with the final **CW2cd successor** embedded
  coherently, rather than rebuilding the old root lock or using `src` alone.
- Keep settings/authentication, conversations, receipts, pending/recovery
  records, retained package roots, native homes and journals. Do not select an
  old comparator or native-preserving override for the full native update.
  The earlier machine claim was released after completed integration; a later
  activation needs a fresh exact machine reservation. Preserve its terminal
  record. No merge, reboot, cleanup, claim release or lifecycle action follows
  from this design.

Read procedures: workspace update skill/project/session/git/verification/
deployment/documentation routes; each affected repository's AGENTS; runtime
`skills/update-dev-workspace-codex/SKILL.md`, `docs/codex-package.md`, package
switch guidance in `docs/workspace-portal.md`, `docs/workspace-updates.md` and
coordination/recovery guides; CW update skill and development/ephemeral reference;
configuration update skill and `docs/operations/codex-deepseek-aitherdev.md`.
These own the reusable procedures; this section owns this update's exact choices
and evidence. No product documentation was edited during investigation.

### Frozen upstream identity and completed cache gate

Official GitHub latest-stable discovery returned `rust-v0.174.0`, published
2026-12-04T02:05:06Z, neither draft nor prerelease. The annotated tag object is
`1aa9d8b4d3737552402b954ea6cd8a83e8307605`; its peeled source commit is
`2d42293d1d32079068f1e4ed8aa70fdbf146ec01`. The tag is unsigned; cache signature
verification below is a separate provenance fact. Release URL:
<https://github.com/openai/codex/releases/tag/rust-v0.174.0>.

Freeze Numtide `08b7e31f36a9e1edbbe03075e53bf384193cb41d`, containing 0.174.0,
with NAR hash `sha256-GdbvJgIiMohnFfsPAjgdZemY50qJgypTSupd6pDVfns=`. Consume
its `packages.x86_64-linux.codex` unchanged and with its own complete input graph.
The exact evaluated identities are:

| Item | Exact value |
| --- | --- |
| Raw derivation | `/nix/store/q48acz149rjgwpy12qbqdxji8rh20dhh-codex-0.174.0.drv` |
| Raw output | `/nix/store/npvs0j3dq8vcnpvd25wg624vqqagx527-codex-0.174.0` |
| Source FOD path | `/nix/store/873hsdrxic58r208ycgmimq660sqfpba-source` |
| Source hash | `sha256-JkvW9yFohZqonbZNXoyEdsf7Sg1fEH7s1EmZZTN+l90=` |
| Cargo hash | `sha256-YNulFNBqWH3+KhmxgPbJsqwSoCzNyofEgWNKqT1fmWs=` |
| Native executable SHA-256 | `76b6b93cf41c2733651133b109914e6cccb80a5e782564ee26e7c39e7590a186` |
| Code-mode host SHA-256 | `79c68b543b924466dae2a4489eb4b4139a44db6093e3490f939c9c46b0bae7cc` |
| Raw output NAR hash / bytes | `sha256-OurR9UbYPkxWvIfXZsQsDJkfQuqKawkbmWRjmWDefbE=` / 551,085,600 |

The authoritative NAR hash spelling is retained in `remote-closure.stdout`;
all acceptance must compare actual metadata/bytes rather than transcribing a
version label. Package manifest identifies version0.174.0, GNU x86_64 Linux,
layoutVersion1 and the existing entrypoint/resources/path directories. Native
`--version` was deliberately not executed in this investigation.

Selected upstream packaging applies `daemon-nix-store.patch`, SHA-256
`c2f77212ce34d551312078d24a05af75bcc66b70c24301479ec91eb19102a258`, with
store/output substitutions, and its conditional chatgpt recursion-limit change.
V8 is selected by that package at152.2.0. Preserve these upstream choices; no
source/Cargo/V8/nixpkgs overrides, private cache, replacement native or shim.
`codex-path/rg` and `codex-resources/bwrap` in the raw output remain links to
other store outputs, so the downstream materialization helper is still needed.

Actual cache proof is complete in ignored local `codex-update-0174/`:
`cache-proof.json`, SHA-256
`dde4bb02ad0778e904a0fac19901deeeb149bfcdf7d421f35569b37928f42703`, records
the exact argv and exit statuses. Recursive remote metadata covers **18 paths,
633,620,416 NAR bytes**, with closed reference sets and Numtide signatures.
An initially empty independent store at
`/tmp/codex-0174-cache-proof-9552bex8` had zero paths. `nix copy` from
`https://cache.numtide.com` into that store succeeded; recursive local metadata
matched every remote NAR hash/size/reference, and `nix store verify --recursive
--sigs-needed 1` succeeded. The explicitly supplied trusted key was
`niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=`;
signature checks were required. All commands used max-jobs0, builders empty,
fallbackfalse and allow-import-from-derivationfalse. Copy took3.048s and final
verification0.664s. No native build or process execution occurred; all command
handles joined. The cache-only wait was parent-observed because launching a
native verification watcher was outside this allocation. Retain the evidence;
do not rerun this complete proof for the same raw identity. Later product CI
must still run its ordinary no-build `codex-native` preflight.

### Settled package compatibility correction

Numtide commit `87094a43748b5a9ff78a586764c7fe913b679969` deliberately stops
building/installing `logs_client`. This is confirmed by its patch and the actual
signed output. OpenAI0.174 still declares that binary in `codex-rs/cli/Cargo.toml`
and retains `cli/src/bin/logs_client.rs`; it is **not retired from OpenAI source**.
DW's only references are assembly, fixture/tests and package documentation;
the native launch, reporting, monitor and naming code do not invoke it. The
system consumer uses the same `mkCodexPackage` helper, not a separate log tool.

The lead explicitly accepted changing the former mandatory-log-helper rule:

- Required native executables remain `codex` and `codex-code-mode-host`.
  Make `logs_client` an input capability in `nix/codex-package.nix`. When supplied,
  validate an executable regular-file target, copy/materialize it unchanged,
  retain its public path and verify byte equality. Preserve safe input links
  already accepted by materialization, rejecting dangling/non-file/nonexecutable
  supplied targets; there must be no links below the assembled runtime root.
- A missing log tool is accepted only when no log capability is declared.
  Omit both public/runtime paths when absent. If the input declares the optional
  downstream `logsClient` field, accept only literal `bin/logs_client` backed by
  that file; reject null, wrong type, absolute/traversal/other path, missing file
  or broken declaration. Normalize the output to the same optional field when
  the tool exists; absent means the field is omitted. This is additive package
  metadata, not a native protocol or persistent-state schema change. The exact
  0.174 input declares no log field. Upstream's `CodexPackageManifest` reader
  consumes version and does not make `logs_client` a required native dependency.
- Keep the independent existing optional `execServer` contract unchanged. Never
  synthesize either tool, reuse an old native log binary, recompile native Codex,
  or change the raw derivation to restore the removed output.
- Keep the public launcher, completions, native byte/ELF identity, materialized
  rg/bwrap, package-copy behavior and original raw-package closure retention.
  Update `nix/tests/codex-package.nix`, `docs/codex-package.md` and the owning
  update skill's required-helper wording in the same logical change. Both app
  and system assemblies consume that exact helper revision.

### Native/helper refresh is a distinct acceptance obligation

The source establishes the difference between selecting code and replacing a
serving process. `libexec/workspace-host`'s `launch_codex` resolves the selected
native and registration plan, writes the actual launch marker, then execs the
native App Server. `WithWorkspaceReporting` in
`portal/internal/agentteams/registration.go` binds `mcp_servers.team_reporting`
to the final package's `bin/workspace-portal team-mcp`, with the existing three
tools. `team_mcp.go` owns the tools schema; `monitor_mcp.go` owns local/CI schema,
caller validation and acknowledgement decoding. These execute in the launched
helper, even though report dispatch resolves selected-profile `dev-session`.

| Component | Required effect of the authorized full managed cutover |
| --- | --- |
| Native App Server | Replace old process; prove new PID/start/socket, executable/hash and exact0.174 startup invocation, separately from CLI/system version. |
| Launch marker | New launch must bind final native, final package/registration argv/policy/digest and actual storage. Never rewrite a retained marker to pretend a compatible live switch restarted it. |
| Native-launched reporting/monitor MCP | Prove its actual serving executable belongs to the final package, and its advertised schema plus local/CI acknowledgement decoding match final source. A lazy helper is verified when actually instantiated; package selection alone is insufficient. |
| `team_reporting_current` | Existing hot-reloaded alias is a separate serving path. Its current tool availability does not prove replacement of launch-time `team_reporting` or its monitor decoder. Preserve alias/settings; do not remove or add MCP configuration to manufacture acceptance. |
| Selected workspace helpers | `dev-session`, host CLI and selected runtime workers follow their existing profile/generation dispatch. Their refresh does not prove native/helper replacement. Verify selected generation separately. |
| Naming child | Portal lifetime owns this child and closes/joins it. New portal starts the exact selected0.174 child only after the ordinary native-version prerequisite passes, with the correct immutable catalog and trusted home/provider configuration. Prove child identity separately from the main daemon. |

The existing live-package policies deliberately permit some native-preserving
switches, while policy/schema incompatibility requires restart. Do not weaken
those comparisons. Full native cutover must use the existing managed operation,
not an ad hoc helper restart. Scope admission over all affected registered native
units and provider-bound participants remains source-owned. No team/model,
maintenance settings or monitor ownership changes are part of the update.

### Dependency-ordered implementation packages

1. **CW compatibility, on exact2cd.** B owns
   `skills/update-codex-web/scripts/refresh-catalogs.py`, its skill/reference,
   `codex/ephemeral.go` and nearest tests/provenance only as needed, plus
   protocol/request/config fixtures and client code only for demonstrated0.174
   incompatibilities. Fetching the exact upstream catalog proved full667,893B
   SHA `d50b6749506d97e5f334dbabcb666eb1689f423cf3e88cfabdcf3c536b873068` and
   derived62,432B SHA
   `8e13505e9735049a6fd25579d30525bb8c3a1d016b00d9a0cdf98d804fa579b8`.
   Both equal0.172. Reuse `codex/ephemeral_luna_models_0172.json`; add0.174
   provenance and refresh-helper support that verifies equality without rewriting
   retained resources. Do not invent a new hash/resource/API just to distinguish
   versions. Keep strict0.163 and prompted0.164/0.165/0.172 contracts intact.
   Add a separate exact0.174 native selector using the recorded executable hash.
   Prompted naming still makes no claim of strict tool isolation. Publish CW
   before pinning it downstream.
2. **Runtime/package, on exactced7.** B owns scoped `flake.nix`/`flake.lock`,
   the optional-log correction above, `portal/go.mod`/`go.sum`,
   `nix/workspace-portal.nix` and its fresh vendor FOD, naming version prerequisites
   in `portal/cmd/workspace-portal/naming_runtime.go`, corresponding naming/native
   fixtures and narrow package/update documentation. Select the frozen Numtide
   revision using its own graph; change only its subtree and final CW subtree.
   Pin published CW source and Go pseudo-version/checksum together; tidy stale
   sums and verify vendorHash from a genuinely fresh dependency derivation.
   Preserve unrelated root nixpkgs/Pi inputs. Name the expected native0.174 both
   before any child probe and in the probe, while retaining old fixture coverage.
   Catalog bytes/path may remain canonical0172; package selection must still
   verify exact native version/hash. Preserve the local-only naming marker,
   fixed restrictions, private cwd/instruction file, provider selection, startup
   allowance and original30s turn budget/cleanup/retry evidence. Publish final DW.
3. **System configuration, after published DW.** Configuration owner uses
   `confctl inputs channel set --commit dev-workspace devWorkspace FINAL_DW_REV`
   in its Nix environment; preserve generated message and inspect the scoped
   semantic input diff. The machine already derives both system `codex` and
   `codex-ds` from `devWorkspace.packages.<system>.codex-native` through
   `lib.mkCodexPackage`. Keep that interface, custom-provider env-key auth and
   current host module/settings. Do not bump sibling llm-agents, system nixpkgs,
   model provider, extension or arbitrary pins. Validate the complete DeepSeek
   profile against the selected config schema before building. Return exact
   configuration commit and input mapping, not a hand-edited lock.
4. **Dependent workspace app composition.** In an own-session workspace feature
   worktree, select final DW through
   `inputs.vpsfree-dev-workspace.inputs.dev-workspace.url`; preserve extension
   `39470c642bace7a09d25194aea30100575c5efe2`, existing site settings and sibling
   inputs. Run only the scoped nested runtime lock update, then
   `bin/check-dev-workspace-deployment --workspace-root WORKSPACE_ROOT
   --configuration-root CONFIGURATION_ROOT`. Bind configuration `devWorkspace`,
   app nested DW, CW flake/Go/vendor and raw native identities semantically;
   lock-node names or matching version strings alone are insufficient. Keep the
   application in the user profile. This is the normal complete factory graph,
   not the earlier native-preserving repair recipe.

One implementer may execute the dependency sequence; do not have simultaneous
owners editing its pins/index. Use normal hooks and SSH publication, logical
per-repository commits with dependency first, and consolidate intermediate pin
updates before final review. Preserve complete merged ancestry and published
evidence; do not transplant old unconsumed CPU work. Root owns the combined
scope, independent final review, exact build/selection plan and user handoff.

### Verification and acceptance package

The upstream0.172..0.174 comparison includes changes to metadata/history/fork
handling, read-only resume, daemon installation and SQLite migration handling.
This bounded inspection does not certify their behavior. The exact experimental
schemas and disposable native tests below decide compatibility; no speculative
client refactor or use of checked-in nonexperimental schemas substitutes for them.

- **Quick source/package contracts:** in declared Nix environments, run the
  changed catalog/provenance helper controls, focused CW ephemeral/provider/
  retry/identity contracts and request-corpus coverage; focused DW naming,
  registration/monitor acknowledgement and pin consistency checks. Extend the
  package fixture with log present/absent, byte equality/materialization,
  malformed declaration/path, dangling/nonexecutable targets, required main/
  code-mode absence, retained0172 package and unchanged optional exec-server
  cases. No broad browser campaign for this source/package update. Preserve
  current provider/composer/timing checks; rerun affected ones if schema changes
  touch their client path.
- **Exact schema/config, once native test execution is released:** generate
  `app-server generate-json-schema --experimental` from the exact selected
  binary in private disposable state, without live socket/auth/home. Run CW
  `test/codex_protocol_contract.py` against its full client corpus, DW's owning
  protocol corpus, and CW `test/codex_ephemeral_config_contract.py` against the
  exact0.174 config source. Validate the managed DeepSeek profile too. Fix
  demonstrated incompatibilities before final review; preserve strict malformed,
  caller, cancellation, provider and delivery semantics.
- **Review before longer tests:** all intended code/docs/pins committed and quick
  checks passed, then mandatory independent all-four-lane review over complete
  final cross-repository histories, schema/API/authority, state compatibility,
  package materialization and deployment/recovery. Record that no downstream
  persistent schema migration is intended; review native migrations separately.
  Resolve material findings and repeat only affected checks/review.
- **Long exact-native acceptance:** after review, run the package/copy/startup/
  closure-retention selector and new prompted0.174 native selector against the
  cached native SHA, including fixed requests, catalog origin, real tool schemas,
  questions, error/deadline/cancel/retry and joined teardown. Preserve strict
  retained tests; only repeat their native campaigns if changed shared code
  affects them. Add one disposable0.172→0.174 state-upgrade selector using the
  existing upgrade fixture design: one version at a time; saved messages/thread
  identity/project/provider, receipts/held order/settings, resumed and forked
  threads survive new-version restart. Preserve a full snapshot before the old
  reader probe; keep old-reader success separate from write/downgrade safety.
  Run the affected packaged naming lifecycle/managed-maintenance fixture with
  fake/synthetic provider traffic and original ownership/deadline/Stop rules.
- **Exact artifacts:** build final committed system and app after successful
  review/check selection. Reuse this native closure proof; CI preflights still
  require no-build native substitution before ordinary product builds. Stop an
  unexpected local kernel/native build, rather than broadening the allocation.
  Long-check owner follows the monitor skill; source/target identities and all
  completion handles must be joined. Native watcher launches themselves require
  the later execution scope and are not permitted in this design allocation.

No native command, schema generation, native fixture, app/system build, service
probe or provider/model request ran during this investigation. These remain
future acceptance work, not reported passes.

### Deployment authorization, cutover and recovery

Fresh user deployment authorization is required for **aitherdev system
activation, dependent application profile selection and the full managed native
cutover**, explicitly including its pause/possible interrupt/resume of active
agents and replacement of launch-time helpers. Include the small real-provider
DeepSeek request and naming/provider acceptance canary in that concrete scope;
they consume provider usage. Implementation/build authorization from the lead is
separate from these live effects. The previous “merge your changes” direction
covered the completed provider/UI line, not new default-branch integration or
this native deployment. No approval is inferred from latest-version discovery,
cache availability or successful tests.

Prepare exact reviewed artifacts and the activation plan first. Resolve the
current configuration-owned aitherdev identity and obtain/verify a fresh held
typed machine claim near activation. Activate the **system substrate first**,
inspect its actual system/profile/native wrapper effects, then select the
dependent app through the supported package transition. Do not assume system
activation alone replaces the workspace native daemon. Inspect the prepared
service-restart plan so it cannot bypass managed maintenance of an active native
unit; a newly discovered conflict returns to root before effects.

Use the selected source's ordinary `workspace-host switch --source FINAL_SOURCE`
under its current supported managed-maintenance contract; use source-bound
`--from-candidate` only when the documented exact boundary requires it. Run the
cutover driver outside the native service it will replace. Freeze current
root/member/provider bindings, preserve transition/runtime/authority/effect
locks and final checks, pause deadline and stable delivery IDs. Do not create a
third attempt around parked/uncertain operations. Inventory their current
disposition during authorized preparation, and reconcile an unfinished operation
with its saved immutable source owner before any conflicting activation.

Actual rollout acceptance binds system and profile store paths, source/module/
vendor/native identities, new process/start/socket, launch marker, serving MCP
executable/schema/acknowledgement, naming child/catalog and joined old processes.
Verify healthy portal/router/terminal, existing saved conversation reads and
normal resume/fork behavior, unchanged configured providers/settings and saved
receipts, and the complete operation/continuation/restoration result. Real canaries
use the existing bounded procedures; do not replay retained user messages or
invent a workload. A CLI version or hot-reloaded alias alone is insufficient.
CPU acceptance is independent and remains open; no profile is added here.

If pre-cutover cancellation is possible, use the same operation's cancel path,
reconcile pause notices/resume IDs on the unchanged source and verify restoration.
After shutdown/activation intent, recover the original UUID/claim/candidate with
its saved source protocol; if a reviewed repair executor becomes necessary, use
the documented `recover-activation` boundary, not a new switch/journal rewrite.
Workspace selection remains forward-only; retain prior generations/roots as
evidence and recovery inputs. A system rollback needs actual state compatibility
evidence and explicit scope; it is not permission to run an old native writer on
upgraded state. Keep every unresolved effect held until proved. Deployment grants
no merge, lifecycle, claim release or cleanup authority.

Release status: **design complete, no remaining design blocker** after the lead's
log-capability/catalog disposition. B's next implementation package is concrete
above; root must explicitly allocate it because this turn was design-only.
Compatibility checks, exact artifacts and live approval/acceptance remain open.
Lead owns the phase/state summary and subsequent rollout record. Stable session:
<https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## Provider overview on new unbound sessions: ced7 correction brief (2026-12-06)

Status: cause source-proved; sufficient bounded implementation brief for lead
release to B. No product edit, check, browser/API request, cache action, native/
provider call, service action or session mutation occurred during this inquiry.
Baseline is live profile341/DW `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` /
CW `2cd41c4f32b71179eae80ff1f6c2fc749195cb39`. This correction preserves the
confirmed-in-use subset and current fail-closed cache; it does not restore
configured/default cards as a browser fallback.

### Evidence and exact failure boundary

The named reference session `2026-12-06-vpsadminos-kernel-6-12-121` was inspected
read-only, retaining this initiative's identity. Its sensitivity marker is
absent and its manifest has no sensitive flag. Only finite metadata was emitted;
no transcript, messages, credentials, raw thread/member IDs or history were
retained. Private metadata reads were bounded, opened without following the
final symlink, and checked for regular-file/stable-fd-stat identity. These are
reference snapshots, not an admission or effect proof.

Observed metadata: manifest schema1, creation ready/initial goal sent, native
version0.172.0 and **no binding_schema**; runtime authority schema1/ready with
matching workspace, slug and root plus a valid64-hex tmux incarnation. Its
active-child and binding-revision fields are absent, as required for schema1;
their absence is not route drift. Provider state schema4 matches the workspace/
socket and contains an exact-root session selection, **no binding for this
session**, and no worker override. The roster has revision42, eight ready members,
none removed or retiring. There are two configured providers. The manifest is
active under work/ with no duplicate archive manifest. No live state was changed.

Three exact ced7 source gates explain why this supported shape cannot display:

1. `portal/internal/web/codex_providers.go:337`,
   `readProviderMemberCounts`, returns `unsupported/unsupported_scope` whenever
   `summary.Codex.BindingSchema < 3`, before membership resolution. Even after
   ordinary host/transition admission succeeds, this manifest cannot produce
   known counts. This is not a slow47-member traversal or native history read.
2. `portal/internal/teamruntime/current_routes.go:166`,
   `CurrentProviderMemberCounts`, also requires a marked binding. Its ordinary
   route reader deliberately returns no provider state for unmarked manifests.
   New sessions legitimately retain schema1 until a provider fork projects a
   binding; absence of that marker does not mean there is no applied provider.
3. `portal/internal/web/server.go:1659` attempts page seed projection only for
   binding-schema3+ sessions. Independently, the cold aggregate above can never
   populate the process cache for this session, so merely widening the seed
   call cannot solve it.

`static/codex-providers.js:132` treats `unsupported` as hard, clears confirmed
counts and clears the fast retry schedule. `app.js:2374` correctly renders no
sidebar groups without a complete confirmed aggregate. The one-second owner
therefore has no member retry due for this outcome. The normal visible60-second
refresh, dialog refresh or visibility resume can read again, but the same schema
guard still refuses. No retry-loop change repairs this stable condition.

Provider catalog/limits reads are separate: a valid catalog response can still
lead to each configured provider's normal limits read, and the scoped limits
reader also runs independently. Their values remain hidden by the empty subset.
The actual browser response/error and historical provider-limit success were
not captured; do not claim either passed or failed. No extra production request
is needed to establish that the current guard prevents success. Earlier host/
generation refusal could coexist, but cannot make this manifest pass the gate.
No configured provider, Pi/unsupported backend, missing/unready authority,
unfinished creation, partial roster, busy admission, stale observation/generation
and raw limits failure remain distinct cases, not alternative explanations that
were observed here.

### Smallest authoritative correction

Extend the **count-only** projection to the existing complete legacy/unbound
route contract. Do not mark/migrate the session, fork threads, reconstruct
native metadata, or relax the generic execution resolver. Existing
`session.RuntimeAuthority.ResolveCodexBinding` already handles an unmarked
manifest with matching ready legacy authority and no session binding: it keeps
the original native thread and uses `State.Provider(slug, exactRoot)` as the
authoritative route. This is the same server-owned selection used by the current
legacy worker/provider path, not a JS inference from the selected model/default.
The helper refuses a mixed/incomplete projection (binding present without its
manifest marker or schema3+ authority). Use that refusal unchanged.

Owner/files: B edits `portal/internal/teamruntime/current_routes.go`, the
nearest shared loader in `runtime.go` only if a small extraction avoids duplicate
locator/strict-reader logic, `portal/internal/web/codex_providers.go`,
`server.go`, direct tests and `docs/worker-provider-settings.md`. No CW,
provider mutation, session creation, native, durable schema or generic resolver
behavior change is needed.

- Add one count-local context preparation that obtains fresh validated catalog,
  existing strict provider state and ready runtime authority also for unmarked
  Codex sessions. Use the existing socket locator checks, strict state decoder,
  authority reader and `ResolveCodexBinding`; no native request, new cache or
  provider query. `ReadBindingState` already decodes supported legacy state
  schemas and refuses a missing file; this path must not turn a missing committed
  provider file into an assumed initial/default route. Preserve current operation
  admission/reservations and fresh sidecar behavior at their owning boundaries.
  Keep the generic `codexBindingContext` legacy behavior unchanged for other
  callers; this new preparation is only for count construction/validation.
- Permit the unbound branch only with coherent ready schema1 authority,
  nonempty valid incarnation, exact origin/socket/workspace and no binding for
  this slug. A matching session selection is authoritative; otherwise the
  existing `State.Provider` inheritance rule applies after validating the whole
  current state. No worker override can be accepted without its validated
  binding. Malformed/partial bound state refuses rather than falling back.
- Resolve the lead plus every eligible current roster member through that same
  fresh context. Retain the current definition: lead once; ready members with
  nonempty identities, no removal or retirement, each original/destination once;
  creating/archived/removed members and utilities are excluded. Never fabricate
  membership or count a missing roster as an empty team. For the new unbound
  branch require a valid complete roster (an explicitly present empty roster
  can prove lead-only). Preserve the existing narrow bound solo exception and
  missing-roster refusals; absent-roster creation needs its own positive ownership
  proof and is not included in this fix. The reported eight-member shape is
  covered without expanding that boundary.
- Preserve transition SH, runtime SH and cold team-operation admission, caller
  cancellation and final manifest/observation/host/catalog/current-route checks.
  No new locks across native/effect boundaries; no timeout or read-budget change.
  Reuse one call-local roster/state/catalog/authority input set and retain the
  existing final fresh validation. Never remove the all-or-nothing aggregate.

### Legacy cache proof, seed and wire compatibility

An unbound route has no meaningful positive binding revision. Keep public
`bindingRevision: "0"`; the current browser validator already accepts this.
Do not use zero alone as the private cache freshness proof. Extend the existing
`ProviderMemberCounts` value with a small **private legacy validation token**
(not serialized into the public count view), derived from a fixed semantic
tuple: legacy route kind/manifest binding requirement, full validated runtime
authority identity, exact applicable session selection versus inherited route,
and the resolved effective provider. A deterministic digest of this fixed tuple
is sufficient; no generic digest/cache framework or persisted record. Keep the
actual incarnation and roster revision in their existing fields. The token must
change when the relevant authority or provider selection changes even if the
binding revision remains0. Unrelated sessions need not invalidate this result.

`ValidateCurrentProviderMemberCounts` freshly opens the same count context and
compares the legacy token, incarnation, complete validated roster revision and
provider with the captured result; marked routes keep their existing validation.
It must reject a legacy-to-bound transition, appearance/disappearance of partial
binding evidence, new reserved transition, changed provider/inheritance, missing
or invalid authority/state/catalog, changed member eligibility/revision or
incarnation. Existing web final context checks and configured-provider coverage
remain mandatory. Do not compare only provider label/default or global revision.

The process cache remains64 entries, detached, invocation-token fenced and
nonpersistent. A freshly proven hard change invalidates before any busy cold
rebuild; later soft failure cannot resurrect its old map. Carry the private token
through existing value copies; no raw member list or native content is cached.
Cache validation performs no native/history/provider requests. Do not introduce
storage or TTL authority to fill initial blanks.

Remove the blanket schema3 requirement in the web count admission only after
the count owner handles the supported unbound branch. Retain archived/Pi/no-root/
invalid identity refusals. Allow the existing Codex page-seed call for this
supported shape; `providerOverviewJSON` remains **warm-only**, freshly validated
and optional. A new session with no cache stays silent until its immediate GET
completes; it then has complete known counts and may seed a later reload. No cold
traversal or usage/native call during page seed. Keep provider details/catalog
surfaces independent of the sidebar's positive subset.

No JavaScript behavior or public request/response field needs to change. Reuse
current hard/soft invalidation, retry owner, initial silence, green route dot,
configured order, omitted unknown values, reset scoping and actions. Assets need
no version bump if their bytes remain unchanged. No refresh policy extension or
warning surface is part of this package.

### Focused acceptance, composition and recovery

B owns the complete additive ced7 source/check/docs/publication package only
after lead release. Use synthetic fixtures, never the named session as test data.

- Extend `TestCurrentProviderMemberCounts` and its final validator with the
  faithful shape: schema1 ready manifest+authority/incarnation, schema4 provider
  store containing another session's bindings but no binding for this session,
  exact-root explicit selection differing from workspace default, and eight
  eligible workers. Complete result is nine logical members on the authoritative
  provider, zero on the other configured provider, without changing any source.
  Include inherited selection and a present empty roster. Preserve mixed bound
  providers/current child coverage, missing roster and incomplete binding refusal.
- Whole GET/cache/seed fixture in `codex_providers_test.go`: cold known aggregate,
  warm reload seed, warm validation while unrelated team EX is held, changed
  legacy provider/authority plus busy cold path clears old map, late publish
  cannot restore it. Changes with the same revision0 must fail validation.
  Cover catalog removal, malformed/missing state, wrong root/incarnation/socket,
  roster mutation, binding marker transition, cancellation and unsupported Pi.
  Check no native/history/provider/effect calls, constant fresh read counts and
  no whole-ledger/member reload per candidate. Reuse prior47-worker cold18.38ms
  and warm11.45ms evidence for unchanged algorithms; no new CPU campaign.
- Add focused cases to `codex_providers_browser_test.cjs`: revision0 known
  aggregate displays only positive groups; successful usage alone with unsupported
  counts displays none; true unsupported clears retry, soft busy schedules the
  existing retry, known recovery displays; warm seed and repeated payload do not
  fabricate zero or change selected route. Run the existing Node provider suite,
  focused Go count/context/cache/seed tests and affected race selector in the
  declared environment. A bounded mocked Chromium selection is needed only if
  real renderer wiring changes or the source fixture cannot cover it; no
  production clicks, reset, creation retry or native traffic.

Document that validated pre-fork/legacy session routes are supported and warm
cache semantics are unchanged. No public KB, persistent migration, settings or
API change. Keep no-migration/history evidence and normal hooks/SSH publication;
mandatory independent final review follows committed intended changes and quick
checks. Root owns ordinary exact app build/selection and later usability evidence.
Recovery is a compatible forward package on the same live graph, with no data
rollback, runtime mutation or journal rewrite.

This fix is independent of Codex0.174 and should be a separate logical DW commit
on ced7. If urgent delivery precedes the update, keep CW2cd/native0.172 and the
accepted profile341 factory/native-preserving comparison exactly. For a combined
update, the0.174 runtime branch must consume this commit (or a reviewed equivalent)
before final composition/review so the new package does not reintroduce the bug.
The CW0.174 compatibility work can proceed independently; serialize DW source/
index/pin overlap through B. Do not force a native upgrade to deliver this UI
correction or deploy a stale ced7-only build over it. Existing claims, source refs,
operator repairs and journals remain intact; no default merge/lifecycle authority
is implied.

## Codex 0.174 attempt3 catalog prerequisite: private driver correction

Status: sufficient source-only diagnosis/design, no preparation or retry released.
This concerns preserved acceptance attempt3, not the concurrent DW composition.
No product edits, native/test/build commands, store copies/restores, worktree/ref/
index changes or A4 files were made. A1–A3 remain unchanged.

### Exact failure and what namespace entry does

The saved driver is
`codex-update-0174/post-review-preparation/run-long-acceptance-03.sh`, SHA-256
`4fc16f92baff346965b62bcc1c9b5db23e1ece1bda6e2430ca851a4544d0ddec`.
Its precondition receipt SHA is
`34d5e0c3451350fef2393476ec9d3cad1a44259445c5d3e49c7b345034d88bd0`.
The prompted log `acceptance-03-logs/cw_prompted_0174.log`, SHA
`603dfa0ea9a4bc98677fbc92d80900acaab979231314a69504276f7bf00b65ee`, shows
the exact0.174 version probe passing both outside and inside the namespace,
then the constructor failing with `immutable utility profile catalog unavailable`.
The namespace ownership control passed separately (log SHA
`23cddf18ea2aff05b36e0d58dbceda81924732e4c2712d46c7c32f644a88775a`).
Later state-upgrade/naming/maintenance selectors did not start. Do not interpret
the earlier package/namespace passes as a prompted-protocol pass.

Read immutable CW commit `7e797e43385f36d7053a12d2d3b6c597f6baf4ec`:

- `codex/ephemeral_integration_test.go:77`, `integrationEnterNamespace`, reexecs
  the same Go test with user/network/mount/PID namespaces and inherited mount
  contents. The child makes mount propagation private and mounts fresh `/proc`.
  `runEphemeralProtocolIntegration:661` subsequently mounts disposable `/etc`.
  It does **not** hide `/home` or `/nix/store`, chroot, or use a filesystem allowlist.
- The inherited original driver's `CATALOG` is the absolute CW worktree path
  `.../codex-web-0174/codex/ephemeral_luna_models_0172.json`. Attempt3's exact
  normalization changes compiler/cleanup/evidence paths only; catalog selection
  is unchanged. Its preflight checks SHA and62,432B, but not read-only mode.
- `newEphemeralIntegrationHarness:1916` resolves that path with `EvalSymlinks`.
  For0.174, the final validator is `integrationValid0172Catalog`, which first
  invokes the **prompted** `validEphemeralCatalogForContract`. The earlier
  strict check is overwritten for0.174; strict-vs-prompted hash selection is
  therefore not the defect.
- `codex/ephemeral.go:478–492` requires a clean absolute canonical path,
  regular nonempty file within the1MiB bound, **no mode write bits**
  (`info.Mode().Perm() & 0222 == 0`) and the exact permitted catalog bytes.
  The0.174 integration wrapper additionally requires62,432B and the0172 hash.

A read-only stat/hash inquiry of the exact supplied worktree file found it
canonical, regular, **0644**,62,432B, SHA-256
`8e13505e9735049a6fd25579d30525bb8c3a1d016b00d9a0cdf98d804fa579b8`, with
no symlink components. The reviewed Git entry is ordinary mode100644. Its
content and path pass, but0644 necessarily fails the write-bit predicate.
Namespace entry preserves these bits and does not conceal this path. This is
an **immutable-input mode failure in private driver composition**, not evidence
of a missing namespace mount, bad catalog bytes, native incompatibility or
production client defect. UID mapping cannot satisfy a test of mode bits.

The historical log deliberately collapses errors and does not record an inner
errno/stat. Do not invent a historical `ENOENT` or claim a captured namespace
stat. The unchanged driver/source contract plus current exact-path metadata
proves this supplied input is invalid independently of any such missing detail.
No additional live or native reproduction is needed to choose the correction.

### Minimal future preparation contract

Preparation belongs to B after the lead releases it and after B's new final
DW/configuration/workspace heads, including the provider-overview correction,
are frozen and have their affected review closure. CW may remain literal7e797e.
The change can be **entirely private driver/receipt composition**; no CW source,
fixture, product docs, catalog resource or dependency pin change is required.

Use the canonical catalog in the **exact final DW's locked CW store source**:
resolve that flake input's actual `outPath`, then append
`codex/ephemeral_luna_models_0172.json` and resolve to its canonical path. Do not
guess a store hash, choose a moving branch, select an unrelated installed app,
or take the untransformed full upstream models catalog. The A3 lock binds CW7e797e
to NAR `sha256-VTjHooQcoVs+EXOaFQygI4n9zRP+Xthkj3cCxU+GQ1o=`; require the
final composition to retain this identity unless a separately reviewed CW change
actually supersedes it. The filename0172 correctly denotes shared bytes and
must not be renamed/copied into a second versioned product resource.

Future private preparation must establish, before any native fixture:

1. Final reviewed CW/DW/config/workspace heads and source trees agree with the
   regenerated receipt and consumer locks. The source selected for the catalog
   is that exact locked CW revision/NAR, not merely a file with a plausible name.
   Resolve through ordinary no-lock-write, no-IFD/no-build evaluation. If the
   source is not available, stop at a finite preparation failure; do not silently
   add a fetch/restore/build or another catalog fallback to the acceptance run.
   Any needed source acquisition must be explicit in the later preparation scope.
2. The canonical store file is regular/readable, mode has no0222 bits, size is
   exactly62,432 and SHA is exactly8e13505e…579b8. Byte-compare it to the reviewed
   CW catalog blob or immutable selected source record. Preserve the existing
   0.174 provenance and only the established three Luna transformations. Record
   actual source path, canonical catalog path, mode/size/hash and locked revision.
3. Keep the selected CW source rooted/retained for the complete namespace/test
   lifetime under the future preparation's existing root ownership. Do not
   change B's worktree permissions, chmod a store path, mutate the catalog,
   broaden namespace mounts or weaken any catalog validator. `/nix/store` is
   inherited by this fixture already, so no additional bind mount is needed.
4. Set `CODEX_EPHEMERAL_TEST_CATALOG` to that canonical store path in the
   regenerated private acceptance driver. This variable's **value** is the sole
   catalog change; preserve its name and all model/native/source/env contracts.
   A non-native preflight must reject the old writable0644 input before launching
   a fixture and accept the exact immutable input only after all guards above.
   This is a prerequisite check, not an extra native run or new test framework.

The future private files are the regenerated acceptance driver, its preparation
receipt and paired exact-result final-build gate under the existing preparation
directory. They need fresh evidence names and exact final-head/hash bindings;
do not amend, normalize over, rerun or relabel A1/A2/A3. Record the allowed
catalog-path/preflight delta explicitly alongside the previously accepted
compiler and narrow cleanup/trap corrections. No architecture/product re-review
is needed solely for a correct private fixture input; final composition and any
changed product code retain their required review.

Preserve `TestPromptedEphemeral0174ProtocolIntegration`, `-count=1`,180s timeout,
namespace ownership control/order, exact native SHA
`76b6b93cf41c2733651133b109914e6cccb80a5e782564ee26e7c39e7590a186`, matching
0.174 source, Luna model, compiler/tool inputs, synthetic network isolation,
all checks and owned teardown. No timeout increase, selector trimming, hash
substitution, catalog permission bypass or native/provider/settings action.
Keep stop-on-first-failure and accurate unrun later selectors. Root controls
execution of the regenerated one-shot package; this brief neither prepares nor
authorizes A4. On another failure, join owned handles, preserve its own evidence
and return the exact failed boundary without automatic retry. Final builds still
require a complete PASS from the exact newly reviewed composition/driver and
joined teardown. No deployment approval follows from a harness correction.

## Codex 0.174 A5 precondition: one explicit signed source acquisition

Status: sufficient private-harness-only correction brief for the next prepared
attempt. This design allocation changes only this document. It does not prepare
or run A5, acquire a store path, change product code/refs/index, or authorize a
build, native invocation, deployment or lifecycle action. B owns the next private
preparation package when released by lead; lead retains execution and final-build
gating. No new product change or product review is required for this correction.

Current clarification: the addendum below supersedes the execution-time acquisition
placement and the exclusion of CW source acquisition in this original brief. Both
inputs must be acquired, verified and rooted during the future released preparation,
before handoff; acceptance only revalidates them. No A5 package has been prepared.
The subsequent root-registration addendum further supersedes native acquisition:
preparation 05 already acquired it once and failed at a faulty root proof. A fresh
05b preparation may only reuse/reverify that source, not acquire it again.
Current successor: 05b has now refused because that source is absent. The final
05c addendum below records the lead's explicit authorization for one fresh signed
acquisition followed immediately by verification and corrected retention; it
supersedes the reuse-only restriction for 05c, without changing failed05/05b.

### Preserved failure and exact dependency

A4 stopped at its intentional local source-availability precondition. Saved
files are under `codex-update-0174/post-review-preparation/`:

- `run-long-acceptance-04.sh`, SHA-256
  `00ee3884812d1800df165fcbe0fba963c282cecf2201cd856df73110bf6f0be1`.
- `acceptance-04-precondition.json`, SHA-256
  `91069b1f31922551c4cccf2cfc069d79aa28182a972d4c722524e1c138ac7b7d`:
  attempt 4 failed at `source_identity`, `detail=exit_status_1`, `retry=false`.
- `acceptance-04-source-verification.log`, SHA-256
  `1b41e892af822f8d075099de8c94f2a01d0b52156f72cbeb4561801495af273f`:
  `error: path '/nix/store/873hsdrxic58r208ycgmimq660sqfpba-source' is not valid`.

The started receipt exists; no acceptance result, inner/native fixture output or
owned running handle exists. A4 did not reach its catalog prerequisite or fixture
use. This establishes unavailable local source, not a catalog/native failure or
a proved reason for the source's disappearance. Preserve A1–A4 unchanged.

A2's `preparation-receipt-02.json` already establishes that this exact OpenAI
source FOD is a build-time input absent from the raw Codex runtime references.
Restoring only the native output closure cannot ensure its availability.
`acceptance-02-source-restore.log`, SHA-256
`f1c372dc4356f2ff810f73947704354a0b38f16c967e8e78092183f071b73ac6`, records
the successful copy of this one path from Numtide. Reuse that accepted acquisition
method and signed-cache proof; do not infer continued availability from A2.

Freeze A4's exact final composition and its existing head/tree/cleanliness guards:

| Repository | Head | Tree |
| --- | --- | --- |
| CW | `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| DW | `21ff4df2d54171265927af4a73280fe1112e4981` | `4e7d9a8e97c8e10d45dcc75b65d0f5d075cb5cd8` |
| Configuration | `4d6bc23c5467c8052998d7e9df920b12d2528e16` | `7fb0057d2bc5e1336c9656a09100b513eaaae320` |
| Workspace | `cf198041694f0933b87457a18427161dbcf9ec66` | `62b054ce24b829a3cdc1e84b4bd5cf77b06e263e` |

Preserve `codex-update-0174/review-ready.json` SHA-256
`0306e8b5ba12c96459c9a51cf2a72c2d9cd460abc0cbb0e281b0792185123547` and
`review-codex-0174-composed-21ff4df2.md` SHA-256
`1487192c9467cc08ae16dc7ab4e39c129be5042e0d7e59cb0670722283eb381c`, including
the closed four-lane review. Any changed identity refuses; this brief does not
permit rebinding to new heads or reopening unrelated source work.

### Future outer precondition, before any native execution

After the one-shot start claim, A1–A4 evidence guards and final-input/review guards,
insert exactly one `source_acquisition` stage before A4's `source_identity` stage.
Use the existing absolute Nix tool and owned `run_logged`/process-group mechanism.
The future acquisition argv is:

```sh
/run/current-system/sw/bin/nix copy \
  --from https://cache.numtide.com \
  /nix/store/873hsdrxic58r208ycgmimq660sqfpba-source \
  --option max-jobs 0 --option builders '' --option fallback false \
  --option allow-import-from-derivation false \
  --option require-sigs true \
  --option trusted-public-keys 'niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g='
```

Bound this one acquisition with the existing system GNU `timeout`: TERM at
180 seconds, KILL after a further 5 seconds, owned/joined through the existing
process group. This is a new acquisition budget, not an increase to any fixture
timeout. No shell retry, second acquisition, alternate source/cache, tarball
download, derivation realization or repair mode is allowed. If the path is already
valid, the copy may be a no-op; the same full identity checks still follow. Do not
claim a new transfer when Nix reused the existing path.

`nix copy --from` with this literal **output path** imports a NAR from the named
binary cache. It neither evaluates a flake nor builds a derivation. No `.drv`,
installable, `--substitute-on-destination` or builder is supplied. Cache absence,
transport/signature failure or the enclosing deadline stops this stage. The
explicit `max-jobs=0`, empty builders, fallback-false and IFD-false guards additionally
preserve the accepted no-build policy. Thus explicit `nix copy --from` is
sufficient acquisition; a local FOD or native build is neither needed nor allowed.

After successful copy, perform A4's existing verification and retain exact evidence
for this invocation, rather than describing it as reused A2 restoration:

| Required source property | Exact value |
| --- | --- |
| Store path | `/nix/store/873hsdrxic58r208ycgmimq660sqfpba-source` |
| NAR hash | `sha256-JkvW9yFohZqonbZNXoyEdsf7Sg1fEH7s1EmZZTN+l90=` |
| NAR size | `112330528` |
| CA | `fixed:r:sha256:1pcpgqrnb6a9skn7w42z1m5gpivnhj65wkdnknl9m1b847vxcjr6` |
| References | `[]` |
| Required signature | `niks3.numtide.com-1:IMaPzbxO9+F4gEcCyjGu6Be2QOibgC+37uUd50QBkZLu4ytH9kKwgjDMf4N95+pXwLSRV6PxYcZ3rOrEyW9cCg==` |

Require local `nix-store --check-validity`; exact registered metadata through
`nix path-info --json --json-format 1`; and `nix store verify --recursive
--sigs-needed 1` with `require-sigs=true` and the exact Numtide key above. Do not
skip content verification or substitute mere file existence, copy exit 0, or CA
acceptance for the exact expected signature/metadata comparison. Retain the
accepted signed tuple as well as the actual content check.

Check `codex-rs/models-manager/models.json` at 667,893 bytes/SHA-256
`d50b6749506d97e5f334dbabcb666eb1689f423cf3e88cfabdcf3c536b873068`;
`codex-rs/Cargo.toml` at 23,949 bytes/SHA-256
`e7cf39b239b314ace4024f54c67049a1b9a6e86815f84f84a812d606a57dbb9c`;
and the existing `codex-rs/core/config.schema.json` file requirement. The verified
whole NAR binds the remaining source bytes. Do not select or edit other source.

Keep A4's source-root registration under the fresh attempt-owned bootstrap
directory: `nix-store --add-root ... --realise` on this already verified literal
path, with `max-jobs=0`, empty builders, `substitute=false`, `fallback=false`,
IFD disabled and `require-sigs=true`. A failure or disappearance before rooting
stops; it must not trigger
another copy or build. Hold that root through the inner acceptance lifetime and
release only the fresh attempt's owned bootstrap roots through the unchanged
cleanup. Preserve all prior roots, recovery references and journals.

Next run A4's unchanged locked-CW catalog prerequisite: CW 7e797e/NAR
`sha256-VTjHooQcoVs+EXOaFQygI4n9zRP+Xthkj3cCxU+GQ1o=`, source
`/nix/store/4w8wid6pi27a9vm5g5h08qbgpzw3h5kz-source`, canonical
`codex/ephemeral_luna_models_0172.json`, mode 0444/no 0222 bits, 62,432 bytes/SHA-256
`8e13505e9735049a6fd25579d30525bb8c3a1d016b00d9a0cdf98d804fa579b8`.
Preserve lock/outPath/NAR checks, byte equality with reviewed catalog, writable
worktree rejection and lifetime root. This brief adds acquisition only for the
native source FOD, not for the distinct CW store source. If that catalog/source is
unavailable or differs, stop without another acquisition or fallback.

### Private package, acceptance and finite failure

B's entire future preparation delta is the outer acquisition stage, its bounded
ownership/evidence glue, fresh attempt names and the paired final-build gate.
Use `run-long-acceptance-05.sh`, `preparation-receipt-05.json` and
`run-final-builds-05.sh` in the same private preparation directory. Record hashes
and a normalized diff against A4. Preserve every selector, order, environment
value, compiler input, namespace, native identity, timeout, cancellation,
cleanup/trap and teardown contract. The inner acceptance body differs from A4
only in its fresh evidence paths/attempt labels. In particular retain the existing
prompted 0.174 selector/count 1/180s and the later state-upgrade, naming and managed
maintenance selectors in their original stop-first order. No product file,
fixture, source pin, catalog resource, package, schema or migration changes.

Fresh outputs include `acceptance-05.started`, `acceptance-05-precondition.json`,
`acceptance-05-source-acquisition.log`, `acceptance-05-source-verification.log`,
`acceptance-05-catalog-precondition.json`, runner/inner logs and results under
fresh 05 names. Keep private permissions/umask 077. The preparation receipt binds
the exact copy argv/key/deadline, original evidence hashes, final heads/trees,
review hashes, catalog, outer/inner driver hashes and final-build driver.
Runtime evidence distinguishes acquisition, source identity, catalog prerequisite
and acceptance body; report the acquisition's actual numeric status and elapsed
time, including timeout/cancellation, without overwriting it with a generic success
or reusing A4's `verified-existing-no-copy`/A2-restoration claim. Preserve numeric
EXIT status handling and the existing owned group cancellation/join contract.

Before a future released run, preparation acceptance is syntax validation plus
the bounded normalized-diff/argv/identity inspection. Add only a small non-native
stub check of the new precondition glue: acquisition success reaches source
verification; cache failure and timeout status each stop before the inner/native
sentinel, preserve the numeric failure and do not call acquisition twice. Reuse
unchanged A4 catalog/literal/compiler/namespace/cleanup evidence. Do not run native
fixtures during preparation or create a general verification framework.

On any acquisition/verification/root/catalog failure: write the fresh failed
precondition with exact stage and `retry=false`, join owned handles, preserve its
logs, leave inner/native selectors unrun and final result absent. Do not run a
later selector or automatically prepare/retry another attempt. Report remaining
source/cache/input availability to lead. On success, the released one-shot driver
may enter the unchanged acceptance body; source verification alone is no native
compatibility pass. The paired final-build driver must require the exact A5
driver/result/precondition, complete PASS, final reviewed heads, successful
source/catalog checks, `allHandlesJoined=true` and no retry. A1–A4 receipts cannot
open that gate. Actual final builds and any later system/profile/managed cutover
remain under their existing explicit lead/user release boundaries.

This changes no deployed behavior, state format or rollback path. Preserve the
working native 0.172 selection and all operator/provider/UI repairs, settings,
conversations, held claims, roots and journals. Recovery from a failed private
precondition is to stop with evidence and the working selection intact; no store
deletion, service restart, helper refresh, merge, lifecycle or cleanup campaign.

### A5 addendum: acquire and retain both exact sources before handoff

Lead supplied B's read-only finding that both source paths are invalid locally;
B stopped without creating an A5 file/root or changing A1–A4. This closes a real
gap in the preceding brief: an execution-lifetime root cannot preserve an absent
input across preparation handoff. The explicit two-input preparation below
supersedes that ordering and the earlier CW-acquisition exclusion. No product
bytes, acceptance selectors, native/package contracts or review conclusions change.

#### Read-only provenance and mechanism decision

The exact DW 21ff lock entry `nodes.codex-web` is `flake=false`, type `github`,
owner `aither64`, repository `codex-web`, revision
`7e797e43385f36d7053a12d2d3b6c597f6baf4ec`, lastModified `1796575120`, NAR
`sha256-VTjHooQcoVs+EXOaFQygI4n9zRP+Xthkj3cCxU+GQ1o=`. Read-only Git object
inspection confirms that revision's tree is
`9970b84d9780127faabdebc8d9024b6c2f8fab32`. The A4 receipt fixes its expected
store path to `/nix/store/4w8wid6pi27a9vm5g5h08qbgpzw3h5kz-source`.
One bounded GitHub `git/commits/7e797e43385f36d7053a12d2d3b6c597f6baf4ec`
metadata read returned HTTP 200 with that exact revision and tree. This confirms
published commit identity; it does not replace the required fetched NAR check.

During this clarification, one bounded metadata GET of
`/4w8wid6pi27a9vm5g5h08qbgpzw3h5kz.narinfo` returned HTTP 404 at each of
`https://cache.numtide.com`, `https://cache.nixos.org` and
`https://cache.vpsadminos.org` (the three configured substituters). No NAR was
downloaded. There is no available signed-cache receipt for this CW source in
those caches. This is a bounded current observation, not a claim about all caches
or future availability. Do not copy it from Numtide on an assumed signature.

Use the ordinary **locked source fetcher**, not a product/native derivation.
Installed Nix is 2.34.9. Its `nix flake prefetch --help` supports `--json` and
`--out-link` and explicitly permits a source without `flake.nix`. The matching
Nix source `src/nix/flake.cc:1498–1527` resolves/lazily fetches the reference,
calls `fetchToStore(..., FetchMode::Copy, ...)`, reports `storePath`, `hash`,
`original` and `locked`, and creates the requested output link. It does not
evaluate flake outputs or build derivations. `src/libfetchers/fetch-to-store.cc`
uses temporary roots and `addToStore` for content-addressed source copies.
The installed `download-attempts` option is supported; its default is 5, so set it
explicitly to 1 for both acquisition commands. These are documentation/source reads;
no prefetch/evaluation/materialization was executed in this design allocation.

CW trust comes from the exact reviewed revision/tree and locked SHA-256 NAR,
verified against the fetched content and expected store path. It is not a claim of
a Numtide signature. Retain `require-sigs=true`; Nix content-addressed inputs do
not require a binary-cache signature. Native source acquisition retains its
separate exact Numtide signature/key/CA contract without modification.

#### Exact future preparation sequence

Use one future preparation-owned directory
`$PREP/acceptance-05-retained-inputs` (0700), outside the disposable bootstrap
directories. Refuse an existing preparation start marker, input receipt or either
root link; do not overwrite or resume a partial preparation implicitly. B owns
this preparation only after lead releases it. Record
`preparation-05-inputs.started` and stage/results in
`preparation-05-inputs.json`, with private logs and `retry=false`. This is a
preparation boundary; do not create `acceptance-05.started` until the later A5 run.

1. Recheck all frozen A1–A4 evidence and final heads/trees/review/locks from the
   preceding section. No acquisition precedes these guards.
2. Acquire the exact native source once using the documented explicit Numtide
   `nix copy` argv, adding `--option download-attempts 1`. Preserve its 180-second
   TERM deadline and 5-second KILL grace. Verify the complete signed metadata,
   NAR/content checks, and register the already verified path at
   `$PREP/acceptance-05-retained-inputs/native-source` with the no-build,
   no-substitute `nix-store --add-root ... --realise` command from the preceding
   section. Confirm that this exact root points to the exact native source.
3. Materialize the exact CW source once using this argv, under the same owned
   process-group mechanism and a separate 180-second TERM/5-second KILL limit:

```sh
/run/current-system/sw/bin/nix flake prefetch --json \
  --out-link "$PREP/acceptance-05-retained-inputs/codex-web-source" \
  --no-write-lock-file --no-update-lock-file \
  --option use-registries false \
  --option max-jobs 0 --option builders '' --option fallback false \
  --option allow-import-from-derivation false \
  --option substitute false --option substituters '' \
  --option require-sigs true --option download-attempts 1 \
  'github:aither64/codex-web/7e797e43385f36d7053a12d2d3b6c597f6baf4ec?narHash=sha256-VTjHooQcoVs%2BEXOaFQygI4n9zRP%2BXthkj3cCxU%2BGQ1o%3D'
```

The URL is the lock's full revision and percent-encoded NAR, not a branch or
registry alias. The source fetcher may reuse an exact verified local fetcher
cache; otherwise its ordinary GitHub source transport fetches this immutable
revision. That transport is the selected mechanism, not a fallback from a failed
Numtide copy. Do not substitute Git clone/worktree copying, `nix build`,
`flake archive`, recursive input fetching, `--repair`, lock updates, alternative
revisions, catalog chmod/copy, or an alternate source on failure. There is no
flake-output/IFD/derivation evaluation in this command. The source-copy operation
and empty builders prevent product/native compilation; disabling substitutes
here does not authorize compiling from source.

4. Require successful process exit plus a complete JSON result: `storePath` must
   equal the expected 4w8 path, `hash` the exact locked NAR, and `locked` must
   identify github/aither64/codex-web, the exact revision/NAR/lastModified above.
   Recheck the reviewed local commit/tree and DW lock identity. Then require
   local store validity, registered NAR equality/empty references and recomputed
   content verification with `nix store verify --offline` on this literal path.
   Keep max-jobs 0, empty builders, fallback/IFD/substitutes disabled and
   require-sigs true on these checks. Record actual NAR size/CA without inventing
   a previously unrecorded size; the exact NAR hash binds the entire source.
   Any mismatch refuses even if a source copy or output link exists.
5. Verify the out-link is an actual GC root: canonical target equals the expected
   CW store path and `nix-store --query --roots` for that path includes this exact
   retained link. A plain unregistered symlink is insufficient. Verify the native
   retained root in the same way. If either root is absent/wrong, stop; do not
   silently recreate it or acquire again. Check canonical catalog
   `codex/ephemeral_luna_models_0172.json`: regular/readable, mode 0444/no 0222 bits,
   exactly 62,432 bytes and SHA-256
   `8e13505e9735049a6fd25579d30525bb8c3a1d016b00d9a0cdf98d804fa579b8`;
   byte equality with the reviewed blob and rejection of the old 0644 worktree
   catalog remain mandatory. No source/catalog bytes are edited.
6. Only after both exact roots and checks pass may B finish the private A5 driver,
   preparation receipt and paired final-build gate. The preparation receipt binds
   each acquisition argv/result/log/hash/status/elapsed time, final input/review
   identities, both retained roots and full source/catalog proofs. Retain both
   roots across successful preparation exit and handoff. Preparation success is
   not an acceptance/native compatibility PASS.

#### Execution, retention and failure boundaries

A5's outer execution revalidates the frozen preparation receipt, both registered
root links, source validity/content and the original A4 catalog prerequisite
before any native selector. It does **not** copy or prefetch again. Missing or
changed roots/source/lock/catalog produce finite refusal, not reacquisition.
Keep A4's existing offline locked-input outPath comparison and bootstrap roots;
their normal cleanup remains unchanged. The retained preparation roots have a
separate lifetime and must not sit inside a bootstrap directory that is deleted
before handoff. The inner acceptance body remains unchanged except fresh 05
evidence names. All original selectors/order/env/compiler/namespace/native
identity/timeouts/cleanup/teardown and exact final-build gating remain intact.

Finite preparation stages are `native_source_acquisition`,
`native_source_identity`, `native_source_retention`, `cw_source_acquisition`,
`cw_source_identity`, `cw_catalog_identity`, `cw_source_retention`, then
`inputs_retained`. Save CW acquisition JSON separately from stderr, plus a compact
verification log; reject truncated JSON/nonzero exit even if some output exists.
Every failed stage preserves its numeric status and `retry=false`, joins all owned
handles and stops before A5/native execution. No automatic retry of preparation
or acceptance and no new cache/origin search after refusal. A1–A4 remain immutable.

On preparation failure B may remove only the two exact links created by that
preparation after joining handles, preserving receipts/logs and any earlier roots;
never delete a store object. After successful handoff lead owns the two retained
links through A5 execution and final-build gate consumption. Remove those exact
links only after all corresponding handles are joined and the package is terminal
or explicitly abandoned; pending/unrun A5 retains them. This is bounded input
root ownership, not authority to clean other roots, references or journals.

Normalized A5 deltas are limited to fresh evidence paths, the two-input preparation
receipt/root binding and offline revalidation in the outer driver; the earlier
execution-time acquisition is moved to preparation, not duplicated. Extend the
already required small non-native precondition check with CW fetch failure/hash
mismatch, missing retained root and correct two-root handoff; each failure must
prevent the native sentinel without a second acquisition. No product suite or
new product review gate is warranted unless product bytes actually change. This
document is the only change made by architect; no driver, root, source copy,
materializing evaluation, test, build or native/live operation was performed.

### A5 root-registration addendum: correct the proof, reuse the acquisition

Status: sufficient private preparation correction. No product change, new product
review gate or execution release is implied. Architect inspected only saved
preparation evidence, installed Nix help and matching 2.34.9 source; no root,
store query/restore, test, build or native/live operation was run.

The preserved `preparation-05-inputs.json` SHA-256
`d0bcef38a61a8b383c64ab4919831037bfb4d7b9010164242c92fc81308b2878` reports
`native_source_retention/native_source_root_failed`, exit 1, `retry=false`,
acquisitionCalls native 1/CW 0. The native source was acquired and fully verified;
the failed preparation's requested link was removed. Its driver
`prepare-acceptance-05-inputs.sh` SHA-256 is
`174afa2e853d31c73b1ee93d9e08e14781701b8d67b076b5f5180b82ff13f636`.
Freeze its native acquisition log SHA-256
`f1c372dc4356f2ff810f73947704354a0b38f16c967e8e78092183f071b73ac6`, metadata
SHA-256 `58965bc87d490a391fe3428b75ef5fa2fb26a69e0d94f95cb886fe444e758004`
and verification-log SHA-256
`f30d16a38f80f12982232f94c8c200ab46e5938d1625ec67619164de20fe1776`.
These are preparation failure/successful-acquisition evidence, not an A5 native
acceptance result. Preserve their bytes and all A1–A4 evidence.

#### Exact Nix 2.34.9 root semantics and proved predicate defect

Installed `nix-store --help --realise` documents that `--add-root PATH` creates
both `PATH -> STORE_PATH` and an automatically named
`/nix/var/nix/gcroots/auto/HASH -> PATH`. A private preparation directory is
outside the directly scanned root directories, so that automatic indirection is
what makes its link discoverable by GC. A plain private symlink is insufficient.

Matching Nix 2.34.9 source establishes:

- `src/nix/nix-store/nix-store.cc:116–129`: realization of an existing output
  path calls `addPermRoot`. At 1207–1208, `--indirect` is accepted and ignored.
  It is unnecessary; adding it does not repair this failure. Keep the existing
  no-build/no-substitute registration command.
- `src/libstore/gc.cc:41–45`: the auto basename is Nix-base32 SHA1 of the
  **absolute requested link pathname string**, not the store path or source
  hash. The auto symlink points to that requested link. At 238–257, root discovery
  follows the auto link and records the requested link with its store target.
- `src/nix/nix-store/nix-store.cc:501–516`: `--query --roots` prints
  `LINK -> STORE_PATH` per line. For this indirect root, LINK is the requested
  private link, not the auto indirection. Query results can also include roots
  of referrers, so a different root mentioning the source is insufficient.

The saved script at 281–288 runs registration, verifies `readlink -f`, then pipes
the query into `grep -Fxq "$NATIVE_ROOT"`. That bare-path match cannot accept the
current `LINK -> STORE_PATH` line. The same defect exists in the later CW root
check. Installed help's query examples show bare links, but the actual 2.34.9
printing code includes the arrow and target; use the implementation format.
The historical query output was not retained, so do not claim that a missing
auto root was observed. The source proves a false-negative predicate and no
need for an additional registration flag. Also remove the early-exit pipeline:
under `pipefail`, a successful `grep -q` can close the pipe before Nix finishes.
That is a potential second false failure, not a proved event in this attempt.

#### One corrected registration and bounded proof

For each fresh requested link, prove absence before mutation with both `-e` and
`-L` checks, so a dangling symlink also refuses. Keep its absolute pathname stable
through the lifetime; do not rename a rooted preparation directory.
Native registration is one invocation of the existing command:

```sh
/run/current-system/sw/bin/nix-store \
  --add-root "$NATIVE_ROOT" --realise /nix/store/873hsdrxic58r208ycgmimq660sqfpba-source \
  --max-jobs 0 --builders '' --option substitute false --option fallback false \
  --option allow-import-from-derivation false --option require-sigs true
```

Bound this native registration at 30 seconds TERM/5 seconds KILL through the
existing owned process group. Do not invoke it again to repair a failed proof.
CW's still-unrun
`flake prefetch --out-link "$CW_ROOT"` supplies its one root registration;
retain its exact immutable URL/NAR/options/deadline and verify it by the same rule.

The bounded proof, under the preparation's existing owned process/timeout control:

1. Require successful registration exit and a symlink at the exact requested
   path. Both its literal `readlink` and canonical target must be the exact source
   store path, which must remain locally valid and fully identity-verified.
2. Derive only that link's auto basename as Nix-base32 SHA1 of the exact absolute
   requested pathname **without a newline**. Use the installed Nix hash command
   (`nix hash file --type sha1 --base32`) on those exact bytes; this is hashing,
   not a derivation. Under the existing local store/state contract, require the
   exact `/nix/var/nix/gcroots/auto/HASH` symlink's literal target to equal the
   requested link. Record this specific two-link chain and lstat identities.
   Do not enumerate unrelated auto roots or infer registration from target
   existence alone. A changed store/state-directory contract refuses.
3. Capture the complete successful `nix-store --query --roots SOURCE` output
   before matching, within a 30-second TERM/5-second KILL bound. Require the exact
   full line `REQUESTED_LINK -> LITERAL_SOURCE`, not a substring, bare path,
   auto-link name or root of a different target. Avoid `query | grep -q`;
   capture then compare. Retain only that matching line/status and owned-link
   metadata, not other sessions' root paths. Check the two links again afterward.
   Registration/chain/query failure stops with its actual stage/status, no retry.

Root discovery itself may remove stale dangling auto links
(`gc.cc:247–250`); therefore architect did not run it as a supposedly zero-write
diagnostic. The future released proof uses this normal Nix operation after
registration, without a GC/delete command or separate cleanup sweep. Its result
proves protection while this exact chain remains intact, not indefinite survival
after an owner removes/replaces a link. Preserve the existing lifetime checks at
handoff and acceptance.

#### Fresh successor preparation, without repeating native acquisition

B's next released private package uses new names:
`prepare-acceptance-05b-inputs.sh`, `preparation-05b-inputs.started`,
`preparation-05b-inputs.json`, prefixed 05b verification/root/CW logs and
`acceptance-05b-retained-inputs/{native-source,codex-web-source}`. Refuse any
existing fresh output; never overwrite/rerun `preparation-05-*`. Identify it as
preparation 05b for the still-unrun acceptance A5, with the exact failed 05 receipt
as predecessor. No failed receipt is changed to PASS.

First verify all prior evidence/final heads/review plus the hashes above. Then
revalidate the currently local native source's exact NAR/hash/size/CA/signature,
models/Cargo hashes and schema requirement using the established offline,
no-substitute/no-build checks. If invalid, missing, changed or unverifiable,
stop: no native source copy, fetch, restore or fallback is authorized in 05b.
Record `acquisitionCalls.native=0` for 05b and reference the prior native 1 receipt;
do not describe fresh native acquisition as having succeeded. Root/reprove this
verified source once using the corrected proof. Only then proceed to the one
still-unrun CW fetch/verification/root proof. CW calls are at most 1 in 05b, with
the existing finite timeout and `download-attempts=1`; any failure stops.

Only after both roots pass may B create the still-absent A5 acceptance/build
drivers and preparation receipt. Bind the successful 05b input receipt/driver,
failed 05 predecessor and reused native acquisition evidence, all exact inputs,
root chains, final source/review hashes and unchanged acceptance body. A5 rechecks
both retained chains and content offline before native execution; it never
reacquires. The final-build gate requires this exact preparation and complete A5
PASS/joined/no-retry result. Neither failed 05 input receipt nor source acquisition
alone opens that gate.

On a 05b failure, save a fresh finite stage/detail/numeric status with `retry=false`,
join owned handles and stop before A5/native execution. Cleanup is restricted to
the two requested links and their precisely derived auto links created by 05b:
prove absence beforehand, creation provenance and unchanged lstat/target before
unlinking. Remove an owned auto link before its requested link when permissions
allow, after all users/handles are joined; never delete a store object. A daemon
owned auto link may not be unlinkable by B. In that case remove only the owned
requested link, report the exact dangling auto link, and leave its ordinary stale
cleanup to Nix; do not elevate privileges or launch GC to remove it. Changed or
unproved ownership means leave the link and report it. Do not remove any 05/A1–A4
root or unrelated root in this package. Successful 05b roots retain the previously
defined handoff/acceptance/final-build-gate lifetime under lead ownership.

Normalized checks are limited to 05b naming/predecessor binding, zero new native
acquisition, corrected root proof and its cleanup, and A5 binding to the new input
receipt. Preserve every A4 inner selector/order/env/compiler/namespace/timeout/
teardown contract and product review. Extend the existing non-native stub with
actual `LINK -> SOURCE` output, multiple lines emitted before matching, missing
or wrong auto/requested links, wrong target, and refusal before CW/A5 when native
reuse fails. Assert one native registration, native acquisition 0 and CW at most 1;
no real test root or source acquisition belongs to these stubs. No product suite,
new framework or native smoke test is needed to validate this private glue.

### A5 preparation 05c: fresh acquisition followed immediately by retention

Status: sufficient private-harness addendum under the lead's explicit successor
scope. It authorizes B's next bounded 05c package to acquire the exact native
source once; architect has changed only this design. No driver, acquisition,
root, test, build, native/live operation or product change was performed.

The saved `preparation-05b-inputs.json` SHA-256
`65102fb88bac5378814ba9ac25d56ad80fa1512053d938db2a5a3cbe203085f6` confirms
finite failure at `native_source_identity`, detail
`native_source_offline_revalidation_failed`, exit 1, `retry=false`, with native
acquisition 0/registration 0/CW acquisition 0. Its verification log SHA-256
`1b41e892af822f8d075099de8c94f2a01d0b52156f72cbeb4561801495af273f` contains
only the invalid native-source path error. Its preparation driver SHA-256 is
`d942453b8df5938f9691a1efe036142b89ec889517f1a92e4fe0295d14360bac`.
Lead reports the source was GC'd after failed 05 removed its attempted link;
the absent-source check is decisive for this successor. All handles are joined,
05b links are cleaned/empty, and acceptance A5/native/build work never started.
Do not treat the earlier successful acquisition as a currently reusable input.

Preserve failed 05 result SHA-256
`d0bcef38a61a8b383c64ab4919831037bfb4d7b9010164242c92fc81308b2878`, its
driver/acquisition/verification evidence, all 05b files and A1–A4 unchanged.
This explicitly authorized successor follows an independently recorded failure;
it is not a loop, an automatic retry, a rewritten receipt or a PASS for 05/05b.

Use fresh `prepare-acceptance-05c-inputs.sh`,
`preparation-05c-inputs.started`, `preparation-05c-inputs.json`, prefixed 05c
acquisition/verification/root/CW logs and
`acceptance-05c-retained-inputs/{native-source,codex-web-source}`. Bind both exact
predecessor result hashes, the 05b driver/log hashes above and the existing frozen
final heads/trees/review/A1–A4 guards. Refuse existing fresh artifacts, including
dangling links; do not resume or overwrite 05/05b. Acceptance remains attempt 5,
with preparation identifier 05c and actual fresh per-stage counters/status/timing.

The complete owned preparation sequence is:

1. Claim the fresh preparation once and pass the existing prior-evidence,
   final-source/review/lock and owned-path guards.
2. Invoke exactly one fresh native-source `nix copy --from
   https://cache.numtide.com` for
   `/nix/store/873hsdrxic58r208ycgmimq660sqfpba-source`, with the exact key,
   NAR `sha256-JkvW9yFohZqonbZNXoyEdsf7Sg1fEH7s1EmZZTN+l90=`, size 112330528,
   CA, signature and content identities already frozen in section 8804.
   Preserve max-jobs 0, empty builders, fallback false, IFD false, require-sigs
   true, the exact Numtide key, `download-attempts=1`, and 180s TERM/5s KILL.
   Record this acquisition as new 05c evidence; never reuse an old acquisition
   log or call it offline reuse. There is no alternate cache/source/build.
3. Immediately verify the complete registered signature/metadata and NAR/content
   identities, then invoke native root registration **once**, followed by the
   corrected requested-link/auto-link/full `LINK -> STORE_PATH` proof from
   section 9155. Preserve 30s TERM/5s KILL for registration and root query, with
   complete-output capture before matching. Copy, verification, registration
   and proof stay in the same owned run, with no handoff, user wait, unrelated
   check, cleanup or preparation exit between them. The only intervening work
   is necessary identity verification and immediate evidence recording. If any
   step fails or the source disappears before rooting, stop without another copy
   or registration. No claim of atomic protection before root proof is made.
4. Only after native identity and retention pass, perform the still-unrun single
   exact CW acquisition/root/verification sequence from the preceding addenda,
   using the fresh 05c root and corrected proof. Keep CW 7e797e/tree 9970, locked
   NAR/expected 4w8 outPath/catalog bytes/mode and every existing fetch option,
   deadline and refusal unchanged. Do not reacquire on a failed root proof.
5. Only after **both** inputs and registered roots pass may B create the
   still-absent A5 acceptance/build drivers and preparation receipt. Keep both
   05c roots alive across handoff, acceptance and final-build-gate consumption.
   A5 execution revalidates the 05c receipt, both chains and exact bytes offline;
   it never acquires an input.

Counters reflect actual calls: native acquisition is exactly 1 once that stage is
reached, native registration at most 1, CW acquisition at most 1. A successful 05c
preparation requires 1 native acquisition, 1 native registration and 1 CW acquisition
with both root proofs. A guard/earlier failure honestly retains zero for unrun
stages. Keep the prior 05 native 1 and 05b native 0 counters in their own immutable
receipts; do not merge them into 05c or reset failed evidence.

Finite stages are `native_source_acquisition`, `native_source_identity`,
`native_source_retention`, `cw_source_acquisition`, `cw_source_identity`,
`cw_catalog_identity`, `cw_source_retention` and `inputs_retained`, with the
existing finer root-proof detail where needed. First failure writes fresh
stage/detail/actual numeric status and `retry=false`, joins all owned handles,
leaves later stages/A5/native work unrun and never launches a successor itself.
Apply the exact owned requested/auto-link cleanup from section 9155 only to 05c
links after terminal failure and joined handles; preserve store objects and all
older roots/evidence. Successful preparation must not clean its retained roots
on exit. Lead owns their terminal release under the established lifetime rule.

The A5/final-build gate binds the successful 05c receipt/driver and root proofs,
exact failed 05/05b predecessors, new native acquisition evidence, all final
source/review/native/catalog identities and the unchanged complete A5 acceptance
result. Source acquisition or an input-preparation PASS alone never opens the
build gate. No final build proceeds without exact A5 PASS, joined teardown and
no automatic retry. No deployment, merge or lifecycle permission is added.

Normalized changes are only 05c names/predecessor binding, replacement of 05b's
reuse-only native step by the explicitly authorized one acquisition, immediate
verify/register/prove ordering and binding A5 to successful 05c. Reuse corrected
root-proof checks; extend only the non-native stub to assert one native copy,
verification then one registration/proof before CW, no handoff/cleanup between
them, and zero later calls after any failure. No real store root/source operation
is needed for those stubs. Preserve all A4 acceptance-body selectors/order/env/
compiler/namespace/timeouts/cleanup/teardown and all product/source review;
there is no new product review gate unless product bytes actually change.

## A6 private fixture temporary root: Linux Unix-socket path bound

Status: sufficient source-only failure-remediation brief for B's next private
harness package. No product edits, driver preparation, temporary directory/root
creation, acquisition, test/build/native/live operation or retry was performed
by architect. Existing product/source review and final composition stay frozen.
Lead retains preparation/execution/build release; this records the complete delta.

### Preserved A5 failure and deterministic cause

In `codex-update-0174/post-review-preparation/`, preserve A5 driver SHA-256
`259c1ccd9f4c153e0852d85f1203af6527256dad86c23e961f671b5c8113b467`, precondition
SHA-256 `b5b39ac25a35bcfbeea24ec56a258857e1f803ff8b802dd24fd8c39ee749b39c`
(`acceptance_body`, exit 1, `retry=false`) and runner-log SHA-256
`c383c438850a3fff156213bccaed935cf55423cd87247fa10ff497f1d9f4b297`.
The exact state-upgrade failure log SHA-256 is
`3d93a79e974a79d086724434691ea644384cc5ff104acfe94c9aa9f9eb27dd52`.
It records `TestNativeWorkspaceReportingStateUpgrade` failing after 8.18s with
WebSocket `dial unix .../app.sock: connect: invalid argument`. Naming and
maintenance selectors did not run. Lead reports all handles joined/no survivors.

The following A5 passes remain evidence for their actual scope, without implying
a complete acceptance result:

| Passed log | SHA-256 |
| --- | --- |
| `native_no_build_preflight.log` | `7f60b2ed7eb33df9b7046acf3bd16127da69c1313b9a1257580f69f866f4c87e` |
| `package_copy_startup_closure.log` | `1511287753c6f6c001e464612e74cb930eede5abf9b9f5936ddd87f6fedd781a` |
| `cw_namespace_ownership.log` | `6921e3329672456ed50c68575569652f4ed71e09a46261072b5680677050c00c` |
| `cw_prompted_0174.log` (Go PASS 13.093s) | `e83982c562aaf396f4b446dde159542ec71811306c1848657aa222780a7e5b11` |

The generated A5 inner body inherits the original driver's `$RUN_ROOT/tmp`
export, with `RUN_ROOT=$PREP/acceptance-05-inner-runtime`. This `TMPDIR` is 150
ASCII bytes. `DW_STATE` runs through `nix develop`; Nix 2.34.9
`src/nix/develop.cc:376–380` runs `mktemp -d -t nix-shell.XXXXXX` and exports
`TMPDIR`/`TMP`/`TEMP`/`TEMPDIR` to that directory before the command. The observed
`/nix-shell.3iBCSV` adds 17 bytes, yielding a 167-byte fixture temp base.

The exact saved state-shell derivation names Go 1.26.6
`/nix/store/3yh8g6m3balbhzxsx77jlyyx443bxqii-go-1.26.6`; its installed source
was read directly, without running Go. `testing/testing.go:1431–1484` uses
`os.MkdirTemp(os.Getenv("GOTMPDIR"), sanitizedTestName)` and then `/001` for the
first `t.TempDir`. Empty GOTMPDIR falls through `os.MkdirTemp` to `os.TempDir`,
whose Unix implementation uses TMPDIR. `os/tempfile.go:22–24` formats a uint32
random suffix in decimal, at most 10 digits. The 40-byte test name plus this
suffix and `/001/app.sock` adds 64 bytes.

DW 21ff `portal/cmd/workspace-portal/team_reporting_native_integration_test.go:234`
uses that `t.TempDir`; line 323 appends `app.sock`. The failed log's complete
pathname measures **231 bytes**, exactly 150+17+64 and the worst case for this
specific first-directory construction (the actual random suffix has 10 digits).
The exact Go Linux/amd64 `RawSockaddrUnix.Path` is 108 bytes
(`syscall/ztypes_linux_amd64.go:170–172`). `SockaddrUnix.sockaddr` at
`syscall/syscall_linux.go:547–560` returns EINVAL for more than 108 bytes and
also for a 108-byte nonabstract pathname, which needs a terminating NUL. Thus the
usable pathname maximum is 107 bytes. This path exceeds it by 124 bytes and
necessarily fails in Go's address construction before a connect syscall.

This proves the private temp-path defect without a native reproduction. It does
not establish a native startup, state migration or provider protocol defect;
socket existence would not make this overlong Go connect address valid.

### Smallest correction and complete path budget

Allocate one short, real, private temporary directory only for the two affected
DW Go invocations. In the future inner driver, immediately before the state-upgrade
step, use the system `mktemp -d -- /tmp/dwa6.XXXXXXXX` under umask 077. The returned
root has exactly 18 ASCII bytes. Require `/tmp` to be a real canonical directory,
the result to be a fresh nonsymlink directory directly beneath it, owned by the
executing UID, mode 0700, with canonical path equal to the returned literal path.
Record path/device/inode/UID/mode in A6 private evidence. Do not use a fixed
directory, symlink alias to the long preparation tree, shared existing directory,
alternate parent or shortened socket name. Allocation or ownership mismatch stops.

Pass the root as a quoted extra argument to **DW_STATE and DW_NAMING only**.
Use the fourth positional argument of DW_STATE and the second of DW_NAMING;
preserve all existing argument positions. The inner parent owns it as
`A6_FIXTURE_TMP`; neither wrapper allocates a replacement directory.
Inside each existing `bash -c` command, after `nix develop` has set up its shell,
verify that exact root and export `TMPDIR` and `GOTMPDIR` to it immediately before
the unchanged `exec go test`. GOTMPDIR matters for this exact Go version; changing
only the outer TMPDIR is insufficient because Nix adds its own nested directory.
Both variables stay scoped to those command processes and their disposable
fixture/compiler children. Do not change global harness HOME/XDG directories,
product CODEX_HOME, live state/receipts, provider settings, source roots or caches.
The fixture's home/state/receipts remain its own disposable descendants of
`t.TempDir`; no production data is copied into the short root.

Use the same short root for the two sequential invocations, with the original
Go per-test unique directories and cleanup. The naming selector is also affected:
`naming_runtime_integration_test.go:749–752` listens on
`t.TempDir()/http.sock`; `TestManagedNamingStartupArguments:1721` passes a
`t.TempDir` runtime parent to `startNamingRuntime`, which creates
`runtime/naming-<uint32>/app.sock`. Avoid fixing only the first known failure.

| Exact selected fixture path | A5 inherited base, worst bytes | Short root, worst bytes |
| --- | ---: | ---: |
| State upgrade: `TestNativeWorkspaceReportingStateUpgrade<10 digits>/001/app.sock` | 231 (observed) | 82 |
| Naming HTTP: `TestManagedSmokeHTTPContext<10 digits>/001/http.sock` | 219 | 70 |
| Naming startup: `TestManagedNamingStartupArguments<10 digits>/001/runtime/naming-<10 digits>/app.sock` | 250 | 101 |

These are byte counts including separators and the actual selected test names;
they do not rely on an average random suffix or a general test-name assumption.
All corrected paths fit the 107-byte limit; the longest leaves 6 bytes before that
limit. Record/check this arithmetic and the effective short variable values before
launching either Go command. Refuse an unexpected longer root or changed source
shape rather than silently accepting a new path budget.
Setting only the outer TMPDIR would leave Nix's17-byte suffix and make the
selected naming-startup path118 bytes, still invalid; the post-Nix override is
part of the correction, not an optional placement choice.

Keep CW namespace/prompted wrappers unchanged. Maintenance's native case already
uses `os.MkdirTemp("/tmp", "wmn-")` in
`maintenance_native_integration_test.go:68`, giving at most 28 bytes for its
`app.sock`; its queue selector is an in-memory check. Its temp policy and wrapper
therefore stay unchanged. No general temp-directory framework or product fixture
edit is justified.

### Ownership, rerun scope and final gate

The A6 inner parent owns the exact allocated directory and its cleanup, extending
the existing trap only for this one path. Track ownership immediately after
allocation so intermediate errors are covered. On success, failure, cancellation
or timeout, preserve the original numeric exit and cancellation semantics, stop
and join all owned fixture processes, then remove only that still-owned directory
and its contents. Check its recorded nonsymlink/device/inode/UID identity before
recursive removal. If ownership or joining is uncertain, preserve it, record a
finite cleanup failure and do not claim `allHandlesJoined`/complete PASS. Never
remove `/tmp`, another matching-prefix directory or any retained 05c source root.
Keep fixture defers, native stop/wait, synthetic services and existing bootstrap
cleanup unchanged. The short root never substitutes for the retained source roots.

Preserve and revalidate both existing 05c roots offline; **no source acquisition or
replacement retained-input root** is part of A6. Keep A5's existing no-substitute
bootstrap root registrations and their cleanup unchanged; they supplement the
retained 05c roots and do not replace them. Freeze 05c input receipt SHA-256
`6ac0de8f507dc46fc5614850a203b2b1df0ca44632fe87d2486801022e8bbe12`, native
root-proof SHA-256
`62ec41ffda39c129fd9015b951ac6c3ae7352a4d9bc48e153e4df0a5715ce3be`, and CW
root-proof SHA-256
`137105f01145ec72dac8a52bfa68cc0b00e61993d96991f090b3a634989638fc`.
Preserve A5 preparation receipt SHA-256
`7882ac73e63c41db02a44cf76bc2a93409bc03bae969de6258e7d7e76f80f734`, all
failed 05/05b and successful 05c artifacts, existing final heads/review, exact source,
native versions/digests and immutable catalog. Missing or changed inputs refuse.

Choose a **full fresh A6 stop-first sequence**, in the same seven-step order:
native preflight; package/copy/startup; CW namespace; prompted0174; DW state upgrade;
DW naming; DW maintenance. A5's partial passes are retained evidence, but no
validated partial-result gate exists for continuing its discarded runtime. Do not
splice A5 passes into a complete A6 result or resume inside the state fixture.
Keep every selector, build tag, count 1, model/native/input/compiler binding and
timeout unchanged (state 360s, naming 120s, maintenance 600s, CW 180s).

B's future private package is `run-long-acceptance-06.sh`,
`preparation-receipt-06.json` and `run-final-builds-06.sh`, with fresh
`acceptance-06.*`/`acceptance-06-*` evidence, short-root ownership/cleanup receipt
and the unchanged successful 05c retained-input dependency. No A5 output is edited
or reused as a fresh result. Normalized deltas are fresh attempt/evidence names,
exact predecessor guards, the single short-root lifecycle and scoped TMPDIR/
GOTMPDIR arguments/exports in the two DW wrappers. No selector or test assertion
changes, timeout increase, source/cache acquisition or product modification.

Preparation checks are syntax/normalized-diff inspection and the smallest
non-native stub of post-Nix env scoping, worst-case path arithmetic and cleanup
ownership/order on failure. Reuse unchanged input/root/catalog/compiler checks;
do not start a native/socket smoke run during preparation. Root registration,
source materialization and real native tests are not needed to validate this glue.

On any later released A6 failure, stop at the exact stage, join/clean owned
resources, preserve fresh logs/status with `retry=false`, mark later selectors
unrun and do not retry or build. The paired final-build gate must require this
exact A6 driver/complete result, all seven selectors PASS, successful owned
cleanup/join and exact final reviewed identities/retained-input proof. A5 partial
PASS or an A6 preparation receipt cannot open it. This harness correction adds
no product review gate, deployment approval, merge or lifecycle authority.

## A6 missing-rollout diagnosis: materialize every predecessor before receipt setup

Status: sufficient bounded fixture-correction brief for implementer1 (B), subject
to lead release of implementation and subsequent acceptance execution. Architect
performed source/evidence reads and this design update only. No product edit,
test, driver preparation, acquisition, root operation, native/live call or retry.
The defect is in predecessor construction under **0.172**, before the upgrade.
No 0.172-to-0.174 persisted-state compatibility result can be inferred from A6.

### Frozen evidence and source boundary

Preserve all A1–A6 and 05/05b/05c artifacts. A6 evidence is under
`codex-update-0174/post-review-preparation/`:

| Artifact | SHA-256 |
| --- | --- |
| `run-long-acceptance-06.sh` | `784d7f5b974f65f4b370ec45873e39f085cc10092bf85f3221b3e654ea3b50c9` |
| `preparation-receipt-06.json` | `106ee83825718e72d1d162ef7da134fa6840be4f6a2ee3cc6c0839298fb29625` |
| `acceptance-06-precondition.json` | `3c225ffc3a63546c3fd98ac0f34c4cc1ab7590552cf9a3d82f191c997fd4d465` |
| `acceptance-06-runner.log` | `19d266f86e9832a834a39eb2017c6982a35e5170e256898518c06bb8a740386d` |
| `acceptance-06-logs/dw_state_upgrade_0172_0174.log` | `f97a4cdfb2082ffb83747b39c3d0865beb7dcb6a7147674b6f66ead7e4e40efe` |

The last log records a 7.76s failure at fixture line499: `message was not sent`,
RPC -32600, missing rollout for the newly created synthetic thread. The raw
thread identifier need not be copied here. A5's `3d93a79e...` state log is the
earlier Unix-socket failure and is not A6 evidence. A6 stopped first with
`acceptance_body`, exit1, `retry=false`; no complete result exists. Naming,
maintenance and final builds remain unrun. Lead reports all handles joined and
the short temporary root cleaned.

Source references below are frozen to DW
`21ff4df2d54171265927af4a73280fe1112e4981` (tree
`4e7d9a8e97c8e10d45dcc75b65d0f5d075cb5cd8`) and CW
`7e797e43385f36d7053a12d2d3b6c597f6baf4ec` (tree
`9970b84d9780127faabdebc8d9024b6c2f8fab32`). DW's owning file is
`portal/cmd/workspace-portal/team_reporting_native_integration_test.go`.

- Lines231–232 bind both actual native hashes/versions. Line386 starts only
  `previousNative` (0.172). The first 0.174 start is line590, after all
  predecessor, receipt and held-queue setup.
- `newPredecessor`, lines477–496, creates a project and fresh thread and then
  immediately calls ordinary `client.Send` at line489. The three calls at
  lines499–501 share this order. A6 fails on the first, `member-zero`.
- CW `codex/client.go:3729–3772`, `StartThreadWithSettings`, issues only
  `thread/start` and checks returned thread/cwd/project identity. It neither
  submits an initial turn nor guarantees a durable rollout.
- CW `SendWithOptions` at lines5443–5495 reconciles any existing attempt, then
  requires `resumeThreadWithPolicy` at line5479 before active-turn discovery and
  a new receipt-bearing submission. `resumeApplyingExecutionPolicy:4741–4754`
  issues `thread/resume`. The missing-rollout refusal is consistent with this
  mandatory resume-before-first-turn ordering. A6 did not retain an RPC trace
  distinguishing the individual read/resume response; do not claim one did.
  The source-proved setup error is depending on a persistent predecessor before
  any first-turn/materialization step has established it.

There is no accepted predecessor receipt or upgraded state to migrate at this
failure point. Do not repair this by changing CW Send/resume policy, native
rollout rules, receipt reconciliation, schema or runtime state. No additional
live discriminator is required to correct this fixture precondition.

### One shared fixture correction, including the held predecessor

Keep the existing project/thread/settings identities and all three receipt texts
and client message IDs. In `newPredecessor`, between successful thread creation
and ordinary `Send`, seed one distinct deterministic bootstrap user message on
that exact thread using the **existing direct `turn/start` seed path** at
lines411–418. Use one bootstrap text per label, different from the subsequent
receipt-bearing text and containing no `send-report` token. The existing private
synthetic backend (lines272–313) returns its ordinary deterministic answer for
these messages; no real provider or host report is introduced.

The complete sequence for each of `member-zero`, `member-one` and `held` is:

1. Create its project and start its thread with the unchanged saved settings.
2. Submit exactly one bootstrap `turn/start`, with the existing gpt-5.5/low
   parameters, on the just-created loaded thread. Reuse the context-bounded idle
   wait. Do not call ordinary Send, resume, watch or an extra thread start first.
3. Before receipt-bearing Send, positively establish the persisted bootstrap:
   `HistoryMaterialized(ctx,id,cwd)` must return true without error, and the
   existing history read must contain that bootstrap exactly once. An absent
   rollout/empty history is not success even if an idle check returns nil. Stop
   on failure; no retry of the bootstrap or sleep intended to mask persistence.
4. Call the original `Send` with the original distinct text and client ID, wait
   idle, and retain its actual receipt. Require a nonempty TurnID, exact client
   ID, no queue receipt and no steering. Retain the existing settings, project,
   collaboration mode, history and exact `ReconcileSend` checks. Check both the
   bootstrap and receipt-bearing user message exactly once when validating the
   predecessor later; never manufacture a receipt or reuse bootstrap text as
   the receipt message.

This uses the fixture's already established first-turn operation. Do not swap in
`EnsureInitialMessage` casually: CW's fresh-thread branch additionally requires
`ThreadSourceKinds`, while this fixture's `newClient:333–338` leaves that list
empty. Its durable first-submission grant also belongs to its caller. Adding a
new source-admission configuration solely for this fixture is unnecessary.
The explicit positive materialization barrier above does not rely on the
unmaterialized false-result branch or relax its validation.

Extract only the small common predecessor-construction/seed operation into
unexported test helpers so the non-native regression invokes the **same code**
as the native fixture. Keep concrete `*codex.Client`, existing settings and
context inputs; return setup errors with finite label/stage context. No public
interface, production helper, mock framework or broad fixture refactor. The
native fixture remains the owner of process start/stop, reporting and upgrade.
Use the existing synthetic seed path for later report turns unchanged.

### Related setup and observation paths checked as one batch

The shared correction covers all three predecessor constructors before any
upgrade. Preserve their distinct projects, histories and receipt identities.
The held thread is materialized and its real receipt established **before**
unsubscribe; then retain lines506–549 exactly in meaning: wait until it is no
longer loaded, append the same two queued requests once, and verify exact entry
IDs/text/client IDs/order plus absence from loaded threads. Never resume it to
make an observation pass.

The later `requirePredecessor` calls at lines591,648,668 and725 do not contain
an implicit resume in the inspected client path: direct `thread/read`,
`ReadProject`, `ReadThreadSettings` (`client.go:4119–4159`) and `ReadThread`
(`4328–4392`, no HistoryReader configured) read metadata/history. Accepted
`ReconcileSend` returns the persisted exact receipt (`5392–5401`) without native
submission. `QueueWithPolicy:4852` explicitly never loads a cold thread; the
fixture's zero policy introduces no settings update. No second loading defect is
proved here. Preserve `requireHeldQueue` immediately after those checks so native
nonloading and queue persistence remain acceptance assertions.

Only the two warm member IDs enter later explicit resume/report loops. The fresh
0.174 thread already uses direct seed at lines682–710, and the fork has persisted
parent history before `ForkThread`; do not add redundant bootstrap messages to
either. Keep fork ancestry/history/settings checks and the old-reader full
disposable home/receipt snapshot at lines731–758. The old-reader observation
still proves readability only, not downgrade write safety. Do not broaden its
scope or reopen the upgraded writer's home with the old binary.

### Focused non-native regression and source/review ownership

B owns one additive **DW test-source** package on 21ff. Allowed substantive
paths are the existing native fixture and, if separation is useful,
`portal/cmd/workspace-portal/team_reporting_predecessor_test.go` with the same
`live_switch_integration` build tag. Reuse the existing
`threadCommandAppServer`, handshake and object helpers from `main_test.go:249–346`.
They supply a short private Unix socket, real CW transport and joined cleanup.
No binary invocation or production portal process belongs in this quick check.

Add one focused `TestNativeReportingPredecessorSetup` with bounded cases:

- A faithful fake App Server starts all three threads without a rollout and
  refuses resume while unmaterialized with RPC -32600. Only the bootstrap
  turn creates its synthetic rollout/history. Exercise the common constructor
  through the real pinned client and private submission database; require the
  bootstrap-before-resume order, exactly one bootstrap and one receipt turn per
  thread, distinct identities and genuine client-persisted accepted receipts.
  The old constructor must fail this model. Do not preseed the rollout, edit
  the receipt database or replace Send with a stub returning a receipt.
- Close/recreate the client against the same private receipt store and run the
  predecessor read/reconcile checks. Require unchanged receipts/history and no
  additional turn/start. Model the held thread after unsubscribe and its two
  queued entries; reject any held-thread resume/watch/start during observation
  and require exact queue order and continued unloaded state. This checks caller
  request behavior; only the later native fixture proves native persistence.
- Bootstrap RPC failure, a claimed idle thread with missing persisted bootstrap,
  and cancellation must stop before the receipt Send/queue/upgrade step, with
  no second bootstrap. Cover these using the same setup helper, not a copied
  algorithm. Keep existing uncertainty/error identities intact.

In DW's declared Nix environment, from `portal/`, the focused command is:

```sh
go test -mod=readonly -tags live_switch_integration ./cmd/workspace-portal \
  -run '^TestNativeReportingPredecessorSetup$' -count=1 -timeout=60s
```

This selector compiles the changed native fixture but does not execute it or
require LIVE_SWITCH binaries. Expected execution is seconds; stop on its first
failed case/check and return the exact setup stage. No browser, broad Go suite,
native smoke run or additional upstream conformance campaign is needed for this
test-only change. Record the command, final head, checks and no-migration result.

Production runtime/CW behavior bytes need no change. **Tracked DW test bytes do
change**, so prior all-four review does not cover this correction: commit with
normal hooks/SSH publication after quick checks, then mandatory affected final
review of the complete final source/history before another native run. B supplies
the exact test diff, old constructor failure mechanism and focused evidence;
lead owns review invocation. Reuse unchanged review evidence only at its literal
scope. No pin/vendor/catalog/native change is needed inside DW. If downstream
configuration/workspace pins freeze the old DW head, mechanically compose the
published successor through the existing declared input paths and bind the new
heads in the final packet/driver, preserving CW7e79 and all unrelated inputs.

Keep the durable explanation next to the test's bootstrap ordering and in this
session record. The existing package guide's state-upgrade contract remains
correct; no product-reference/KB or migration documentation expansion is needed.
No schema, protocol, settings, receipt format or persisted-state migration changes.

### Next acceptance and finite stop

After the corrected source passes quick checks and final review, B prepares a
fresh **A7** package only on lead release, retaining A6 byte-for-byte. Use fresh
`run-long-acceptance-07.sh`, `preparation-receipt-07.json`,
`acceptance-07-logs/`, `acceptance-07-precondition.json`, runner/result evidence
and paired `run-final-builds-07.sh`. Bind the exact new final heads/trees/review;
do not merely replace a filename or accept 21ff's review for changed tests.

Retain both verified05c source roots and their original receipt/proofs from the
preceding A6 design. Offline-revalidate those exact roots, source/catalog hashes
and native identities. **No reacquisition or replacement root** is in this
package; invalid/missing inputs stop finitely. Preserve A6's short owned temp
root design, post-Nix scoped TMPDIR/GOTMPDIR, complete socket path budget,
namespace/compiler/catalog binding, cancellation and join/cleanup contracts.

A7 runs the full unchanged seven-selector stop-first order once: native
preflight; package/copy/startup; CW namespace; prompted0174; corrected DW state
upgrade; naming; maintenance. Retain A6's first four passes as historical
evidence; they establish those stages at their exact inputs, not a complete
successor result. There is no retained live fixture state or reviewed partial
result gate for resuming at line499. Keep native hashes, selectors, count1,
timeouts and every nonfixture acceptance assertion unchanged.

The state fixture must now establish **all three complete 0.172 predecessors**,
accepted receipts and the cold two-entry queue before it starts 0.174; then all
existing upgrade/reconnect/restart/fork/reporting/queue/old-reader assertions must
pass. No ignore/skip/retry can replace them. On the first failure, join owned
handles, clean only owned temporary state, preserve fresh finite stage/error
evidence with `retry=false`, mark later selectors unrun and stop. If materialized
predecessors still fail, return that newly reached boundary to the lead rather
than silently extending this fixture correction into product changes.

Final builds remain gated on the exact new reviewed composition, all seven
selectors PASS and successful teardown/retained-input proof. No A6 partial pass,
non-native fixture pass or prepared driver opens the gate. Deployment, native
cutover, system/profile selection, merge/default integration and lifecycle remain
separate authorizations. Preserve the running selection, operator/provider/UI
repairs, settings, claims, journals and helper/native continuity; this diagnosis
is neither a CPU fix nor approval to alter live state.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## A7 restart-ownership probe: tolerate vanished discovery candidates, require live witnesses

Status: sufficient source-only diagnosis and bounded **test-only DW correction**
for B, pending lead release. No native/test/build reproduction, product edit,
driver preparation, live/provider action, retry or retained-root operation was
performed. Reused the applicable update/documentation/verification procedures;
checked the current same-session design and implementation owners. This section
does not authorize an acceptance rerun or deployment.

### Evidence and conclusion

The immutable A7 packet is under
`codex-update-0174/post-review-preparation/`:

| Artifact | SHA-256 |
| --- | --- |
| `run-long-acceptance-07.sh` | `b6ffa7f48ffccef9e086db6f24d3e3e9f4186dcb4b472f700ae14459f832310d` |
| `preparation-receipt-07.json` | `2a8132e6673f42b8808135a5752f949f585cc4bba3a8b7b89a720bbe7239067a` |
| `acceptance-07-precondition.json` | `20120e1cbbcc864875a842c0287983effbdc017ec95b32b645df5898ebd6e0f7` |
| `acceptance-07-runner.log` | `5325a6dfe3757edb8480b69ce920dfff9683abec99b8466cf6f2865e7f87b842` |
| `acceptance-07-logs/dw_state_upgrade_0172_0174.log` | `aef5969c0a0ae8eab152ef057e245f6d8e86f5e1b5621a2af8ba4fc59ae7e4c2` |
| `acceptance-07-logs/a7-fixture-temp.json` | `63064d2cbc5c8b0dc4033c5a1e9dfa7678b3d4f1576f7409486d63518a795e50` |

Exact inspected DW is `3ca8c2d6477e55e851af258a4218dd6e36ec097b`, tree
`a9aeedc59fbffe9dda8869351b399e8d0ab6ac82`, parent21ff; CW remains
`7e797e43385f36d7053a12d2d3b6c597f6baf4ec`, tree9970. A7 configuration/workspace
heads are `2731e7d5688a2e7b94ba8bb3ca28f5f8f122253c` and
`5fe8cad672884b40d267c2f6e9e9b124ca7282e2`. Preserve their input graphs and all
A1–A7/05c evidence and roots.

A7 passed the first four selectors. The state fixture passed the repaired
predecessor setup and reached its first ownership assertion at
`portal/cmd/workspace-portal/team_reporting_native_integration_test.go:616`,
after starting 0.174 at line563, reading saved predecessors/held queue,
resuming both warm members, and checking two actual synthetic host reports at
line603. It failed after74.52s. Later reconnect/restart/fork/old-reader portions,
naming, maintenance and final builds are not proved by this run. The temporary
root receipt reports cleaned; lead reports no survivors. No complete result exists.

The failing call stack is **before** the production restart assertion:

- `test/fixtures/native_reporting_restart_guard.rb:24–29` enumerates status
  paths, reads PPid and collects child PIDs; ENOENT/ESRCH here are already skipped.
- Line30 then rereads each candidate's executable in a separate `select`, outside
  that rescue. `provider_process_binary`,
  `libexec/workspace-codex-providers.rb:444–445`, calls `File.realpath` on proc exe.
  A candidate whose PPid had matched no longer supplied a resolvable exe link.
  Neither guard `require_provider_restart_safe!` call at lines37/40 had executed.
- Proc enumeration is not a lifetime reservation. Exit/reaping, an exited child
  still present as a zombie, or an executable transition can invalidate the next
  read. A7 proves the missing proc executable observation and the incomplete
  discovery error boundary. It does **not** establish which child role vanished,
  its precise lifetime event, a missing expected reporting helper, native daemon
  death, or a provider restart defect. Do not label the unknown PID unrelated.

The smallest sufficient correction handles candidate discovery consistently and
then positively proves the required live witnesses. It does not need another
native diagnostic to decide that change. If a required witness is absent after
this correction, that is a new finite failure to report, not a reason to pass.

### Bounded batch of related sites and unchanged production behavior

The production ownership boundary is
`workspace-codex-providers.rb:387–424`: require positive systemd MainPID/cgroup,
include that PID, match the exact native executable, and validate every child
against its actual parent, executable, full argv, idle inventory and validated
launch marker or exact member policy. `workspace-host:2029–2059` owns reporting
argv/policy validation; `2164–2247` writes/loads the scoped launch marker. The
fixture must continue to invoke this real code. A supplied inventory or marker
does not establish that the matching process is alive.

Related reads were inspected together:

| Site in `workspace-codex-providers.rb` | Current failure semantics; disposition |
| --- | --- |
| parent426–428, argv430–434, exe444–446 | Read live proc data; absence raises. Keep unchanged for mandatory witnesses and production guards. |
| cgroup436–442 | Reads literal systemd group and descendants; races/errors cannot establish ownership. Keep existing literal-path regression. |
| worker532/566 with catches533/567 | Uncertain ownership becomes an activity/service-ownership blocker; no restart follows this failed proof. |
| apply695 with catch730 and recovery748–759 | Failure before daemon-stop preserves routing and follows existing terminal/state recovery. Do not convert it to permission to restart. |
| recovery771 with catch795–799 | Unverified restart ownership retains recovery-required and refuses. |
| readiness824–840 | Already handles EACCES/ENOENT within its existing deadline and still requires exact executable, socket and protocol health. No new polling or timeout change. |

There is no source-proved unsafe production acceptance or unhandled production
worker escape from this particular proc race. Product helpers must not start
skipping disappearing cgroup members or return true on ENOENT to fix a test.
No CW, runtime, native, provider or lifetime-management correction is justified.

### Smallest test correction and exact witness contract

Keep the guard's CLI wrapper and expose its small probe as an importable fixture
module under the same file, guarded against executing on `require`. Reuse host
`provider_process_parent/binary/arguments` as the test seam, plus an explicit
candidate-PID list supplied by the existing one-time proc glob. No new runtime
API, generic proc framework, persistent observer, process spawning or polling.

For each candidate, perform the complete parent/executable/argv observation
inside one narrow ENOENT/ESRCH rescue. Read parent again after the other fields;
discard candidates no longer parented to the expected daemon. Retain only
complete tuples. A vanished or zombie candidate contributes **no evidence** to
either role or to counts. Other errors, including EACCES, malformed status,
oversized argv and invalid marker, remain failures. Do not use `File.exist?`
followed by an unguarded read, cache a successful ownership decision, or rescue
StandardError as an empty successful result. No scan retry or replacement PID
search after required witnesses have been chosen.

Require at least one current reporting helper with exact package executable and
the exact `reporting_server_invocation` argv for this workspace/state/profile.
Also require at least one current **configured unrelated MCP helper**, rather
than treating any leftover PID as proof that the unrelated server survived.
The Go fixture already owns that command at lines316–317: its test binary and
`-test.run=^TestNativeReportingHelper$ -- team-mcp ...` argv. Pass the exact
constructed vector as one additional JSON argument to the Ruby guard at
lines604–609, reusing the same vector that generates the config. Preserve the
existing seven positional values and marker/reporting arguments. Do not derive
the unrelated identity from an arbitrary observed child or binary basename.

The native parent PID remains the exact Go-owned, unreaped `daemon.Process.Pid`;
require its current exact native executable. At each required-witness check,
require the same parent and full child tuples. Parent PID, package, workspace,
state-root/profile and launch argv checks stay literal. This is finite repeated
validation, not an atomic proc snapshot or a new start-time/PID-identity protocol.

Run the existing two production assertions with explicit fixture membership:

1. Positive: parent plus the proved reporting helpers; the real production guard
   must accept. This proves these actual helpers are recognized as owned/idle.
2. Negative: the same parent/reporting helpers plus the proved unrelated MCP
   helper(s); the real guard must raise its existing “additional or unproved
   processes” refusal. Acceptance is a test failure.

Revalidate the selected required tuples immediately before and after each guard
call, including after the expected negative refusal. A missing/changed parent,
reporting helper or unrelated helper now fails with a finite role/stage reason;
it is never skipped. In particular, ENOENT during these assertions cannot count
as the expected negative ownership refusal. Print success only after both
assertions and all required-witness revalidations pass. Do not replace required
witnesses with other newly discovered PIDs during the probe.

The fixture already supplies artificial cgroup membership. Using these exact
positive/negative witness sets instead of all incidental native children retains
that test boundary and avoids transient unclassified children becoming its
negative evidence. It does not claim an exhaustive real-cgroup inventory; the
production cgroup scanner and its tests remain separate and unchanged. Preserve
the two calls to this guard, the later actual native stop/start and all saved
state/report/queue/receipt assertions in the Go fixture. The guard itself must
still issue no restart or other provider effect.

### Files, quick regression, review and next stop

B owns one additive current-DW package in its assigned source window:

- `test/fixtures/native_reporting_restart_guard.rb`: callable test-only probe,
  consistent discovery error boundary, required witness validation and wrapper.
- `portal/cmd/workspace-portal/team_reporting_native_integration_test.go`:
  construct/pass the existing exact unrelated-helper vector; native behavior,
  selectors and timeouts unchanged.
- `test/workspace_host/native_reporting_restart_guard_test.rb`: nearest focused
  deterministic tests using the real probe and production host guard with
  in-memory proc observations. Register it in `test/workspace_host_test.rb` if
  required by the existing aggregate; no new check runner or shard.

The quick test injects deterministic observations through the existing host
methods; it need not spawn processes, read real proc data or race a child:

- An unrelated discovery candidate disappears at status, exe or argv (ENOENT
  and ESRCH), while exact required helper witnesses remain: both production
  assertions run and the probe succeeds. This must catch old line30's failure.
- No reporting witness, no exact unrelated witness, a dead native parent, a
  wrong parent/executable/argv, or a required witness disappearing/changing
  between discovery and either assertion: finite failure, never success.
- A disappearance after the expected negative exception is still failure;
  EACCES/malformed observations propagate; no rescan/retry masks either case.
- Positive owned helpers pass the actual guard; exact unrelated helper is
  rejected. Bad workspace/profile/state or malformed marker remains refused.
  Reuse existing provider tests for the unchanged broader registration matrix.

In DW's declared Nix environment, run the focused Ruby file and the nearest
existing provider ownership cases; syntax-check the guard. Use:

```sh
ruby -c test/fixtures/native_reporting_restart_guard.rb
ruby test/workspace_host/native_reporting_restart_guard_test.rb
ruby test/workspace_host/codex_provider_test.rb \
  -n '/test_(provider_cgroup_scan|provider_restart_refuses|idle_helpers_require|daemon_reporting_helpers_require)/'
```

From `portal/`, compile the changed tagged fixture and retain the prior setup
regression with the actual current selector (defined in
`team_reporting_predecessor_test.go:339`):

```sh
go test -mod=readonly -tags live_switch_integration ./cmd/workspace-portal \
  -run '^TestNativeReportingPredecessorSetup$' -count=1 -timeout=60s
```

No native invocation, broad suite, browser or live reproduction belongs in these
quick checks. They should take seconds aside from normal compilation. Stop on
first failure and return the exact failed assumption; do not broaden the fix.

This changes tracked **test bytes**, so mandatory affected final review must run
after the completed commit and quick PASS. Reuse unchanged historical review
only at literal scope; review this actual discovery/required-witness distinction,
negative control, no weakening of production guards, full history disposition
and no migrations. B publishes with ordinary hooks/SSH and supplies the packet;
lead owns review/acceptance. Preserve 3ca8's predecessor fix. Mechanically update
consumer pins only as needed to bind the new DW head, retaining exact CW7e79,
native, catalog, compiler, config and workspace composition contracts. No product
documentation/KB update is needed; put rationale beside the fixture and retain
the incident/evidence in this design record.

No new native attempt is released by this inquiry. After explicit lead execution
release and final source review, use a fresh A8 driver/evidence namespace and the
unchanged full seven-selector stop-first sequence. Preserve A7 and its partial
passes; do not resume its discarded state or splice a complete result from old
passes. Keep both retained05c roots/offline revalidation, A6 short-root bounds,
native hashes, immutable catalog, namespace/compiler inputs, original timeouts,
cleanup/join and final-build gating. No source acquisition or root replacement.

If the next released run lacks an exact live required witness, stop with
role/stage/errno and observed/missing counts (no raw command/environment dump),
preserve the failure and report the boundary. Do not wait/retry, silently classify
it as ordinary churn or change production lifetime behavior. If all selectors
pass, only the exact reviewed successor result plus complete teardown opens its
paired final-build gate. Deployment/native cutover and default integration remain
separate authorizations. Preserve selected runtime, operator fixes, claims,
settings, journals and A1–A7/05c recovery evidence.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## A8 predecessor history: wait for committed exact-turn evidence before upgrade

Status: sufficient bounded test-only correction brief for implementer1 (B),
pending lead release. Source and immutable evidence inspection plus this design
record only; no native reproduction, tests, builds, live/provider action,
acquisition, root operation, driver preparation or retry. Applicable procedures
and retained team ownership are unchanged. Production/CW behavior changes are
not justified. A8 failed during 0.172 setup; 0.174 never started.

### Frozen evidence and the missing synchronization boundary

A8 evidence under `codex-update-0174/post-review-preparation/` remains immutable:

| Artifact | SHA-256 |
| --- | --- |
| `run-long-acceptance-08.sh` | `8cdffabccd386729557ff634fd2a6b4cac3c2c42543ee2c3c44f94c1e929885f` |
| `acceptance-08-precondition.json` | `2bb5fc968f4746940e9e4446c861f30772249076c7f2998e14b5f671a08dfd33` |
| `acceptance-08-runner.log` | `977fd245866dad45ad58c4dd8c1a97fe294644970edb866dd4283993ca97fc19` |
| `acceptance-08-logs/dw_state_upgrade_0172_0174.log` | `054c84d62c76e94341fb1c286a078f68423ca8ac731e3129d4d18269ae49ac67` |
| `acceptance-08-logs/a8-fixture-temp.json` | `40daaac3b2c46ef35b1711e9c70399eb653ec7b4eeb1b0485c3447209be453e1` |

Inspected DW `71c585a2a068fd40eff8fe94e725e5de3417a89b`, tree
`63963af04812d29051c05350e66fec5d83817776`, parent3ca8; CW remains
`7e797e43385f36d7053a12d2d3b6c597f6baf4ec`. A8 consumer heads are config
`68bdb71540d38c1869e63a850f713ccbc2f76f71` and workspace
`bbf31bb37e83676a5c68020fbfc32320afc55415`. Preserve these, A1–A8/05c evidence
and retained roots. First four selectors passed; naming/maintenance/builds
remain unrun. Lead reports joined processes and cleaned short temp root.

DW `portal/cmd/workspace-portal/team_reporting_predecessor_test.go` SHA-256
`b2035ac672ce4fc15f62df1e1834d5dd88e8cbc1ecf862544c4b4a615fdd80fc`:

- `nativeReportingNewPredecessor:54–79` creates the distinct bootstrap, waits
  for generic idle and checks materialization/history.
- Lines84–95 call ordinary Send, wait generic idle, validate its nonsteered
  distinct receipt, then require both texts exactly once. A8 reached
  `receipt_history` and counted zero occurrences of the receipt text. The
  reported Go call site473 is the first shared constructor, member-zero.
- `team_reporting_native_integration_test.go:394–405` polls
  `RequireThreadIdle`, without binding its success to the new turn ID.
- CW `client.go:5583–5603` returns a genuine accepted receipt after successful
  turn/start and durable client `markSendAccepted`. It does not await native
  turn completion or history visibility. `RequireThreadTurnsIdle:4467–4496`
  accepts empty history or the latest listed terminal turn, including the
  earlier bootstrap. An accepted client attempt is resolved for
  `RequireSubmissionAttemptsResolved`; that is not native-history persistence.
- CW `ReadThread:4328–4389` reads metadata and the recent full turn page. It
  performs no completion wait and no application history cache is configured in
  this fixture. A missing new turn can therefore coexist with an accepted
  receipt and an idle check that observed the previous terminal turn.

The immutable log does not retain per-RPC turn snapshots; it cannot distinguish
the precise instant of admission, rollout writing and turn-index visibility.
It does prove that the fixture reached its history assertion without the
required new user message. The source proves that its accepted-receipt plus
unqualified-idle condition is insufficient. Correct that condition; do not
claim an observed native persistence bug or 0.174 incompatibility.

### Actual retained 0.172 source, not a 0.174 extrapolation

Read-only installed derivation inspection resolved the old assembled package
through `irk09ka1d4x22sa5f0sys2gjwc6vvzig-codex-package-0.172.0.drv`,
`n1k4gjjbv47j7nq3dvggavc1b5lki7pb-assemble-codex-package.drv`, then
`03gw19gvinqlczcfd6d96nq90hj48za0-codex-0.172.0.drv`. Its recorded source is
`/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source`; that existing source was
read in place, without materialization/evaluation/build. Its sole recorded patch,
`fd5xyi1y5j2hnhbr4cljhqp19cr9kxxj-daemon-nix-store.patch`, concerns daemon package
selection/retention, not these App Server/turn paths. Existing exact 0.172 binary
hash/version guards remain authoritative for execution.

Paths below are beneath that source's `codex-rs/`:

- `app-server/src/request_processors/turn_processor.rs:750–804` returns a
  started turn with **InProgress** status and no loaded items. It does not
  certify persisted user history. File SHA-256
  `995270ce9cfafe503f5a447a519f3e7c01b2b474226b16c2b499e08fa7425ab9`.
- `app-server/src/request_processors/thread_processor.rs:3470–3488,3602–3669`
  uses the paginated ThreadStore/list-turns path and separately hydrates full
  items. This read is not a wait for a newly returned receipt's turn.
- `core/src/tasks/mod.rs:1095–1124` emits terminal events and has a subsequent
  rollout flush for ordinary writers. A provider's SSE `response.completed`
  alone is not a native persistence barrier. The fixture's synthetic provider
  emits that response at Go line312; its HTTP handler cannot certify when
  native storage is committed. A8 does not prove that native emitted a terminal
  notification before persistence; no such notification trace was retained.
- There is a supported **post-flush notification** for this fixture:
  `app-server/src/request_processors/thread_read_state.rs:89–154` handles the
  terminal event, awaits `conversation.flush_rollout()`, then commits thread
  attention before notifying. A nonempty ordinary final answer with no active
  goal is eligible; these private project threads use the App Server's VSCode
  source (`app-server/src/lib.rs:466`), are non-ephemeral and have no goals.
  The synthetic final answer is the existing `report-fixture-complete`.
- `thread_lifecycle.rs:578–599` calls that publisher and broadcasts its
  `thread/readState/changed` notification before handling turn completion.
  File SHA-256
  `20af46cec30640ab7221c75bcf6d279dec48d29e3536e3d67259fd0fb5532cfb`.
  `bespoke_event_handling.rs:202–222` then clears the running status;
  `thread_status.rs:156–157,223–247` broadcasts the resulting idle status.
- `state/src/runtime/thread_read_state.rs:47–71` assigns a new opaque UUID
  revision to each distinct terminal turn even if first-unread stays the same.
  Revisions are **not ordered numbers**. `outgoing_message.rs:887–898,932–952`
  broadcasts these messages to initialized clients; no thread subscription is
  needed. The read-state event is experimental; CW initialization already asks
  for `experimentalApi:true` (`client.go:1058`).

The selected 0.174 source has the same publisher and status source bytes:
`thread_read_state.rs` SHA-256
`42ed0e2b914e32e7747cd3c6e7a6f29a245dfc090259b2bffb5807bd8606f937` and
`thread_status.rs` SHA-256
`82e31a2d76e2a51bf2e2d9aa55d2ca2cff53426ea79aacf43a39fe24f017172f`.
Its listener preserves the publish-before-completion order at lines597 onward.
These narrowly checked shared semantics allow one fixture wait for both native
generations; they do not prove the upgrade itself.

### One passive, event-driven fixture barrier

Use the existing pinned CW API, not a proxy or a production API change. Create
one dedicated `codex.Client` per native process generation with
`ObserverOnly:true`, `AllowImplicitResume` returning false, and a bounded
memory-only `ObserveEvent` callback. Call `Ensure(ctx)` before any fixture turn
submission and freeze its ready `ObserverGeneration` for that process. Do not
call Subscribe/Watch/RefreshThreadSubscription: those resume threads. This
observer performs initialization and receives broadcast notifications only.
Its explicit history reads, if used, are the existing supported read methods.
Do not call read-state-update or mark anything read/unread.

Keep one small test-local barrier, bound to the fixture's known thread IDs and
one outstanding owned turn per thread. It retains only generation/sequence,
opaque read-state revision and finite status, not transcript/event bodies.
The callback must never call the client, block for consumer work or write files.
Use a mutex plus notification channel to avoid missed wakeups; no ticker, sleeps,
resubmission, polling loop, connection restoration or timeout increase.

For every bootstrap, receipt-bearing Send and later direct report seed:

1. Arm before its one original turn/start/Send, recording observer generation,
   event-sequence boundary and last consumed revision for the known thread.
2. Obtain and validate the actual returned turn ID/receipt as today. Preserve
   events that arrive before the RPC reply; never arm after submission.
3. Await a same-generation, same-thread `thread/readState/changed` after the
   arm boundary with a nonempty revision different from the consumed revision,
   followed in event order by that thread's idle `thread/status/changed`.
   Ignore irrelevant threads and repeated already-consumed revisions. Initial
   idle, old bootstrap status or a changed revision alone cannot satisfy it.
   A revision is only an event identity, not proof of the requested turn.
4. Perform one exact `ReadTurnState` plus full user-history validation. Require
   LatestTurnID to equal the **returned target turn ID**, LatestTurnStatus
   completed, no terminal failure, and the expected user item once on that
   turn. For the receipt-bearing message also require its exact client ID and
   text; preserve the bootstrap on its own distinct turn. Require current idle
   and the existing prompt/queue/submission checks. A mismatch fails immediately;
   do not rescan or wait for another event to make a wrong proof pass.
5. Reconcile the original accepted receipt through the real private submission
   database and compare it exactly. A publication event cannot substitute for
   that receipt, and a receipt cannot substitute for committed user history.

The extra read-state condition deliberately uses the supported flush-backed
event rather than assuming terminal status alone is durable. Pairing it with
idle and an exact turn/history read prevents old-turn acceptance and retains the
actual saved-state objective. Required notification absence, malformed relevant
event, disconnect/invalid/closed observation, generation change, cancellation or
deadline fails the original step, with no silent fallback to generic idle.
Use the existing fixture context/budget. Close/join this observer before each
owned daemon stop and create a fresh observer after the next explicit start;
do not carry event credit across processes or clients.

### Batch the related paths without weakening later observations

All three calls to `nativeReportingNewPredecessor` share this correction for
**both** initial bootstrap and receipt turn. Preserve materialization, original
message/client IDs, distinct turn checks and exact-once history. The held
predecessor must finish those proofs before unsubscribe/queue creation. The
passive observer never loads it, including after reconnect/restart; preserve the
two queue entries and exact ordering/unloaded assertions.

The later `seed` helper currently also discards its returned turn ID and relies
on generic waitIdle. Route these owned synthetic report turns through the same
arm/returned-ID/barrier/read sequence, including fresh0.174 and fork report turns.
They retain their original direct submission and host-report identities. This
avoids leaving the same asynchronous assumption in the later half of the same
fixture. Do not add a bootstrap to the fresh0.174 report or the fork unnecessarily.

Later `requirePredecessor`/fork checks after reconnect/restart remain **single
strict reads**, not waiting/recovery helpers: the data was already proved
committed before the process boundary. Bind expected user entries to their
stored turn IDs/client IDs as well as exact text; retain no duplicate counts.
Preserve all settings/project/collaboration/reporting/queue checks and the
old-reader full disposable snapshot. No state copying before materialization,
receipt manufacturing, extra accepted turn, altered queue or schema migration.

### Faithful quick regression, ownership and next stop

B owns the smallest additive DW test package on71c:
`portal/cmd/workspace-portal/team_reporting_predecessor_test.go` and
`team_reporting_native_integration_test.go`, with at most one adjacent tagged
test-helper file if needed. No CW/native/runtime or provider implementation edit.
Keep the A7 ownership-probe fix unchanged. Existing baseline fake behavior was
too synchronous: `predecessorWire.request:244–246` appends the turn before sending
the receipt; `predecessorWireTurnObject:335–336` always reports completed. The
quick test also used `RequireThreadTurnsIdle` at385 rather than an exact-turn
barrier. It could not expose receipt-before-history visibility.

Extend that existing fake through explicit channels/gates, not sleeps:

- Reply to the original turn/start with a genuine target ID while the latest
  readable turn is still the completed bootstrap. The real CW Send must persist
  its accepted receipt; the fixture must not advance, send again, queue work,
  stop the old native or claim the new history. Demonstrate that generic idle
  can pass in this state and is not the gate.
- Advance deterministic fake stages: accepted response; no new visible history;
  committed target history with changed read-state revision; idle notification.
  Require both events and then exact returned-turn/user/client identity. Exercise
  events both before and after the RPC reply to prevent lost-wakeup defects.
  Model two initialized connections and broadcast events to the passive observer;
  reject any observer mutation, resume or subscription request.
- Cover all three predecessors, both messages, genuine receipt persistence over
  client recreation, and the cold held queue. Use exact counters to prove one
  bootstrap and one receipt submission each. Retain the unrelated-helper tests.
- Duplicate/old-revision/wrong-thread notifications must not advance the gate.
  A committed event followed by wrong target, missing/duplicate user item,
  wrong client ID or failed/interrupted turn fails without another read/submit.
  Cancellation, missing publication, observer disconnect and generation change
  stop finitely. Use cancellation/channel control for negative cases rather
  than waiting the full native deadline. Join every fake connection/goroutine.

Run the existing focused `TestNativeReportingPredecessorSetup` (plus its new
barrier subtests) in DW's declared Nix shell, from `portal/`:

```sh
go test -mod=readonly -tags live_switch_integration ./cmd/workspace-portal \
  -run '^TestNativeReportingPredecessorSetup$' -count=1 -timeout=60s
```

The same changed helper must be used by the native fixture. Expected quick
execution is seconds beyond compilation. No native smoke test, browser, broad
suite or upstream conformance campaign is part of this package. The fake proves
the asynchronous caller barrier, not actual native persistence or compatibility.

Tracked test bytes change, so commit with normal hooks/publication and obtain
mandatory affected final review after quick PASS. Prior review is reusable only
for unchanged scope. Review the event eligibility/order, exact target/history
binding, no mutations from the observer, held-thread nonloading, bounded waits
and cleanup alongside the complete history/no-migration disposition. B owns
implementation/check/publication and packet; lead owns review and release.
Mechanical consumers bind the new DW successor through their existing paths,
preserving CW7e79/native/catalog/compiler and every operator repair. No product
guide/KB change is needed; put the fixture-specific barrier rationale beside its
test and keep execution evidence here.

No A9 is prepared or run under this design allocation. After reviewed source and
lead execution release, A9 uses fresh driver/receipt/log/result/final-build names
and the full unchanged seven-selector stop-first sequence. Preserve A1–A8,
both retained05c roots/offline revalidation (no reacquisition), immutable native
identities/catalog, short temp-root bounds, namespaces, compiler inputs,
timeouts and cleanup/join. Passed early selectors remain scoped historical
evidence; do not splice an A9 success from older partial runs.

Stop at the first missing publication/idle event, wrong exact turn/history,
receipt mismatch or any later selector failure. Record finite stage, whether
receipt/publication/idle were seen, exact-target match and user-item count;
retain no raw provider body in the ordinary report. No retry, sleeps, timeout
increase or product change follows automatically. A failure **after** the new
commit barrier is the precise new discriminator, not permission to hide missing
history. Final builds require a complete exact reviewed A9 PASS plus successful
teardown. Deployment/native cutover/default integration/lifecycle remain separate
authorizations; preserve selected runtime, claim, settings and journals.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## A9 fork settings: supply the saved selection at fork creation

Status: sufficient bounded **DW test-only** correction brief for implementer1
(B), for lead release. This allocation performed source/evidence reads and this
design update only. No product edits, native reproduction, tests, builds,
provider/live action, source acquisition, root operation, driver preparation or
retry. Production behavior and CW changes are not justified by this failure.

### Frozen result and source identities

A9 stopped at the first post-upgrade fork assertion after84.83s. It passed
predecessor commit barriers, 0.174 startup and saved-state reads, two reporting
rounds, and both actual restart-ownership probes (Go lines620/656: two reporting
helpers and one exact unrelated helper). At line667, the new child had model
`gpt-5.5`, provider `fixture` and empty explicit reasoning effort, while the
fixture expected `low`. The first four acceptance selectors passed; naming,
maintenance and final builds remain unrun. Cleanup completed with no survivor.

Immutable files beneath `codex-update-0174/post-review-preparation/`:

| Artifact | SHA-256 |
| --- | --- |
| `run-long-acceptance-09.sh` | `3b98cb9ebe8fce5839eeb880e1728fd6dca068016f1280c165d69a25bbf944d4` |
| `acceptance-09-precondition.json` | `2355153a16e177f03f39e7d91fce75c0168c0f19a84740c9615a82ff69b97cb1` |
| `acceptance-09-runner.log` | `ffb8ab267dab819d0be107863d7c01d49f4ab527c5f753f7181bf576fad27cd5` |
| `acceptance-09-logs/dw_state_upgrade_0172_0174.log` | `9531cd03a3b075f46bc194b1c6d912d3b18158c1ade458e808eb27661efcb296` |
| `acceptance-09-logs/a9-fixture-temp.json` | `800f33e10070925095bcc72c112043df5b4add21e8997ea9556a1e78b2bbea52` |

Inspected DW `5906a420e429e3dbbeb5e8ca9c20e78b3d2ff164`, tree
`71afc03e54db292c153c4bafbada05d5ddad9724`; CW
`7e797e43385f36d7053a12d2d3b6c597f6baf4ec`, tree
`9970b84d9780127faabdebc8d9024b6c2f8fab32`. A9 consumers are configuration
`625ca92ba70c6760f4e668515e3d481f8db8ee10` and workspace
`81c2f709f65eb09c87ca589610d6d1f26c17fa71`. Preserve their exact lineage,
all operator/UI/provider/timing fixes, A1–A9 and05c evidence and both roots.

### Source-proved cause: ordinary fork uses new configuration

DW `portal/cmd/workspace-portal/team_reporting_native_integration_test.go`
(SHA-256 `2a48436e6f48358b45e022ed8682f01591cde2fa4c92d8fccf2ed936d5ac042b`):

- Line315 sets native-home defaults for model/provider, but no reasoning effort.
- Lines398–399 deliberately separate the complete saved selection (`low`) from
  policy-only `resumeSettings`. The latter correctly tests persisted-state
  restoration on resume without supplying the expected model/effort again.
- Lines422–462 independently check saved predecessor model/provider/effort,
  project, rollout collaboration mode, exact user history and genuine receipt.
  A9 passed these checks before the fork. The parent setting did survive upgrade.
- Line663 mistakenly reuses **resumeSettings for ForkThread**. CW
  `codex/client.go:3658–3670,4285–4322` forwards only supplied model/provider and
  `config.model_reasoning_effort`; it does not promise to copy parent settings.
  Empty effort therefore supplies no override. ProjectID is explicitly rejected
  for forks. CW reads only the returned child identity/cwd/parent, not the
  response's effective settings.
- Lines524–547 correctly inspect the resulting child's current settings, but
  compare them with a selection that this fork request never supplied.

Read the exact retained sources in place, without fetching or materializing:
0.172 `/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source` (derivation provenance
in the preceding A8 section), and0.174
`/nix/store/873hsdrxic58r208ycgmimq660sqfpba-source`. References below are within
each source's `codex-rs/`:

| Boundary | 0.174 source | Corresponding 0.172 source |
| --- | --- | --- |
| Ordinary fork restores permission settings, then calls `load_for_cwd` with request overrides to build a new config | `app-server/src/request_processors/thread_processor.rs:5705–5823` | same file, `5715–5822` |
| Inherit a loaded parent's effective config only for the separate experimental prediction mode | same file, `5539–5604`; the CW request does not select this mode | same ordinary-fork/config distinction |
| Fork history does not restore persisted collaboration settings; initial effort comes from config | `core/src/session/mod.rs:1010–1046` | same file, `981–1026` |
| Persist the child's effective settings after its copied/inherited history, then materialize/flush | same file, `1946–2018` | same file, `1890–1962` |

0.174 `thread_processor.rs:4396–4497` separately restores persisted model and
effort for **resume**; the ordinary fork path does not use this restoration.
The protocol's prediction-mode documentation (`protocol/v2/thread.rs:579–585`)
describes that different ephemeral mode; enabling it is not a correction here.

This is not a settings value hidden by `thread/read`. In0.174,
`app-server/src/request_processors.rs:615–645` overlays the loaded snapshot's
model **and optional effort** on the stored thread. `thread_processor.rs:3399–3414`
uses that overlay for `thread/read`; its fork response at6071–6110 uses the same
snapshot for both nested thread and top-level `reasoningEffort`.
`thread_from_stored_thread:6953–6959` also projects persisted effort unchanged.
CW `ReadThreadSettings:4124–4159` reads this metadata; it has no hidden alternate
effort authority. A9 retained the decoded empty string, not raw response JSON;
do not claim a recorded null-versus-omitted wire observation or a measured model
default. Source establishes that no explicit `low` was requested for this child.

Model/provider happened to match because the fixture's home defaults equal the
parent selection. Their equality is not evidence that native inherited all
settings. Both inspected versions implement this ordinary-fork contract. A9
does not establish a migration loss, a native regression or a CW projection bug.

Source hashes for reproducible inspection:

| Native source file | 0.172 SHA-256 | 0.174 SHA-256 |
| --- | --- | --- |
| `app-server/src/request_processors/thread_processor.rs` | `70b7cee0458b93e0e7c3048d5116f4594674d355eefc788ed220fb86e8fb4d56` | `c82784a9a183cd41c0d4c43af9a5397a04c3b335ba59f8803f5685c09059eb2c` |
| `core/src/session/mod.rs` | `015d1a96f2d6003e67f7f79c57c32853dab8ac5c9e64605c39cf9e2283c86189` | `09dec1b55556f7c2513061c3491639721c650a019d3213f8ac8bdfed428d2c83` |

### Minimal correction and authoritative persistence check

B owns one additive test package in DW on5906, principally the two existing
tagged files `team_reporting_native_integration_test.go` and
`team_reporting_predecessor_test.go` (latter SHA-256
`7c851d934ad2f4cc9099f8338bfc53bfd08c05f71e151d5e299d33b79607352f`).
At most one adjacent tagged helper file is justified for the shared fork fixture.
Use the existing pinned CW client without a protocol/API/version-guard change.

1. Keep **every resume** policy-only, including reconnect, restart and the
   old-reader snapshot. Preserve all three predecessor constructors, their
   commit barrier and receipt/history assertions, and the cold held queue.
2. Give the fixture's one fork its own explicit settings value: copy the
   already-validated saved parent's Model, ModelProvider and ReasoningEffort,
   and retain the fixture's existing read-only Policy. Do not copy ProjectID
   from `nativeReportingPredecessor.settings`: the shared constructor stores
   the parent's project there and CW rejects it for fork. Keep ProjectID empty,
   leaving native's ordinary project inheritance untouched. Do not use global
   defaults, guess `low` from the model, update settings after creation, or add
   a warm-up turn. Use a small shared test helper so the quick wire fixture and
   native fixture execute the same settings construction and ForkThread call.
3. Keep the existing strict child identity/cwd/fork-parent, model/provider/effort
   and exact inherited-history checks **before any child turn**. Add the narrow
   saved-setting proof below at that same boundary. A failed proof stops there;
   do not repair the child or repeat the read.
4. Read the bounded private child rollout path returned by this child's exact
   `thread/read`. Require a `thread_settings_applied` record whose
   `payload.thread_id` is the new child, not an ancestor or an absent ID. Select
   the latest child-owned record in file order. Its `thread_settings.model`,
   `model_provider_id`, `reasoning_effort`, and
   `collaboration_mode.{mode,settings.model,settings.reasoning_effort}` must
   match the expected selection (`default` mode in this fixture). Reject an
   absent/malformed/mismatched own snapshot, including explicit null/empty
   effort. Never fall back to a copied parent event or turn_context. Reuse the
   existing bounded regular-file rollout-reader machinery, with a narrow
   identity-aware decoder; do not broaden the production reader or introduce
   a general event framework.
5. After the existing second0.174 process start, retain the cold predecessor,
   held-queue and fork reads before any resume/settings override, including
   the same child-owned snapshot proof. Keep the later report identities,
   duplicate receipt handling and both ownership probes. The report `seed`
   explicitly sends model/effort at lines416–417, so **only a proof before that
   seed** can exclude a creation-time loss being concealed by a later turn.
   Preserve the old0.172 reader's disposable full snapshot and policy-only
   resume/read; this establishes its existing readability scope, not safe
   downgrade writes or additional untested fork guarantees.

The persisted check has an exact native owner:
`core/src/session/thread_settings.rs:199–204` emits the current thread ID and
snapshot; `session/session.rs:336–360` stores model, provider, effort and
collaboration mode from the same current selection. Protocol
`protocol/src/protocol.rs:2528–2582` explicitly warns that copied snapshots keep
their original owner. The new child event follows copied prefix settings before
the fork is materialized. Checking any event that says `low` would mask loss;
checking the child's own snapshot does not.

This matches existing DW callers: `portal/internal/teamruntime/runtime.go:3739–3744`
supplies the frozen member model/effort and retained policy; root fork uses
`rootThreadSettings` (`main.go:173–176,1841–1851`). Accepted provider-bound forks
preserve that selection and obtain the provider through the existing guarded
route (`portal/internal/workspacecodex/client.go:723–732,750–758`). No production
fork-policy adaptation is indicated. CW's separate native-upgrade fixture
(`codex/native_upgrade_integration_test.go:272,615–646`) uses an empty settings
value but asserts identity/history, not parent effort inheritance; leave that
different contract unchanged.

### Focused quick regression, review and A10 boundary

Extend the existing fake transport for **one ordinary fork** and reuse the real
CW ForkThread path and the shared native-fixture helper. Proposed focused test:
`TestNativeReportingForkSettings`. The fake must model native semantics instead
of automatically copying parent settings: ordinary fork uses explicit request
fields or independent server defaults; resume retains stored settings. Set the
fake's default model/provider/effort differently from the parent's saved values
so coincidental default equality cannot pass. Assert one fork RPC, unchanged
source history, explicit model/provider/effort, no ProjectID, existing cwd,
policy, `excludeTurns` and `deferGoalContinuation`, and no settings-update or
turn/start used to make the child pass.

Cover the original policy-only request producing a child without the parent's
effort and failing the strict check; the corrected request passes before any
turn and after fake connection recreation. Include persisted negative cases:
only the copied parent snapshot; wrong owner; missing/null/changed effort;
model/provider mismatch; a later wrong child-owned snapshot after an earlier
matching one. A matching live read with a wrong persisted child snapshot must
fail. Keep exact inherited bootstrap/receipt user items once each and retained
source settings. Cancellation/RPC error propagates without another fork or
repair. Use deterministic fake state and channels, not native binaries, sleeps,
polling, retries or a broader upstream test matrix. Close/join fake resources.

In DW's declared Nix environment, from `portal/`, the bounded quick selection is:

```sh
go test -mod=readonly -tags live_switch_integration ./cmd/workspace-portal \
  -run '^TestNativeReporting(ForkSettings|PredecessorSetup|SavedCollaborationModeUsesLatestValidatedRecord)$' \
  -count=1 -timeout=60s
```

B may adjust the new exact test name consistently with its registration. This
quick test proves the fixture request and persistence assertion, not native
compatibility. No browser/full suite/native smoke test belongs in this package.
Tracked test source changes require normal hooks, SSH publication and mandatory
final review after quick PASS. Use general, architecture/repetition,
scope/proportionality and risk/compatibility lanes: the changes govern a
persisted-state release gate despite leaving runtime behavior unchanged.
Review the complete history/no-migration disposition and unchanged-scope reuse;
do not require a separate review of this investigation record.

No CW/native/schema/catalog or production implementation change, no migration,
and no product-guide/KB change is needed. A source comment beside the fixture
owns the resume-versus-fork rationale. B publishes the DW test successor and
mechanically composes both existing consumers through their normal interfaces,
preserving CW7e79, exact native binaries, catalog, compiler, all fixes and final
source review. Lead owns review and subsequent execution release.

No A10 is prepared or run here. After the source package is reviewed and
execution is released, use fresh `run-long-acceptance-10.sh`,
`acceptance-10-{precondition.json,runner.log,logs/}` and fixture-temp/result
evidence. Run the full unchanged seven-selector stop-first sequence once; do
not splice earlier partial passes into an acceptance result. Preserve A1–A9,
retained05c roots and offline revalidation with no reacquisition, short private
temp-root bounds, namespaces, selector order, native/catalog identity,
timeouts, teardown and final-build gating. Stop finitely on the first failure,
including an explicit-settings fork or own-snapshot mismatch. Record safe
field/stage and identity-match facts without raw history; no automatic retry,
timeout increase or follow-on product patch. Final builds require complete
exact reviewed A10 PASS and successful cleanup. Deployment, native cutover,
merge, claim release and lifecycle remain separately authorized; the selected
runtime/settings/journals stay unchanged.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## Build attempt10: enter the configuration shell from its owning worktree

Status: sufficient private-driver-only correction brief for implementer1 (B).
Cause confidence is **high, source-proved**. A10 passed all seven acceptance
stages; it does not need another native acceptance run for this correction.
Build attempt10 failed before invoking confctl because its shell entry used the
wrong working directory. No product/CW/configuration/workspace source change,
pin update or new product review gate is justified. This allocation read source
and immutable evidence and recorded this brief only; it did not prepare a
successor, evaluate/build, run a shell hook, change generations, deploy, execute
native/provider calls or touch retained roots/claim.

### Evidence and exact failure boundary

Evidence beneath `codex-update-0174/post-review-preparation/` remains immutable:

| Artifact | SHA-256 |
| --- | --- |
| `acceptance-10-result.json` | `4cf0715da167a681bad2fe9f8e69ef168eff5cc1144cf4fafcd38e08c788164e` |
| `acceptance-10-inner-result.json` | `6a767c8985f8d159cf11f86f25c969fd17c6086116abe2bf7d29dec28175d8a4` |
| `acceptance-10-precondition.json` | `b5010456c4cf58ae844f2abc7ff1e0400a95a871ec9e6fe11be1a32398cc0327` |
| `preparation-receipt-10.json` | `e4892129a82e764960e439d995fe0232269103b00f9b23cbc84ddfd15eb092a5` |
| `run-final-builds-10.sh` | `8508a5fec3ca4d37ea256f6f326203dad06e3bdcd85f2781ac3c34b70221e9ff` |
| `build-10-logs/system-build.stderr` | `d4d38af269d7ab508b3d79e30330d01d240d18d54b3013fc5df702a618609d2a` |

`builds-10.started` exists and is empty (SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`).
There is no `builds-10-result.json`. The build logs contain the native no-build
preflight, empty system stdout, and system stderr with two flake fetch notices
followed by `mkConfigDevShell mode 'tools' requires ./Gemfile`. Application build
and activation did not run. The attempt's temporary runtime/bootstrap directories
are absent after cleanup. Keep the failed marker and all evidence; never delete,
overwrite, rename or reuse them to make attempt10 runnable again.

The immutable original build body `run-final-builds.sh:134,170–172` requires
entry from PREP, then invokes:

```sh
"$NIX" develop --no-write-lock-file "path:$CONFIG" --command \
  /run/current-system/sw/bin/bash -c \
  'set -euo pipefail; cd "$1"; exec confctl build cz.vpsfree/machines/aitherdev' \
  config-build "$CONFIG"
```

Attempt10's pinned generator changes evidence paths and reviewed identities,
leaving this command unchanged (generated inner SHA-256
`b37251465cabd37bc944d39a1ca4e9db150d5d18bf315b30457746d39477dc98`).
The absolute flake argument selects the shell definition, not the shell's working
directory. Its hook runs before the post-shell bash command can execute `cd`.

Exact configuration `flake.nix:164–172` selects `mkConfigDevShell`, mode `tools`.
Its lock selects confctl `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49`, NAR
`sha256-078svbFUIAjS3aZMN4XCkRwUAz0dJf/QtGqZwJxmUxM=`. Read that exact revision
from the existing bare repository, without fetching/evaluation. Its
`nix/flake/mk-config-devshell.nix:67–81` checks `"$PWD/Gemfile"` before Bundler
bootstrap and before the requested command; lines156–166 install that hook.
File SHA-256 is `bd0ffa57b9d4ce9c63800048c4056686fb8938972a6cc57100d0be1b3b24879a`.
PREP has no Gemfile. The clean configuration worktree has its tracked Gemfile
(SHA-256 `6a08f1ce9321f50a6fd11380483ec2364ccc0fcfd326628cce4353aef40058f4`)
and Gemfile.lock (`ed9df162497152c0d61dffcde62b24ae5cd95ea67824272000eaeba36d3a22e1`).
Its AGENTS explicitly says to enter `nix develop` from the repository root.
This establishes an invocation error, not a missing package, bad Gemfile,
native compatibility failure or configuration evaluation defect.

### One minimal change inside the existing guarded child

Keep the outer driver's PREP entry requirement. In the generated inner body's
system step, insert a positional-argument bash wrapper **before Nix**:

```sh
run_build_guarded system_configuration "$SYSTEM_STDOUT" "$SYSTEM_LOG" \
  /run/current-system/sw/bin/bash -c \
  'set -euo pipefail; cd -- "$1"; shift; exec "$@"' config-shell "$CONFIG" \
  "$NIX" develop --no-write-lock-file "path:$CONFIG" --command \
  /run/current-system/sw/bin/bash -c \
  'set -euo pipefail; cd "$1"; exec confctl build cz.vpsfree/machines/aitherdev' \
  config-build "$CONFIG"
```

CONFIG remains the exact absolute
`worktrees/2026-12-02-codex-provider-fallback/configuration-0174` path beneath
`/home/aither/workspace/ai/vpsfree.cz`. No string interpolation into shell code,
flake substitution, ambient confctl, shell-mode change or hook bypass. The
post-shell command can remain byte-identical. The wrapper's `exec` preserves
the existing `setsid` process group, child PID/wait, FIFO stderr inspection,
TERM/cleanup and stop-first behavior. Do not put `run_build_guarded` in a new
subshell that hides its child PID from the existing trap.

The ordinary tools hook creates repository-local `.gems`, `.bundle`, `.bin`
and tool caches and may install the locked Ruby tooling. That existing shell
contract is retained for the later authorized build; do not copy Gemfile into
PREP, invent a synthetic Gemfile, change bundle configuration to evade the
check, or remove the owning shell. Preserve tracked Gemfile/lock/source bytes;
unexpected tracked changes stop before claiming an exact-source result.

Preserve `run-final-builds.sh:99–132` build guard, lines161–168 native no-build
preflight (max-jobs0, builders empty, fallback false, IFD false and signed cache
inputs), lines174–178 fresh system-generation selection, and lines180–199
application build/output validation and result shape. Freshness must compare
the system generation against **builds-11.started**, never attempt10's marker.
System success and fresh exact aitherdev output are required before the one
application build; do not parallelize or skip ahead. Activation remains absent.

### Frozen gates, fresh preparation and bounded acceptance

All four worktrees were read-only checked at the following heads/trees and clean:

| Owner | HEAD | Tree |
| --- | --- | --- |
| CW | `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| DW | `951e4e996a441dba01a24e1d3823d2e8887bff2e` | `341f6b6449f3eb10d692bfc294057c59f245f09c` |
| Configuration | `e2c2400a9e71374b18ba4a3c9e65e52bc1c0d70b` | `1f2e42200738b524e9147604a8d4e0574115fa20` |
| Workspace | `90e48c4ed9f859240d7b77f9eadb2be9fa7f7224` | `8c223a23af0dcff82de7e581bbe3a31ebc377d92` |

Keep the exact A10 driver `14aacd35ac292ef4081d399718899f3b112aacedb5812f21492faeceb8e3c337`,
all seven completed stages, joined handles, cleanup proof, no-retry status,
packet `3b37f4cf949780787bd9b51f6b4d84b48b42fcfbf81131d3261c3522f58d566a`,
its accepted review/advisory closure, cache proof and05c retained-input gates.
Reuse the existing source/catalog/root proofs and their offline checks exactly;
no acquisition, registration, replacement or root cleanup. Missing/drifted
required inputs stop preparation/execution; do not refresh heads or rerun A10
to work around them. Build attempt11 still consumes **acceptance10**: do not
globally replace every `10` with `11` or create an acceptance11 dependency.

After lead releases preparation, B creates only fresh private evidence:
`run-final-builds-11.sh`, `preparation-builds-11.json`,
`builds-11-bootstrap-runtime` with attempt11 inner/normalized paths,
`builds-11.started`, `builds-11-result.json`, `build-11-logs/`,
`build-11-runtime`, and the parent-owned `builds-11-runner.log` and
`builds-11-completion.json` finite receipt. Runtime/start/result files are created only by the later execution,
not by preparation. Bind the new outer/inner hashes and this section in the
preparation receipt; retain attempt10's failure hashes as predecessor evidence.
No product commit/review is needed for these private invocation bytes.

Before release, B performs syntax and normalized-diff checks without Nix:
`bash -n` on the new outer/generated inner, then inverse-normalize attempt11
evidence names and remove **only** the inserted pre-Nix wrapper to reproduce
the pinned attempt10 inner bytes. Preserve all remaining gates/argv/guards.
Do not execute the full driver as a preparation check. Use one private
non-building stub check of the actual system-step wrapper: the stub Nix records
cwd/argv and requires the owning fixture Gemfile before simulating command
entry; the stub confctl records exact `build cz.vpsfree/machines/aitherdev`.
Show the old invocation fails from a PREP-like directory, and the corrected
one enters the owning directory before shell initialization. Also show a failed
cd or failing shell entry returns failure and does not invoke confctl/app.
No real Nix, bundle install, generation write, provider/native call or build may
be reachable in this stub. No new framework or exhaustive fixture campaign.

Lead owns the later one-shot execution and acceptance; B owns private
preparation/check evidence. Preserve process-group ownership, join every child,
and record finite failure stage/exit with fresh evidence, leaving the attempt11
marker consumed. No automatic retry, fallback, attempt10 marker deletion or
partial-success result. Recovery from another failure is diagnosis against
its immutable evidence; no activation follows a build failure. Successful
builds alone grant no deployment/native cutover/default merge/claim-release
or lifecycle authority. No input blocker was found by this source-only inquiry;
actual successful shell entry and final outputs remain for the released run.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## Build attempt11: use confctl's supported build confirmation flag

Status: sufficient private-driver-only brief for implementer1 (B). Cause and
supported correction are source-proved against the exact locked confctl revision.
Attempt11 fixed shell entry and then reached an ordinary interactive build
confirmation with no input. This is not a product, configuration or native
failure. No product bytes, pins or review contract change; no new product review
gate. This allocation performed bounded source/evidence reads and documentation
only. No successor preparation/execution, real confctl/Nix invocation, evaluation,
build, generation/root/claim change, provider/native action or deployment.

### Immutable evidence and supported CLI contract

Under `codex-update-0174/post-review-preparation/`, preserve:

| Artifact | SHA-256 |
| --- | --- |
| `run-final-builds-11.sh` | `a0ebd49eeb8f002843584b513f43919682d1d1dc85c64f34f34e26a38c7679b1` |
| `builds-11-completion.json` | `ceabf85bfeae135347d4f5ea1cf77fa742592cae3ad9cdade3d68c4dcf5ad76d` |
| `build-11-logs/system-build.stdout` | `9e2b2e1ae4dc77a47c406fb498421377bb3fd7f592061b3b8135a2b359570ba5` |
| `build-11-logs/system-build.stderr` | `ac323b715fe095c6903e5533556aa0a5797562a9bac5e32d09eb6a2bbe4ac406` |
| `preparation-builds-11.json` | `2c5a6815a9bc2f58abffdc58d683b3cf3addc66133e6ca98f152eac459710e21` |

Completion records exit1 at `build_execution`, cleanupComplete/allHandlesJoined
true, retry false. Native no-build preflight passed. Stdout proves tools shell
ready, exactly `cz.vpsfree/machines/aitherdev` selected, then
`Continue? [y/N]:`. Stderr ends with `error: end of file reached`. No build
generation/result, application build or activation followed. Preserve both
attempt10 and11 markers, logs and receipts as consumed attempts.

Read exact confctl `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` from the existing
bare repository, without fetching or evaluation; it is still the configuration
lock's revision/NAR from the preceding section. Source proof:

- `man/man8/confctl.8.md:99–118` documents
  `confctl build [options] [machine-pattern]` and `-y, --yes`: do not ask for
  confirmation on stdin, assume yes.
- `lib/confctl/cli/app.rb:206–224` registers `--yes` on the **build subcommand**
  and dispatches the same `Cluster#build`. Place it after `build`, before the
  exact machine argument, not as a global flag or after positional arguments.
- `lib/confctl/cli/cluster.rb:33–43` selects
  `select_machines(args[0]).managed`, refuses an empty selection, confirms,
  then calls `do_build(machines)`. The flag does not change selection.
  `command.rb:163–190` preserves exact-name/key selection and existing filters.
- `command.rb:73–94` returns true for `opts[:yes]` before yielding the display
  block or reading stdin. Without it, line82 calls `$stdin.readline`; EOF
  explains the observed exception. `CONFCTL_TTY=0` affects presentation, not
  this confirmation; it is not the correction.
- `cluster.rb:1252–1374` retains input evaluation, grouped builds, generation
  collection and normal build output. `Command.run:6–25` still opens/logs and
  runs the same command; CLI setup/user scripts (`app.rb:554–556`) and the
  configuration tools shell remain unchanged. No hook bypass or deployment
  path is introduced. The separate `cluster_deploy` hook remains outside build.

There is one intentional output difference: `--yes` skips the confirmation
callback, so the introductory machine table as well as the prompt disappears.
Normal `Building machines`, progress, log and `Built generations` output remain.
Do not treat absence of that introductory table as target loss or add a second
inventory call. Existing exact argv, frozen configuration and generation/output
guards establish the target; build stdout/stderr remain captured normally.

Source SHA-256: `cli/app.rb`
`bd71b93169fff8a28af4fad1873bd0cd05700288d20c61e6ceec15641e7345ac`,
`cli/command.rb` `3dea0727a68ee472cf170a00c4ba368121eb99351d6c5e76366b7d341f02f5d0`,
`cli/cluster.rb` `62c1dfcd4281ba7336089c98f9a84bca01965a394b23c0fbe52beec7a12b1f57`,
manual `b81801c598e071e4dec836ef7f2e4c85c660fe0b8aba704922362410fcb260dd`.

### Exact one-argument correction and preserved gates

In the existing post-shell command change only:

```sh
'set -euo pipefail; cd "$1"; exec confctl build --yes cz.vpsfree/machines/aitherdev'
```

The argv is `confctl`, `build`, `--yes`,
`cz.vpsfree/machines/aitherdev`. Keep the attempt11 pre-Nix cwd wrapper,
exact `path:$CONFIG`, `--no-write-lock-file`, tools-shell packaged confctl,
positional configuration argument, `setsid`/exec/PID ownership, stderr FIFO,
native/kernel build-plan guards, wait/join and cleanup unchanged. No `yes` pipe,
stdin injection, TTY emulation, shell-mode change, ambient binary, missing target
or wildcard. This confirmation covers the already-scoped build only, not deploy.

Keep the exact A10 PASS and all seven selectors, cleanup/identity/review packet,
05c retained roots/source/catalog/cache proofs, and four heads/trees from the
preceding section. No reacceptance, reacquisition or pin/source refresh. A fresh
system generation must pass the existing check against **builds-12.started**
before the application build runs. Preserve application output/result validation
and no activation. Existing generations are neither deleted nor used to pretend
a failed attempt produced a fresh one. Required input drift stops finitely.

### Fresh attempt12 package and non-building preparation checks

B prepares, only after release, `run-final-builds-12.sh`,
`preparation-builds-12.json`, `preparation-builds-12-stub.sh` and its log. Execution
uses fresh `builds-12-bootstrap-runtime`, `builds-12.started`,
`builds-12-result.json`, `builds-12-runner.log`, `builds-12-completion.json`,
`build-12-logs/` and `build-12-runtime`. Bind new outer/generated-inner hashes,
this section and preserved attempt11 evidence. Do not prepare acceptance12:
the build still consumes completed **A10**. Leave every previous marker and
receipt untouched; runtime/result paths remain absent until execution.

Run only syntax/normalization and the focused private non-build stub during
preparation. `bash -n` both generated bodies. Inverse-normalize attempt12 build
evidence names and remove the single `--yes` to recover attempt11 inner SHA-256
`42383850c0f22a13ab86e857b897ef0f460b4b9a7e456e3815b90eb7384ab140`.
Keep outer receipt/attempt-label/hash changes explicit; do not globally replace
acceptance10 references or alter inherited checks.

The attempt11 stub's confctl branch merely logged argv and returned0; it could
not catch this prompt. Extend that same focused stub, using only private
stand-ins for Nix/confctl/builds and the actual generated wrapper/command:

- Assert configuration cwd before shell entry, unchanged Nix argv, and exactly
  `build --yes cz.vpsfree/machines/aitherdev`. Missing/extra/wrong target,
  unexpected option or unsupported flag fails, never defaults to all machines.
- Model the pinned confirmation branch faithfully: without `--yes`, closed
  stdin causes the original prompt/EOF failure before the simulated build;
  with `--yes`, neither prompt/display callback nor stdin read occurs, while
  the same selected target reaches one simulated build. Bind this behavior
  to the inspected method/registration, rather than a blanket success stub.
- A bad flag, failed shell/command or simulated build failure propagates through
  the stop-first caller and leaves application invocation count0. A success
  reaches the application stub only after the simulated fresh generation gate;
  missing/stale generation also leaves it0. No result claims success on failure.
  Retain cancellation/owned-child cleanup semantics without starting real tools.

No real confctl parser invocation, Nix evaluation, Bundler, generation/root writes
or native/provider process is reachable in this stub. No broad test campaign or
new harness framework. The fake checks invocation/control flow; real final build
success remains unproved. B returns the private preparation receipt; lead owns
the later one-shot execution and acceptance. Stop at the first failure, join
children, write fresh finite completion evidence and consume the attempt12
marker. No automatic retry or fallback. No product bytes change and no new
product review is required. No blocker was found; subsequent build/deployment
success is not claimed. Deployment/native cutover/merge/lifecycle/claim release
remain separately authorized.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## Integration refresh: moved configuration and workspace defaults

Status: sufficient bounded source-only refresh brief. Inspected existing local
Git objects and applicable workspace/project/Git/deployment/documentation rules;
no fetch, rebase, merge, ref/index/source mutation, test, evaluation, build or
live action. Only this design record is changed. Preserve the held machine claim,
operator lineage, A10 and build12 evidence. B owns the subsequent source package
after release; lead owns review/reuse decisions, integration and deployment.

### Frozen ranges: the reviewed bases are themselves unmerged feature commits

Local `origin/master` matches the supplied snapshots:

| Repository | Reviewed base → final feature | Current default | Actual common ancestor |
| --- | --- | --- | --- |
| configuration | `8944bada2c0b2b306ce7f8550580b5592d35c047` → `e2c2400a9e71374b18ba4a3c9e65e52bc1c0d70b` | `bd2ddc98cc6062386b37f3b5dcc2e3684b72540e` | `cd4a33258877b5fca5e92ee40d35dcc005a6dfed` |
| workspace | `de32a36c590e7acb8711e364a612562f8da200f5` → `90e48c4ed9f859240d7b77f9eadb2be9fa7f7224` | `77a1423fea67c6e669ee90339fe641138d1e6329` | `16e8d2d6e53a1dfe0c519e9e92a11a024886615c` |

Do not replay only the last commit onto master. Configuration also contains
`8944bada` (runtime68a6→6a144); workspace also contains
`b22f0010c758a85a67c076f5a9d4c3747e6d80a3` (provider fallback policy/composition/docs)
and `de32a36c` (runtime68a6→6a144). The final upgrade pins select951e, whose
runtime contains the preserved operator work. The earlier complete ranges are
covered by `review-maintenance-6a144c79.md:33–56` (all four lanes PASS), and the
upgrade ranges by `codex-update-0174/review-ready.json` and its final review/
direct advisory closure. Preserve both layers of evidence.

### Exact incoming commits and overlap

Configuration has 12 incoming commits, touching 10 files. All input rows below
change only `flake.lock`; other file sets are enumerated explicitly.

| Commit | Change / files |
| --- | --- |
| `691320352fe5df2f39433a1ac83fc16958b64cc7` | vpsadminos staging inputs→7d55f313 |
| `9d2ceab013e1e993dec13215df454cf7ae87e587` | vpsadminos production→7d55f313 |
| `dfe797fa789b5922e2da25254cfe548ddaedd639` | vpsadminos staging inputs→ae1f3aa9 |
| `d2d7a92f45637b6d8c64699416b9aa7cbd1fd46e` | vpsadminos staging inputs→9e45da2f |
| `f131e4649168fe1c06758eff9f64a9d36653b41c` | vpsadminos production→9e45da2f |
| `6e02eefacbf12b65dbb25a17df625ec55d090d88` | `cluster/cz.vpsfree/containers/mx2/module.nix`, `configs/internal-dns/zone.vpsfree.cz.`, `configs/public-dns/zone.vpsfree.cz.` |
| `727434770f71a5e4289d47b4496849b22daba415` | nixpkgs production/stable/staging→64ac961a |
| `5ed0fab70558fd6002a6b7f79f624cd8f5071641` | vpsadminos staging inputs→2681f3ff |
| `84c188bab243cd7a28c1bce8c754da9c6c0b4cda` | `Gemfile.lock`: rexml3.4.4→3.4.5/checksum |
| `802448f0c29b28721e0bc2141d62170f9534b067` | `packages/geminabox/{Gemfile.lock,gemset.nix}`: same rexml update |
| `d77c8c6d665a5a822e352e4f382e428f33f88614` | vpsadminServices→f2192db2 |
| `bd2ddc98cc6062386b37f3b5dcc2e3684b72540e` | `cluster/org.vpsadminos/cluster.nix`, `configs/internal-dns/zone.vpsadminos.org.`, `data/vpsadmin/containers.nix`: gh-runner5 monitoring/DNS |

Shared filename `flake.lock` does **not** imply semantic conflict. Relative to
cd4a, incoming nodes are `nixpkgsContainerStable{,_2,_3}` (new),
`nixpkgsProduction`, `nixpkgsStable`, `nixpkgsStaging`, `vpsadminServices`,
`vpsadminosOsStaging`, `vpsadminosProduction`, `vpsadminosStaging`. Feature nodes
are `bun2nix`, `codex-web`, `devWorkspace`, `flake-parts`, `llm-agents`,
`llm-agents_2`, `nixpkgs_3`, `treefmt-nix{,_2}`. Sets and changed line spans are
disjoint. An in-memory combination of the disjoint spans parsed as the exact
union: all incoming nodes plus the final feature node changes, no others.
Projected lock blob is `46da143b6d312b939d668b5e51fffd7ac5062a7c`, SHA-256
`e70775c07df9619e5d601bb31a9028c878a5d85964df95bd32affbac848d6d65`.
This is static composability evidence, not an executed Git replay or generated
lock result. Repeated lock stanzas make short textual contexts ambiguous; use
semantic input paths and normal channel generation if Git needs resolution.
Never select the whole feature lock and discard upstream inputs.

Workspace has 33 incoming commits. The first 32 below change only `work/` and/or
`archive/`; the final commit changes only
`docs/agent-instructions/documentation.md` (+34 lines of documentation-placement
guidance). Net incoming changes are 159 paths: 158 tracking paths and that one
procedure. No incoming changes to the feature's five files: `flake.nix`,
`flake.lock`, `config/provider-fallback.nix`,
`docs/agent-instructions/deployment.md`, `docs/operations/provider-fallback.md`.
Static exact-context application of all three feature commits in memory
preserved their final file blobs, including flake lock
`8acfb1a397fc8a44fd065113e99615fc99c29d56` and flake source
`fc611c94a7e68431e40126d1744b32dfeabab966`. No content conflict is indicated.

```text
684a47599bad781d87e338ced8ec679d45ef2d64 archive contracts-update-guidance
59cce7215ab3b2fc0cc1669c4a19431be6eb5cac archive archive-process-recovery
cc8fc92fec8b5eb2492950f955f138ae092c53f8 degraded-node livepatch design
90b4ea720f7c8ba63b86a203d210b0c727b01326 livepatch variant/force design
a9c8e8624b5f934ef8a600b68c56d4478628de5e livepatch force controls
1015bf893b36305a865073dec3e9a53f266637c5 forced livepatch runbook
4e9062cbe86d965e27bc8068042e9acc2b7b0b25 freezer investigation plan
30b2a626049c3e88a1b385e09c72fc016ffe696a archive freezer analysis
8cef21b2c46e04513f0150db4b719ad61d4da28f staging livepatch CI plan
a473081ab0bea56b07862617958c22e9bd2ade85 Alpine3.25 tracking
8565592be2f6ad61cb90929910ab871b4478a0a8 Alpine3.25 evidence
c37ecbb17f54ac7b1dae73c0489845c0409c7645 archive Alpine3.25
7c306925fefa2032038fc2052ed9b805a3260884 livepatch CI correction evidence
82cf8424f499c6d4f86b363ac51db624ef6b08ca NixOS26.11 delivery tracking
43fc3ce95b4482ac25ba56b296e66706982662e0 compatibility sysinfo checkpoint
8d7713bad9a2b4e815821ff2e0419ea20fff0f63 livepatch current-head CI evidence
e8ae09087c3f2d2536f585f656d3a35a0889bb6b staging approval record
ce38b9cfd9654c531e21a12c237959a525391abd staging rebase preparation record
04aa68d328290dd1bc133abd46086b93c66b45cc staging integration record
c3fb10900d90bf6d7e54868aed7fe928c7e3a89e image-builder diagnosis plan
7ba608479f397017fe7022b3aff3b6f7dffb2d3e kernel build-tool profile plan
e7cb315b8242e6c101e17fc22fa69ec20992a22b kernel build-tool profile design
0a49ff4afb2dfc856733ed39ec623b97a3170e3f archive livepatch CI
9589ce0afe7d348f5a1025d143ef226bc7dcf078 archive CI test performance
95e6c95dd1d12a86de750821d44ba74978e3bb01 mx2 IPv6 plan
02b83423a4022c7284da322e0ca0c8d6e6d760db archive portal idle CPU
c5d73ad168c5b55558c9d9d3171f39b1cad73795 archive IPv6 update
122300593b78d0468b945d1088dc4fcc8ef7c858 VPS action redirect plan
39e5a5946b68936aeba943cd2382d098371a018d archive image-builder failure
ea323d797c40c712f12d39b90ed3b522339bbe72 archive VPS action redirects
f3437be758c242637ef09c4df2c7b81cf4c44b88 virtualization integration plan
459df3eb6e36e1e3b8db7ef0514103572b0969df gh-runner5 operator handoff
77a1423fea67c6e669ee90339fe641138d1e6329 documentation placement guidance
```

Exact per-commit pathname inventories are reproducible read-only with
`git log --reverse --format=%H --name-status --no-renames BASE..DEFAULT`.
For config8944..bd2 the output SHA-256 is
`8a0614339ac9cd4ea71633aa88cc4525f5594056da39709d673e3b6c26ebb51f`;
workspace de32..77a output SHA-256 is
`0d544a950af6d60deaa50bab792c7529a87128ecd7eada76b40b0b07b39a8c8e`.
No other-session record bodies were needed. Keep shared dirty tracking/index
entries untouched; use only the assigned feature worktrees for later work.

### Smallest source and verification package

1. Recheck defaults when execution is released; if changed, inspect only the
   further delta before proceeding. Preserve original feature refs/receipts.
   Replay the **complete** ranges from common ancestors, not a naive
   `--onto ... 8944/de32` that drops the inherited work. No shared-master rewrite.
   Preserve workspace policy b22 byte-for-byte. Consolidate each repeated
   runtime-pin stream into one final generated update: configuration one final
   pin commit; workspace policy commit plus one final nested-runtime pin commit.
   Old6a pin commits remain historical evidence/retained refs, not necessary
   intermediate pins in the new integration series. Record no new migrations
   and retain the prior supported-state/operator lineage.
2. Use the owning channel/scoped generation paths if locks need regeneration:
   from the exact configuration root,
   `confctl inputs channel set --commit dev-workspace devWorkspace 951e4e996a441dba01a24e1d3823d2e8887bff2e`
   in its declared shell; workspace keeps its direct nested URL and uses
   `nix flake update vpsfree-dev-workspace/dev-workspace`. Preserve generated
   history and hooks. Do not refresh all inputs, update sibling llm-agents,
   deduplicate nodes, change extension or infer new NAR metadata.
3. Required selected runtime identity stays DW951e, lastModified1796616095,
   NAR `sha256-yK5HdJ4qtY6fFhFdNI3chySUIpQaA07XASJVC0prcY4=` in both consumers.
   CW stays7e797e/tree9970 and NAR
   `sha256-VTjHooQcoVs+EXOaFQygI4n9zRP+Xthkj3cCxU+GQ1o=`; nested Numtide stays
   `08b7e31f36a9e1edbbe03075e53bf384193cb41d`, NAR
   `sha256-GdbvJgIiMohnFfsPAjgdZemY50qJgypTSupd6pDVfns=` and its own nixpkgs0239.
   Extension39470c and workspace siblings remain unchanged. Configuration
   retains **all** bd2 inputs, including nixpkgsStable/Production/Staging
   `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, NAR
   `sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=` and new container nodes.
   New consumer commit/tree/source identities must be measured after refresh;
   there is no new runtime/CW pin to invent.
4. Prove aggregate semantic/patch equivalence to the two earlier reviewed
   layers, plus preservation of incoming defaults. Workspace's net feature
   patch ID is `9c81e549e676e57b30efcd0058392acd1f838241`; config's old net ID is
   `494e2c7254aa51c7ac3f5b6a230fea07500394cf`. Git range-diff/patch IDs must be
   computed on actual refreshed commits; this inquiry did not execute a rebase.
   Context/node-label differences in generated locks require exact semantic
   path comparison/reconstruction, not a false raw patch-ID equality claim.
   Preserve the expected new config node union and exact workspace feature
   blobs; reject any substantive resolution not covered here.
5. Run normal hooks, focused pin/lock consistency and
   `bin/check-dev-workspace-deployment --workspace-root WORKSPACE --configuration-root CONFIG`
   on the final roots. Recheck workspace provider-fallback composition and
   read-only444 installed policy; no browser, CPU profile, source suite or
   whole-fleet build. Documented metadata/path checks are not a substitute for
   final system/app builds. Publish exact feature heads over SSH and refresh
   comparison/history packets without merging.
6. Review reuse is separate from build reuse. For literal workspace replay,
   use the existing certified-equivalence procedure if lead independently
   reconstructs the new tree and binds both earlier review ranges, target,
   reviewer and no-migration disposition. Configuration's NixOS package-set
   advance changes substantive build context: require a focused final review
   of that composition/compatibility and complete consolidated history after
   quick checks. One retained reviewer may cover both refreshed consumers;
   general, scope/proportionality and risk/compatibility lanes apply to this
   deployment composition; add architecture/repetition if handwritten logic
   or a nonmechanical interface resolution changes. Reuse unchanged CW/DW reviews; do not
   reopen their source packages. Any unproved replay or material resolution
   gets its affected review, not a mechanical-equivalence label.

### Build staleness, A10 reuse and deployment boundary

Build12 PASS remains immutable evidence for old exact heads. Result SHA-256
`cceb6409d6e0987fc20fce22171790a61cc15b8ece780509b3b33fdc97055e8a`,
completion `0866b793ded72999c1a6c18356bfc7b939122f001596c40f51719857d9a941ad`:
system `/nix/store/bbiic36cwy3k3k65f2hi7s0sx8vms40y-nixos-system-aitherdev-26.05.20261202.02c2b5b`,
app `/nix/store/wiq33ckf53b2v0c53aldp6pcgv47hyxd-dev-workspace-0.2.0`;
joined, no retry, activated=false. Do not relabel these as new-head outputs.

The system must be rebuilt: aitherdev's module selects `nixos-stable`, mapped
to nixpkgsStable (`flake.nix:122–124`), which changed 02c2→64ac. New root Ruby
tooling and other configuration inputs must also be retained. Preserve the
no-native/kernel-local-build guard and stop on a native/kernel cache miss or
forbidden local build.
The application needs a new exact derivation/build result too: workspace
`flake.nix:22–30` filters only work/archive, while the incoming documentation
file is inside `workspaceSource`, interpolated into the installed update skill
at line71. Equal feature-file bytes do not prove equal packaged source or
derivation. Evaluation may reuse cache, but only measured new derivation/output
identity can establish reuse. No new output path is guessed here.

A10's seven checks execute unchanged CW/DW/native/catalog/compiler inputs;
configuration/workspace heads appear as guards/result metadata, not selector
source inputs (`run-long-acceptance.sh:119–120,144–210`). Retain A10 at that
proven scope. After actual reconstruction, make an explicit fresh equivalence/
composition receipt binding A10's original heads to the refreshed consumers
and unchanged selector inputs; do not edit A10 JSON or blindly bypass its
head-equality guard. No full native rerun is justified solely by these consumer
rebases. An actual changed selector input invalidates that reuse and returns to
lead for the precise affected check.

After review, use one fresh final-build allocation/driver and evidence names,
retaining attempt12's proven pre-Nix cwd and
`confctl build --yes cz.vpsfree/machines/aitherdev` path. Bind the new exact heads,
packet/equivalence receipt and unchanged cache/05c roots. System build, fresh
generation proof, then app build; stop first, no automatic retry, all handles
joined. Preserve existing generations, build12, claims and journals. Do not
change the claim or a retained operation's source binding here: lead must use
the coordinator's source-aware preparation/recovery contract for the new exact
configuration after successful verification. No stale-snapshot bypass or claim
release. Deployment authorization is not merge authorization; keep explicit
repository/target integration approval and short claim/fresh-target checks.

No source conflict blocker is identified. Remaining gates are the actual
refreshed heads/lock identities, equivalence and affected review, new exact
system/app outputs, and the source-bound deployment preparation. Further
default movement or nonmechanical conflicts are precise stop conditions.

Stable session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## Deployment tooling repair plan (2026-12-07)

The [bounded repair plan](deployment-tooling-repair-plan.md) owns the four
post-deployment fixes: workspace-home propagation, bounded pause allowance,
manifest-root terminal admission and restoration independent of repository/window
sync. It records source evidence, compatibility, focused checks, one disposable
acceptance and predecessor-owned bootstrap/deployment ordering. This is planning
only; the successful deployment, completed maintenance journal and released
claims remain untouched. Lead owns plan/state summaries and later execution.
