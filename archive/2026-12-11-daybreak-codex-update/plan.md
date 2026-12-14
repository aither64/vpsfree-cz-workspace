# Daybreak model migration and Codex update

**Current implementation scope.** The user authorized the Codex upgrade and manual Daybreak selection. Automatic policy-refusal fallback migration is excluded. The initial proposal below is historical where it differs from [design.md](design.md).

## Requested outcome and scope

Prepare an implementation plan for replacing the retired Daybreak aliases in
the workspace portal, preserving automatic fallback on cybersecurity errors,
and updating Codex for both the portal and aitherdev. The aliases
`gpt-daybreak-blue-latest` and `gpt-daybreak-red-latest` stop working on
December 14, 2026, according to the user's OpenAI email.

Implementation is authorized by the user after planning. The user requires
fallback to preserve the same model and reasoning effort and enable Daybreak,
retaining the provider transition to subscription OpenAI where needed.
No default-branch integration is authorized.

The user's later instruction, "use whatever is latest at numtide", selects
**Codex 0.175.0** at Numtide `llm-agents.nix` revision
`3c86edb22294daf3848ca9a86b0577276c52abb1`, checked on December 11. Freeze that
revision for implementation. OpenAI's newer 0.177.1 is not the selected target.
The signed cache closure has not yet been verified.

## What Daybreak means now

The model and Daybreak choice are separate. A supported explicit model such as
`gpt-6-sol` selects the model; Daybreak requests the account's authorized cyber
access program. The account/workspace must retain the required access.

For the CLI, the email's example becomes:

```sh
codex -m gpt-6-sol -c daybreak=true exec 'YOUR EXISTING PROMPT'
```

Keep the workflow's other options. Interactive users select the model with
`/model` and use `/daybreak` to enable it. The portal uses App Server requests,
so changing a CLI default or model string alone is insufficient.

Codex 0.175.0 source establishes these separate interfaces:

| Purpose | Native interface |
| --- | --- |
| Discover caller/model availability | `model/list`: `availableAccessPrograms.cyber` and `daybreakAvailability` |
| Save the initial choice | `thread/start.daybreakEnabled` |
| Change a persistent thread's choice | `thread/metadata/update.daybreakEnabled` |
| Read the saved choice | `thread.daybreakEnabled`, including an unset value |
| Select treatment for a turn | `turn/start.cyberAccessProgram`: `standard`, `daybreakBlue`, or `daybreakRed` |

The saved flag neither grants access nor independently selects a turn's program.
These fields include experimental APIs; generate the experimental schema from
the exact packaged executable. Checked-in public TypeScript omits some fields.
Do not guess Blue/Red eligibility from model names, or assume Red account access
always means sending `daybreakRed`. Resolve accepted programs from discovery.

## Current implementation and affected repositories

The workspace selects runtime `eee5aab473ed08c86a7e6e27d9556b85da5ca816`,
codex-web `d69f424f00757c503f34ec54aab0aa118ec137e4`, and Numtide
`08b7e31f36a9e1edbbe03075e53bf384193cb41d` for Codex 0.174.0. Configuration
master `8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d` selects the same runtime.
These are source/pin observations, not live deployment identity verification.

| Repository | Intended changes |
| --- | --- |
| `codex-web` | Native model metadata, saved Daybreak choice, explicit turn program, durable delivery options, capability-based settings UI, protocol/catalog compatibility for 0.175.0 |
| `dev-workspace` | Per-worker settings and lifecycle propagation, creation/Team/Fork controls, fallback transactions and proofs, migration/recovery, Codex packaging and naming compatibility |
| Workspace | `config/provider-fallback.nix`, its composition check/docs, nested runtime pin and lock |
| `vpsfree-cz-configuration` | Matching `dev-workspace` channel selection for aitherdev; system and `codex-ds` acceptance |

Preserve the `vpsfree-dev-workspace` extension revision and unrelated inputs.
The current configuration derives system Codex from the runtime's `codex-native`
output. Its sibling `llm-agents` channel is not the system Codex selector and
should change only if another affected consumer requires it.

Current fallback is an exact terminal `cyberPolicy` rule from `codex-lb` or
`openai` to subscription provider `openai` and `gpt-daybreak-blue-latest`.
It preserves the failed turn's effort, changes only the failing worker, and
allows one transition per chain. It uses the existing durable worker/provider
switch and continuation workflow. The policy target currently has only provider
and model fields; codex-web settings and turn options lack Daybreak fields.

## Implementation sequence

### 1. Freeze the candidate and settle the native contract

- Create isolated initiative worktrees for the four repositories, starting from
  freshly fetched defaults. Read their current instructions and update skills.
  Resolve the live same-session roster before assigning work; do not invent one.
- Prove substitution of the unchanged Numtide native package and complete signed
  closure into an empty store with local/remote builds, fallback and IFD disabled.
  Record revision, derivation/output, native hash, patches and actual daemon
  identity. A miss blocks the package upgrade; retain the working selection.
