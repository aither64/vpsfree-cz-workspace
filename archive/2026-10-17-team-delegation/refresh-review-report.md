# Independent review of refreshed deployment deliverable

No unresolved Blocking, Important or Advisory findings in the final ranges
below. The deliverable may proceed to its required longer verification; this
review does not establish deployed acceptance or authorize integration.

## Finding resolved during review

The preliminary workspace refresh placed the schema-5 site policy before its
supporting runtime pin. That intermediate revision paired
`config/agent-teams.nix` schema 5 with runtime `27ffc685`, whose catalog generator
accepts schema 4 only. The previous review packet had correctly required the
capable runtime first. This was a general-lane history/dependency ordering issue.

The lead reordered the unchanged patches: `8a110682` selects the capable
runtime, then `59449dfb` introduces the site policy. I independently checked the
ordered history and `git range-diff`: both patches are unchanged, and the final
tree equals `72c0a1b9` exactly. The issue is closed in the reviewed final history.

The original R1 and R2 findings are also resolved. Fresh selection acceptance
now bounds the complete creating-journal envelope, including escaping, lead
overrides, the maximum slug component and newline. The Ruby writer separately
checks the exact encoding before publishing or replacing a journal. Completing
creation removes the tmux identity and shortens the state string, so it cannot
grow that record. The unmanaged `full` recipe retains its preceding three
specialists, while the installed site's new Full team has two implementers.

## Scope and exact final history

Independent reviewer: `/root/refresh_review`, assigned installed fallback
policy `gpt-6-astra` / `xhigh`, catalog digest
`437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd`.
No retained reviewer exists, and the preceding external reviewer is unavailable
in this managed conversation. I performed all four lanes directly, with no
nested agents: general, architecture/repetition, scope/proportionality, and
risk/compatibility. Overall risk remains High for persistent creation recovery
and coordinated package deployment.

Both environment markers and `dev-session current` matched
`2026-10-17-team-delegation` in `/home/aither/workspace/ai/vpsfree.cz` before
accessing its records. Application sources, Git history and runtime state were
read-only; this report is the only file written by the reviewer.

Reviewed complete series and final diffs:

- **dev-workspace**:
  `27ffc685e2c8de02ebb689f6cecc2e7137f28e49..c38ab3568d260817bd99e93b65887efa46fd6da5`.
  Commits: `67a1d1c783b18552f0624e4cd69ce9016632d3d1` (counts, creation,
  validation, tests and owning documentation), then
  `c38ab3568d260817bd99e93b65887efa46fd6da5` (fallback lead delegation policy).
- **workspace**:
  `39b9ce5285d09668f03d2bf765ab9c7d93ca142a..59449dfbee40ff1f11397f7068ade3c570a36065`.
  Commits: `8a110682a6a6c54dc9934e3fb56ad37640fa54ac` (nested runtime pin),
  then `59449dfbee40ff1f11397f7068ade3c570a36065` (site composition, policy,
  documentation and checks).
- **vpsfree-cz-configuration**:
  `3ae43f560ec7c0e6400322a5777118232dcdb26b..976c7ca4ad7140a83146f0642c2b1b20bdae7c49`.
  Sole commit: `976c7ca4ad7140a83146f0642c2b1b20bdae7c49` (confctl-generated
  matching channel pin, retaining its generated changelog).

Each base is the merge base of its final head. All three worktrees were clean
and matched these heads at the final inspection. Locally recorded remote refs
contain them only on this session's feature branch; no containing release tags
were present. Deployment/release provenance additionally comes from the packet
and session records, which state that none of these feature revisions has been
deployed, merged or released.

**Whole-branch conclusion:** the commit split is coherent, with supporting tests
and documentation beside the behavior they explain. No obsolete approach,
corrective fixup series or unused branch-only compatibility path remains. The
runtime rebase preserves both remediated patches exactly. Later baseline
coordinator changes affect execution, notifications, preflight and background
pickup; they do not replace the catalog or creation-selection boundaries
changed here. The reviewed runtime includes that current baseline.

