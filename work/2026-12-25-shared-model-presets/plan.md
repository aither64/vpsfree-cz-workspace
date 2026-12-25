# Share model presets across Codex, Pi and Snajpagent

## Proposed behavior

For new sessions, configure all three backends to use the same Standard and
Daybreak model choices for each role. Keep each backend free to select a
different preset through configuration. A future upgrade to a supported model
should take one edit to the shared preset.

| Role family | Standard, unchanged | Daybreak |
| --- | --- | --- |
| Sol | `gpt-6.2-sol` | `gpt-6.1-sol` |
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
   `config/portal-serving-forward.nix`. Assign the same value to all three
   backend settings here. Allow any one assignment to point to a different
   value. Keep role, effort and headcount in the existing team catalog.
2. **Make the runtime consume those settings.** In `dev-workspace`, extend
   the existing package policy and `portal/internal/teamruntime` resolver to
   accept role-specific choices from configuration. Resolve the appropriate
   preset for each backend before applying a lead override. Use the same
   resolved roles in the existing New session preview, supported CLI starts,
   validation, saved request and actual launch. Remove fresh-start assumptions
   about specific model names from Pi projection, Snajpagent admission, and
   browser code. Each adapter still checks its own provider capabilities. Do
   not silently substitute another model, program or backend.
3. **Enable the target models.** Add verified subscription model descriptors,
   thinking levels and routes to Pi's direct catalog in
   `config/pi-direct-{models,providers}.json`. In `vpsfree-cz-configuration`,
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
   the supported selection behavior in the runtime's portal and Pi guides.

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

- In a fixture, change one shared model ID and verify all three backends
  pick it up. Override one backend and verify the other two stay unchanged.
  Compare preview, saved choices and launched model/effort for every
  supported team, including Solo, multiple implementers and the Astra reviewer.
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