- Generate the 0.175.0 experimental App Server schemas and inspect its exact
  config and model catalogs. Validate the public and runtime protocol corpora.
- Query the destination provider's actual model/program/effort availability.
  Preserve the exact failing model and reasoning effort in automatic fallback;
  select Daybreak only when that unchanged combination is available. Legacy
  alias migration is separate and must establish the explicit underlying model. Inventory Red alias use
  separately; do not silently map it to Blue or an arbitrary model.
- Record the final design and verification brief in `design.md`, including
  queues, native helper/goal propagation, persistence and compatibility gates.

### 2. Add Daybreak to the shared client and settings contract

- Carry caller-specific program availability through model discovery. Distinguish
  unknown metadata, enrollment required, unsupported model, and available access.
- Represent unset, explicitly off and explicitly on without collapsing old
  records into a new default. Use native thread metadata for persistence and
  verify the saved value after updates; do not send it to `thread/settings/update`.
- Resolve the saved preference against the current provider/model and pass the
  explicit program for each managed turn. Off requests Standard where supported;
  a model requiring Daybreak cannot be presented as successfully running off.
- Extend normalized delivery options, settings proofs and request digests so
  Daybreak is part of the immutable execution selection. Cover ordinary sends,
  queue release, retries, recovery, continuations and resumed workers. Preserve
  original unknown-outcome requests rather than changing them during retry.
- Expose a capability through existing backend operations and settings forms.
  Codex implements the native mapping; other adapters explicitly report support
  or absence. Shared UI must not branch on backend names or imply unsupported
  Daybreak is available. Compare representative adapters through shared consumers.
- Refresh only the required 0.175.0 compatibility fixtures and catalog provenance.
  Preserve retained strict and prompted utility contracts and their older fixtures.

### 3. Wire portal workers and the existing UI

- Put a Daybreak control beside existing provider/model/effort controls, using
  their validation, save feedback and busy-state conventions. Show confirmed
  state and why an unavailable choice cannot be used.
- Carry the choice through new sessions, direct team members, Team edits,
  Fork/plan-derived creation, restart, resume and provider switches. Preserve
  existing member model, effort, access and instructions except for explicitly
  migrated aliases. Do not rewrite the saved roster from new catalog defaults.
- Keep updates scoped to the addressed worker. Verify native Daybreak propagation
  for helpers and goal continuations on 0.175.0; prevent root/default propagation
  from overriding independently saved managed-worker selections. Resolve any
  managed-policy restriction explicitly rather than promising unsupported scope.
- Do not enable Daybreak globally in the shared Codex home. Naming and verification
  utilities retain their own selection and contracts; ephemeral threads cannot
  accept the persistent `daybreakEnabled` field.

### 4. Preserve automatic cybersecurity fallback

- Extend the policy target and durable switch intent with Daybreak selection.
  Update the site rule to inherit the exact failed model and enable Daybreak.
  Keep subscription provider `openai`, original effort and the existing continuation.
- Include Daybreak in route equality. Same provider and model with Daybreak off
  must still be able to transition to on; an already identical enabled target
  must not consume another transition or loop.
- Before switching, validate authentication, exact model, program and captured
  effort. Missing access or metadata holds the operation with actionable status;
  it does not select another model, weaken effort, or claim Daybreak succeeded.
- Extend existing source/destination proofs, settings snapshots, receipts and
  freshness checks. Persist the destination's choice and submit its resolved
  program before continuing. Selection success alone is not continuation success.
- Preserve the exact `cyberPolicy` trigger, cybersecurity preference, one-transition
  budget, deadline/backoff, cancellation, browser-closed operation, concurrent-input
  fences and original operation identities. Do not add refusal-text matching,
  usage-exhaustion routing, original-prompt replay or a second retry engine.

### 5. Migrate retained selections and update consumers

- Inventory active and recoverable saved aliases in settings, rosters, defaults,
  provider operations and queued requests. Prepare a bounded, idempotent migration
  of idle current selections to an explicit model plus Daybreak. Preserve history,
  unrelated selections and historical alias evidence.
- Introduce only necessary versioned state/policy changes. Retain readers for old
  records and prohibit older packages from silently ignoring new execution options.
  Test absent/false/true values and interruption/restart at each write boundary.
- Never rewrite frozen accepted/unknown submissions or in-flight operation targets.
  Recover them under their original contract; if a retired alias prevents recovery,
  expose that specific held operation for supported cancellation/recovery instead
  of retargeting it or sending twice. Archived history stays intact; resume/revive
  must apply the supported selection migration before new dispatch.
- Pin the published codex-web revision consistently in runtime Nix and Go inputs;
  tidy modules and refresh/verify the final vendor hash. Update the scoped Numtide
  input, assembly checks, naming exact-version prerequisites and native fixtures.
- Publish dependencies before consumers. Select the same final runtime in the
  configuration's existing confctl channel and the workspace's direct nested URL.
  Generate locks through their owners and run `bin/check-dev-workspace-deployment`.

