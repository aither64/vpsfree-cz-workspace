# Package M: future model defaults

## Committed scope and status

Site catalog changes are accepted and published, awaiting the session's
independent final review. M2 also applied and verified the native future default
as recorded below. Shared workspace master remains unchanged by this package.
No deployment, integration or session lifecycle action was run.

- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-codex-goals-support/workspace`.
- Branch: `2026-12-10-codex-goals-support`.
- Repository: `git@github.com:aither64/vpsfree-cz-workspace.git`, target `master`.
- Final source base: `117ffdd37f4556ceb68a7c898e8ed92f873148e6` (shared master).
- Final head: `d33b3278c842070a88f2d60ec6b587df5154a108`.
- Remote feature ref was freshly verified equal to that head with `git ls-remote`.

The user requested future defaults `gpt-6.1-sol` → `gpt-6.2-sol` and
`gpt-6-astra` → `gpt-6.2-astra`. `config/agent-teams.nix` owns these site
selections. All 33 role selections across the existing presets now use the
requested IDs. Role efforts, prompts, access, team structure, policies, and the
`gpt-6-luna`/low utility are identical to the base catalog. Saved session and
team settings were not mutated or migrated. No `team configure` was run.

## File inventory and documentation placement

The substantive diff is five files, 26 insertions and 26 deletions:

| Path | Change / reader |
| --- | --- |
| `config/agent-teams.nix` | Six source assignments supply future role defaults. |
| `flake.nix` | Existing agent-team-policy assertions follow those assignments; provider/model lists and dependency pins stay unchanged. |
| `AGENTS.md` | Current agent guidance identifies the selected new default versions. |
| `docs/agent-teams.md` | Maintained team reference for workspace agents/operators, including current defaults and observer example. Existing retained-settings contract is preserved. |
| `test/agent_instructions_test.rb` | Existing documentation assertions use the requested Sol identifier. |

No new public interface or abstraction is introduced. Existing catalog consumers
are the selected generic dev-workspace runtime's team creation/member selection
and review fallback policy. The generic runtime has no production hardcoded old
Sol/Astra default requiring an edit; its Pi preset projection already chooses
6.2. No generic DW files, provider catalogs, locks, retained roster snapshots or
historical notes were modified. Exact native user-default ownership and its separately authorized M2 change
are recorded below; M2 changes no source commit.

## Support and compatibility evidence

The installed native home model cache
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/models_cache.json`
reported `client_version: 0.174.0`, fetched `2026-12-10T09:21:03.432474379Z`.
It contains exact slugs `gpt-6.2-sol` and `gpt-6.2-astra`, both with high/xhigh
reasoning support. Source Pi provider configuration already declares both IDs.
This establishes advertised identifier/effort support, not a new inference run.
No Codex release or native protocol change is needed for this package.

Catalog deployment is still required before future selections consume the new
site defaults. Existing saved settings remain the runtime's retained values.
The changes introduce no schema or migration and no new persisted-state format;
rollback selects the previous catalog for future selections. No new or existing
session was reconfigured as part of verification.

## Quick checks

All commands ran in the workspace feature worktree unless specified otherwise:

- `nix eval --json --file config/agent-teams.nix`: passed on the final source.
- Compared evaluated base and candidate catalogs after changing only expected
  role `.model` values: exactly 33 selections changed, all other values identical.
- Extracted the existing `agent-team-policy` jq predicate from `flake.nix` and
  ran it against the evaluated final catalog using the flake's pinned jq:
  passed (`true`). This covers the full existing catalog policy predicate.
- `nix-instantiate --parse flake.nix`: passed.
- `nix shell --inputs-from . nixpkgs#ruby nixpkgs#jq --command ...` ran
  `ruby test/agent_instructions_test.rb`: final head passed 10 tests,
  234 assertions, zero failures/errors/skips.
- `git diff --check master..HEAD`: passed. Feature worktree/index clean.
- No declared hook framework or active hook path exists; common hooks are sample
  files only. Ordinary Git hooks were not bypassed.
- No `.github` workflow files exist in this workspace repository, so no workspace
  CI run was triggered or claimed. The packaged `agent-team-policy` composition
  derivation was not built; that longer package check belongs after independent
  review and the final composed runtime selection.

## Whole-branch history and migration inventory

The one substantive commit is:

`d33b3278c842070a88f2d60ec6b587df5154a108 workspace: use Sol and Astra 6.2 for future team defaults`

The worktree initially used remote master
`978b70d691021325e43883ac9415fe489bb93bf0` and produced temporary local head
`0b5049972`. It was rebased onto shared master `117ffdd37...` before publication.
`git range-diff 978b70d6..0b5049972 master..HEAD` reported the commit equivalent
(`=`); final-head quick checks passed afterward. No published feature history
was rewritten. Relative to remote master, the published branch additionally
contains existing coordination commits `261723e6b` and `117ffdd37`; those are
shared-master tracking history, not superseded implementations of this package.

No obsolete approach, unapplied transitional path, repeated dependency/input
update stream, generated update stream, or migration exists in this package.
No migration was merged, released, deployed or externally consumed. The commit
bundles catalog values, their existing assertions and matching current guidance
because they describe and verify the same future selection behavior.

## Remaining work and resources

