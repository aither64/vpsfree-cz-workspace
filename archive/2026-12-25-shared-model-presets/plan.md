# Share model presets across Codex, Pi and Snajpagent

## Proposed behavior

Prioritize Codex and Snajpagent. Use one workspace setting for each Standard
and Daybreak model, with optional per-backend overrides. A future upgrade to
a supported model should take one edit to the shared preset.

Keep Pi work small. Include Pi if the shared resolver and straightforward
catalog entries are enough. If Pi needs dedicated runtime changes or extended
investigation, keep its current preset as an explicit override and record
the gap. Pi must keep working, but upgrading it can wait.

| Role family | Standard | Daybreak |
| --- | --- | --- |
| Sol | `gpt-6.1-sol` | `gpt-6.1-sol` |
| Astra | `gpt-6.3-astra` | `gpt-6-astra` |

Keep the existing team sizes and efforts. On a Full team the lead uses Sol/high,
the architect Astra/xhigh, and implementers, reviewer and observer Sol/xhigh.
On Lead and reviewer the reviewer uses Astra/xhigh. Keep compatible explicit
lead overrides local to the lead. Preserve the existing choice of provider,
supported team types, opt-in behavior, utility models and manual model controls.

Remove the site's automatic Codex switch to `gpt-daybreak-blue-latest`.
A new cyber-policy failure must remain visible without an automatic provider
change, model change or continuation. Keep explicit Daybreak selection and
Snajpagent's separate gateway availability handling.

## Why the models differ

The active portal opts Codex into `blue-v2`. The runtime translates the two
Standard model IDs to the corresponding Daybreak models in Go. Pi and
Snajpagent read the older package setting, which gives every role `gpt-6-sol`.
The browser mirrors this split. Changing that single string would still
give every role the same model.

Pi's direct subscription catalog lacks both target IDs. Snajpagent also
checks for the old literal model in creation and recovery, and its host menus
lack the new pairs. An administrator needs to be able to change a default
without changing how a backend validates access.

## Implementation order

1. **Define the choices once in the workspace.** Put the two model families
   and their Standard and Daybreak IDs in `config/model-presets.nix`. Reference
   them from `config/agent-teams.nix` and package the same choices for the
   runtime and paired portal in `flake.nix` and
   `config/portal-serving-forward.nix`. Use the shared value by default and
   allow each backend to override it. Keep role, effort and headcount in
   the existing team catalog.
2. **Make the runtime consume those settings.** In `dev-workspace`, extend
   the existing package policy and `portal/internal/teamruntime` resolver to
   accept role-specific choices from configuration. Resolve the appropriate
   preset for each backend before applying a lead override. Use the same
   resolved roles in the existing New session preview, supported CLI starts,
   validation, saved request and actual launch. Remove fresh-start assumptions
   about specific model names from Snajpagent admission and the existing
   browser controls. Each adapter still checks its own provider capabilities.
   Do not silently substitute another model, program or backend.
3. **Enable the Snajpagent models.** In `vpsfree-cz-configuration`,
   extend Aitherdev's `snajpagent-direct.nix` subscription and private IRC
   gateway menus for Sol/high, Sol/xhigh and Astra/xhigh. Adjust the runtime's
   menu validation to accept those declared additions while checking the
   original gateway and separate fallback. Verify native catalog support
   before advertising a selection. Keep the provider catalogs as capability
   lists, with no second set of preset defaults. Newly introduced models may
   need catalog work even when the preset itself changes in one place.
4. **Remove the obsolete route independently.** Set `rules = [ ];` in
   `config/provider-fallback.nix` and update its composition check. The
   retired rule is the only one there. Keep the generic fallback engine and
   the readers for pending operations. Update the site operator guide and
   remove the obsolete alias from active examples. Document the shared
   settings and override path for maintainers in `docs/agent-teams.md` and
   the supported selection behavior in the runtime's portal guide. Update
   Pi guidance only if its behavior changes.

## Compatibility and rollout