### 6. Review, verification and rollout

Complete intended changes, quick checks and commits, consolidate superseded pins,
and obtain mandatory independent final review of complete histories, migration
provenance and final diffs. Then run the applicable longer checks through the
installed monitoring workflow. Planning alone does not require that review.

Use the existing coordinated aitherdev deployment and workspace maintenance
process once implementation and activation are authorized. Build exact committed
system/application outputs, retain recovery roots, reserve the machine, activate
the system before the dependent user-profile application, and use the supported
idle/maintenance native restart. Account for a brief portal outage. Do not add
the application to system configuration or merge configuration to deploy it.

Verify system CLI, packaged CLI and actual App Server/daemon identity separately;
also verify terminal/browser operation, session naming, saved conversations,
team workers, one benign Daybreak request and synthetic automatic fallback.
Validate the managed DeepSeek config and its documented small `codex-ds` request.
Use disposable state for native probes and never copy production credentials.

Application recovery is forward-only through the original transition or a corrected
newer package. Retain journals, receipts, conversation data, system generations
and native roots. An old binary reading a snapshot does not prove safe downgrade
writes or mixed-version operation. Merges require separate explicit direction for
the repository/target set; finishing this work does not authorize archival.

## Acceptance and verification brief

| Area | Required evidence |
| --- | --- |
| Native contract | Exact packaged 0.175.0 experimental schemas/config match both clients; request capture confirms the chosen access program reaches inference |
| Manual selection | On/off, unavailable/unknown catalog, model/provider change, save failure, refresh, terminal resume, restart and fork retain accurate state |
| Workers and helpers | Independent lead/member settings; Team/Fork/plan creation; native child and goal continuation semantics; no unintended global enablement |
| Automatic fallback | Both source providers, lead and member, preserved low/high/xhigh where supported, same-model off-to-on transition, browser closed, one transition, persistent destination and successful continuation |
| Failure/recovery | No access/unsupported effort, already-on failure, disabled preference, stale/duplicate events, cancellation, concurrent input, lost acknowledgements and restart yield no duplicate send |
| Persistence | Old missing fields and both aliases, idle selection migration, archived resume, old journals/receipts, queued input and uncertain outcomes preserve their identities and recovery rules |
| Upgrade | Signed no-build cache proof, matching pins/native identities, materialization, final vendor dependency check, naming catalog/version and managed lifecycle checks, 0.174-to-0.175 saved-state resume/fork |
| Deployment | System then application activation, portal health, naming, providers, terminal/browser continuity, Daybreak canary and unchanged DeepSeek authentication |

Use focused Go, Ruby and browser tests in each repository's Nix environment,
plus protocol/config validators, policy composition and package-contract checks.
Long native fixtures must use the exact Numtide binary, synthetic benign provider
traffic and disposable state. Do not attempt to induce a real cybersecurity
rejection to test fallback. Add regression cases to existing suites rather than
creating a separate test framework. No implementation tests have run yet.

## Documentation and remaining decisions

Update codex-web's reference for the public contract; runtime provider/retry and
portal guides for supported behavior and migration; the workspace fallback guide
for the concrete site policy. Update the configuration operations guide only if
repeatable deployment behavior changes. Keep this rollout's revisions and results
in session records. Apply the user-facing writing skill to product copy before
committing implementation. No production KB publication is planned.

Implementation gates are the signed Numtide closure, actual account/model/program
availability, alias inventory/mapping, and exact 0.175.0 helper/queue propagation
behavior. Finish migration before December 14 where possible. If a gate prevents
that, report the affected workflows and concrete blocker rather than declaring
alias removal or the upgrade complete.

## Sources checked

- User-provided OpenAI deprecation email and subsequent fallback/Numtide directions.
- [Selected Numtide package metadata](https://github.com/numtide/llm-agents.nix/blob/3c86edb22294daf3848ca9a86b0577276c52abb1/packages/codex/hashes.json).
- Codex 0.175.0 [thread protocol](https://github.com/openai/codex/blob/rust-v0.175.0/codex-rs/app-server-protocol/src/protocol/v2/thread.rs), [turn protocol](https://github.com/openai/codex/blob/rust-v0.175.0/codex-rs/app-server-protocol/src/protocol/v2/turn.rs), [model discovery](https://github.com/openai/codex/blob/rust-v0.175.0/codex-rs/app-server-protocol/src/protocol/v2/model.rs), and [native regression tests](https://github.com/openai/codex/blob/rust-v0.175.0/codex-rs/app-server/tests/suite/v2/cyber_access_program.rs).
- [Daybreak API guidance](https://developers.openai.com/api/docs/guides/daybreak), consulted for the model/program distinction; the portal uses the App Server contract above.
- Workspace `config/provider-fallback.nix`, `docs/operations/provider-fallback.md`, the four repositories' update skills, and runtime provider/retry/package/transition documentation at the recorded revisions.
