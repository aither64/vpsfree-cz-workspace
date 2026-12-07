# Final review: UI, monitor, locking and CPU candidate 1b965

**Disposition: PASS — no Blocking, Important or Advisory findings.** This is a
completed source, history, documentation, compatibility and declared-input review
under all four mandatory lanes. It does not establish a successful final build,
cutover, browser run, refreshed MCP transport or live CPU improvement.

Reviewed on 2026-12-04 by retained reviewer0, independently and directly.
`dev-session current` returned `2026-12-02-codex-provider-fallback` from the bound
tracking directory; both environment identity variables were absent. Live roster
revision 47 identified reviewer0 as ready, purpose review, access read_only,
`gpt-6.1-sol`/xhigh, thread `01a23733-d37f-74d2-9243-b19659110cb5`.
No settings override, source authorship or nested agent was used. The mandatory
review skill, all four lane references and applicable workspace/repository
guidance were applied. Overall risk remains HIGH because runtime admission,
retained identities, helper replacement and provider effects cross generations.

## Scope and exact revisions

The requested followup is independent worker-provider versus model/reasoning
submissions, one scoped progress surface, configured-provider cards and truthful
usage/reset presentation, working monitors/reporting, correction of observed
runtime contention and measured portal CPU above 400%. It retains manual switching
after **any** provider error without clearing errors, restarting a session or
automatic enrollment. These are additions to the original provider/fallback goal.