- Keep saved sessions, rosters, forks and accepted retries on their exact
  saved settings. Retain readers for the single-model preset and Codex
  `blue-v2`. Bind new requests to their resolved roles and policy revision.
  Validate retained records from their saved data, including the Go receipt
  checks and Ruby reservation reader. Reject stale unsent drafts for review.
  Preserve existing fallback journals without starting a new transition.
- Use the existing package contract where it can express this. If new saved
  fields are required, version them and ship compatible readers first.
  Exercise mixed versions with disposable state. No database migration,
  client regeneration, Codex upgrade or new native protocol is expected.
- Publish the runtime feature revision, update the nested workspace input and
  matching host module through its configured channel, then check the final
  locks with `bin/check-dev-workspace-deployment`. Verify the selected portal,
  CLI, writer and runtime agree. Install compatible readers and provider
  menus before enabling the shared choices. Keep the application in the
  user profile. The obsolete rule can be disabled independently.
- For recovery, withdraw the new selection for fresh starts while retaining
  readers and catalogs needed by saved work. Check pending records before
  switching to any older package. Keep the dead alias disabled on rollback.
  Activation and default-branch integration are separate actions.

## Acceptance

- In a fixture, change one shared model ID and verify that each backend using
  the default picks it up and an explicit override stays unchanged.
  For Codex and Snajpagent, compare preview, saved choices and launched
  model/effort for each supported team, including Solo, multiple implementers
  and the Astra reviewer where available. For Pi, use the existing catalog
  and preset checks. Skip a separate Pi rollout or live test campaign.
- Check Standard, explicit lead overrides, missing model or effort, missing
  Daybreak access and private IRC compatibility. Exercise saved legacy
  selections, retry after a settings change and refusal by incompatible
  readers. Prove a new cyber-policy failure on either Codex provider creates
  no automatic switch or retry and unrelated availability handling still works.
- Start with focused Go, browser, Ruby and Nix policy checks in the owning
  environments. After committed quick checks and independent review, run
  runtime package and workspace composition checks, isolated creation and
  recovery tests, and host evaluation. Verify the actual provider catalog
  before rollout. After an authorized activation, check fresh session starts,
  portal health and continuity of existing conversations.

## Additional request for running workers

After the first reviewed release, separate a running Direct worker's message
and same-provider settings checks from the model offers for new launches.
Use the worker's existing launch record when the latest menu differs. Keep
the original choices, provider and access checks. Avoid changing the native
protocol, saved configuration or worker processes. Verify additive and
removed choices and reject mismatched workers and different credential
sources. Retain the current primary for the viewer-only reconnect.

## Delivery previews

Use the existing right-side dismiss icon on settled unsent messages. Keep drafts and server evidence intact. Reconcile previews on chat display by exact identity, preserving separate identical messages and pending work. Cover both paths in browser tests. Keep the existing package and rollback procedure.
Also cover the Snajpagent citation display and Copy message in the portal guide and tests.

Preserve ordinary Send previews on tab reload. Explain the wait when
an active turn prevents delivery. Keep statuses free of message text,
preserve original delivery intent and rely on worker receipt proof.

## Active turn and room follow-up

Investigate the delayed plain Send and team room failures.
Preload the joined room while Conversation is visible. Reuse its signed
messages during refresh without waiting on the filter click. Avoid a
second background poller. Prevent a transient lack of activity data
from presenting an idle Send for an active turn. Keep existing accepted
messages and delivery mode intact. No live steer, replay or interruption.

## Model switches

Restore compacted conversation access immediately. Expand fresh gateway
and subscription launches using the listed models for each provider.
Use gpt-6.1-sol for Standard Sol. Keep existing work running, verify
deployment on Aitherdev, then integrate the final heads. Test the actual
provider change paths including restrictions in the installed writer.

## Revised standard and deployment request

The final user instruction replaces Standard Sol 6.2 with Sol 6.1 and
authorizes deployment and merge of all changes after verification.
Use the same Standard roles on gateway and subscription. Keep the
original Daybreak Astra projection. Install the additional provider
lists, then switch the primary and viewer after rechecking inventory.
Test changes of provider on an eligible Solo owner. The installed
Full and fixed Direct owners refuse a different provider. Keep them
running with their original choices and make that limitation explicit.