Lead owns acceptance, combined final independent review and any subsequent
integration/deployment. Review should include the complete workspace range and
explicit no-migration/history conclusion. The narrow package has low reversible
configuration risk; final session review may use the higher goals-feature risk.
No services, machines, build roots or sizeable output were created. Temporary
small JSON/predicate/message files are under
`/tmp/codex-goals-model-defaults-implementer2`; they can be discarded after
acceptance, and are not needed for recovery.

Native user-default follow-up: the lead accepted the ownership/proposed-change
packet and authorized bounded M2. Its one-key execution and preservation checks
are recorded below; all retained selections are preserved.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

## Native user-default proposal (prepared before M2 execution)

Lead accepted the committed source package at `d33b3278...`; this bounded
clarification does not reopen or rerun those checks.

Exact owner:
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/config.toml`.
It is a regular user-owned file (`aither:users`, mode `0600`), not a symlink or
Nix-store generated config. The selected runtime source's
`libexec/workspace-host:4186` derives this native home from the workspace registry;
`prepare_codex_home!` at `:4208` creates/checks the directory, storage and log
locations without generating this user config. No tracked site declarative
source owning its current model scalar was found. Its narrowly read facts are:
`model = "gpt-6-astra"` and `model_reasoning_effort = "xhigh"`. No other config
content or credentials were printed or retained here.

Proposed change, preserving effort and every other key:

```diff
-model = "gpt-6-astra"
+model = "gpt-6.2-astra"
```

The installed native Codex source at
`2d42293d1d32079068f1e4ed8aa70fdbf146ec01` supports the user-config setter
`config/value/write`. Its `ConfigValueWriteParams` in
`codex-rs/app-server-protocol/src/protocol/v2/config.rs:1204` accepts `keyPath`,
`value`, `mergeStrategy`, exact `filePath`, and `expectedVersion`. The manager
(`codex-rs/app-server/src/config_manager_service.rs:313`) permits only the active
user-config path, validates its expected version, and applies the requested
key edit through the normal TOML edit builder. No private helper or broad config
regeneration is needed.

Prepared request shape (the version must be obtained freshly, not copied from
this record):

```json
{
  "keyPath": "model",
  "value": "gpt-6.2-astra",
  "mergeStrategy": "replace",
  "filePath": "/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/config.toml",
  "expectedVersion": "<fresh active user-layer version>"
}
```

After lead sequencing/authorization, first read `config/read` with layers and
filter in memory to this exact user layer/version and the two scalar facts.
Require the old model and unchanged xhigh effort; never print the complete
response. Retain the prior TOML map in memory only, apply the one-key setter with
that version, then verify `status: ok`, exact canonical response path, mode
`0600`, new model and unchanged effort. Compare the resulting parsed map with
the prior map after substituting only `model`; stop/report if any other key
changed or the API reports an overriding layer. A version conflict requires
re-reading and reconciling, not an unconditional retry.

Recovery uses the same setter with a freshly read version and the inverse
single scalar `gpt-6-astra`, only while the current model is still the exact
value written by this operation. This preserves independent later config edits.
Do not restore the whole file or retain a credential-bearing config backup in
tracking/commits. Lost/uncertain write responses require a filtered read to
reconcile the current value/version before another mutation.

This is a user default for future native config resolution when the caller does
not supply an explicit model. It does not rewrite a thread or roster. Native
protocol comments at `config.rs:1225` explicitly identify model/reasoning effort
as session-static defaults that are not hot-reloaded into loaded threads, even
when batch config writes request runtime reload. The value-write path only
persists config; it does not run a loaded-thread settings change. Workspace
retained provider/resume operations pass their stored thread model and effort
explicitly (selected runtime `portal/cmd/workspace-portal/codex_provider.go:230`).
Thus the proposed default edit preserves running selections and retained team
settings. At proposal preparation no restart, session/team reconfiguration or
live write had been run; the subsequent M2 receipt follows.


## M2 native-default execution receipt

The lead explicitly authorized the one-key native default change after accepting
M and its ownership proposal. The existing source commit
`d33b3278c842070a88f2d60ec6b587df5154a108` is unchanged by M2.

Exact user-config path:
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/config.toml`.

- Before mutation, confirmed a regular canonical file, mode `0600`, owned by
  `aither:users`; the two guarded scalars were `model = "gpt-6-astra"` and
  `model_reasoning_effort = "xhigh"`.
- Fresh native `config/read` selected the exact active base user layer and its
  current version in memory. The file was unchanged immediately before mutation.
- One `config/value/write` attempt supplied that fresh `expectedVersion`, exact
  path, `keyPath: "model"`, `mergeStrategy: "replace"` and value
  `"gpt-6.2-astra"`. Response status was `ok`, with the exact canonical path and
  no overriding layer. No conflict, uncertain response or retry occurred.
- Native readback returned the new model and unchanged `xhigh` effort; the new
  user-layer version matched the successful setter response and differed from
  the pre-write version.
- Compared parsed TOML maps in memory: only `model` changed. Every other semantic
  key, canonical path, regular-file type, mode `0600`, owner and group were
  preserved. No raw config, full API response, credentials or backup were
  printed or saved in tracking.

Effect remains the future implicit native default described by the source proof
above. No loaded-thread settings, saved session/team selections, efforts, package
selection or services were changed. No restart or lifecycle action was run.
Recovery, if subsequently authorized, remains a fresh read and inverse one-key
CAS; it must preserve later concurrent changes. M2 is complete and capacity is
available. Independent final review of the source M/goal deliverable remains
with the lead.
