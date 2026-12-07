# Package C evidence

Owner implementer2; committed in the coherent B/C/D delivery, with no prior
package. C staging windows completed and explicitly released. Affected independent
review and longer native integration remain lead-owned subsequent phases. Verified identity:
`dev-session current` prints `2026-12-02-codex-provider-fallback` from this tracking
directory; both environment markers absent, trusted thread binding matches.
Live same-session roster confirms retained workspace_write.

DW initial base `4e996b25b662259cc01f4469579bfbaceb1b9054`, feature branch
`2026-12-02-codex-provider-fallback` in the same-named dev-workspace worktree.
Current committed attribution: joint core
`15669c2cc996405e87b66c0b7b716390aedc2f92`, final head
`1c09580f914f13c1bf5a1731d9fa191ddb3738e6`, final tree
`de0c1e4628619cdc6634d8ad7c28ac550620d33d`. C's original feature and F1
wrapper/tests are folded into that core; the separate maintained native-fixture
patch remains identical. The current review range is
`4e996b25b662259cc01f4469579bfbaceb1b9054..1c09580f914f13c1bf5a1731d9fa191ddb3738e6`,
two commits and 111 paths. B reports publication, fresh SSH equality, a clean
worktree/index and release of every mutation window. C performed no new source
changes or checks for this attribution update.

