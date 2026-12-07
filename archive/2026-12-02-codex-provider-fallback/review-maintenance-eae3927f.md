# Final maintenance review — eae3927f

**PASS — no Blocking, Important or Advisory findings.** General,
architecture/repetition, scope/proportionality and risk/compatibility lanes are
complete for the committed source, documentation, complete history and final
consumer pins. Actual new artifacts, effectful Ruby cutover and post-cutover
acceptance remain unverified. This report grants no activation or integration.

## Identity, scope and inputs

Retained reviewer0 independently performed this review on 2026-12-04.
`dev-session current` returned `2026-12-02-codex-provider-fallback`; both environment
identity variables were absent. The live same-session roster identified ready
review-purpose/read_only reviewer0, thread `01a23733-d37f-74d2-9243-b19659110cb5`,
saved `gpt-6.1-sol`/xhigh. No override, source authorship or nested agent was used.
The mandatory-change-review skill and all four references were read and applied,
with applicable workspace routes and repository guidance. Overall risk is HIGH:
frozen binding authority, Stop, private format and first-upgrade/native ownership.

The user wants working provider fallback/manual switching after any provider
error and the subsequent UI/monitor/locking/CPU corrections. The current failed
preparation identified a real reader defect: original-only maintenance ownership
did not recognize the authoritative provider child. The two new commits correct
that defect and provide a narrow initial idle upgrade route. Most additions are
disposable regression coverage. The existing resolver, maintenance controller,
claim, preparation and transition ownership are reused; there is no new observer
framework, registry, durable admission token or retry driver. The prior 1b review
and three narrow retention proofs apply only to their unchanged earlier scope.