| Repository | Reviewed base | Reviewed head / tree |
| --- | --- | --- |
| dev-workspace | `68a6b94a20a4f35639b66b49f11ae20ebc959a06` | `1b965cb19a8d50fdba8cd38425fde44daa6c275c` / `c9b98fc2012806bfb93f850f5d995c72f2676f90` |
| codex-web | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` | `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` / `03ebc38ed844b9fadb0b8a8ef6593ecca26aa978` |
| workspace | `16e8d2d6e53a1dfe0c519e9e92a11a024886615c` | `37083cc68dd0d71c1ada6b9d98d7db77be8383a2` / `f389b498b71f7c05cadefaa18556ec14cb8aade4` |
| configuration | `cd4a33258877b5fca5e92ee40d35dcc005a6dfed` | `d9db828203dfb296eab06bcb0adbdc25598e6867` / `d67f9eb9275fc61b26cafe7866ecfba9288cdf61` |

All four checkout heads/trees and clean indexes matched. Independently generated
complete binary diffs matched the saved packet bytes and hashes: DW
`8556d91cef859c3279cc45071d45809849dac3932b53f22fb970759f94eccd20`, CW
`7d5f9f3ce2bbcc31db31a52d716c0a0cf2f39680f78bfa7ddfd13471f1cd4b25`, WS
`9ee04afbf771ce552b417499947eb45e08c38eb32352ac99d1c0535c3ec21332`, configuration
`4c7a716228b0de9e1e348c36f08b29144a83f647b66298e738f73f2a83be0684`.
The original registered bases remain provenance; these effective ranges do not
replace them or imply integration.

DW totals 126 files, 11,572 insertions/910 deletions; the six commits after
ed817 affect 23 files, 1,602 insertions/298 deletions, substantially tests. I
compared the requests and delivered milestones with that growth. The current
mechanisms address demonstrated UI/reader/generation/scheduling boundaries and
reuse established controls, locks, registration, services and selection. There
is no additional observer framework, registry, retry policy or cache. The
recorded sequential fixture corrections and elapsed development do not by
themselves establish waste; no further hardening or verification expansion is
needed to complete this review. Prior ed817 conclusions are reused only where
the actual final source is unchanged.

## Findings and lane conclusions

### General and architecture/repetition

No findings. Directly inspected the committed changes and adjacent consumers:

- `static/app.js:createSettingsPopup` and both session/Team templates use separate
  provider and model/reasoning buttons. Provider submission calls only the scoped
  worker-provider operation and omits model/effort overrides; model submission
  calls only settings on the confirmed route. A different provider draft does
  not redirect it. Pending/uncertain provider intent serializes model writes,
  retains its request identity and preserves an unsaved model draft through
  completion. Existing generation/client guards retire obsolete worker reads.
  Manual switching is not gated by provider-error category or retry enrollment.
- The existing operation renderer supplies progress only when operation ID,
  session and worker match the accepted scoped request. Otherwise the scoped
  receipt owns the single status surface. Model-save feedback remains separate.
- `static/codex-providers.js:createProviderPreview` uses the configured catalog
  order and distinct provider IDs, the existing provider-ID raw snapshot cache,
  coalescing, retirement and visibility ownership. Cards are not an inferred
  inventory of used worker routes. Exact reads supply default/worker badges.
  Raw reported quantities, unavailable versus zero, authoritative reset counts,
  partial details and earliest **reported** expiry remain distinct. Keyboard
  buttons, stable card nodes, accessible labels and textual urgency accompany
  color. Detail/reset handlers bind snapshot, account, provider, worker context
  and revision; frozen inputs and existing confirmation/idempotency remain.
- `pi_workflows.go:workflowPageBackend` recognizes validated Codex manifest 6/7
  without revalidating a normalized display summary as a persisted manifest.
  Pi binding conflicts/refusals remain explicit. This is classification, not
  execution authority. The shared UI retains supported backend capabilities and
  explicit Pi worker-provider refusal.
- `server.go:reconcileCurrentLeadInstructions` performs an observational preflight
  before runtime EX, then repeats the same fresh candidate/observation checks
  under EX. Final team ownership, profile, authority, tracking, current route,
  native proof, policy and completion remain protected. The preflight does not
  authorize an effect. Context, cadence and attempt budget remain unchanged.
- `communication/store.go` has one private selection owner shared by the full
  projection and detached IDs. Pending mutex, state SH, context, stamp, strict
  reload, drift rejection, ordering, nil results and eligibility remain. IDs
  allocate a new slice and expose no mutable record aliases or second cache.
  `runCommunicationPass` retains 16-attempt rotation, first-error return and
  readiness retry. The service delta is only the new ID method; Dispatch and
  authoritative dispatch/codecs/effects are literally unchanged. Inspected
  regression source exercises actual Dispatch after grant, binding and cancel
  drift, not only a fake ID callback.

These are changes in their existing owners with representative consumer checks;
no duplicate policy or speculative abstraction requires consolidation.

### Scope/proportionality and risk/compatibility

No findings. `workspace-host:registration_argv_equivalent?` compares declared
`codexProviderBindingStateSchema` and `codexRuntimeAuthoritySchema` before allowing
a package-path-only reporting change. Policy equality alone cannot equate 3/3
and 4/4 readers. Missing/malformed/unsupported declarations cannot establish
cross-package compatibility; exact legacy argv handling and complete tool and
authority checks remain. Strict bounded JSON parsing is reused. The actual launch
marker is preserved until real ordinary replacement and exact marker verification;
busy admission retains the pending target and restores drained services.

`configure_user_services` adds only registered provider units with saved state to
`try-restart`, after daemon-reload. Inactive units remain inactive. Existing
transition EX joins admitted generation SH; replacement cannot admit new guarded
effects under EX. The unchanged worker/helper path still checks selected
generation, maintenance, snapshot ownership and native readiness. Deferred portal
readiness and service-error forward recovery remain. This neither ports a saved
snapshot to a new package nor replays an unknown effect. Real helper/native
replacement is required where readers differ; native PID continuity is not assumed.

The CPU benchmark demonstrates removed warm JSON detachment work, not a measured
production improvement or proof that all inclusive profile shares disappear.
Comparable live measurement remains an acceptance obligation. No correctness or
security constraint was waived for proportionality.

## Whole history, migrations and repeated streams

Reviewed the complete base-to-head series and final diff together, retaining the
earlier independent core/native/provenance/queue findings at their actual scopes.
DW has these 14 literal commits in order:

```text
dd9cccfa core provider/fallback
c6447ec2 managed native acceptance fixture
8c8112cd readiness and queued/manual-any-error handling
10714100 fixture worker completion
00f64bce finite automatic-wait observation
1bb5e21a selected-native V2 compaction fixture
5b2a9797 owned fixture teardown/private refusal evidence
ed817bcb add admission after shared observers
c94fc0d8 bound-session backend classification
31aa3686 reconciliation preflight
ef5b29f0 independent settings and configured-provider UI
f6fdd0ae reporting reader compatibility
ffde2a47 retained provider-worker activation
1b965cb1 communication ID projection
```

Each boundary remains independently explainable and reviewable. The later six
commits retain distinct corrections; the host pair correctly separates reader
compatibility from worker activation. No removed alternative, obsolete draft,
fixup chain or transitional persisted format remains. The diagnostic fixture
observations and regressions are still used; they do not justify retaining
redundant input updates.

No new SQL/database migration chain is introduced. The original feature's
provider4/fork2/manifest7/binding4/authority4/retry3 formats and the fallback
evidence marker published before dependent SQLite writes remain supported
forward-recovery boundaries. The existing immutable-source retry cutover and
legacy state/journal readers are retained. The six followups add no schema value,
new migration or reader retirement. Unlike earlier disposable-only descriptions,
ed817/c94 and WS3e706/config1b8 have real deployed consumption. Their original
operations, snapshots, journals, sealed evidence and roots must remain; this
report makes no literal-merged or whole-package equivalence claim.

Repeated-update conclusion: DW selects CW/module/flake/vendor once in the core;
the six followups add no dependency stream. WS contains unchanged policy b22 plus
**one** final nested runtime URL/lock update; configuration contains **one** normal
generated devWorkspace pin with all 14 DW commits in its changelog. Superseded
consumer pins were consolidated out of final history. Preserved intermediate
refs and rollout proofs are provenance, not redundant pin commits. Extension,
siblings, follows, CW, selected native, catalog and policy remain unchanged.

## Documentation placement and preservation

No documentation findings. README links reach the owning provider and reporting
guides; the provider guide links worker settings. Worker settings owns the user
controls, confirmed/pending distinction and honest configured-card/reset semantics.
The reporting upgrade guide owns supported reader compatibility, actual
replacement, busy deferral and transport acceptance. The provider guide owns
worker activation, snapshots and forward recovery. They remain useful without
this session's status or private evidence.

Site routing/policy and system-versus-user-profile procedures remain in workspace
operations/configuration homes. Exact generations, commands, operator recovery
and results stay in session execution records. No documentation move lost an
anchor, prerequisite, partial-failure condition, rollback restriction or supported
recovery path. Internal preflight/ID projection rationale is sufficiently recorded
beside code and tests; no new public operation needs another guide. Generic
upgrade procedures remain supported rather than being retired by one rollout.
Prepared commands are distinguished from executed and verified results.

## INPUT and verification limits

Inspected the settled packet and E final consumer history, metadata, commands,
build launcher and cutover plan. Key SHA-256 bindings:

| File | SHA-256 |
| --- | --- |
| review-packet.md | `14d3f483d084b606bb3a714aa607bbf2bfa08acb8a7284f0e8d8c3591bd52723` |
| final-consumers-1b965/history.json | `a487634b7734ceff0fb6add34370c26d471ce8f4b4a1fdc041942e58b384a29c` |
| writer-release.json | `f1aaf9ce5d6cfca6f7df509bfee45e4834a11f4477cf9a6614b6c975bb3b0523` |
| metadata.json | `d2c463cda4191dfe46ccf6b16255af00981b9fdf452584d926576dafaf1db76e` |
| commands.json | `ece32acf37dbe9009729af42ae5b7fd8329b6eb267ecbba4d42c5f2f9b1acdf8` |
| cutover-plan.txt | `62e4011a08596941e546879df288a9fabbd1bc10428c8f5d3a11ef922294460c` |
| run-build-batch.sh | `58b0adbf706b6fc95a6cfa4d719ea2749a7dfade5e7dec6a642d52ecfabdc6c9` |

The declared graph coherently selects source q15/1b965, WS37083/configd9db,
app cqdq→8wzb, composition a37x→iiz8, host q182→6yaq and source check
lj9y→17sk/doCheck=true. Application doCheck=false is separate. The three-stage
launcher is composition, host BUILDONLY, then rooted application, with complete
private outer logging, noclobber, original exit and stop-on-first-failure.
No activation is part of that launcher. Actual output hashes, NARs, closure,
presence and new generation remain unknown until build/acceptance.

The actual operator hn489 deployment differs from this normal graph. Matching
selected files is not whole-package equivalence. The future public
`--from-candidate` plan requires fresh actual artifact/generation/profile/claim
and original APPLIED 8f6/fork-v2/F5-child/snapshot-journal-seal evidence. Old
canceled-operation/absent-snapshot guards cannot be reused. Ordinary registered
participant/child maintenance or proved idle admission owns replacement; no
blind reload, guessed PID continuity or busy bypass is accepted.

Supplied quick evidence is adequate for final review: D syntax/50 Node, A0 focused
Go, host reader/worker disposable checks and B communication/web regression and
benchmark scopes. Initial fixture failures and separate corrected reruns retain
their real outcomes; no aggregate green is fabricated. I ran no tests or builds.

Final CI 47235555066/attempt1 is only supplied IN_PROGRESS; no terminal result,
current source-check success or observer outcome is claimed. The original ed817
FULL PASS is retained only for that fixture/input scope. Maintained browser
Team/usability acceptance, actual refreshed reporting helpers and monitor
submission/delivery, final build/cutover/continued-conversation/provider controls,
comparable live CPU measurement and user UI acceptance remain outstanding as
appropriate to their stages. Synthetic/quick checks are not substitutes. Existing
nominal HM/LLM label warnings, partial old combined build logging, old5b2a
absence/NULL and dry-run detail limits remain disclosed. No unrelated native
rerun or optional new verification gate is requested by this report.

No source/index/ref/config edits, checks/builds, CI queries/downloads, private raw
outcome reads, native/Driver/CLI/systemctl probes, claims, live/profile actions,
default integration, machine release or lifecycle actions were performed. Only
this requested review report was written. Root owns findings disposition, later
checks/build/claims/deployment and effects; owners retain source corrections.

Reporting checkpoint `90f8f2f4-4bd1-4296-a0c5-6738763c5307` was explicitly refused
by the MCP tool: “This caller is not an active team member in this workspace.”
It was not delivered. The verified identity was retained; no repair/adoption or
alternative identity was attempted. This saved report is the bounded handoff.
Completion pointer `d158a1a1-6562-4827-bf4f-2ad8397d5a55` was also explicitly
refused with the same message. Neither refusal represents delivery to the lead.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