**Repeated-update conclusion:** each final consumer range has exactly one
runtime update. The old workspace pin commits `b347b3f` / `603a8521` and
configuration pins `c9ed3e3` / `a064244f` are superseded, outside the final series.
There is no redundant repeated update stream or retained intermediate pin.
Workspace's nested input and configuration's `devWorkspace` channel are two
distinct consumers, both selecting `c38ab356`. Only their corresponding lock
nodes changed; the extension revision, other identities and follows paths are
preserved. Historical rollout SHAs remain evidence, not a reason to retain
superseded commits.

**Migration lineage: no migrations.** No database, roster or receipt conversion
migration appears in any final range. Deployed catalog schema 4 remains readable
with its original raw digest; unmerged schema 5 is introduced directly. There
is no intermediate unapplied schema transition. Existing records and saved
prompts are not rewritten. Older packages cannot replay new repeated-role
creation snapshots; documented forward-only recovery is an intentional
compatibility boundary.

## Architecture, scope and deployment assessment

The generic runtime owns count validation, stable address expansion, creation
size admission and persisted selection validation. The site owns its lineup and
role instructions. I inspected the unchanged extension at `767dfd587e34`, which
passes `teamConfig` through to the selected runtime, and configuration's existing
channel-to-input mapping and aitherdev host-module consumer. No equivalent
downstream implementation is introduced.

Count limits, address collision checks and per-role contiguous indices cover
the new public contract. Saved indices are retained by retry/fork behavior and
the next member uses the next index. The Go, Ruby and Nix checks enforce the
same contract at their existing boundaries; the bounded per-role counter logic
does not introduce a separate dispatch or persistence abstraction. No model,
access, default preset, native child capacity, scheduler or retained-prompt
refresh mechanism is added. Smaller-team lead ownership remains explicit.

Durable contracts are in runtime session/portal documentation and the site team
guide; the configuration operations guide owns aitherdev ordering and recovery,
while this rollout's exact artifacts remain in session records. System activation
must precede application profile selection under the same `vpsfree:aitherdev`
reservation. The application remains in the user profile. No managed-node
rollout, database/client migration or machine reboot follows from this feature.

## Verification and residual gaps

Independently passed:

- `git diff --check` for all three final ranges.
- Paired deployment checker against the final workspace and configuration locks;
  it reports runtime `c38ab3568d260817bd99e93b65887efa46fd6da5`.
- Focused tests through the runtime's Nix development shell:
  `go -C portal test -mod=readonly ./internal/agentteams ./internal/teamruntime ./internal/workspacecodex -run 'Test(InitialMemberCounts|InitialCounts|CatalogCounts|DirectCreationRepeatedRoles|RepeatedImplementerPreset|PreviousUnmanagedFullPreset|FreshPresetSize|PersistedExpandedJournal|FallbackLeadDelegates)' -count=1`.
  All three packages passed, including the prior retry and journal-boundary
  regressions.

Also inspected the supplied refreshed Go, Ruby and workspace instruction-check
results; they pass. No long build, integration test, CI wait, deployment,
integration or lifecycle action was performed by this reviewer.

The final refreshed runtime/package checks, composed application build and
exact configuration generation still need their own successful evidence or
valid exact derivation/input reuse receipts. This review does not reuse the
original build results merely because patches or trees match. Preserve the
original-head CI failure in the unchanged 200 ms profile-switch timing test;
the local packaged pass and 100-repeat diagnostic do not turn that failed run
green. Refreshed-head CI is separate evidence.

Finally, static prompt and creation tests cannot establish that a live lead
will delegate as intended. Post-activation acceptance still requires a newly
created Full team with both `implementer0` and `implementer1`, independent
assignments and their observed results. Keep the session and machine reservation
open under the existing workflow; no default-branch integration is authorized.