| Repository | Complete base | Final head / tree |
| --- | --- | --- |
| DW | `68a6b94a20a4f35639b66b49f11ae20ebc959a06` | `eae3927f5afef6938f43a6c2eeb8c8688a244d58` / `6677417f6577e53b6f40621a5737acb8677d8470` |
| CW | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` | `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` / `03ebc38ed844b9fadb0b8a8ef6593ecca26aa978` |
| WS | `16e8d2d6e53a1dfe0c519e9e92a11a024886615c` | `a4e08fda66d89b09ee41387f808be915dd8c372e` / `a85fcb1b74e36eb5f5cccd20a84a3ccda98d1f59` |
| Configuration | `cd4a33258877b5fca5e92ee40d35dcc005a6dfed` | `9d7fda83f7fdd9a248fd8ee4149da97b8d17d07f` / `28e7d9d64eabd70d75779d94bc6a5b673db9afb7` |

All actual heads/trees and clean indexes matched. Independently generated all
four complete binary diffs and matched the packet bytes/hashes. Packet SHA-256
`02b17f79d472ffe61c941340443b3b17c94f4d5bf1260c4f9f13aac80e8cd67b` and history
SHA-256 `690455e4ac5cad2227112fc741f3dfe0178c60c5526838ca38ad27511d62edaa` match.
The actual da3738..eae two-commit patch matches
`e11c3603fb248651c6539410e1143153f83c54a7ee2e83fea50bdb5c999cb076`.
Full DW is 138 files, 12,901 insertions/987 deletions. The core is 9 files
869+/72-, the bridge 7 files 426+/3-, with their owning tests/docs.

## Source and compatibility conclusions

No findings in the following directly inspected paths:

- `maintenance_control.go:captureParticipant` uses the existing execution
  `teamruntime.Store.ResolveConversation`, not historical receipt resolution.
  It keeps original root/member/tracking incarnation and CWD while selecting
  the current effect target. The resolver checks ready original membership,
  current provider state/authority and unfinished transitions. The complete
  resolved key, provider, session revision, current thread and socket are frozen;
  a fresh manifest comparison checks the required-binding context.
- `retainedIdentity` re-resolves and compares the frozen tuple; it never updates
  the saved proof to follow drift. Existing source and destination effect paths
  retain their process/socket epoch, generation, authority and ownership checks.
  Notice, pause/interrupt, cancellation continuation, destination continuation
  and terminal permission use the current target while recovery retains the
  original root. Stable SourceTurn/submission IDs and unknown-outcome handling
  remain. A sibling revision change conservatively invalidates the proof.
- Inventory maps current actors separately from exact original aliases, refuses
  duplicate/utility overlap and unknown loaded ownership, recognizes idle
  originals and blocks active superseded originals. The pause protection set
  includes independently retained current workers even if idle at capture;
  ancestry cannot turn them into generic interruptible children.
- `Participant.MatchesThread`, `SuppressActive` and `SuppressResume` match the
  current target or exact frozen original alias. A single actor is counted once;
  ambiguous actors refuse before an update. Stop changes suppression state, not
  target authority. Terminal sync matches the logical lead and its Stop state,
  retaining original recovery identity and recording current active threads.
- `ParticipantBinding.UnmarshalJSON` and store validation require complete proof
  correspondence, including explicit zero-revision presence. Optional private
  `binding` remains under operation schema2/transport1. **Old strict readers
  reject proof-bearing records**; same schema number is not compatibility.
  Corrected immutable SourcePackage and compatible admission/status/Stop readers
  must remain available until completion/recovery. Proof-free and schema1
  semantics/owner routing remain supported. No journal is converted.
- Public `switch --source SOURCE --from-candidate --repair-idle-preparation`
  is explicit and invocation-local. It requires the real held claim route,
  exact unselected built candidate and an initial maintenance switch. Under
  transition EX it repeats normal preparation, actual source/profile token,
  source native, source/candidate plan digests, registry and actual owner/physical
  claim checks. Normal claim resolution is retained; no fabricated job,
  reservation, prepared field or owner is substituted.
- The internal exception bypasses protocol-owner forwarding only for the exact
  initial worker prepare/source/candidate pair. Existing operation directories,
  conflicting active maintenance, pending startup, stale context and later
  actions refuse. Ordinary strict inventory, monitor utility proof, **empty
  participants** and idle owned-child proof precede Create. Unknown or active
  evidence is not whitelisted. Context is cleared on exit.
- The created proof-free operation retains the actual old SourcePackage and
  unchanged preparation. Normal later control/worker/cutover/recovery returns to
  that owner. Actual old hn489 strict status/active/worker/source-current/pause/
  writers-drained/stop-intent/cancel checks used disposable transport/state in
  supplied evidence; effectful Ruby cutover was not exercised. Later activity
  can still refuse ordinary cutover. This is initial preparation compatibility,
  not permission to repair an existing operation or repeat an uncertain effect.

These are appropriate changes in the owning components and representative
consumers. No separate provider/CW/native protocol, model catalog, UI, dispatch,
budget or automatic policy change is introduced by this delta. The supported
failure and upgrade paths require the narrow exception; broader recovery or
observer mechanisms would be unnecessary scope.

## Whole history, migration and pin conclusions

Reviewed the complete 16-commit series against the final diff. Its ordered logical
units are core provider/fallback, native fixture, readiness, fixture completion,
finite witness, compaction, teardown, add reader admission, c94 classification,
preflight, independent UI, helper readers, worker activation, ID scheduling,
current-binding maintenance (`c9f5416f`) and idle bridge (`eae3927f`). The da3738
prefix remains literal. The two new commits properly separate the future
proof-bearing participant contract from the proof-free first-upgrade entry.

The original 1b..da difference was independently checked: three test fixtures
and the automatic-archival app asset version correction only; no application JS
or other production behavior changes. Earlier reconstruction/installed-pin
retention evidence remains scoped accordingly, not extended over the two new
substantive commits. No obsolete alternative, draft/fixup chain, unused bridge
or superseded persisted-state iteration remains in the final series.

No SQL/database migration chain is added. The new private proof is an explicit
incompatible optional-field reader boundary, **not** a conversion or migration
of existing operations. Original provider4/fork2/manifest7/binding4/authority4/
retry3 and retry-marker forward-recovery constraints remain. Legacy operations,
snapshots, journals, sealed evidence, original owners and supported recovery
paths remain. Real ed817/c94 and consumer/system deployments are supported
consumption boundaries; they are neither disposable-only nor literally merged
or whole-package-equivalent to this candidate.

Repeated streams are consolidated: DW selects CW/module/flake/vendor once;
WS has unchanged b22 policy plus **one** final nested runtime URL/lock pin;
configuration has **one** normal generated channel pin with all 16 messages.
Superseded pins are absent from final streams and retained as refs/receipts.
Read installed protocol1 verifier receipts for both consumers: each binds final
eae and NAR `sha256-sge5YtCW9ceM5NdojKEUPNANhTOgbLgINVOZ5QsE51s=` with unchanged
unmanaged digests. Source publication does not exempt consolidation or establish
default integration. No default-baseline chase or silent claim of merge is made.

## Documentation and evidence limits

No documentation findings. README already routes operators to
`docs/workspace-updates.md`; that owning reusable operations/upgrade guide now
explains current-binding effects, conservative revision drift, private-reader
incompatibility and the exact idle first-upgrade option. Source comments and CLI
usage explain the local control boundary. The guidance separates initial
preparation from old-owner cutover/recovery, preserves claim and idle prerequisites,
and warns that later activity can refuse. No moved text, entry point, supported
legacy path, rollback restriction or recovery condition was lost. Individual
deployment state and results remain session records; no general guarantee of
successful cutover or global idle is stated.

Affected quick evidence was read and accepted in its actual scopes, including
retained failures and separately corrected fixture runs. No aggregate pass was
invented. No tests, builds, CI queries/downloads, native/Driver/systemctl probes,
live/claim/profile/default/lifecycle/cleanup actions or source/index/ref/config
edits were performed by this reviewer. Only this requested report was written.

Late supplied exact-head CI evidence was read at
`final-consumers-eae3927f/source-ci-binding.json`: maintained run
47316507196/attempt1/workflow354263807, exact eae, terminal SUCCESS; recorded
24 Go package passes/6,930 test passes/307 test skips/2 package skips. Completed
ZIP SHA `93cd586b6f7f80f92ae5f3b6455436dc77dd4e2e40f93cd1d4744f5a4fd30648`
and logged source/check derivation are bound in that receipt. The local declared
derivation comparison is **unknown** because no-build evaluation encountered
the unavailable ordinary j74 pi-sdk-context-source output. No local realization
or metadata-policy change was performed. This does not turn CI into a local
artifact/closure or cutover proof; prior failed CI scopes remain failed.

New app/host IDs, actual output hashes/NAR/closure and operator script bindings
remain unknown until root's ordinary frozen-input build and actual acceptance.
Supplied current app profile319/hn489, system77kg/config4fd and original provider
8f6 APPLIED/F5 child remain historical/current deployment facts, not this new
head's success. The previous a3ec attempt stopped before Create and its effects
receipt preserves unchanged state; it is not an operation to rewrite or replay.

Effectful Ruby cutover, actual reader/helper/native replacement, reporting and
monitor transport, continued conversations/provider controls, live CPU and UI
acceptance remain later required checks at their proper stages. Historical
ed817 FULL and prior browser/retention evidence retain exact original scopes.
No new optional framework, confidence rerun or unaffected full-native rerun is
requested here. Root owns actual build/operator admission/launch/effects and
findings disposition; A0 remains source-fix owner, E consumer/operation owner.
Machine stays HELD/UIreview; no merge/default/release/lifecycle authority follows.

MCP checkpoint `bd09d813-bfe6-4d12-95ea-fc6e8ed1c3e3` was explicitly refused as
“This caller is not an active team member in this workspace.” It was not
delivered; the verified reviewer identity/settings were retained. The authorized
ordinary reviewer0-to-lead CLI fallback may deliver the final bounded pointer
with the same stable ID as its connector attempt; no identity repair is implied.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