Retained corrected checkpoint: `c33176ad563f1c4f5b1b29d80c5dcdd666d93347`,
core `5eb67695f0d2cc4d3b50c42de6c1a6cf2fc69824`, tree
`510f6c8aaea09faaed069167cedbc0844a007f3f`. B records that its only delta to
the final tree is the stale positive Ruby creation contract fixture, with its
focused 1-test/101-assertion pass. The original reviewed range and C check/fix
evidence below remain historical provenance; they are not relabeled final-head
native or full-suite results. See [B's final publication receipt](package-B-evidence.md).

Original joint feature DW head: `241e76b2e4425a5b70a9dbb770dd451089c0d4fc`.
Tree: `2645145748dc60433abec08539f0e6c9434191e2`. Exact parent/base remains
`4e996b25b662259cc01f4469579bfbaceb1b9054`.
B created the lead-authorized coherent B/C/D commit. C staged exactly
23 owned paths in its granted window; D's 25 prior mode/OID index entries were
verified unchanged, for 48 staged paths total. Staged whitespace check passed and
the window was explicitly released. B added its 56 paths, including the shared
flake/package fields, for the exact 104-path union and retained C/D mode/OIDs.
B reports the worktree/index clean and fresh SSH equality for remote feature ref
`refs/heads/2026-12-02-codex-provider-fallback` at the original joint feature head; the lead
accepted B's final window release. No C commit or publication command was run.
Original reviewed DW head: `be3f0924c125375fb270b0f6b78f64ecdc114f3a`, tree
`d4b44707536b87f29fcfdc0b9ac39ad76f4fe949`, with the joint feature head as
its exact parent. B's separately committed two-file maintained native-fixture
extension closes the prepared-scenario gap. B reports publication with fresh SSH
equality and a clean worktree/index; E received that input. Original C feature source,
quick-check results and migration evidence below remain bound to `241e76b2` and
are included unchanged in this successor. Full native execution remains unrun
pending complete final review. See [B's fixture evidence](package-B-evidence.md#required-managed-native-fixture-completion).
B owns the published
CW dependency selection `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` and vendor/input
evidence. No C pins, push, deployment, merge or lifecycle action.

Session URL: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/

## Native failed-turn source proof

Read-only selected Codex 0.172.0 source:
`/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source`.
Package/source provenance remains in [earlier evidence](codex-error-model-findings.md).
Native paths below are relative to its `codex-rs/`:

| File | SHA256 | Proof |
| --- | --- | --- |
| `app-server/src/request_processors/thread_processor.rs` | `70b7cee0458b93e0e7c3048d5116f4594674d355eefc788ed220fb86e8fb4d56` | `5649` prepares Latest paginated fork; `5907` invokes prepared fork. |
| `core/src/thread_manager.rs` | `98955a7a8443853da9c7e50c73f3b43530fca0b11ae9a9dd44886074d4bd8e61` | `1930–1954` retains prepared history/reference boundary; `3363–3423` recognizes terminal turn as not mid-turn; `3426–3460` appends interruption only to a mid-turn history. |
| `app-server-protocol/src/protocol/thread_history_projection.rs` | `efd79e27ed405dbcb52da81228216f00c7c750f01a124497d19e1211eefb2599` | `35–48` projects TurnComplete.error to Failed with the original ID and typed error. |
| `thread-store/src/local/thread_history.rs` | `bdce09c3a7d94629a54d73208fa9a2090cb4dad670dcb142af7186c82b90804f` | `312–340` stores status/error at terminal boundary without replacing ID. |
| `thread-store/src/local/thread_history/segment_paging.rs` | `53eb867598f02b63840a347f35bf4e84403cdf8891e667a972d21b3b5f7e52eb` | `85–203` pages inherited lineage and returns stored turn_id/status/error_json unchanged unless a newer segment contains the same turn. |

DW `codex_provider_scoped.go:590,1310` requires paginated source/child metadata;
`934–990` captures full frozen turn/item history; `1335–1341` requires exact child
history equality. Expected destination predicate: same inherited source failed
turn ID, latest status failed, loaded idle or systemError, checked afresh with CW
ReadTurnState. A terminal failed fork adds no synthetic interrupted turn.
No CW continuation widening is needed. Lead accepted this direction; native
fixture confirmation remains after final review. No native execution/model call.

Fresh destination admission must prove sealed committed original BindingKey,
source/child pair and history, target model plus captured actual effort, unchanged
access/instructions/context, and original chain/deadline/charges. A new stable
continuation tuple uses the existing fixed inspect-state instruction. Old proof
and pending tuple do not transfer. Original prompt is never replayed. A switch
receipt alone does not establish recovery; continuation receipt proves acceptance.

## Shared seams

B confirmed codexproviders.AutomaticGuard fields TransitionID, FailedTurnID,
ProofDigest, RetryEpoch; Operation.Automatic pointer. CLI --retry-transition,
--source-failed-turn, --source-proof-digest, --retry-epoch required together and
receipt/intent-bound. C owns RequireProviderFallbackSource(ctx,current,thread,guard).
B invokes it at capture and every scope recheck before intent under outer
runtime/team locks, then inner retry admission. Exact durable transition/proof/
epoch and fresh typed latest failure required. No Pending/Unknown exemption.
Native queue/prompt/submission/goal fences remain unchanged.

Architect accepted source transition + fresh destination-record handoff through
exact committed ReceiptTargets lineage. Source dispatch must become durably
ineligible before destination eligibility. Fixed reciprocal identities/digests
make partial writes idempotent; inconsistent evidence holds. Never hold source
admission while acquiring outer provider locks. No guessed child or extra index.

C owns providerfallback, turnretry, workspacecodex/turn_retry*, web/turn_retry*,
flake.nix/nix/workspace-portal.nix/nix/provider-fallback.nix and retry docs/tests.
B owns codecs/runtime contract/client; D server resolver/UI; E concrete site
policy/composition. Shared index/edit windows remain lead-coordinated.

## Implemented result and checks

Pure policy check passed from DW portal:
`nix develop --command bash -c 'gofmt -w internal/providerfallback/*.go && go test -mod=readonly ./internal/providerfallback'`.
Cases: exact typed terminal cyber/usage versus transient/429/text/unknown;
same-provider and codex-lb to openai/Blue, preserved low/high/xhigh; first match,
exact model predicates, one-transition charge, target equality, usage opt-in;
strict unknown/duplicate/malformed fields and effort-override rejection.
Initial eval cache reported busy SQLite but command completed exit 0.

The existing controller saves a version-1 source fallback intent, one charged
transition and stable provider/continuation identities. Source guard rechecks exact
operation/original key, source failure, actual settings, epoch, current policy and
socket permission. The existing provider worker receives the exact worker-identity
CAS and AutomaticGuard. The scheduler calls it outside retry/runtime locks, uses
only immediate sealed ReceiptTargets lineage after commit, and reacquires ordinary
destination admission. Source release is synced before fresh destination proof and
submission eligibility. No source Pending or execution proof is transplanted.

The new source guard callback holds admission through durable first intent, so a
saved Stop cannot be overtaken by a new intent. Known-child-only provider recovery
uses the immutable recovery predicate and cannot clear Stop, create another fork
or authorize continuation. B owns the journal proof/callback composition.
Reserved-operation source Stop/read/activity has a limited resolver before runtime
EX/provider fences, using existing shared origin/verifier/token/mutation locking.
D owns its tiny server.go dispatch; C owns helper and verification. A completed
provider operation returns to ordinary current-child admission.

Accepted usage semantics: explicit usage rule AND existing Capacity preference,
same conservative enrollment/Stop fences, no ordinary same-route usage retry.
Native rateLimitExceeded, HTTP429 and other budget codes remain separate.

Focused new checks, all via `nix develop path:.. --command bash -c ...` from DW
portal (path input includes new untracked source before the staging window):

| Check | Result / scope |
| --- | --- |
| `go test -mod=readonly ./internal/providerfallback ./internal/turnretry` | Pass; 0.020s / 28.358s. Full policy/controller/evidence/migration regressions, new handoff, one-charge, unknown receipt and marker cases. |
| `go test -mod=readonly ./internal/workspacecodex -run 'TestFallback\|TestRetryLoadedTerminalStatusController\|TestRetryWarmSettings\|TestRetrySettingsEpoch' -count=1` | Pass, 55.535s. Actual source/destination wire proof; low/high/xhigh same/cross-provider; old retry status/settings/epoch fences. |
| `go test -mod=readonly ./internal/web -run 'TestFallback\|TestRetryActivity\|TestTurnRetry\|TestSettledRetry\|TestRetryPolicy' -count=1` | Pass, 92.487s actual test duration, longer than quick estimate. Existing exact process observed by parent to completion; no diagnostic capture or duplicate run. |
| `go test -mod=readonly ./internal/web -run TestFallback -count=1` | Final delta pass, 1.169s. Latest scheduler operation-stage/CAS checks compile; exact HTTP control cases remain passing. No repeat of the unchanged broad regression. |
| `go test -mod=readonly ./internal/turnretry -run 'TestFallbackMarker\|TestFallbackMetadata' -count=1` | Pass, 0.240s. Synced-marker-before-metadata interruption, marker failure forbids SQLite changes, unmarked new metadata refusal, old-only marker unchanged, terminal marker retained, malformed flag rejected. Reused in full suite above. |
| `go test -mod=readonly ./internal/workspacecodex ./internal/turnretry -run 'TestFallbackSourceAdmissionOrders\|TestFallbackKnownChild' -count=1` | Pass, 0.359s / 0.020s. Source admission spans intent callback; Stop waits for cutoff, saved Stop prevents another intent, known-child recovery retains Stop and epoch/Pending fences. Reused in regressions above. |
| `nix eval --impure --json --file /tmp/provider-fallback-c-config-test.nix` | All 14 assertions true. Valid/default/cyber/usage configs; budget/field/effort override/category/source/target/continue/type negatives. Validator unchanged since this pass. |
| `git diff --check` for owned paths | Pass. Nix environment supplies Go/gofmt; no declared repository commit-hook framework found. |

Source/destination wire fixture proves a referenced child with no local inherited
turn_context succeeds only through rechecked historical source evidence and fresh
child authority. Missing/conflicting source context, changed model/effort/provider,
access/common policy, newer/active/intermediate/cold native state, queue, prompt,
goal and permission holds refuse without native starts/settings/resume effects.
Actual HTTP Stop tests cover both lead and member while runtime EX is held, retain
the charged guard and reject another worker/mismatched guard/execution capability.

An intermediate focused run failed to compile only while B's model helper used A's
new ModelListOptions before its pin window; the selected pin resolved that without
C dependency edits. Reserved-Stop fixture failures identified missing frozen source
settings in synthetic B intent, then missing canonical Directory in the limited
target; the former fixture and latter product contract were corrected. The shared
verifier remains enabled. All named final checks above pass.

No long native/package/browser integration or live inference was run. Those follow
independent final review. Metadata discovery is not live entitlement evidence.
Direct native clients remain outside the managed locking/compare-and-start fence.
The scheduler's happy-path complete managed native fork/continuation scenario is a
required later integration check, not inferred from source inspection or a switch
receipt. A switch can be committed while continuation is accurately held.

## Source/file and documentation packet

C staged these exact 23 paths in the lead-granted stage-only window; D's prior
entries were preserved and the window released:

- `docs/turn-retry-recovery.md`
- `nix/provider-fallback.nix`
- `portal/internal/providerfallback/policy.go`, `policy_test.go`
- `portal/internal/turnretry/controller.go`, `evidence.go`, `fallback.go`,
  `fallback_marker_test.go`, `fallback_test.go`, `migration.go`, `state.go`,
  `store.go`, `summary.go`
- `portal/internal/web/turn_retry.go`, `turn_retry_activity.go`,
  `turn_retry_fallback.go`, `turn_retry_fallback_test.go`, `turn_retry_idle.go`
- `portal/internal/workspacecodex/turn_retry.go`, `turn_retry_fallback.go`,
  `turn_retry_fallback_test.go`, `turn_retry_proof.go`, `turn_retry_settings_test.go`

Shared `flake.nix` and `nix/workspace-portal.nix` contain C's optional config
argument/strict install plumbing plus B's dependency/vendor changes. C confirms its
sections complete; B can stage the whole files for the agreed joint commit. C does
not stage D's server dispatch or B's contract/host helper/provider guide.

Documentation inventory: policy/failure/continuation contracts and operational
recovery → maintainer reference/recovery → existing `docs/turn-retry-recovery.md`,
already linked by README. Marker compatibility rationale/cutoff and recovery →
same authoritative guide. Source proof, individual command evidence, uncommitted
heads and remaining review/native verification → this session evidence only.
Provider selection/inheritance and UI → B/D owning provider references, not copied
into a competing guide. Lead applied the required contextual prose pass, including
same-provider wording, accurate held notices and final marker ordering; requested
“Fallback-dependent metadata” clarification applied without other prose changes.

## History and migrations

No C-only commit, obsolete implementation stream, dependency stream or externally
consumed migration exists. Original C feature changes were in the B/C/D joint commit
`241e76b2e4425a5b70a9dbb770dd451089c0d4fc`, with C source range
`4e996b25b662259cc01f4469579bfbaceb1b9054..241e76b2e4425a5b70a9dbb770dd451089c0d4fc`
and tree `2645145748dc60433abec08539f0e6c9434191e2`. The original reviewed
range was `4e996b25b662259cc01f4469579bfbaceb1b9054..be3f0924c125375fb270b0f6b78f64ecdc114f3a`:
the joint feature commit followed by B's required test-only native-fixture
successor, two justified commits and 106 paths total. The successor changes no C
feature source, dependency pins or migration boundary. No default integration
or deployment occurred; no new state was written to a live session, only disposable
fixtures. Selected native Codex stays at 0.172.0 and CW's new exact feature head is
B's one final pin stream.

The current two-commit range and retained `c33176ad` checkpoint are recorded at
the top. B folded C F1 and other accepted corrections into the owning core and
replayed the identical separate fixture patch. Retained original review refs are
`2026-12-02-codex-provider-fallback-reviewed-be3` and
`2026-12-02-codex-provider-fallback-pre-fixture-c331`. This preserves provenance
without claiming whole-feature equivalence to the original reviewed head: the
grant correction still requires affected independent review. C F1 introduces no
new store, schema, migration or dependency stream; its check/failure evidence below
retains its original scope.

Persisted boundary: schema-3 evidenceMarker gains optional integer
`providerFallback: 1`, synced with directory before any Fallback/nonzero Transitions
metadata or provider-fallback-origin proof, independently for source/destination.
Old strict marker readers reject it. Valid old-only schema1/2/3 retain their
original shapes/gates; no eager migration. Marker-before-metadata interruption is
already a new-format forward-only boundary. It is never stripped after completion,
cancellation or later ordinary writes. Go refuses unmarked new metadata, including
an origin lookup outside the loaded evidence batch. B owns strict preparation and
candidate activation marker inspection: malformed/unknown/unreadable content fails
inspection outright, even with a capable candidate. No SQLite absence guessing,
bulk migration or new evidence store.

Next dependency: lead-owned affected independent review of the committed
final range through `1c09580f`, then monitored native/package/browser checks. User
has not authorized default integration or deployment. Session remains open.

## Review correction F1: committed-child permission publication

Lead released this bounded C correction after the frozen review identified that
the provider projection cleared execution grants while fresh destination admission
correctly required a current child grant. C retains the finding and admission
fix ownership; B owns the recovery-store transform and trusted committed caller.
The accepted correction is recorded in design.md, “Review correction:
committed-child execution permission”.

C F1 delta originally prepared on `be3f0924c125375fb270b0f6b78f64ecdc114f3a`,
now committed in joint core `15669c2c` and included in final head `1c09580f`, exactly:

- `portal/internal/workspacecodex/turn_retry_fallback.go`
- `portal/internal/workspacecodex/turn_retry_fallback_test.go`

The distinct `WithProviderFallbackCommittedPublication(ctx, source, destination,
guard, publish)` callback takes typed `codexproviders.ResolvedBinding` tuples.
It derives the source scope locally, inspects the existing source ledger under
retry admission, and requires strict `ValidateFallbackSource`, exact full source
key/provider/proof/binding/epoch, current socket generation, unchanged tracking
boundary/configuration and captured session-policy revision with current `Allows`.
Admission remains held through exactly one callback and its returned acknowledgement.
The callback performs only B's one atomic recovery-record update. Errors propagate
without an internal retry. No native RPC, destination admission, outer lock
acquisition, new store or schema is introduced. Existing first-intent,
`ValidateFallbackRecovery`, `freshFallbackDestination` and `allowImplicitResume`
guards are unchanged.

B continuously holds its outer locks across fresh exact committed-operation,
sealed source-to-known-child/history and current native/settings proof, this
wrapper and the update. Source/destination `ResolvedBinding.Revision` values are
per-session; the source can be zero. `Fallback.Revision` is the separate global
selection CAS checked by B against `Operation.ExpectedRevision`. C does not invent
an equality or add another operation/seal reader.

The reference-child wire test now calls the C wrapper and product
`RecoveryStore.ProjectCodexWorkerBindings` using its initial genuine source grant;
the previous direct child-permission append is removed. Both provider routes and
low/high/xhigh retain fresh admission, missing/conflicting source-context and
ordinary admission negatives. New revoked-source and stale-recovery-epoch cases
leave the child without permission. The native managed fixture remains unmodified
by C and contains no permission seeding.

Focused checks used B's confirmed stable session helper and C product source;
D's separate web batch ran independently. Nix supplied Go and gofmt, with an
isolated catalog and no ambient workspace-name selection:

```sh
nix develop path:. --command bash -c 'set -e
gofmt -w portal/internal/workspacecodex/turn_retry_fallback.go portal/internal/workspacecodex/turn_retry_fallback_test.go
cd portal
env -u DEV_WORKSPACE_NAME DEV_WORKSPACES_CODEX_PROVIDERS=/dev/null go test -mod=readonly ./internal/workspacecodex -run "^TestFallback" -count=1 -timeout=60s'
```

The batch compiled and ran in 25.081s. Only two new negative fixtures failed
during setup: advancing the epoch without clearing loaded binding authority, and
clearing the binding without its managed-turn authority, both violated existing
store validation. All other selected cases passed, including product grant
projection, callback Stop/acknowledgement ordering, lost-ack error propagation,
source/destination identity, actual socket replacement, frozen configuration,
tracking, policy revision/disable/suppression, separate revision domains, and
reference-child admission/held cases. Product code was unchanged after this run.
The fixture fix uses existing `InvalidateSettings` for epoch changes and clears
binding/managed-turn authority together for the missing-binding case.

Only those two changed cases were rerun:

```sh
nix develop path:. --command bash -c 'set -e
gofmt -w portal/internal/workspacecodex/turn_retry_fallback_test.go
cd portal
env -u DEV_WORKSPACE_NAME DEV_WORKSPACES_CODEX_PROVIDERS=/dev/null go test -mod=readonly ./internal/workspacecodex -run "^TestFallbackCommittedPublicationFences/(epoch|binding)$" -count=1 -timeout=30s'
```

Pass, 0.736s. Unchanged passing cases retain their first-run evidence. No broad,
native, browser or package/build check was launched. No user-visible prose or
shared docs changed; the existing held/recovery phrases remain. No index,
staging, commit, push or pin mutation by C. Remaining dependency: B's composed
caller/store results, lead-owned staging/commit windows and affected independent
authority/recovery review before managed native execution.

F1 staging checkpoint: lead accepted the C source/focused evidence and granted
the short exclusive stage-only window. Prior staged inventory was empty. C staged
exactly the two files above, preserving every prior non-C logical index entry.
Total staged inventory at release was two C paths, 282 insertions / 3 deletions.
Both mode 100644, stage 0: source blob
`8e60b62b699d013a1d325f39c51bdc50302575aa`; test blob
`12d377fd93b5bd8531ef909d61b65aa551c1431a`.
`git diff --cached --check` passed. The window was explicitly released promptly;
no index lock remained and no commit/rebase/push/pin/source/test mutation occurred
in that window. B/D composed acceptance, final coherent commit and affected
independent review/native verification remained subsequent obligations at that
checkpoint. B has since published the final folded range attributed above;
affected independent review and native verification remain lead-owned.

## Reset-data discovery, 2026-12-03

New bounded read-only C package; prior C feature/F1 accepted and committed,
retained fixes parked and capacity confirmed. Exact session and absent environment
markers reverified; live retained settings remain gpt-6.1-sol/xhigh/workspace_write.
Read source at DW `ed817bcb5d933c32821f573d0de5dfcc445f1b48`; sampled backend
paths had no uncommitted changes. No project edits or checks in this package.

Existing contract and missing seam:

- Pinned CW `e1c19b879fc8` `codex/client.go:564–605` already defines optional
  `rateLimitResetCredits`, with authoritative `availableCount` and per-credit
  `id`, `resetType`, `status`, `grantedAt`, nullable `expiresAt`, title and description.
  Spend `credits` is a separate snapshot with flags and an optional exact balance.
- DW `web/codex_limits.go:18–28,129` passes those fields intact through
  `GET /api/codex-limits?provider=ID`. Subscription reads share a 30-second
  coalesced account cache. `codex_providers.go:413–497` binds load-balancer cache
  entries to catalog/provider/credential identity; its `/usage` metrics have quota
  reset times, with no reset-credit count or expiry field.
- `codexScopedProviderInfo.ReadProvider` resolves the exact worker route through
  `providerForWorker`, including mixed teams. The session default alone is not the
  worker route. `scopedProviderUsage` in `pi_provider_info.go:171` drops reset
  credits because CW `backend.ProviderMetrics` has no reset DTO; the shared
  browser reader consequently receives only credits/windows. Raw provider-ID
  reads already have the data; no upstream-field addition is needed for them.

Native source `/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source/codex-rs/`
`app-server-protocol/src/protocol/v2/account.rs:390–434` and retained generated
`/tmp/cw-provider-fallback-schema-x_nlwoxl/schema/v2/GetAccountRateLimitsResponse.json`
definitions establish:
`availableCount` counts available resets, independently of detail-list length;
null details mean only the count is known; an empty list means no available rows
were returned; a capped list can be shorter than the count. `expiresAt` and
`grantedAt` are integer Unix seconds; null expiry means nonexpiring. Status values
are available/redeeming/redeemed/unknown; reset types codexRateLimits/unknown.
Native `rate_limit_resets.rs:118–168` preserves the backend count separately and
converts RFC3339 timestamps to Unix seconds. No bucket-wide earliest-expiry field
exists. A partial-list minimum is only the earliest reported expiry. Missing
details cannot establish the global earliest expiry or its deadline color. A zero
summary differs from an absent summary; no reset count is inferred from quota
percentages, rate-window reset times or spend-credit balance.

Findings sent directly to D/architect and lead. Architect settled the choice in
`design.md:2686,2794`: use the existing provider-ID raw limits/cache through the
existing provider component/adapter. No C/CW backend patch is required. Render
the authoritative count including zero; unavailable remains unavailable.
Only eligible finite reset-credit data supplies an earliest reported expiry,
explicitly qualified in visible/accessibly detailed text. Urgency color may refer
to that reported credit, without claiming a deadline for the whole reset balance.
List-length/count equality does not prove completeness. D returns any concrete
backend-neutral component gap before a cross-project change is allocated.
C read-only package is complete; retained settings/source anchors preserved.
Existing focused limits cache/preview/scoped
credit tests are the shortest backend checks if that projection changes; none was
run for this read-only result. No provider/model/network probe, credentials,
transcripts, native execution, large source hash, index/commit/pin or lifecycle
mutation. `report_to_lead` rejected the active caller despite matching roster;
same-session CLI delivery to lead succeeded without changing identity.
